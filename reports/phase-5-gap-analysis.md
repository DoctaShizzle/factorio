# Project Prometheus - Phase 5 Coverage and Gameplay Gap Analysis

*Date: 2026-12-10*
*Status: Phase 5 evidence report; coverage gate accepted under user delegation on 2026-12-10 with P0 blockers closed (see [P0 closure](#p0-closure)); not an approved product catalog*

This report applies the finalized Phase 5 scope to the canonical
[product-coverage-ledger.md](product-coverage-ledger.md). It also updates the
older 300-hour and comparator readiness estimates; neither the old estimates
nor this report establishes measured playtime.

## Executive Result

The repository has enough accepted decisions to define a coherent Phase 5
coverage boundary, but it does not yet prove that every mandatory chain is
operable.

**Coverage gate result: conditional pass.**

- A canonical ledger now exists and maps required capabilities to owners.
- The first-Core, bridge, semiconductor, PTFE, fission, PV/LFP, and endgame
  families are represented.
- Scope is separated for Core, vanilla, and extension work.
- Several high-impact paths remain partial or uncertain.
- No detailed catalog, recipe, or technology graph is approved.

Phase 6 must remain blocked until the coverage boundary is accepted and the
remaining gate failures are dispositioned.

## Ledger Evidence Summary

The ledger contains 61 stable entries across critical capability, feed and
process, product-family, infrastructure, and player-loop coverage.

| Ledger state | Count at draft | Count after P0 closure | Interpretation |
|---:|---:|---:|---|
| Present | 11 | 20 | Role and owner are selected; item/process detail may remain open |
| Partial | 44 | 36 | Main boundary exists, but source-to-consumer evidence is incomplete |
| Missing | 1 | 0 | Stellar-solar implementation gap removed by ADR-0080 |
| Uncertain | 5 | 4 | Candidate scope or final payoff is not accepted |
| Optional | 0 | 1 | Launch/space products (F-016) are extension-only |
| Out of scope | 0 | 0 | No explicit exclusions require ledger rows yet |

The last category is a counting display issue rather than a coverage finding;
there are no approved OOS-only capability rows in this ledger. Counts represent
ledger rows, not products, entities, machine families, tiers, recipes, or
technologies.

## Mandatory Gate Assessment

### Pass

1. Documentation ownership and counting rules are established.
2. The first-Core concept, six-domain bridge structure, and Array gate are selected.
3. Factorio 2.1 base-game direction is selected.
4. Conventional CPU, cleanroom, and semiconductor capability are established as
   Phase 2 requirements.
5. Ordinary and nuclear waste-handling boundaries are selected.
6. Core fixed defense, powered rail, and family-tiering boundaries are selected.
7. Phase 3 and Phase 4 power-route identities have minimum route rosters.

### Blockers

| Priority | Blocker | Why it threatens coverage | Required Phase 5 disposition |
|---|---|---|---|
| P0 | Concrete first-Core graph | Six domains and CPU can exist individually while remaining cyclic or supply-dependent | Show an acyclic capability graph and source each supporting input |
| P0 | Array neutron reference | The required Array exists; calibration-grade graphite is selected but its supply/qualification route is unresolved | Verify an ordinary carbon feed, purification, qualification, and pre-Core route |
| P0 | PTFE and fission startup | A rule may pass without a buildable first-output sequence | Demonstrate ordinary startup, fluorspar, finishing, fuel, rods, and recovery |
| P0 | PV/LFP source-to-output paths | Battery and PV roles exist but could remain item-level hypotheses | Establish silicon/PV and brine-phosphate/LFP capability paths |
| P0 | Stellar-solar no-DLC implementation | A Phase 4 route is selected, but no implementation exists | Choose or replace the implementation without changing the route boundary |
| P1 | Unequal coproduct demand | NaOH, Zr/Hf, spent fuel, and depleted oxide may not balance independently | Trace every representative stream to recovery, buffer/control, or permitted disposal |
| P1 | Geographic access and world generation | Selected access deadlines could be impossible or too easy | Record guarantees separately from quantities and validate later in representative worlds |
| P1 | Endgame required versus optional scope | The Core and a distributed-network direction exist, but the milestone loop is undecided | Define the minimum required simulation loop; leave victory and continued-sandbox open if necessary |
| P1 | Research milestones and gameplay guidance | 42 bridge-tier entries do not themselves establish payoff cadence | Define visible milestones and a handbook/UI contract |
| P1 | Long-playthrough balance evidence | 300+ hours is a goal, not an empirically demonstrated duration | Add milestone playtesting and pacing measurements after playable slices |

### P0 closure

All five P0 blockers are closed at capability level. The user delegated
sub-catalog decisions on 2026-12-10. Product-level evidence (named items and
dependency edges) is carried by the Phase 6 [catalog](../catalog/README.md) and
checked with `tools/catalog-check.ps1`.

| Blocker | Closing decisions | Remaining before catalog freeze |
|---|---|---|
| P0-1 First-Core graph | Graph acyclic under ADR-0017/0022/0077; supporting paths closed by the rows below plus [ADR-0084](../adrs/ADR-0084-select-phase-2-semiconductor-vacuum-bootstrap.md) (chip-free vacuum) and [ADR-0086](../adrs/ADR-0086-select-zirconium-hafnium-separation-chemistry.md) (Zr/Hf chemistry) | T2b1/T2b2 cross-domain inputs enumerated in catalog |
| P0-2 Array neutron reference | [ADR-0079](../adrs/ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md), [ADR-0081](../adrs/ADR-0081-select-synthetic-graphite-route-for-array-reference.md); Invar via [ADR-0083](../adrs/ADR-0083-select-pentlandite-nickel-route-for-invar.md) | Catalog entries only |
| P0-3 PTFE and fission startup | [ADR-0085](../adrs/ADR-0085-select-ptfe-startup-chemistry.md), ADR-0086; fission chain under ADR-0042–0068 | Antimony catalyst source assigned in catalog |
| P0-4 PV and LFP | [ADR-0082](../adrs/ADR-0082-select-umg-multicrystalline-route-for-phase-2-pv.md); LFP under ADR-0039/0040 with graphite anode from ADR-0081 | Cell/pack components enumerated in catalog |
| P0-5 Stellar-solar without DLC | Replaced by p-¹¹B fusion under [ADR-0080](../adrs/ADR-0080-replace-stellar-solar-with-aneutronic-fusion.md); Tokamak startup gap closed by [ADR-0087](../adrs/ADR-0087-select-tokamak-deuterium-startup-and-tritium-breeding.md) | None at capability level |

P1 items remain open and do not block enumeration; they are tracked in
[plan.md](../plan.md).

## P0-1 - First-Core Dependency Trace

### Trace

```text
Starting mineral/chemical capability
  -> conventional metallurgy, chemistry, and logistics
  -> six Phase 2 bridge facilities
       -> Superconductivity: electronic-grade polysilicon
       -> Plasma: Nb3Sn wire
       -> Nanofabrication: HfO2 dielectric
       -> Isotope/Calibration: deuterium-enriched water
       -> Reaction Dynamics: rhenium-catalyst powder
       -> Quantum States: cryogenic argon/nitrogen mixture
  -> T1 -> T2a -> T2b1 -> T2b2 in each of the six domains

Starting mineral/chemical capability
  -> silicon wafers
  -> lithography chemistry
  -> HfO2 dielectric
  -> Cu/TaN interconnect
  -> package materials
  -> conventional packaged CPUs

Starting iron/nickel and mechanical capability
  -> Invar/alignment assembly
  -> calibration reference frame

Selected Array instrument materials
  -> neutron-reference material
  -> Unified Metrology Reference Array

All six T2b2 domains
+ conventional packaged CPUs
+ installed Unified Metrology Reference Array
+ calibration reference frame
  -> first Core activation

Outside the first-Core gate:
  -> uranium or thorium fission
  -> Josephson/SFQ compute
  -> semiconductor-grade positioning
```

This is a capability graph, not a technology or recipe graph. It does not imply
physical domain packs as Array construction inputs.

### Concrete blockers

1. The Array neutron-reference material is selected as calibration-grade graphite,
   but its ordinary carbon feed, purification, qualification, and pre-Core path
   remain incomplete.
2. The Invar feed, alloying, product form, and mechanical fabrication path are
   only capability hypotheses.
3. The conventional CPU stack is selected, but wafer/lithography/HfO2/Cu-TaN/
   package routes and vacuum bootstrap are incomplete.
4. The shared zircon/Hf separation path must serve CPU HfO2, cladding, and
   absorbers with independent demand profiles.
5. The exact T2b1/T2b2 cross-domain supporting inputs and facility operating
   inputs remain open, so the graph cannot yet support a concrete technology
   sequence.

### P0-1 disposition

The high-level graph is coherent and acyclic under the accepted ADR boundaries.
P0-1 remains blocked because the supporting input paths are incomplete,
especially Array, Invar, CPU, and vacuum bootstrap. It can be closed when these
supporting blockers are dispositioned in P0-2 through P0-4; no fission or SFQ
dependency should be added to close it.

## P0-3 - Unified PTFE and Fission Startup Checklist

### Unified capability path

```text
Phase 1/2 ordinary power
  -> baseline chlor-alkali / fluorine capability
  -> fluorspar-derived fluorine reagents
  -> PTFE monomer
  -> non-PTFE baseline polymerization
  -> non-PTFE press + thermal furnace finishing
  -> construction-grade PTFE seals and linings

Shared mineral and metallurgical capability
  -> zircon feed
  -> distinct Zr/Hf separation
  -> hafnium metal -> basic absorber forming
  -> zirconium material -> cladding tube

Chosen fission branch
  -> uranium: Uraninite/UF6/enrichment/UO2/qualified pellets
             OR
     thorium: monazite/ThO2 + uranium-derived startup seed
  -> cladding + fuel-rod assembly
  -> normal automated reactor operation
  -> post-discharge recovery / qualification
  -> conditioned residual handling and continuous disposal
```

The checklist is a capability gate, not an approved recipe or item list.

### PTFE startup evidence

| Check | Status | Required evidence |
|---|---|---|
| Fluorspar by first fluorochemical use | Selected | Preserve no-starting-region-guarantee access through world generation |
| PTFE-free upstream reagent/monomer route | Partial | Verify fluorine, monomer, startup buffer, and losses |
| Non-PTFE baseline polymerization | Partial | Confirm compatible vessel and seals |
| Initial PTFE forming/sintering | Selected family | Verify press and thermal-furnace configuration |
| PTFE used only after finished startup output | Blocker if unresolved | No PTFE-lined startup machine or nuclear-HF dependency |

### Fission startup evidence

| Check | Status | Required evidence |
|---|---|---|
| Ordinary combustion/grid startup | Selected | No superconductor or later-grid prerequisite |
| Shared zircon/Hf separation | Partial | Separate CPU hafnium, cladding, and absorber outputs |
| Phase 2 hafnium absorber | Partial | Prepare suitable hafnium metal and basic absorber forming |
| Zirconium cladding and fuel rods | Partial | Demonstrate a Phase 2 cladding and rod-fabrication path |
| Uranium route | Partial | UF6, centrifuge, UO2, enrichment target, qualification, and rods |
| Thorium route | Partial | Monazite, ThO2, uranium seed, rod assembly, breeding, and reprocessing |
| Normally automated operation | Selected boundary | Fuel handling, ordinary shielding, and native-grid behavior |
| Recovery and disposal | Selected boundary | Usable recovery and continuous slightly polluting disposal by first output |

### P0-3 concrete blockers

1. No complete mineral-to-finished-PTFE startup sequence is demonstrated.
2. Exact PTFE-compatible construction and the non-PTFE startup equipment split remain open.
3. Shared zircon/Hf demand profiles are not validated against CPU, cladding, and absorber demand.
4. Uranium route chemistry and numeric enrichment target remain downstream.
5. Thorium seed composition, breeding/reprocessing implementation, and exact rods remain downstream.
6. Recovery/qualification and continuous disposal exist as selected interfaces, but their equipment and first-output availability are not yet demonstrated.

### P0-3 disposition

The selected boundaries are coherent; P0-3 remains blocked at capability-evidence
level. Closing it requires a credible first-output chain but does not require
numerical balance. Fission is optional to first-Core activation, but if a player
selects fission it must not require superconductors, later specialist equipment,
its own PTFE startup, or a blackout/meltdown safety loop.

## P0-4 - PV and LFP Capability Trace

### Independent capability paths

```text
PV
  quartz/silica -> metallurgical or solar-suitable silicon
  -> dedicated Phase 2 PV grade/process
  -> crystalline-silicon cell
  -> panel or module
  -> grid generation

LFP
  starting-region lithium-bearing brine -> lithium recovery/salts
  starting-region apatite-rich phosphorite -> phosphate conversion
  iron feed -> iron-phosphate cathode precursor
  graphite/other anode, electrolyte, separator, casing, and collectors
  -> LFP cell
  -> battery pack/storage unit
  -> grid or process buffering
```

PV and LFP do not require either route to consume the other route's final
output. PV may share metallurgical-silicon, purification, or forming stages with
CPU-related silicon only where the shared stage is genuinely Phase 2-compatible
and purity differences create a real tradeoff. The PV route must not wait for
CPU wafer, chip, cleanroom, or post-Core capability.

### P0-4 evidence

| Check | Status | Required evidence |
|---|---|---|
| PV platform | Selected | Crystalline-silicon initial platform |
| PV CPU independence | Selected boundary | Dedicated phase-compatible route available before post-Core chips |
| Shared silicon opportunity | Partial | Identify the permitted shared upstream stage and preserve PV/CPU grade differences |
| PV process/equipment | Partial | Grades, cell process, equipment, output, and later tiers remain open |
| LFP cathode | Selected | LFP / LiFePO4 without cobalt or nickel as first-storage requirements |
| Lithium source access | Selected | Starting-region brine; optional regional spodumene alternative |
| Phosphate source access | Selected | Starting-region apatite-rich phosphorite |
| LFP cell/pack design | Partial | Lithium recovery, phosphate conversion, anode, electrolyte, separator, casing, collectors, and balance |

### P0-4 concrete blockers

1. No dedicated PV-grade silicon-to-cell route is demonstrated.
2. It remains unclear which silicon stages can be shared without turning CPU
   wafer/chip fabrication into a PV prerequisite.
3. Lithium brine recovery and apatite phosphate conversion are not traced to
   battery-grade inputs.
4. The LFP anode, electrolyte, separator, pack, and storage-capacity route are
   not complete.

### P0-4 disposition

P0-4 has coherent selected boundaries but remains capability-partial. It may
remain bounded into Phase 6-7 only if each route has an owner and a credible
source-to-output path before catalog freeze.

## Complexity Assessment

The complexity target is to be comparable to Bob's/Angel's and credible against
Space Exploration, not to reproduce their item count or exceed GTNH's catalog
size.

### Prometheus should optimize for

- Geological discovery that changes routes and logistics.
- A bounded set of repeated process families.
- A few major alternatives where feed, efficiency, pollution, infrastructure,
  or recovery differ materially.
- Cross-domain convergence at the first Core.
- Coproduct handling that must be observed and managed.
- Visible domain payoffs before a new capability unlock.
- Distributed late-game infrastructure, not only larger recipe chains.

### Prometheus should avoid

- Distinct items for minor grades or cosmetic variants.
- Alternate routes that differ only in yield.
- Mandatory catalysts or consumables for every reactor.
- A universal tier count per machine family.
- Artificial consumers added only to use an intermediate.
- Free gas/fluid disposal or unbounded nuclear accumulation.
- A long playthrough produced primarily by repetitive construction or pack inflation.

## 300+ Hour Target Assessment

The target remains a candidate distribution, not a schedule:

| Era | Candidate share | Coverage status | Main requirement |
|---|---:|---|---|
| Conventional industry | 30-40 hours | Partial | A clear opening loop from starting resources through first major process choices |
| Domain-science bridge | 180-200 hours | Partial | Six meaningful domain journeys, coproduct tradeoffs, logistics, and visible Core progress |
| Simulation-gated progression | 70-100 hours | Uncertain | Required network facilities, model/data loops, Core payoffs, and final milestone |

This is not enough evidence to claim a 300+ hour experience. The previously
published 43% readiness estimate remains a subjective planning index only.

For a credible target, later work must:

1. Trace representative player journeys through all three eras.
2. Record milestone actions, time, and payoff in playable slices.
3. Separate necessary repetition from productive engineering decisions.
4. Compare against a named Factorio 2.1 player profile and a stated modset.
5. Test comprehension and abandonment signals, not just completion time.
6. Add decisions or remove capability where a chain creates complexity without
   a durable player choice or payoff.

A Phase 5 pass is design coverage; it is not proof of target playtime.

### Phase 6 catalog update (2026-12-10)

The [catalog v1 baseline](../catalog/README.md) under
[ADR-0089](../adrs/ADR-0089-adopt-product-catalog-v1-baseline.md) replaces candidate
coverage with enumerated evidence. It is still not playtime evidence.

| Check | v1 result | Assessment |
|---|---|---|
| Breadth | 681 Core new products (853 entries in total) | Inside the 600-950 band. Bob's/Angel's breadth comes without cosmetic grades or yield-only alternatives. |
| Depth | Maximum 24 steps from feed; most Core products sit at depth 9-15 | Deeper than vanilla, at roughly 8 steps, and comparable to Bob's/Angel's long chains. The longest chains end at the Core and the T3 packs. |
| Coproduct handling | 0 orphans; solid coproducts all have consumers | Meets the ADR-0035 and ADR-0068 handling rules |
| Process choices | Ten accepted alternative routes, plus optional fission, LFP, and Phase 3/4 power routes | Real decisions rather than recipe clones. More route tradeoffs still need Phase 7 quantities. |
| Phase 1 approachability | 61 Core new products, with vanilla-like breadth | Fits the 30-40 hour opening if Phase 7 keeps recipes modest |
| Phase 2 weight | 510 Core new products: 75% of the catalog and 420 mandatory | Supports the 180-200 hour bridge. This is the main pacing risk, so Phase 7 must check that each domain journey stays legible. |
| Phase 3/4 breadth | 89 and 21 Core new products; no mandatory Phase 4 product | Thin by item count. The 70-100 hours must come from T3 research, scale-up, and the final milestone, which is still undecided. |
| Space Exploration comparison | Six domain journeys, regional feeds, a simulation endgame, and no space travel | Credible in mid-game structure. The late game depends on the final-milestone decision. |

Conclusion: the catalog's breadth and depth can support a playthrough of about
300 hours. The target cannot be confirmed until Phase 7 sets recipe quantities
and playable slices are timed. The main open risks are Phase 3/4 content density
and the undecided final milestone.

## Comparator Gap Assessment

### Space Exploration-facing gaps

- **Early-to-mid transition:** selected, but actual milestone cadence is incomplete.
- **Distinct branch payoff:** six domain journeys exist in design, not as a playable graph.
- **Regional discovery:** selected access deadlines exist, but world feasibility is untested.
- **Late-game mechanics:** simulation is a clear north star, but the required loop is undecided.

### Bob's/Angel's-facing gaps

- **Ore and refining depth:** feed and process families exist, but fewer complete source-to-output paths are traced.
- **Chemistry and coproducts:** handling is selected, but representative operating loops are incomplete.
- **Manufacturing breadth:** product and component roles exist, but justified consumers and recipes are absent.
- **Actionable tradeoffs:** route choices exist as candidates, not proven process comparisons.

### GTNH is not a parity target

No fixed specialist count, pure-material count, intermediate count, or machine
count is an accepted Phase 5 requirement.

## Required Decisions Before Phase 6

The coverage boundary does not require these details to be numerically balanced,
but it does require a disposition:

1. The minimum required planetary-simulation facilities and staged Core capability.
2. Whether the final milestone is a win, staged commissioning, or continued sandbox.
3. ~~The Array calibration-grade graphite route and qualification under ADR-0079.~~ Selected by ADR-0081.
4. ~~The Phase 3/4 stellar route implementation and no-DLC feasibility.~~ Replaced by ADR-0080.
5. The Core roster for personal equipment and optional extension boundaries.
6. Which candidate process alternatives have sufficiently meaningful tradeoffs.
7. Which source and access guarantees are required versus regional and uncertain.

Candidate details do not become requirements merely by appearing in this report.
Any significant outcome must be recorded in an ADR and reflected in the owning
domain document.

Items 5–7 are resolved during Phase 6 enumeration under the user's delegation.
Items 1–2 shape the endgame and are carried as high-level questions for the user;
the catalog enumerates the minimum first-Core and Core Level 1–3 facilities without
deciding the victory condition.

## Phase 5 Exit Recommendation

**Approve the Phase 5 coverage boundary only with P0 findings explicitly
dispositioned.**

Once accepted:

- retain this ledger as the canonical coverage source;
- proceed to Phase 6 product enumeration;
- do not freeze catalog entries or quantities before P0/P1 evidence is closed;
- reopen the ledger only for an affected capability and its upstream/downstream
  dependencies;
- replace subjective readiness estimates with playtest and milestone evidence
  after implementation slices exist.
