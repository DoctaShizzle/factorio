# Project Prometheus - Product and Capability Coverage Ledger

*Status: Phase 5 coverage gate accepted under user delegation (2026-12-10); product-level detail is enumerated in the v1 [catalog/](../catalog/README.md) under [ADR-0089](../adrs/ADR-0089-adopt-product-catalog-v1-baseline.md)*
*Last updated: 2026-12-10*

This ledger is the canonical capability-and-family coverage matrix introduced by
[plan.md](../plan.md). It does not approve item identities, recipes, quantities, tiers,
technology nodes, or numerical balances. Those remain Phase 6-8 work.

## Coverage States

| State | Meaning |
|---|---|
| **Present** | A selected Core capability or family has an owning document and a credible, documented role. Item-level implementation may remain open. |
| **Partial** | The role or boundary is selected, but a required source-to-consumer path, process handoff, or owner is incomplete. |
| **Missing** | Required coverage is absent and threatens a mandatory progression path. |
| **Uncertain** | Coverage is candidate-only, implementation-dependent, or lacks sufficient evidence for a gate decision. |
| **Optional** | The capability is outside the mandatory Core path or a valid extension candidate. |
| **Out of scope** | The capability is explicitly excluded from the Core experience. |

Scope labels follow [product-taxonomy.md](../product-taxonomy.md):
**Core**, **vanilla retained**, **vanilla modified**, **vanilla replaced**,
and **extension** are independent of coverage state.

## Critical Capability Paths

