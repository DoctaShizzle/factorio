# Project Prometheus - Logistics, Power, and Defense Buildings

*Status: Phase 6 working catalog; not frozen*

This section lists placeable logistics, rail, storage, fluid-transport, power generation,
distribution, and storage, defense, and utility buildings (prefix `BLD`, IDs `BLD-500`-`BLD-999`).
It follows the entry schema in [the catalog README](README.md). Production, process, laboratory,
domain, and Core facilities are in `05-production-buildings.md` (`BLD-001`-`BLD-499`) and are
referenced here as `{Exact Name}`. Electric rolling stock is listed here because it is
part of the rail system under [ADR-0073](../adrs/ADR-0073-core-electric-only-rail.md); road vehicles,
weapons, ammunition, robots' equipment, and modules are in `07-usables.md`. Power routes follow
[Power System](../power-system.md), logistics follows [Logistics System](../logistics-system.md),
defense follows [Military System](../military-system.md), and families follow
[Infrastructure](../infrastructure.md). Inputs are main construction ingredients; operating fuels
and coolants are not listed unless they are an initial working-fluid charge.

## Belts and inserters

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-500 | Transport belt | Constructable | VR | 1 | M | CMP-400, MAT-033 | Basic conveyor; first item transport. [family: Transport belt] | BLD-141, BLD-501, BLD-502, BLD-503, RES-002 |
| BLD-501 | Underground belt | Constructable | VR | 1 | M | BLD-500, MAT-033 | Belt crossing under obstacles; not an underground extractor. [family: Transport belt] | BLD-504 |
| BLD-502 | Splitter | Constructable | VR | 1 | M | BLD-500, CMP-011, MAT-033 | Splits and merges belt lanes with priority and filtering. [family: Transport belt] | BLD-505 |
| BLD-503 | Fast transport belt | Constructable | VR | 1 | O | BLD-500, CMP-400 | Vanilla speed variant; steel-era factory backbone. [family: Transport belt] | BLD-505, BLD-506 |
| BLD-504 | Fast underground belt | Constructable | VR | 1 | O | BLD-501, CMP-400 | Fast-belt crossing. [family: Transport belt] | BLD-507 |
| BLD-505 | Fast splitter | Constructable | VR | 1 | O | BLD-502, BLD-503, CMP-011 | Fast-belt splitter. [family: Transport belt] | BLD-508 |
| BLD-506 | Express transport belt | Constructable | VM | 2 | O | BLD-503, CMP-415, MAT-085, CHM-054 | Bearing-mounted alloy-roller belt; moves to Phase 2 with bearings and Cr-Mo steel. [family: Transport belt] | BLD-507, BLD-508, BLD-509 |
| BLD-507 | Express underground belt | Constructable | VM | 2 | O | BLD-504, BLD-506, MAT-085 | Express-belt crossing. [family: Transport belt] | BLD-510 |
| BLD-508 | Express splitter | Constructable | VM | 2 | O | BLD-505, BLD-506, CMP-015 | Express-belt splitter with microcontroller lane control. [family: Transport belt] | BLD-511 |
| BLD-509 | High-speed transport belt | Constructable | Core | 3 | O | BLD-506, CMP-410, CMP-417, CMP-037 | Carbon-fiber-reinforced belt with direct-drive motors for dense late corridors. [family: Transport belt] | BLD-510, BLD-511 |
| BLD-510 | High-speed underground belt | Constructable | Core | 3 | O | BLD-507, BLD-509, CMP-410 | High-speed belt crossing. [family: Transport belt] | — |
| BLD-511 | High-speed splitter | Constructable | Core | 3 | O | BLD-508, BLD-509, CMP-015 | High-speed belt splitter. [family: Transport belt] | — |
| BLD-512 | Burner inserter | Constructable | VR | 1 | O | CMP-400, MAT-033 | Fuel-powered starter inserter. [family: Inserter] | — |
| BLD-513 | Inserter | Constructable | VR | 1 | M | CMP-011, CMP-400, MAT-033 | Standard electric inserter for machine loading. [family: Inserter] | BLD-514, BLD-515, RES-002 |
| BLD-514 | Long-handed inserter | Constructable | VR | 1 | O | BLD-513, CMP-400, MAT-033 | Two-tile reach inserter. [family: Inserter] | — |
| BLD-515 | Fast inserter | Constructable | VR | 1 | O | BLD-513, CMP-011, MAT-033 | Faster inserter with filter option. [family: Inserter] | BLD-516 |
| BLD-516 | Bulk inserter | Constructable | VR | 1 | O | BLD-515, CMP-400, CMP-011, CMP-012 | Multi-item hand-size inserter for wagons and chests. [family: Inserter] | BLD-534 |

