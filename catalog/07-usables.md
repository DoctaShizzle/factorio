# Project Prometheus - Usables

*Status: Phase 6 working catalog; not frozen*

This section lists player-used end items that are not buildings (prefix `USE`): road vehicles,
hand weapons, ammunition, capsules, armor, personal equipment, modules, tools, terrain products,
and base-game launch payloads. It follows the entry schema in the [catalog README](README.md) and the
project [README](../README.md). Defense scope follows
[Military System](../military-system.md) under [ADR-0071](../adrs/ADR-0071-bound-core-defense-roster.md):
vanilla families are retained or modified, vanilla combat-robot capsules and the Spidertron are
extension-only (`Ext`/`E`), and no new military drones are listed
([ADR-0016](../adrs/ADR-0016-late-game-defense-drones.md)). Vanilla items whose recipes are unchanged
are `VR` even when an ingredient was modified upstream; `VM` marks a changed recipe or phase-forcing
ingredient swap. Rolling stock, turrets, and other placeable entities are in the `BLD` sections;
fuels are in `03-chemicals.md`; concrete paving is in `04b-components-mechanical.md`.

## Vehicles

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-001 | Car | Usable | VR | 1 | O | CMP-412, MAT-033, MAT-083 | Light burner road vehicle for early scouting and transport. [terminal] [placeable] | — |
| USE-002 | Tank | Usable | VR | 1 | O | CMP-412, MAT-083, CMP-400, CMP-012 | Armored burner road vehicle with cannon and machine gun. [terminal] [placeable] | — |
| USE-003 | Spidertron | Usable | Ext | 2 | E | USE-047, USE-046, USE-008, CMP-015, CMP-409, BLD-576, USE-057 | Base-game legged vehicle; optional advanced-military extension only. [terminal] [placeable] [ADR-0071] [ADR-0016] | — |
| USE-004 | Spidertron remote | Usable | Ext | 2 | E | BLD-576, USE-008 | Remote control for the extension Spidertron. [terminal] [ADR-0071] | — |

## Hand weapons

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-005 | Pistol | Usable | VR | 1 | M | MAT-033, MAT-034 | Starter sidearm firing magazines. [terminal] | — |
| USE-006 | Submachine gun | Usable | VR | 1 | O | CMP-400, MAT-033, MAT-034 | Rapid-fire sidearm firing magazines. [terminal] | — |
| USE-007 | Shotgun | Usable | VR | 1 | O | MAT-033, CMP-400, MAT-034, FEED-006 | Close-range spread weapon firing shotgun shells. [terminal] | — |
| USE-008 | Rocket launcher | Usable | VR | 1 | O | MAT-033, CMP-400, CMP-011 | Man-portable launcher for rockets and explosive rockets. [terminal] | USE-003, USE-004 |
| USE-009 | Combat shotgun | Usable | VR | 1 | O | MAT-083, CMP-400, MAT-034, FEED-006 | Higher-rate shotgun firing shotgun shells. [terminal] | — |
| USE-010 | Flamethrower | Usable | VR | 1 | O | MAT-083, CMP-400 | Handheld incendiary weapon firing flamethrower ammo. [terminal] | — |