| ID | Capability or family | Scope | Phase | State | Source / owner | Consumer or payoff | Remaining blocker |
|---|---|---|---|---|---|---|---|
| C-001 | First-Core acyclic pre-requisite path | Core | 2 | Present | [research-progression.md](../research-progression.md), [ADR-0017](../adrs/ADR-0017-phase-2-core-and-bridge-prerequisites.md) | First Core activation | P0-1 closed at capability level (ADR-0081–0086); T2b1/T2b2 supporting inputs enumerated in the catalog |
| C-002 | Six T2b2 domain facilities and bridge mappings | Core | 2 | Present | [ADR-0022](../adrs/ADR-0022-phase-2-bridge-mappings-and-core-dependencies.md) | Six-domain convergence | Supporting bills and gates remain open |
| C-003 | Conventional packaged CPU for initial Core | Core | 2 | Partial | [ADR-0028](../adrs/ADR-0028-phase-2-core-cpu-material-dependencies.md), [intermediate-products.md](../intermediate-products.md) | Computation Cluster | P0-1: trace wafer, lithography, dielectric, interconnect, package, and vacuum handoffs |
| C-004 | Contemporary cleanroom and chipmaking baseline | Core | 2 | Partial | [ADR-0026](../adrs/ADR-0026-phase-2-contemporary-semiconductor-capability.md) | CPU and precision manufacturing | Equipment split and process grades remain open |
| C-005 | First semiconductor vacuum without self-dependence | Core | 2 | Present | [ADR-0026](../adrs/ADR-0026-phase-2-contemporary-semiconductor-capability.md), [ADR-0084](../adrs/ADR-0084-select-phase-2-semiconductor-vacuum-bootstrap.md) | Cleanroom startup | Rotary-vane + diffusion pump bootstrap selected; turbomolecular later |
| C-006 | Unified Metrology Reference Array | Core | 2 | Present | [endgame-vision.md](../endgame-vision.md), [ADR-0079](../adrs/ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md), [ADR-0081](../adrs/ADR-0081-select-synthetic-graphite-route-for-array-reference.md) | Mounting and calibrating first Core | Synthetic-graphite route selected; balances open |
| C-007 | Invar mechanical Core alignment | Core | 2 | Present | [ADR-0076](../adrs/ADR-0076-invar-mechanical-first-core-alignment.md), [ADR-0083](../adrs/ADR-0083-select-pentlandite-nickel-route-for-invar.md) | First-Core calibration frame | Pentlandite nickel route selected; deposit quantities open |
| C-008 | PTFE construction-seal bootstrap | Core | 2 | Present | [ADR-0064](../adrs/ADR-0064-phase-2-ptfe-bootstrap.md), [ADR-0078](../adrs/ADR-0078-assign-phase-2-ptfe-finishing-equipment.md), [ADR-0085](../adrs/ADR-0085-select-ptfe-startup-chemistry.md) | PTFE construction products | Startup chemistry selected; antimony catalyst source assigned in catalog |
| C-009 | Uranium fission startup and fuel rods | Core; optional route | 2 | Partial | [power-system.md](../power-system.md), [ADR-0065](../adrs/ADR-0065-practical-phase-2-fission-readiness.md) | Automated Phase 2 power | P0-3: trace UF6, enrichment, UO2, rod, control, recovery, and disposal |
| C-010 | Thorium fission startup and fuel rods | Core; optional route | 2 | Partial | [ADR-0055](../adrs/ADR-0055-select-phase-2-thorium-oxide-seed-blanket-architecture.md) | Alternate Phase 2 power | P0-3: trace monazite, ThO2, uranium seed, rod assembly, breeding, and reprocessing |
| C-011 | Phase 2 hafnium absorber and zircon cladding | Core | 2 | Present | [ADR-0044](../adrs/ADR-0044-phase-2-shared-zircon-supply-for-fission-cladding.md), [ADR-0045](../adrs/ADR-0045-phase-2-zirconium-hafnium-separation-stage.md), [ADR-0086](../adrs/ADR-0086-select-zirconium-hafnium-separation-chemistry.md) | Neutron control and fuel assemblies | Separation chemistry selected; independent demand balance is Phase 7 |
| C-012 | Spent-fuel and nuclear recovery | Core | 2 | Partial | [ADR-0066](../adrs/ADR-0066-select-phase-2-nuclear-recovery-flows.md), [ADR-0057](../adrs/ADR-0057-require-phase-2-reprocessing-for-spent-uranium-fuel.md) | Recovered uranium, cladding, fluorine, thorium/U-233 destinations | P0-3: verify first-output equipment, qualification, and handoffs |
| C-013 | Continuous conditioned-nuclear disposal | Core | 2 | Present | [ADR-0068](../adrs/ADR-0068-continuous-nuclear-waste-disposal.md) | Terminal handling of eligible conditioned residues | P0-3: verify first-output throughput; quantify power, materials, and emissions in Phase 7 |
| C-014 | Phase 2 crystalline-silicon PV | Core | 2 | Present | [ADR-0038](../adrs/ADR-0038-select-phase-2-crystalline-silicon-pv.md), [ADR-0082](../adrs/ADR-0082-select-umg-multicrystalline-route-for-phase-2-pv.md) | Grid power and storage integration | UMG multicrystalline route selected; shares only metallurgical silicon with CPU |
| C-015 | Phase 2 LFP battery storage | Core | 2 | Partial | [ADR-0039](../adrs/ADR-0039-phase-2-lfp-battery-storage.md), [ADR-0040](../adrs/ADR-0040-phase-2-lfp-feed-sources-and-access.md) | Grid storage | P0-4: trace brine/phosphate recovery, cathode/anode/electrolyte, cell, pack, and grid integration |
| C-016 | Phase 3 Tokamak-compatible path | Core candidate | 3 | Present | [ADR-0018](../adrs/ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md), [ADR-0087](../adrs/ADR-0087-select-tokamak-deuterium-startup-and-tritium-breeding.md) | Post-Core fusion power | D-D startup and lithium-blanket breeding selected; construction enumerated in catalog |
| C-017 | Phase 3 geothermal, concentrated solar, and third route | Core | 3 | Present | [ADR-0018](../adrs/ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md) | Route diversity | Resolve exact constructables, gates, converters, and balance |
| C-018 | Phase 4 power-route minimum | Core | 4 | Present | [ADR-0018](../adrs/ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md) | Endgame power diversity | Roster is Hawking, exergy tap, and p-¹¹B fusion ([ADR-0080](../adrs/ADR-0080-replace-stellar-solar-with-aneutronic-fusion.md)); gates open |
| C-019 | DLC-independent Phase 4 third route | Core | 4 | Present | [power-system.md](../power-system.md), [ADR-0080](../adrs/ADR-0080-replace-stellar-solar-with-aneutronic-fusion.md) | Non-DLC late power | Stellar solar replaced by ground-based p-¹¹B fusion; no space dependency |
| C-020 | Ordinary coproduced gas/fluid handling | Core | 1-4 | Partial | [ADR-0035](../adrs/ADR-0035-powered-polluting-gas-fluid-disposal.md) | Valid operation of chemical loops | Map first-output handling and representative coproduct cases |