## Storage and robot logistics

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-517 | Wooden chest | Constructable | VR | 1 | O | FEED-006 | Starter item storage. [family: Item storage] | — |
| BLD-518 | Iron chest | Constructable | VR | 1 | M | MAT-033 | Basic item storage and buffering. [family: Item storage] | — |
| BLD-519 | Steel chest | Constructable | VR | 1 | O | MAT-083 | Larger item storage; base of logistic chests. [family: Item storage] | BLD-521, BLD-522, BLD-523, BLD-524, BLD-525 |
| BLD-520 | Storage warehouse | Constructable | Core | 1 | O | CMP-402, MAT-083, MAT-114 | Large-footprint bulk item store for station and stage buffers; single entity, no tiers. [family: Item storage] | — |
| BLD-521 | Passive provider chest | Constructable | VR | 2 | O | BLD-519, CMP-011, CMP-012 | Offers contents to the logistic network. [family: Logistic chest] | — |
| BLD-522 | Active provider chest | Constructable | VR | 2 | O | BLD-519, CMP-011, CMP-012 | Pushes contents into logistic storage. [family: Logistic chest] | — |
| BLD-523 | Storage chest | Constructable | VR | 2 | O | BLD-519, CMP-011, CMP-012 | Logistic network storage. [family: Logistic chest] | — |
| BLD-524 | Requester chest | Constructable | VR | 2 | O | BLD-519, CMP-011, CMP-012 | Requests items from the logistic network. [family: Logistic chest] | — |
| BLD-525 | Buffer chest | Constructable | VR | 2 | O | BLD-519, CMP-011, CMP-012 | Requesting buffer that also supplies the network. [family: Logistic chest] | — |
| BLD-526 | Roboport | Constructable | VR | 2 | O | MAT-083, CMP-400, CMP-012 | Robot charging, storage, and network coverage; Phase 2 with the lead-acid robot frame. [family: Roboport] | — |
| BLD-527 | Logistic robot | Constructable | VR | 2 | O | CMP-414, CMP-012 | Low-volume specialty item distribution, not bulk transport. [family: Flying robot] | — |
| BLD-528 | Construction robot | Constructable | VR | 2 | O | CMP-414, CMP-011 | Automated building and repair; improves through research, not new items. [family: Flying robot] | — |