## Ammunition

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-011 | Firearm magazine | Usable | VR | 1 | M | MAT-033 | T1 kinetic ammunition for guns, vehicles, and gun turrets. [terminal] [ADR-0014] | USE-012, USE-013, USE-014 |
| USE-012 | Piercing rounds magazine | Usable | VR | 1 | O | USE-011, MAT-083, MAT-034 | Steel-core T1 kinetic upgrade; vanilla military science ingredient if retained. [terminal] [ADR-0014] | RES-003, USE-015, USE-031 |
| USE-013 | Incendiary rounds magazine | Usable | Core | 2 | O | USE-011, MAT-042, CHM-027, MAT-083 | T2a magnesium-oxidizer incendiary rounds; burn capability against soft and acid units. [terminal] [ADR-0014] | — |
| USE-014 | High-explosive rounds magazine | Usable | Core | 2 | O | USE-011, CHM-028, MAT-083 | T2b explosive-tipped rounds for small-area damage. [terminal] [ADR-0014] | — |
| USE-015 | Tungsten penetrator magazine | Usable | Core | 2 | O | USE-012, MAT-056, MAT-037, MAT-034 | T3 W-Ni-Fe heavy-alloy armor-piercing rounds; pierces lines of targets. [terminal] [replaces: uranium-rounds-magazine] [ADR-0014] | — |
| USE-016 | Shotgun shells | Usable | VR | 1 | O | MAT-034, MAT-033 | Basic shotgun ammunition. [terminal] | USE-017 |
| USE-017 | Piercing shotgun shells | Usable | VR | 1 | O | USE-016, MAT-034, MAT-083 | Steel-shot shotgun ammunition. [terminal] | — |
| USE-018 | Cannon shell | Usable | VM | 1 | O | MAT-083, CHM-076, CHM-028 | Tank cannon round; polyethylene replaces plastic bar. [terminal] | USE-020 |
| USE-019 | Explosive cannon shell | Usable | VM | 1 | O | MAT-083, CHM-076, CHM-028 | Area-damage tank cannon round; polyethylene replaces plastic bar. [terminal] | USE-025 |
| USE-020 | Tungsten penetrator cannon shell | Usable | Core | 2 | O | USE-018, MAT-056, MAT-037 | Heavy-alloy kinetic penetrator tank round. [terminal] [replaces: uranium-cannon-shell] [ADR-0014] | — |
| USE-021 | Rocket | Usable | VR | 1 | O | CHM-028, MAT-033 | Rocket-launcher round. [terminal] | USE-022, USE-023 |
| USE-022 | Explosive rocket | Usable | VR | 1 | O | USE-021, CHM-028 | Area-damage rocket. [terminal] | — |
| USE-023 | Atomic bomb | Usable | Ext | 2 | E | USE-021, CHM-028, CMP-015, MAT-129 | Base-game nuclear rocket; extension only because Core enrichment is fuel grade. [terminal] | — |
| USE-024 | Flamethrower ammo | Usable | VM | 1 | O | CHM-051, MAT-083 | Naphtha incendiary fuel canister for flamethrower and flamethrower turret. [terminal] [ADR-0003] | — |
| USE-025 | Artillery shell | Usable | VR | 1 | O | USE-019, CHM-028, BLD-576 | Long-range shell for artillery turrets and wagons. [terminal] | — |

## Capsules and consumables

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-026 | Grenade | Usable | VR | 1 | O | FEED-004, MAT-033 | Thrown area explosive; vanilla military science ingredient if retained. [terminal] | RES-003, USE-027, USE-063 |
| USE-027 | Cluster grenade | Usable | VR | 1 | O | USE-026, CHM-028, MAT-083 | Thrown multi-charge area explosive. [terminal] | — |
| USE-028 | Poison capsule | Usable | VR | 1 | O | MAT-083, CMP-011, FEED-004 | Thrown toxic cloud capsule. [terminal] | — |
| USE-029 | Slowdown capsule | Usable | VR | 1 | O | MAT-083, CMP-011, FEED-004 | Thrown movement-slowing capsule. [terminal] | — |
| USE-030 | Raw fish | Usable | VR | 1 | O | collected | Fished healing food. [terminal] | — |
| USE-031 | Defender capsule | Usable | Ext | 1 | E | USE-012, CMP-011, CMP-400 | Vanilla deployable combat robot; extension only. [terminal] [ADR-0071] | USE-032 |
| USE-032 | Distractor capsule | Usable | Ext | 1 | E | USE-031, CMP-012 | Vanilla decoy combat robots; extension only. [terminal] [ADR-0071] | USE-033 |
| USE-033 | Destroyer capsule | Usable | Ext | 1 | E | USE-032, USE-052 | Vanilla heavy combat robots; extension only. [terminal] [ADR-0071] | — |

## Armor

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-034 | Light armor | Usable | VR | 1 | O | MAT-033 | Basic body armor without equipment grid. [terminal] | — |
| USE-035 | Heavy armor | Usable | VR | 1 | O | MAT-034, MAT-083 | Heavier body armor without equipment grid. [terminal] | — |
| USE-036 | Modular armor | Usable | VR | 1 | O | CMP-012, MAT-083 | First armor with a personal equipment grid. [terminal] | — |
| USE-037 | Power armor | Usable | VR | 2 | O | CMP-015, CMP-413, MAT-083 | Larger equipment grid; Phase 2 with the processing unit. [terminal] | — |
| USE-038 | Power armor MK2 | Usable | VR | 2 | O | CMP-015, CMP-413, CMP-409, USE-056, USE-053 | Largest Core equipment grid; power-suit additions are extension candidates. [terminal] | — |