## Mineral, Refining, and Chemical Coverage

| ID | Capability or family | Scope | Phase | State | Source / owner | Consumer or payoff | Remaining blocker |
|---|---|---|---|---|---|---|---|
| M-001 | Geological prospecting and accessible feeds | Core | 1-2 | Partial | [map-world-generation.md](../map-world-generation.md) | Discovery and feed access | Placement, quantities, and generated-world validation |
| M-002 | Starting-region quartz and copper feed | Core | 2 | Present | [ADR-0031](../adrs/ADR-0031-starting-region-access-to-cpu-feed-families.md) | Polysilicon and CPU copper | Exact deposits and quantities remain open |
| M-003 | Zircon and columbite-tantalite access | Core | 2 | Partial | [ADR-0030](../adrs/ADR-0030-early-access-to-semiconductor-feed-deposits.md) | Hafnium, tantalum, niobium | Regional access and quantities remain open |
| M-004 | Molybdenite/rhenium and cassiterite/tin access | Core | 2 | Partial | [ADR-0061](../adrs/ADR-0061-select-phase-2-molybdenite-rhenium-feed.md), [ADR-0062](../adrs/ADR-0062-select-phase-2-niobium-tin-bridge-feeds.md) | Rhenium catalyst and Nb3Sn wire | Shared route and early T2a timing remain open |
| M-005 | Fluorspar/PTFE feed access | Core | 2 | Partial | [ADR-0049](../adrs/ADR-0049-select-phase-2-fluorspar-feed-for-uf6-conversion.md) | HCl, PTFE, UF6 fluorine | Recovery and first-use timing remain open |
| M-006 | Uraninite and monazite feeds | Core | 2 | Partial | [ADR-0050](../adrs/ADR-0050-select-phase-2-uraninite-uranium-feed.md), [ADR-0060](../adrs/ADR-0060-select-phase-2-monazite-thorium-feed.md) | Uranium and thorium branches | Occurrence, recovery, and thorium route detail remain open |
| M-007 | Basic Phase 1 refractory and flux supply | Core | 1 | Partial | [gap-analysis-report-16-11-26.md](gap-analysis-report-16-11-26.md), [ADR-0021](../adrs/ADR-0021-phase-2-material-and-solar-boundaries.md) | Basic furnaces and early machinery | Trace lime, clay, silica, and phase-compatible products |
| M-008 | Shared pure-material and refining stages | Core | 1-4 | Partial | [minerals-and-refining.md](../minerals-and-refining.md) | Downstream alloys, chemicals, and components | Complete feed -> concentrate -> pure-material assignments |
| M-009 | Polymineral baseline and advanced routes | Core | 1-3 | Partial | [minerals-and-refining.md](../minerals-and-refining.md) | Meaningful feed and recovery choices | Select representative routes and tradeoffs |
| M-010 | Chlor-alkali coproduct system | Core | 2 | Partial | [ADR-0034](../adrs/ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md) | HCl startup and chemical supply | Provide useful NaOH path or accepted disposal balancing |
| M-011 | Trichlorosilane polysilicon route | Core | 2 | Partial | [ADR-0032](../adrs/ADR-0032-select-trichlorosilane-route-for-phase-2-polysilicon.md) | Semiconductor and PV precursor | Purity, yield, startup, and HCl recycling remain open |
| M-012 | Submerged-arc metallurgical-silicon route | Core | 2 | Partial | [ADR-0033](../adrs/ADR-0033-phase-2-submerged-arc-silicon-reduction.md) | Upstream silicon | Feed preparation, reductant, and equipment remain open |