## Rail and rolling stock

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-529 | Rail | Constructable | VR | 1 | M | FEED-005, CMP-401, MAT-083 | Vanilla track geometry; energized by catenary masts. [family: Rail] [ADR-0073] | RES-005 |
| BLD-530 | Catenary mast | Constructable | Core | 1 | M | CMP-402, CMP-003, CMP-401, CMP-001 | Grid-connected overhead-wire support that powers adjacent rail for electric traction. [family: Powered rail] [ADR-0073] | — |
| BLD-531 | Rail signal | Constructable | VR | 1 | M | CMP-011, MAT-033 | Block signal. [family: Rail signal] | — |
| BLD-532 | Rail chain signal | Constructable | VR | 1 | O | CMP-011, MAT-033 | Chain signal for junctions. [family: Rail signal] | — |
| BLD-533 | Train stop | Constructable | VR | 1 | M | CMP-011, CMP-401, MAT-033, MAT-083 | Station for schedules and demand-based dispatch. [family: Train stop] [ADR-0074] | BLD-534 |
| BLD-534 | Freight terminal | Constructable | Core | 3 | O | BLD-533, BLD-516, CMP-402, MAT-084, CMP-016, CMP-053 | Compact buffered station with integrated loading and demand signalling; replaces sprawling inserter stations. [family: Train stop] [ADR-0074] | — |
| BLD-535 | Electric locomotive | Constructable | Core | 1 | M | CMP-411, CMP-011, CMP-002, CMP-400, MAT-083 | Grid-fed traction from powered rail; stops safely on power loss. [replaces: locomotive] [family: Rolling stock] [ADR-0073] | — |
| BLD-536 | Cargo wagon | Constructable | VR | 1 | M | CMP-400, MAT-033, MAT-083 | Bulk item rail transport. [family: Rolling stock] | — |
| BLD-537 | Fluid wagon | Constructable | VR | 1 | O | CMP-400, MAT-083, CMP-422, BLD-543 | Bulk fluid rail transport. [family: Rolling stock] | — |
| BLD-538 | Artillery wagon | Constructable | VM | 2 | O | CMP-411, CMP-400, CMP-422, CMP-012, MAT-083 | Mobile artillery; electric motor replaces the engine unit for turret traverse. [family: Rolling stock] | — |

## Fluid transport

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-539 | Pipe to ground | Constructable | VR | 1 | M | CMP-422, MAT-033 | Underground pipe crossing. [family: Pipe] | — |
| BLD-540 | Pump | Constructable | VR | 1 | M | CMP-412, MAT-083, CMP-422 | Electric fluid pump for pipelines and wagon transfer. [family: Pump] | — |
| BLD-541 | Heat pipe | Constructable | VR | 2 | O | MAT-083, MAT-034 | Carries reactor and thermal-plant heat. [family: Heat transfer] | — |
| BLD-542 | Heat exchanger | Constructable | VM | 2 | O | MAT-083, CMP-436, CMP-429, CMP-422 | Fission steam generator with Cr-Mo tubes and shell-and-tube bundle; Phase 2 only with steam turbines. [family: Heat transfer] | — |
| BLD-543 | Storage tank | Constructable | VR | 1 | O | MAT-033, MAT-083 | Fluid buffer storage. [family: Fluid storage] | BLD-537 |