## Personal equipment

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-039 | Nightvision | Usable | VR | 1 | O | CMP-012, MAT-083 | Equipment-grid night vision. [terminal] | — |
| USE-040 | Belt immunity equipment | Usable | VR | 1 | O | CMP-012, MAT-083 | Equipment-grid belt immunity. [terminal] | — |
| USE-041 | Energy shield | Usable | VR | 1 | O | CMP-012, MAT-083 | Equipment-grid damage shield. [terminal] | USE-042 |
| USE-042 | Energy shield MK2 | Usable | VR | 2 | O | USE-041, CMP-015, CMP-409 | Higher-capacity equipment shield. [terminal] | — |
| USE-043 | Personal battery | Usable | VM | 2 | O | CMP-017, MAT-083 | Lead-acid equipment-grid energy store; Phase 2 with lead. [terminal] | — |
| USE-044 | LFP personal battery | Usable | Core | 2 | O | CMP-021, CMP-015 | Higher-density lithium iron phosphate equipment-grid store. [terminal] [replaces: battery-mk2-equipment] [ADR-0039] | — |
| USE-045 | Portable solar panel | Usable | VM | 2 | O | CMP-046, CMP-012, MAT-083 | Equipment-grid PV generation from a multicrystalline PV module. [terminal] [ADR-0082] | — |
| USE-046 | Portable fission reactor | Usable | VM | 2 | O | CMP-015, CMP-409, CMP-463 | Equipment-grid generator built around uranium fuel rods; optional fission route. [terminal] | USE-003 |
| USE-047 | Exoskeleton | Usable | VR | 2 | O | CMP-015, CMP-413, MAT-083 | Equipment-grid movement speed boost. [terminal] | USE-003 |
| USE-048 | Personal roboport | Usable | VM | 2 | O | CMP-012, CMP-400, MAT-083, CMP-017 | Equipment-grid robot hub; Phase 2 with the lead-acid battery. [terminal] | USE-049 |
| USE-049 | Personal roboport MK2 | Usable | VR | 2 | O | USE-048, CMP-015, CMP-409 | Larger-radius personal robot hub. [terminal] | — |
| USE-050 | Personal laser defense | Usable | VR | 2 | O | CMP-015, CMP-409, BLD-572 | Equipment-grid laser point defense. [terminal] | — |
| USE-051 | Discharge defense | Usable | VR | 2 | O | CMP-015, MAT-083, BLD-572 | Equipment-grid electric area pulse. [terminal] | — |

## Modules

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-052 | Speed module | Usable | VR | 1 | O | CMP-012, CMP-011 | Machine speed upgrade, tier 1. [terminal] [family: Speed module] | BLD-104, USE-033, USE-053 |
| USE-053 | Speed module 2 | Usable | VR | 2 | O | USE-052, CMP-012, CMP-015 | Machine speed upgrade, tier 2. [terminal] [family: Speed module] | USE-038, USE-054 |
| USE-054 | Speed module 3 | Usable | VR | 2 | O | USE-053, CMP-012, CMP-015 | Machine speed upgrade, tier 3. [terminal] [family: Speed module] | — |
| USE-055 | Efficiency module | Usable | VR | 1 | O | CMP-012, CMP-011 | Machine energy and pollution reduction, tier 1. [terminal] [family: Efficiency module] | USE-056 |
| USE-056 | Efficiency module 2 | Usable | VR | 2 | O | USE-055, CMP-012, CMP-015 | Machine energy and pollution reduction, tier 2. [terminal] [family: Efficiency module] | USE-038, USE-057 |
| USE-057 | Efficiency module 3 | Usable | VR | 2 | O | USE-056, CMP-012, CMP-015 | Machine energy and pollution reduction, tier 3. [terminal] [family: Efficiency module] | USE-003 |
| USE-058 | Productivity module | Usable | VR | 1 | M | CMP-012, CMP-011 | Intermediate-recipe productivity upgrade, tier 1. [terminal] [family: Productivity module] | RES-005, USE-059 |
| USE-059 | Productivity module 2 | Usable | VR | 2 | O | USE-058, CMP-012, CMP-015 | Intermediate-recipe productivity upgrade, tier 2. [terminal] [family: Productivity module] | USE-060 |
| USE-060 | Productivity module 3 | Usable | VR | 2 | O | USE-059, CMP-012, CMP-015 | Intermediate-recipe productivity upgrade, tier 3. [terminal] [family: Productivity module] | — |

