<#
.SYNOPSIS
  Validates the Project Prometheus product catalog (catalog/*.md) and optionally
  regenerates the Consumers column. See catalog/README.md and ADR-0088.
#>
param(
    [switch]$Write,
    [string]$CatalogDir = (Join-Path $PSScriptRoot '..\catalog'),
    [switch]$Quiet
)

$ErrorActionPreference = 'Stop'
$idPattern = '^(FEED|MAT|CHM|CMP|BLD|USE|RES)-\d{3}$'
$validClass = 'Feed', 'Refined', 'Manufactured', 'Usable', 'Constructable', 'Research'
$validScope = 'Core', 'VR', 'VM', 'Ext'
$validReq = 'M', 'O', 'E'
$feedKeywords = 'mined', 'pumped', 'collected'

$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()

function Split-Row([string]$line) {
    $trim = $line.Trim()
    if (-not ($trim.StartsWith('|') -and $trim.EndsWith('|'))) { return $null }
    $inner = $trim.Substring(1, $trim.Length - 2)
    return ($inner -split '(?<!\\)\|') | ForEach-Object { $_.Trim() }
}

$entries = [ordered]@{}
$files = Get-ChildItem $CatalogDir -Filter '*.md' | Where-Object Name -ne 'README.md' | Sort-Object Name
foreach ($file in $files) {
    $lineNo = 0
    foreach ($line in Get-Content $file.FullName) {
        $lineNo++
        $cells = Split-Row $line
        if (-not $cells -or $cells[0] -notmatch $idPattern) { continue }
        if ($cells.Count -ne 9) { $errors.Add("$($file.Name):$lineNo $($cells[0]) has $($cells.Count) columns (expected 9)"); continue }
        $e = [pscustomobject]@{
            Id = $cells[0]; Name = $cells[1]; Class = $cells[2]; Scope = $cells[3]; Phase = $cells[4]
            Req = $cells[5]; InputsRaw = $cells[6]; Role = $cells[7]; File = $file.Name; Line = $lineNo
            Inputs = @(); Recycle = @(); Unresolved = @(); Consumers = [System.Collections.Generic.List[string]]::new()
        }
        if ($entries.Contains($e.Id)) { $errors.Add("Duplicate ID $($e.Id) in $($file.Name):$lineNo and $($entries[$e.Id].File):$($entries[$e.Id].Line)"); continue }
        $entries[$e.Id] = $e
    }
}

# Name index
$byName = @{}
foreach ($e in $entries.Values) {
    $key = $e.Name.ToLowerInvariant()
    if ($byName.ContainsKey($key)) { $errors.Add("Duplicate name '$($e.Name)': $($byName[$key].Id) and $($e.Id)") } else { $byName[$key] = $e }
}

# Field validation and input parsing
foreach ($e in $entries.Values) {
    $where = "$($e.Id) ($($e.File):$($e.Line))"
    if ($e.Class -notin $validClass) { $errors.Add("$where invalid Class '$($e.Class)'") }
    if ($e.Scope -notin $validScope) { $errors.Add("$where invalid Scope '$($e.Scope)'") }
    if ($e.Phase -notmatch '^[1-4]$') { $errors.Add("$where invalid Phase '$($e.Phase)'") }
    if ($e.Req -notin $validReq) { $errors.Add("$where invalid Req '$($e.Req)'") }
    $tokens = @()
    if ($e.InputsRaw -and $e.InputsRaw -notin '-', '—') {
        $tokens = [regex]::Matches($e.InputsRaw, '\{[^}]+\}|[^,]+') | ForEach-Object { $_.Value.Trim() } | Where-Object { $_ }
    }
    $isFeed = $false
    foreach ($t in $tokens) {
        if ($t -in $feedKeywords) { $isFeed = $true; continue }
        $recycle = $t.StartsWith('~')
        $ref = $t.TrimStart('~').Trim()
        if ($ref -match '^\{(.+)\}$') {
            $n = $Matches[1].Trim().ToLowerInvariant()
            if ($byName.ContainsKey($n)) { $ref = $byName[$n].Id; $warnings.Add("$where reference {$($Matches[1])} resolves to $ref (replace with ID)") }
            else { $e.Unresolved += $Matches[1]; continue }
        }
        if (-not $entries.Contains($ref)) { $errors.Add("$where unknown input '$t'"); continue }
        if ($ref -eq $e.Id) { continue }
        if ($recycle) { $e.Recycle += $ref } else { $e.Inputs += $ref }
    }
    if ($e.Id.StartsWith('FEED') -and -not $isFeed) { $warnings.Add("$where feed without mined/pumped/collected keyword") }
    if (-not $e.Id.StartsWith('FEED') -and $e.Inputs.Count -eq 0 -and $e.Recycle.Count -eq 0 -and $e.Unresolved.Count -eq 0 -and $e.Scope -ne 'VR') {
        $errors.Add("$where has no inputs")
    }
}

# Consumers, phase order, requirement checks
foreach ($e in $entries.Values) {
    foreach ($i in ($e.Inputs + $e.Recycle | Select-Object -Unique)) {
        $src = $entries[$i]
        if (-not $src.Consumers.Contains($e.Id)) { $src.Consumers.Add($e.Id) }
    }
    foreach ($i in $e.Inputs) {
        $src = $entries[$i]
        if ($src.Phase -match '^\d$' -and $e.Phase -match '^\d$' -and [int]$src.Phase -gt [int]$e.Phase) {
            $errors.Add("$($e.Id) (phase $($e.Phase)) uses later-phase input $i (phase $($src.Phase))")
        }
        if ($e.Req -eq 'M' -and $src.Req -eq 'E') { $errors.Add("$($e.Id) is mandatory but uses extension input $i") }
        if ($e.Req -eq 'M' -and $src.Req -eq 'O') { $warnings.Add("$($e.Id) is mandatory but uses optional input $i") }
        if ($e.Scope -ne 'Ext' -and $src.Scope -eq 'Ext') { $errors.Add("$($e.Id) is not extension but uses extension input $i") }
    }
}

$orphans = @()
foreach ($e in $entries.Values) {
    if ($e.Consumers.Count -eq 0 -and $e.Role -notmatch '\[(terminal|research|disposal)\]' -and -not $e.Id.StartsWith('BLD')) {
        $orphans += $e
    }
}

# Cycle detection and depth (non-recycle edges)
$state = @{}; $depth = @{}; $cycles = [System.Collections.Generic.List[string]]::new()
function Visit([string]$id, [System.Collections.Generic.List[string]]$stack) {
    if ($state[$id] -eq 2) { return $depth[$id] }
    if ($state[$id] -eq 1) {
        $idx = $stack.IndexOf($id)
        $cycles.Add((($stack.GetRange($idx, $stack.Count - $idx)) + $id) -join ' -> ')
        return 0
    }
    $state[$id] = 1; $stack.Add($id)
    $d = 0
    foreach ($i in $entries[$id].Inputs) { $d = [math]::Max($d, (Visit $i $stack) + 1) }
    $stack.RemoveAt($stack.Count - 1); $state[$id] = 2; $depth[$id] = $d
    return $d
}
foreach ($id in $entries.Keys) { [void](Visit $id ([System.Collections.Generic.List[string]]::new())) }

# Write consumers back
if ($Write) {
    foreach ($file in $files) {
        $lines = Get-Content $file.FullName
        $changed = $false
        for ($n = 0; $n -lt $lines.Count; $n++) {
            $cells = Split-Row $lines[$n]
            if (-not $cells -or $cells[0] -notmatch $idPattern -or $cells.Count -ne 9 -or -not $entries.Contains($cells[0])) { continue }
            $e = $entries[$cells[0]]
            $cons = if ($e.Consumers.Count) { ($e.Consumers | Sort-Object) -join ', ' } else { '—' }
            $cells[8] = $cons
            $new = '| ' + ($cells -join ' | ') + ' |'
            if ($new -ne $lines[$n]) { $lines[$n] = $new; $changed = $true }
        }
        if ($changed) { Set-Content -Path $file.FullName -Value $lines -Encoding utf8 }
    }
}

# Report
$all = @($entries.Values)
$unresolved = $all | Where-Object { $_.Unresolved.Count }
if (-not $Quiet) {
    "== Catalog summary =="
    "Entries: $($all.Count)"
    "By file:";  $all | Group-Object File | Sort-Object Name | ForEach-Object { "  {0,-34} {1,5}" -f $_.Name, $_.Count }
    "By class:"; $all | Group-Object Class | Sort-Object Name | ForEach-Object { "  {0,-34} {1,5}" -f $_.Name, $_.Count }
    "By scope:"; $all | Group-Object Scope | Sort-Object Name | ForEach-Object { "  {0,-34} {1,5}" -f $_.Name, $_.Count }
    "By phase (Core only):"; $all | Where-Object Scope -eq 'Core' | Group-Object Phase | Sort-Object Name | ForEach-Object { "  Phase {0,-28} {1,5}" -f $_.Name, $_.Count }
    "By req (Core only):"; $all | Where-Object Scope -eq 'Core' | Group-Object Req | Sort-Object Name | ForEach-Object { "  {0,-34} {1,5}" -f $_.Name, $_.Count }
    $placeable = $all | Where-Object { $_.Id.StartsWith('BLD') -or $_.Role -match '\[placeable\]' }
    "Placeable entities (items placing an entity): $(@($placeable).Count)"
    $fam = $all | ForEach-Object { if ($_.Role -match '\[family:\s*([^\]]+)\]') { $Matches[1].Trim() } } | Group-Object
    "Families tagged: $(@($fam).Count); tiered entries in families: $(($fam | Measure-Object Count -Sum).Sum)"
    $maxDepth = ($depth.Values | Measure-Object -Maximum).Maximum
    "Max chain depth from feeds: $maxDepth"
    "Depth distribution (Core):"
    $all | Where-Object Scope -eq 'Core' | Group-Object { $depth[$_.Id] } | Sort-Object { [int]$_.Name } | ForEach-Object { "  depth {0,-28} {1,5}" -f $_.Name, $_.Count }
    "Deepest entries:"
    $all | Sort-Object { $depth[$_.Id] } -Descending | Select-Object -First 10 | ForEach-Object { "  {0} {1} (depth {2})" -f $_.Id, $_.Name, $depth[$_.Id] }
    ""
    "== Errors ($($errors.Count)) =="; $errors
    "== Cycles ($($cycles.Count)) =="; $cycles | Select-Object -Unique
    "== Unresolved {name} references ($(@($unresolved).Count) entries) =="
    $unresolved | ForEach-Object { "  $($_.Id): " + ($_.Unresolved -join '; ') }
    "== Orphans ($($orphans.Count)) =="
    $orphans | ForEach-Object { "  $($_.Id) $($_.Name) [$($_.File)]" }
    "== Warnings ($($warnings.Count)) =="; $warnings
}
if ($errors.Count -or $cycles.Count -or $orphans.Count -or @($unresolved).Count) { exit 1 } else { exit 0 }