## Power generation

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-544 | Boiler | Constructable | VR | 1 | M | BLD-030, CMP-422 | Burns burner-item fuel to raise steam; untiered; Phases 1-2. [family: Combustion power] [ADR-0019] | — |
| BLD-545 | Steam engine | Constructable | VR | 1 | M | CMP-400, CMP-422, MAT-033 | Converts boiler steam to electricity; untiered. [family: Combustion power] [ADR-0019] | — |
| BLD-546 | Steam turbine | Constructable | VR | 2 | O | CMP-400, MAT-034, CMP-422 | Converts fission heat-exchanger steam; retired after Phase 2. [family: Steam turbine] [ADR-0019] | — |
| BLD-547 | Uranium fission reactor | Constructable | Core | 2 | O | CMP-433, CMP-469, CMP-470, MAT-109, CMP-016, CMP-430, CMP-439, MAT-083 | Normally automated reactor burning clad enriched uranium rods; hafnium controls, ordinary shielding. [replaces: nuclear-reactor] [family: Fission reactor] [ADR-0065] | — |
| BLD-548 | Thorium seed-and-blanket reactor | Constructable | Core | 2 | O | CMP-433, CMP-469, CMP-470, CMP-471, CMP-016, CMP-430, CMP-439, MAT-084 | Uranium-seeded reactor breeding U-233 in thorium blanket rods; no uranium top-up after startup. [family: Fission reactor] [ADR-0055] [ADR-0056] | — |
| BLD-549 | Solar panel | Constructable | Core | 2 | M | CMP-046, CMP-049, MAT-036, MAT-083 | Multicrystalline PV array with grid-tie inverter; clean, land-intensive. [replaces: solar-panel] [family: Solar PV] [ADR-0038] [ADR-0082] | — |
| BLD-550 | Monocrystalline solar panel | Constructable | Core | 3 | O | CMP-048, CMP-049, MAT-036, MAT-083 | Phase 3 PV scale-up with higher output per tile. [family: Solar PV] [ADR-0018] [ADR-0082] | — |
| BLD-551 | Tokamak fusion reactor | Constructable | Core | 3 | O | CMP-059, CMP-060, CMP-475, CMP-474, CMP-472, CMP-094, CMP-095, CMP-448, CMP-042, CMP-451, CMP-077 | D-D startup then D-T fusion; breeds tritium in lithium blanket; heat to sCO2 Brayton. [family: Fusion reactor] [ADR-0018] [ADR-0087] | — |
| BLD-552 | Supercritical CO2 power unit | Constructable | Core | 3 | O | CMP-456, CMP-457, CMP-432, CMP-436, CMP-008, CHM-014 | Closed Brayton converter for Tokamak and CSP heat; CO2 is a sealed initial charge. [family: Brayton converter] [ADR-0018] | — |
| BLD-553 | Binary geothermal power plant | Constructable | Core | 3 | O | CMP-454, CMP-453, CMP-455, CMP-431, CMP-436, CHM-073, CMP-008 | Placed on geothermal sites; brine heats a sealed isopentane ORC loop. [family: Geothermal power] [ADR-0018] | — |
| BLD-554 | Heliostat | Constructable | Core | 3 | O | CMP-458, CMP-418, CMP-405, CMP-037 | Tracking mirror that concentrates sunlight on a receiver tower. [family: Concentrated solar] [ADR-0018] | — |
| BLD-555 | Solar receiver tower | Constructable | Core | 3 | O | CMP-459, CMP-402, CMP-406, CMP-431, MAT-084 | Heats nitrate salt with concentrated sunlight. [family: Concentrated solar] [ADR-0018] | — |
| BLD-556 | Molten salt thermal storage | Constructable | Core | 3 | O | CHM-049, MAT-084, CMP-406, CMP-431 | Hot and cold nitrate-salt tanks; dispatchable heat for the sCO2 unit; salt is an initial charge. [family: Concentrated solar] [ADR-0018] | — |
| BLD-557 | Hawking radiation engine | Constructable | Core | 4 | O | CMP-097, CMP-096, CMP-460, CMP-099, CMP-449, CMP-451, CMP-077 | Contained micro-singularity; emitter radiation converted by TPV; finite, mass-fed life. [family: Hawking engine] [ADR-0011] [ADR-0018] | — |
| BLD-558 | Cross-universe exergy tap | Constructable | Core | 4 | O | CMP-101, CMP-449, CMP-451, CMP-008 | Speculative boundary coupler drawing work from an external gradient; no heat engine. [family: Exergy tap] [ADR-0018] | — |
| BLD-559 | Aneutronic p-11B fusion reactor | Constructable | Core | 4 | O | CMP-102, CMP-096, CMP-103, CMP-449, CMP-448, CMP-451, CMP-077 | Hydrogen and boron-11 fusion with direct electrostatic conversion; no breeding or steam. [family: Fusion reactor] [ADR-0080] | — |

## Power storage and distribution

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-560 | Capacitor bank | Constructable | Core | 1 | O | CMP-004, MAT-083, CMP-001 | Short-duration grid buffer before batteries exist. [replaces: accumulator] [family: Grid storage] | — |
| BLD-561 | Battery storage unit | Constructable | Core | 2 | O | CMP-021, CMP-049, MAT-083 | LFP long-duration load leveling and night storage; not a fission-safety device. [family: Grid storage] [ADR-0039] | — |
| BLD-562 | Small electric pole | Constructable | VR | 1 | M | FEED-006, CMP-001 | Starter pole. [family: Power pole] [ADR-0010] | — |
| BLD-563 | Medium electric pole | Constructable | VM | 1 | M | MAT-083, CMP-401, CMP-002 | General distribution pole with insulated cable. [family: Power pole] [ADR-0010] | — |
| BLD-564 | Big electric pole | Constructable | VR | 1 | O | MAT-083, CMP-401, MAT-034 | Long-reach Phase 1 pole. [family: Power pole] [ADR-0010] | — |
| BLD-565 | Substation | Constructable | VM | 2 | O | MAT-083, CMP-008, CMP-006, CMP-012 | Wide-area supply pole with transformer and busbars. [family: Power pole] [ADR-0010] | — |
| BLD-566 | Transmission tower | Constructable | Core | 2 | O | CMP-405, CMP-007, MAT-119 | Galvanized lattice tower with aluminum conductor; much longer span, no supply area. [family: Power pole] [ADR-0010] | — |