## Tools and terrain products

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-061 | Repair pack | Usable | VR | 1 | O | CMP-011, CMP-400 | Hand and robot repair consumable. [terminal] | — |
| USE-062 | Landfill | Usable | VM | 1 | O | FEED-005, MAT-028, FEED-010, ~MAT-032 | Water-filling tile; bounded sink for slag, gypsum, and returned dewatered red mud. [terminal] [placeable] | — |
| USE-063 | Cliff explosives | Usable | VR | 1 | O | CHM-028, USE-026, CMP-480 | Removes cliffs. [terminal] | — |

## Launch payloads

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| USE-064 | Rocket part | Manufactured | VR | 3 | M | CMP-409, CHM-075, CMP-015 | Base-game rocket section assembled and consumed in the rocket silo to launch the survey satellite. [terminal] [ADR-0090] | — |
| USE-065 | Orbital survey satellite | Usable | VM | 3 | M | CMP-409, CMP-046, CMP-021, BLD-576, CMP-015, CHM-075 | Base-game satellite repurposed as an orbital survey payload; a launch returns an orbital survey record. PV modules and LFP batteries replace solar panels and accumulators. [ADR-0090] | RES-007 |

## Open product decisions

- **Ammunition tiers.** The catalog adopts T1 kinetic (firearm, piercing), T2a incendiary, T2b
  high-explosive, and T3 tungsten penetrator magazines from
  [Military System](../military-system.md). This does not resolve the four-tier versus five-tier
  wording in ADR-0014; the T4 penetration rocket, anti-materiel rifle, and heavy cannon are not
  listed. T2 phase placement is a progression choice; their inputs exist in Phase 1 except magnesium.
- **Lead in T1 ammunition.** Military candidates list a lead core, but lead is Phase 2. Firearm and
  piercing magazines stay vanilla; a lead-core variant is not listed.
- **Depleted uranium.** Uranium rounds and uranium cannon shells are replaced by tungsten heavy-alloy
  penetrators. The explosive uranium cannon shell is dropped without replacement. Optional DU
  munitions under ADR-0063 would need a DU-metal route, which is not catalogued.
- **Tungsten heavy alloy.** USE-015 and USE-020 take tungsten powder and nickel directly. A separate
  W-Ni-Fe penetrator component is a possible upstream addition if recipes need it.
- **Plasma and railgun turrets.** No ammunition or consumables are listed; ADR-0071 leaves their
  energy and ammunition model open.
- **Atomic bomb.** Listed as an extension item because Core enrichment is fuel grade. Whether an
  extension adds a weapons-grade route, or the item is dropped entirely, is open.
- **Spidertron and power-suit additions.** Spidertron and its remote are extension-only per
  ADR-0071/ADR-0016. No new power-suit equipment is invented; Power armor MK2 is the Core ceiling.
- **Portable fission reactor.** It is the only base-game portable generator and requires the optional
  fission route. Players who skip fission rely on portable solar panels and batteries. Whether Core
  needs a non-fission portable generator is open.
- **Modules.** All nine vanilla modules are retained unchanged, with tiers 2-3 moving to Phase 2
  with the processing unit. Quality modules are excluded. Module balance, especially productivity
  limits, is deferred to Phase 7.
- **Landfill.** Bauxite residue (Phase 2) is listed as a `~` return input so Phase 1 landfill stays
  valid. Whether red mud needs a neutralization or dewatering step before landfill is open.
- **Launch payloads.** Selected under ADR-0090: the rocket launches a mandatory Phase 3 orbital
  survey satellite. Launch cadence and payload recipe are open for Phase 7.
- **Military science ingredients.** Piercing rounds and grenades are marked `O`; if
  `08-research.md` keeps the vanilla military science pack as mandatory, they should become `M`.