## Product-Family and Infrastructure Coverage

| ID | Capability or family | Scope | Phase | State | Source / owner | Consumer or payoff | Remaining blocker |
|---|---|---|---|---|---|---|---|
| F-001 | Mineral feeds and resource fluids | Core; vanilla modified | 1-4 | Present | [intermediate-products.md](../intermediate-products.md) | All refining and chemistry | Final feed and fluid catalog in Phase 6 |
| F-002 | Pure/refined materials and alloys | Core; vanilla modified | 1-4 | Partial | [intermediate-products.md](../intermediate-products.md) | Machinery and components | Verify source, consumer, and justified route for each candidate |
| F-003 | Chemical fluids, gases, reagents, catalysts | Core | 1-4 | Partial | [chemical-processes.md](../chemical-processes.md) | Process and bridge demand | Coproduct, catalyst, and item granularity remain open |
| F-004 | Manufactured components and circuits | Core | 1-4 | Partial | [intermediate-products.md](../intermediate-products.md) | Automation, CPU, Core, and endgame | Component inventory and recipe mapping remain open |
| F-005 | Placeable production, utility, and waste infrastructure | Core | 1-4 | Partial | [infrastructure.md](../infrastructure.md) | Factory capability | Separate entities, tiers, and build recipes |
| F-006 | Belts, inserters, pipes, chests, circuits, bots | Core; vanilla retained/modified | 1-4 | Present | [infrastructure.md](../infrastructure.md), [logistics-system.md](../logistics-system.md) | Logistics and automation | Variant and tier boundaries remain open |
| F-007 | Electric rail and optional demand dispatch | Core | 1-4 | Partial | [ADR-0073](../adrs/ADR-0073-core-electric-only-rail.md), [ADR-0074](../adrs/ADR-0074-core-demand-based-train-dispatch.md) | Freight transport | Validate first-rail supply and actual grid behavior |
| F-008 | Vehicles and vehicle equipment | Core plus extension | 1-4 | Uncertain | [intermediate-products.md](../intermediate-products.md) | Transport and advanced mobility | Final vehicle roster and powered/non-powered scope |
| F-009 | Burners, fuels, batteries, and energy carriers | Core; vanilla modified | 1-4 | Partial | [power-system.md](../power-system.md) | Power and mobile equipment | Combustion fuels and storage implementation remain open |
| F-010 | Weapons, ammunition, and combat consumables | Core; vanilla retained/modified | 1-4 | Partial | [military-system.md](../military-system.md), [ADR-0071](../adrs/ADR-0071-bound-core-defense-roster.md) | Sustained defense | Final ammo identities, power, and gates |
| F-011 | Fixed defenses and turret families | Core | 1-4 | Present | [ADR-0071](../adrs/ADR-0071-bound-core-defense-roster.md) | Pollution pressure and base defense | Variant count, construction, and balance |
| F-012 | Armor, personal equipment, and modules | Core plus extension | 1-4 | Partial | [intermediate-products.md](../intermediate-products.md) | Player capability | Establish Core roster and separate advanced power-suit extension |
| F-013 | Tools, containers, repair, and interface items | Core; vanilla retained/modified | 1-4 | Present | [intermediate-products.md](../intermediate-products.md) | Usability and maintenance | Manufactured-item additions need a real interaction |
| F-014 | Research ingredients, domain packs, and data | Core | 2-4 | Partial | [research-progression.md](../research-progression.md) | Technology and simulation gates | Pack inputs, data items, and exact gates remain open |
| F-015 | Endgame computation assemblies and facilities | Core | 2-4 | Partial | [endgame-vision.md](../endgame-vision.md) | Planetary digital twin | Required/satellite scope and final milestone remain unresolved |
| F-016 | Launch and space products | Extension | 3-4 | Optional | [endgame-vision.md](../endgame-vision.md) | External reach or continued sandbox | No second victory; no Core power route depends on launch after ADR-0080 |
| F-017 | Biological and agricultural products | Core vanilla concepts/optional extension | 1-4 | Uncertain | [intermediate-products.md](../intermediate-products.md) | Bioproduct feedstocks and utilities | No selected mechanic or catalog yet |
| F-018 | Terrain, landfill, concrete, and construction utilities | Core; vanilla retained/modified | 1-4 | Present | [map-world-generation.md](../map-world-generation.md) | Construction and terrain | Final recipes and tile roles |
| F-019 | Byproduct, waste, recycling, and recovery streams | Core | 1-4 | Partial | [ADR-0035](../adrs/ADR-0035-powered-polluting-gas-fluid-disposal.md), [ADR-0068](../adrs/ADR-0068-continuous-nuclear-waste-disposal.md) | Legitimate stream handling | Complete coproduct destinations and balances |