## Defense

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-567 | Stone wall | Constructable | VR | 1 | M | MAT-114 | Passive barrier. [family: Wall] [ADR-0071] | BLD-568, RES-003 |
| BLD-568 | Gate | Constructable | VR | 1 | O | BLD-567, MAT-083, CMP-011 | Opening wall section. [family: Wall] [ADR-0071] | — |
| BLD-569 | Land mine | Constructable | VR | 1 | O | MAT-083, CHM-028 | Buried explosive charge. [family: Land mine] [ADR-0071] | — |
| BLD-570 | Gun turret | Constructable | VR | 1 | M | CMP-400, MAT-034, MAT-033 | Ammunition turret; capability comes from kinetic to AP ammunition. [family: Gun turret] [ADR-0014] [ADR-0071] | — |
| BLD-571 | Flamethrower turret | Constructable | VR | 1 | O | MAT-083, CMP-400, CMP-422, CMP-412 | Fluid-fuel incendiary turret. [family: Flamethrower turret] [ADR-0071] | — |
| BLD-572 | Laser turret | Constructable | VM | 2 | O | MAT-083, CMP-011, CMP-017, CMP-050 | Electrical turret with lead-acid buffer and lens optics; sustained grid draw. [family: Laser turret] [ADR-0015] [ADR-0071] | USE-050, USE-051 |
| BLD-573 | Artillery turret | Constructable | VR | 2 | O | MAT-083, CMP-403, CMP-400, CMP-012 | Long-range fixed artillery. [family: Artillery turret] [ADR-0071] | — |
| BLD-574 | Railgun turret | Constructable | Core | 2 | O | MAT-101, CMP-004, CMP-039, CMP-015, MAT-085, CMP-411 | Capacitor-fired electromagnetic launcher with beryllium-copper rails; very long line attack. [family: Railgun turret] [ADR-0015] [ADR-0071] | — |
| BLD-575 | Plasma turret | Constructable | Core | 3 | O | CMP-059, CMP-004, CMP-008, MAT-056, CMP-452, CMP-077 | Magnetically confined plasma orb with large splash; heavy power draw. [family: Plasma turret] [ADR-0015] [ADR-0071] | — |
| BLD-576 | Radar | Constructable | VR | 1 | M | CMP-011, CMP-400, MAT-033 | Map scanning and nearby reveal. [family: Radar] | USE-003, USE-004, USE-025, USE-065 |

## Utility and circuit control

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-577 | Small lamp | Constructable | VR | 1 | O | CMP-011, CMP-001, MAT-033 | Lighting and circuit indicator. [family: Lamp] | — |
| BLD-578 | Arithmetic combinator | Constructable | VR | 1 | O | CMP-001, CMP-011 | Circuit arithmetic. [family: Combinator] | — |
| BLD-579 | Decider combinator | Constructable | VR | 1 | O | CMP-001, CMP-011 | Circuit conditions. [family: Combinator] | BLD-581 |
| BLD-580 | Constant combinator | Constructable | VR | 1 | O | CMP-001, CMP-011 | Fixed circuit signals. [family: Combinator] | — |
| BLD-581 | Selector combinator | Constructable | VR | 1 | O | CMP-012, BLD-579 | Signal selection, sorting, and counting. [family: Combinator] | — |
| BLD-582 | Power switch | Constructable | VR | 1 | O | MAT-033, CMP-001, CMP-011 | Circuit-controlled grid isolation. [family: Circuit utility] | — |
| BLD-583 | Programmable speaker | Constructable | VR | 1 | O | MAT-033, CMP-001, CMP-011 | Alerts and audio signals. [family: Circuit utility] | — |
| BLD-584 | Display panel | Constructable | VR | 1 | O | MAT-033, CMP-011 | Circuit-driven icon and text display. [family: Circuit utility] | — |
| BLD-585 | Beacon | Constructable | VR | 2 | O | MAT-083, CMP-001, CMP-011, CMP-012 | Broadcasts module effects; Phase 2 with module production. [family: Beacon] | — |