## Process and Player-Loop Coverage

| ID | Capability or family | Scope | Phase | State | Source / owner | Consumer or payoff | Remaining blocker |
|---|---|---|---|---|---|---|---|
| L-001 | Discovery-to-use journey for major feeds | Core | 1-2 | Partial | [map-world-generation.md](../map-world-generation.md) | Recognizable prospecting payoff | Generated-world and comprehension playtests |
| L-002 | Baseline and advanced routes for major products | Core | 1-3 | Partial | [gap-analysis-report-16-11-26.md](gap-analysis-report-16-11-26.md) | Meaningful process choice | Select representative alternatives and tradeoffs |
| L-003 | Unequal coproduct handling | Core | 1-4 | Partial | [ADR-0035](../adrs/ADR-0035-powered-polluting-gas-fluid-disposal.md) | Continuous, diagnosable production | Quantify representative chlor-alkali, Zr/Hf, and nuclear cases |
| L-004 | Handbook knowledge-before-capability contract | Core | 1-4 | Partial | [mod-overview.md](../mod-overview.md) | Onboarding and explainability | Draft the handbook/UI content pipeline and representative journey |
| L-005 | Native power feedback and blocked-output diagnosis | Core | 1-4 | Present | [ADR-0058](../adrs/ADR-0058-keep-custom-power-diagnostics-and-stabilization-out-of-core.md) | Diagnosable grid and process failures | Custom mechanics remain extension-only |
| L-006 | Intermediate progression milestones | Core | 1-4 | Partial | [research-progression.md](../research-progression.md) | Visible capability payoffs | Define exact unlocks and pacing |
| L-007 | Distributed endgame network | Core | 3-4 | Uncertain | [endgame-vision.md](../endgame-vision.md) | Planetary simulation objectives | Required facilities, data loop, victory, and sandbox direction |
| L-008 | Regional logistics and resource differentiation | Core | 1-4 | Partial | [map-world-generation.md](../map-world-generation.md), [logistics-system.md](../logistics-system.md) | Spatial planning | Validate access deadlines, distances, and transport demand |
| L-009 | Military and pollution pressure | Core plus extension | 1-4 | Partial | [military-system.md](../military-system.md), [ADR-0071](../adrs/ADR-0071-bound-core-defense-roster.md) | Sustained defense challenge | Final enemy, pressure, ammo, power, and balance |
| L-010 | 300+ hour full-playthrough pacing | Core ambition | 1-4 | Uncertain | [research-progression.md](../research-progression.md), [gap-analysis-report-16-11-26.md](gap-analysis-report-16-11-26.md) | Target-comparable long campaign | Requires measurable milestones and playtest evidence |