## Open product decisions

- **Rolling stock placement.** Electric locomotive and wagons are listed here as rail system entities.
  Cars, tanks, and spider vehicles stay in `07-usables.md`. Intermediate Products still names
  rolling stock as a vehicle family, so the owning-document boundary should be aligned.
- **Powered-rail model.** A single Catenary mast energizes vanilla rail. This assumes the ADR-0073
  adapter can draw grid power by rail segment. A separate powered-rail tile, traction substation, or
  Phase 2 galvanized catenary portal remains open. The locomotive is Phase 1 so that first train use
  has no Phase 2 dependency. An inverter-drive locomotive with regenerative braking was not listed;
  add it only if the adapter can return energy to the grid.
- **Belt tiers.** Vanilla fast and express belts are kept as speed variants. Express moves to Phase 2
  because it uses rolling bearings and Cr-Mo steel. The Phase 3 high-speed set follows the logistics
  "high-speed systems" stage and consumes carbon fiber, but it is a throughput variant, not an
  ADR-0075 capability tier. Drop it if belt variants must stay vanilla-only.
- **Not listed:** loaders (vanilla hidden), adjustable-speed splitters, belt sorters, cranes, AGV
  stations, robotic arm cells, wind, tidal, and flywheel storage (unselected candidates), custom
  transmission and grid stabilization (extension, ADR-0010 and ADR-0058), automated valves (not in
  the 2.1 base), material-gated pipe, pump, and tank tiers (fluid gating is still open in
  Infrastructure), a cryogenic storage tank, a spent-fuel pool, a dispatch controller building
  (ADR-0074 dispatch can run on train stops), and a PLC building (the PLC component is consumed
  directly).
- **Fission reactor inputs.** Graphite moderator (MAT-109) follows the power-system candidate list.
  Drop it if a water-moderated design is chosen. Boron carbide and beryllium reflectors are not first
  fission inputs (ADR-0065). The Borated neutron shield is used only by the thorium reactor.
- **Accumulator.** The Capacitor bank replaces the vanilla accumulator, because vanilla batteries are
  Phase 2 lead-acid items. Battery storage unit is a separate LFP entity with a different role.
- **Solar Req.** Solar panel is M to match the PV chain labels in 04-components.md. If PV is an
  optional Phase 2 power choice like fission, set the panel and the PV chain to O together.
  Monocrystalline solar panel is mainly an output upgrade, so its ADR-0075 status should be confirmed.
- **Geothermal split.** Binary geothermal power plant includes its production and reinjection wells.
  If 05 adds a separate geothermal brine well, move the well casing there.
- **Duplicate component identities upstream.** Heliostat uses CMP-458 Heliostat mirror facet, and
  CMP-056 Solar reflector mirror is not used. Tokamak uses CMP-094 Tungsten plasma-facing tile for the
  first wall, while CMP-473 Tungsten armor tile reaches it through the divertor cassette. These pairs
  should be merged in 04 or 04b.
- **Pole tiers.** One Core tier is added (Transmission tower) to the four vanilla poles under ADR-0010.
  More tiers wait for pole statistics.
- **Small electric pole** uses wood (FEED-006, Req O). Either promote wood to M or give the pole an
  iron-stick alternative.
- **Electrical turret phases.** Railgun is Phase 2 (capacitors, IGBTs). Plasma is Phase 3 and uses the
  Core-validated control module. Both still need power profiles under ADR-0015.
