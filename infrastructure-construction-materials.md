# Infrastructure - Construction Demand and Material-Use Analysis

*For: Project Prometheus Factorio Overhaul Mod*  
*Status: Candidate analysis; the [catalog](catalog/README.md) Inputs columns now record selected construction ingredients*  
*Last updated: 2026-12-10*

Part of the [Infrastructure](infrastructure.md) domain. On 2026-12-10, the construction demand map, the per-category materials index, and the material-use validation were moved here unchanged from `infrastructure.md`. Where these candidate lists differ from the catalog v1 building entries ([05](catalog/05-production-buildings.md), [06](catalog/06-logistics-power-defense.md)), the catalog governs product identity under [ADR-0088](adrs/ADR-0088-establish-product-catalog-location-and-schema.md).

---

## High-Level Construction Demand and Supply Status

This is a material-family demand map, not a Phase 5 coverage proof or a construction bill of materials. **Selected** identifies a capability or material family accepted in an ADR; **candidate** identifies a possible use or feed without approving it. A named deposit is not a demonstrated extraction, refining, fabrication, or research path. Phase 5 must close the gaps before catalog freeze; quantities and recipes remain in Phases 6-7.

| Material / product family | Intended constructable or capability use | Upstream source or explicit gap |
|---|---|---|
| Iron, carbon and structural steel | Core machines, frames, rail, poles, and ordinary tooling; specific build inputs open | Hematite/magnetite and coal/graphite are candidate feeds in [Minerals and Refining](minerals-and-refining.md); Phase 1 ironmaking and basic refractory paths need verification. |
| Iron-nickel Invar and precision mechanical parts | **Selected:** first-Core alignment frame and mechanical adjustment | Iron and nickel must be accessible pre-Core; hematite and pentlandite are candidate feeds, not selected sources or starting-area guarantees. **Gap:** nickel recovery, alloying, mechanical fabrication, access, and exact item form must be demonstrated under ADR-0076. |
| Copper and electrical conductors | Core motors, wiring, electrical grid, rail supply, and CPU interconnects | Malachite, chalcopyrite, or pentlandite are eligible CPU copper feeds under ADR-0029; one copper feed is available in the starting region. **Gap:** establish a suitable Phase 2 CPU refining path without relying solely on the Phase 3 electrorefiner candidate; constructable grades remain open. |
| Chromium/nickel stainless and corrosion-resistant alloys | Candidate chemical vessels, fluid equipment, and thermal structures | Chromite and pentlandite are candidate feeds; recovery and alloying are open. Service compatibility is not established by the word “stainless.” |
| Manganese, vanadium, molybdenum and tool/alloy steels | Candidate wear surfaces, structural alloys, and processing tools | Pyrolusite/hematite, magnetite/ilmenite, and molybdenite/scheelite are respective feed candidates. **Gap:** routes, grades, and actual construction uses are not selected. |
| Cobalt and magnesium | Candidate high-temperature alloys, battery variants, light alloys and chemical reagents | Pentlandite/malachite and dolomite/chromite are respective feed candidates. **Gap:** recovery and final uses remain open; neither cobalt nor nickel is required for initial LFP chemistry. |
| Refractory brick, silica/glass and ceramics | Furnaces, chemical service, optics, and insulators; product-specific material choices open | Quartz/silica, clay-like/basic refractory materials, and calcite are candidate sources. **Gap:** establish Phase 1 refractory without bauxite-derived alumina; bauxite-derived alumina/aluminum starts in Phase 2 under ADR-0021. |
| Diamond and silicon-carbide abrasives | Candidate wafer cutters, polishing and precision tooling | Synthetic diamond and silicon carbide from carbon/silica are possible concepts, not selected routes. **Gap:** source, fabrication, equipment eligibility, and whether either is required remain open. |
| Aluminum/alumina | Candidate Phase 2+ ceramics, PV supports, heat exchangers, and packaging | Bauxite is a candidate feed; Bayer/electrolytic production is a process candidate. No Phase 1 bauxite-alumina construction input is permitted. |
| Metallurgical silicon and electronic-grade polysilicon | **Selected:** Phase 2 silicon precursor bridge and standard CPU chain; a separate Phase 2 PV route | Quartz -> Phase 2 submerged-arc reduction -> trichlorosilane purification/deposition is selected for the electronic precursor; exact feed preparation, reagents, grades and PV-specific processing remain open. |
| Hafnium/HfO₂ and zirconium alloy | **Selected:** CPU dielectric, nanofabrication bridge, Phase 2 hafnium absorber capability, and fission cladding | Shared early/mid-Phase-2 zircon access and a distinct Zr/Hf separation stage are selected, with chemistry under [ADR-0086](adrs/ADR-0086-select-zirconium-hafnium-separation-chemistry.md). **Gap:** absorber/tube forming, independent demand, and material balances remain open. |
| Tantalum/TaN | **Selected:** standard CPU interconnect material; candidate capacitors, bearings and vessel parts | Columbite-tantalite is the selected CPU feed with early/mid-Phase-2 access. **Gap:** recovery, TaN/capacitor fabrication and candidate non-CPU uses remain open. |
| Niobium, tin, Nb₃Sn and NbTi | **Selected:** Nb₃Sn Plasma Confinement bridge; candidate magnets, coils, and other equipment | Columbite-tantalite and cassiterite are selected niobium/tin feeds by first bridge use. Wire fabrication, shared demand, and NbTi's titanium and processing path remain open; the additional machine uses are not requirements. |
| Rhenium | **Selected:** Reaction Dynamics bridge catalyst; candidate high-temperature alloys and fusion parts | Rhenium-bearing molybdenite is selected by first bridge use without a starting-region guarantee. **Gap:** recovery, catalyst fabrication, coproduct handling, and any extra alloy use remain open. |
| Tungsten and tungsten carbide | Candidate wear tooling, refractory parts, and Tokamak plasma-facing components | Scheelite is a candidate tungsten feed; carbon is a candidate carbide input. **Gap:** recovery, forming/sintering, and Phase 3-compatible fusion construction are not proven; Phase 4 tile presses cannot be the first path. |
| Titanium and titanium alloys | Candidate chemical/thermal equipment, heat exchangers, magnets and structures | Ilmenite/rutile-bearing deposits are candidates; titanium reduction, alloying, and uses require validation. |
| Lead, zinc, silver and gold | Candidate electrochemical electrodes, ammunition, contacts and chip packaging | Galena, sphalerite, and native gold are candidate feeds. Metal recovery and which contacts, electrodes, or packages are actually required remain open. |
| Platinum-group metals | Candidate catalysts, coatings, and reaction hardware | Cooperite-bearing or associated platinum-group minerals are candidates. **Gap:** viable extraction, refining, catalyst preparation, and actual equipment demand are unverified. |
| Lithium and phosphate | **Selected:** Phase 2 LFP storage; lithium blanket/fusion materials also have an intended Phase 3 role | Lithium-bearing brine and apatite-rich phosphorite are starting-region feeds under ADR-0040; spodumene is an alternative. **Gap:** Phase 2 recovery and suitable cell materials cannot depend solely on a Phase 3 crystallizer candidate; cell/blanket fabrication and usable quantities remain open. |
| Boron and beryllium | Candidate glass/ceramic additives, alternative absorber, reflector, or fusion multiplier | Borax/borate and beryl are candidate feeds. These are not universal first-fission requirements; recovery, specific use, and phase remain open. |
| Water, air, deuterium and cryogenic gases | **Selected:** D₂O and cryogenic Ar/N₂ domain bridges; candidate cooling and fusion support | Water/brine and air are possible sources. **Gap:** pre-Core isotope enrichment and gas separation paths and coproduct handling must be demonstrated; exact methods remain open. |
| Tritium and fusion fuel | **Selected:** Phase 3 D-T Tokamak route with lithium breeding | Deuterium/water and lithium feeds are intended upstream inputs. **Gap:** a first-tritium/startup supply and viable breeding/recovery loop are not selected; a reactor cannot be assumed to breed its own initial fuel. |
| Uranium, thorium and fluorine | **Selected:** optional Phase 2 uranium and thorium fission routes and PTFE fluorine startup | Uraninite, monazite and fluorspar are selected feed families with their respective access deadlines; uranium uses the UF6/centrifuge/UO₂ sequence, thorium a separate oxide seed-and-blanket. Recovery, conditioning, and detailed chemistry remain open. Neither fission route is a first-Core prerequisite. |
| PTFE, rubber, plastics and composite binders | **Selected:** Phase 2 PTFE construction-product capability; other seals, belts and casings are candidates | Fluorspar and Phase 2 chemical/petrochemical feeds supply a PTFE-free monomer/polymerization path. First press and thermal finishing use non-PTFE equipment under ADR-0078. **Gap:** establish any required early rubber without making its first source depend on rubber-built equipment; oil/coal and other elastomer/resin routes, compatibility, and exact forms remain open. |
| Sulfur and organic/biofeedstocks | Candidate acids, fuels, resins, solvents and military chemical inputs | Native sulfur, sulfide ores, crude oil, coal and biomass are source candidates. **Gap:** extraction and chemical routes remain open; tropical plants or a new agriculture system are not mandatory sources. |
| Sodium, potassium, chlorine, acids and industrial gases | **Selected:** chlor-alkali coproducts supply HCl startup; other fluid, storage, and reagent uses are candidates | Salt/brine is reachable by early Phase 2; water, air and evaporite feeds are candidates. **Gap:** coproduct balances, reagent grades, and any nitrate-salt thermal storage formula remain open. |
| Packaged CPUs, memory and electronics | **Selected:** conventional packaged CPUs supply the first-Core Computation Cluster; other electronics and later superconducting compute are candidates | The standard CPU chain requires silicon wafers, lithography chemistry, HfO₂, Cu/TaN and packaging materials; quartz, zircon, columbite-tantalite and an eligible copper feed are selected. **Gap:** complete equipment, lithography/package inputs, assembly and acyclic vacuum bootstrap require Phase 5 verification. |
| Domain bridges and Array support | Six selected bridge materials enable the six Phase 2 domain facilities; the physical Array is required before first Core | See [Intermediate Products](intermediate-products.md#research-facility-prerequisite-materials) for selected bridges. **Gap:** exact Array materials remain open; [ADR-0079](adrs/ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md) selects calibration-grade graphite and requires a pre-Core, no-fission supply route. Domain packs are not physical ingredients. |
| Cooling fluids, CO₂, organic working fluids and thermal-storage media | Selected later Brayton/ORC conversion families and CSP storage; exact construction and media are open | Water/air, carbonate sources, brine/evaporites and hydrocarbons are candidates. **Gap:** compatible material and fluid routes, converter equipment and balances need validation; do not assume steam turbines after Phase 2. |
| Gallium, germanium, indium, cadmium, selenium, tellurium and arsenic | Candidate advanced PV/TPV materials and electronics | Bauxite, coal, sphalerite, native gold, arsenopyrite and refining residues are candidate sources where appropriate. **Gap:** element-specific recovery and selected consumers are unverified; none is automatically required for the initial Phase 2 PV or Hawking TPV construction. |
| Yttrium, cerium, lanthanum and other rare earths | Candidate superconducting, optical and catalyst uses | Monazite/bastnaesite and related concentrates are candidates. **Gap:** separation, usable product forms, and actual consumers remain open. |
| Neutron-reference material and noble gases | Candidate Array instrumentation, leak testing, and specialized measurement | **Gap:** neither the reference material nor its supply is selected; any reference must be pre-Core and not require enriched fission fuel. Noble-gas acquisition, including any helium supply, and specific uses remain open. |
| Ordinary and nuclear waste-handling materials | Powered gas/fluid release; nuclear recovery, conditioning, packaging and continuous disposal by first output | Process coproducts and spent fuel supply the streams; ordinary shielding must bootstrap packaging. **Gap:** exact conditioning matrices, operating materials, facilities, rates, and independent-demand handling remain open. |

## Construction Materials Index — Per-Category Candidate Uses

The following source details preserve possible roles and material associations for each category. Every “materials consumed,” “first consumer,” tier number, quantity, and category count in these tables is an **unverified hypothesis**, not proof of an approved requirement or a viable route. The demand map above gives selected boundaries and gaps; a proposed material earns a final catalog entry only through a validated use or terminal role.

### Category 1 — Extraction & Mining (~6 buildings)

| Building | MTier 1 / T1 Materials | MTier 2+ / T2+ Materials | Late-Game Tier Materials |
|---|---|---|---|
| Electric Mining Drill | Steel plates (structural frame), copper wire (motors/wiring), iron gears, basic rubber (belts/seals) | Stainless steel housing (corrosion resistance), niobium-microalloyed steel plate (load-bearing frame at MTier 3+), tantalum capacitors (control circuitry) | Titanium-alloy reinforced drill head, tungsten-carbide cutting teeth, ceramic bearing inserts |
| Underground Deposit Extractor | Steel pipe + iron plates (extractor mechanism), basic rubber | Stainless steel (corrosive environments), plastic stacks | — |
| Deep Borehole Drill | Steel frame, copper motor winding | Tungsten-reinforced drilling bit, high-strength alloy housing | Vacuum-sealed drill head components (cryogenic insulation) |
| Open-Pit Excavator | Massive steel frame (~50× steel plates), hydraulic piston assemblies (stainless steel cylinders) | Niobium-microalloyed structural plate (higher load capacity), advanced sealing gaskets (FKM/cryogenic rubber) | — |

**Materials consumed:** Steel, stainless steel, niobium microalloy, copper, tungsten carbide, titanium alloy, tantalum capacitors, basic plastics, FKM rubber. ~9 materials from the catalog.

### Category 2 — Ore Preparation & Concentration (~13 listed machine entries)

| Building | Materials per Tier | Notes |
|---|---|---|
| Jaw Crusher (MTier 1–3) | T1: steel plates + iron shaft + basic bearings. T2: tungsten-carbide jaw plates. T3: refractory steel housing + ceramic bearing upgrades | Tungsten only enters at MTier 2+ via carbide teeth |
| Ball/Rod Mill (MTier 2–4) | T1: steel cylinder lining + cast iron grinding media auto-replenish. T2: tungsten-carbide liner inserts. T3: niobium-microalloyed pressure vessel + ceramic seals. T4: titanium-alloy rotating assembly with automatic media feed | MTier 4 is the only tier that introduces a completely different material class (Ti alloy for light-weight high-speed) |
| Magnetic Drum Separator (MTier 1–3) | T1: basic electromagnet + steel housing. T2: superconducting magnet winding (NbTi wire, limited early phase). T3: cryogenic cooling jacket + HfO₂ dielectric insulation | Candidate NbTi use; tier materials, timing, and any early source path remain unverified |
| Flotation Cells (Rougher/Cleaner) | Rubber impeller/rotor, polyurethane liner plates, steel vessel frame, PVC pipe for reagent feed | Primarily polymer + basic metal consumption |
| Spiral Concentrator / Jigging Machine | Steel frame, chrome-plated separation surfaces | Chrome from chromite — early infrastructure link to alloy steelmaking |
| Electrostatic Separator (Phase 3) | HfO₂ high-voltage insulator panels, precision ceramic feedthroughs, mu-metal shielding plates | Uses hafnium-oxide dielectric and niobium-tin wiring |

**Candidate material mentions:** Steel grades, tungsten carbide, NbTi or niobium-tin wire, chrome alloy, HfO₂ dielectric, and tantalum capacitors. The claimed first superconducting consumer and the approximate count are unverified.

### Category 3 — Thermal Processing (~7 buildings)

| Building | Materials per Tier | Notes |
|---|---|---|
| Roaster (MTier 1–3) | T1: basic steel refractory + chrome-alloy hearth. T2: nickel-alloy hot gas ducts (corrosion resistant). T3: high-grade refractory steel + catalytic converter insert for off-gas treatment | Pentlandite is a candidate nickel feed; recovery, timing, and this alloy use remain open |
| Rotary Kiln (MTier 2–3) | Steel shell, chrome-molybdenum refractory lining, graphite electrode support frame | Scheelite-associated molybdenite is a candidate feed; recovery is open |
| Sintering Machine | High-temp steel mesh, refractory brick (aluminum oxide + silica composite), cooling water jacket (copper tubing) | Aluminum oxide ceramics and copper heat transfer |
| Pellet Press / Briquette Machine | Tungsten-carbide dies at MTier 3+ | First infrastructure link to tungsten tooling |

**Materials consumed:** Steel, nickel alloy, chrome-molybdenum alloy, aluminum oxide ceramics, copper tubing, tungsten carbide. ~6 materials. **Petroleum coke and coal serve as fuels, not construction materials.**

### Category 4 — Smelting & Reduction (~7 buildings)

| Building | Materials per Tier | Notes |
|---|---|---|
| EAF (MTier 1–4) | T1: basic steel vessel + graphite electrodes. T2: nickel-alloy electrode holders. T3: niobium-microalloyed pressure vessel + refractory brick lining (alumina/silica composite). T4: vacuum-induction capability (requires HfO₂ insulation + tungsten-heated coils) | Each tier adds a new material class — this is the most tier-rich machine in the catalog |
| Blast Furnace (MTier 1–3 candidate) | Phase 1: basic non-bauxite-alumina refractory; later candidate steel shell, chrome-alloy hearth and alumina/silica lining | Alumina from bauxite is Phase 2 or later; exact furnace material and chrome source remain open |
| Converter (BOF/LD) | Nickel-chrome alloy refractory lining, graphite nozzle inserts | Links to steelmaking (chromium + nickel consumption) |
| Induction Melting Furnace (Phase 3+) | HfO₂ crucible liner, tungsten heating element, niobium-microalloyed pressure chamber (refractory-lined electromagnetic induction vessel) | Candidate high-purity alloy processing, including an enclosed-vacuum configuration; no global ambient-pressure mechanic is implied. Materials, source paths, and entity split remain open. |

**Candidate material mentions:** Steel grades, nickel alloy, chrome alloy, graphite, alumina ceramics, HfO₂ dielectric, tungsten carbide, and niobium microalloy. Their count and any claim that the VIM furnace is the first bridge-material consumer remain unverified.

### Category 5 — Chemical Extraction & Reactors (~6 buildings)

| Building | Materials per Tier | Notes |
|---|---|---|
| Pressure Leach Autoclave (MTier 1–3) | T1: basic steel + rubber lining (chemical resistant). T2: stainless steel 316L vessel (chloride-resistant grade) + PTFE gaskets. T3: niobium-microalloyed pressure shell + tantalum-clad internals | Candidate stainless-steel use; service compatibility and each family's materials remain open |
| General-Purpose Chemical Reactor | Carbon steel vessel, glass-lined interior (silica coating), rubber/PTFE seals | Glass lining consumes silica and flux materials |
| Fluidized-Bed Reactor (MTier 2–3) | High-temp steel shell, refractory brick (alumina/silica), ceramic distributor plate | Alumina ceramics from bauxite refining |

**Materials consumed:** Steel grades, stainless steel, PTFE plastics, tantalum cladding, alumina ceramics. ~5 materials. **Stainless steel is heavily used here — one of the top infrastructure consumers.**

### Category 6 — Solution Processing & Separation (~6 buildings)

| Building | Materials per Tier | Notes |
|---|---|---|
| Solvent Extraction Column | Fiberglass reinforcement layers, PTFE internal lining, stainless steel shell | Polymer + chemical-resistant metal combo |
| Ion Exchange Unit | Resin media (organic polymer), stainless vessel, silica support bed | Silica from quartz — direct mineral link to infrastructure |
| Centrifuge / Decanter | High-strength steel rotor, tantalum bearings (corrosion-resistant), precision motor (copper winding) | **First infrastructure use of tantalum beyond electronics** |

**Materials consumed:** Fiberglass, PTFE, stainless steel, silica, tantalum. ~5 materials.

### Category 7 — Electrochemical Processing (~4 buildings)

| Building | Materials per Tier | Notes |
|---|---|---|
| Electrowinning Cell (MTier 1–3) | Lead-acid alloy anodes, copper cathodes, PTFE separator sheets, stainless steel frame | **Lead from galena — early infrastructure link to mining** |
| Chlor-Alkali Membrane Cell (MTier 2–4) | T2: titanium anode + polymer membrane. T3: niobium-tin shielding wire. T4: HfO₂ dielectric upgrade kit | Nb₃Sn wire enters here as shielding material — early bridge consumer again |
| Electrorefiner | Copper anode/cathode assemblies, nickel-plated tanks | Links back to refining output |

**Materials consumed:** Lead alloy, copper, PTFE, stainless steel, Nb₃Sn wire, HfO₂ dielectric. ~6 materials. **Nb₃Sn is a recurring early bridge consumer across multiple categories.**

### Category 8 — Polymer Chemistry & Primary Processing (~6 candidate families)

| Building | Materials per Tier | Notes |
|---|---|---|
| Cracking Furnace (MTier 1–3) | High-temp alloy vessel, nickel-based catalyst bed housing, refractory insulation | Pentlandite is a candidate nickel feed; recovery remains open |
| Polymerization Reactor | Baseline compatible metal vessel and non-PTFE seals; PTFE lining only in later variants | Phase 2 first PTFE under ADR-0064, with PTFE-free upstream and construction-product finishing |
| Injection Molding Press | Chrome-molybdenum barrel, hardened steel mold inserts, tungsten-carbide guide pins | **Another tungsten link: tooling durability** |

**Materials consumed:** Nickel alloy, chrome-molybdenum alloy, PTFE plastics. ~3 materials. **Primarily polymer consumption — infrastructure needs the chemicals it processes.**

### Category 9 — Semiconductor Fabrication Chain (~12 buildings)

| Building | Key Materials | Phase |
|---|---|---|
| Czochralski Crystal Grower | High-purity graphite crucible (from purified graphite), alumina/silica thermal insulation, NbTi temperature control wiring | Phase 2 contemporary wafer growth for the CPU line; any post-Core upgrade must exceed current-day capability |
| Wafer Saw | Diamond blade segments, silicon carbide guide rails | Phase 2 contemporary wafer preparation for the CPU line; any post-Core upgrade must exceed current-day capability |
| CVD/PVD Chamber | Niobium-microalloyed wall panels (corrosion resistance to process gases), HfO₂ dielectric windows, tantalum target material for sputtering | Phase 2 baseline and contemporary advanced deposition; beyond-current-day processes, if selected, are post-Core |
| Photolithography Stepper | Candidate polysilicon lens elements, precision ceramic stages (alumina), and Nb₃Sn motor windings for vibration isolation; the proposed silicon UV-optics suitability is unverified | Phase 2 current-day patterning capability; exact optical materials and tool design remain open |
| Cleanroom Enclosure | HfO₂ particulate filtration panels, fluoropolymer duct lining, niobium-microalloyed structural frame | Phase 2 full contemporary cleanroom capability; exact module tiers open |
| Packaging Line | Copper lead frames (from refined copper), gold bonding wire (from native gold processing), plastic/molded ceramic packages | Phase 2 contemporary CPU and advanced packaging capability; exact options open |

**Candidate material groups:** Graphite (purified), alumina ceramics, NbTi/Nb₃Sn wiring, HfO₂ dielectric, niobium microalloy, tantalum, electronic-grade polysilicon, gold, and copper (~9 candidate groups; not a validated or complete bill of materials). The chain has selected Phase 2 material demand under [ADR-0027](adrs/ADR-0027-phase-2-contemporary-chipmaking-material-stack.md); demand volumes, grades, and construction allocations remain to be validated.

Under [ADR-0027](adrs/ADR-0027-phase-2-contemporary-chipmaking-material-stack.md), the required Phase 2 production-material families are silicon wafers, lithography chemistry, HfO₂ dielectric, Cu/TaN interconnect, and package materials. All five are required by the standard late-Phase-2 CPU path for initial Core supply under [ADR-0028](adrs/ADR-0028-phase-2-core-cpu-material-dependencies.md); mineral feed-family assignments for silicon, hafnium, tantalum, and copper are selected under [ADR-0029](adrs/ADR-0029-phase-2-semiconductor-mineral-feed-families.md). The candidate facility/build materials above are not a complete or accepted bill of materials; exact grades, processing routes, equipment allocation, and quantities remain open.

Conventional CPU-grade packaged processors are available by late Phase 2 under [ADR-0025](adrs/ADR-0025-phase-2-cpu-supply-and-superconducting-core-compute.md). Full contemporary cleanroom and advanced chipmaking capability belongs in Phase 2 under [ADR-0026](adrs/ADR-0026-phase-2-contemporary-semiconductor-capability.md); post-Core progression is primarily for capabilities beyond current-day industry. Exact semiconductor routes, machine tiers, material grades, construction materials, recipes, and research gates remain open. Phase 3 basic-PV cell capability remains a later upgrade route; the initial Phase 2 crystalline-silicon platform is selected under [ADR-0038](adrs/ADR-0038-select-phase-2-crystalline-silicon-pv.md), while its grade, process steps, and equipment remain open.

### Category 10 — Nuclear Fuel & Component Fabrication (~13 buildings)

| Building | Key Materials | Phase |
|---|---|---|
| Uranium Conversion Line | Candidate service-compatible metal vessels, PTFE seals/linings, graphite/refractory parts; compatibility must follow chemistry | Phase 2 front end under ADR-0048, with independent PTFE startup under ADR-0064; shared-chain thorium seed, separate tails deconversion, qualified recovered-uranium return, and fluorine conditioning from both UF6 branches under ADR-0066. Detailed chemistry, equipment split, seed preparation, and numerical balances remain open |
| Cladding Tube Mill | Zirconium-alloy cladding stock and forming tools; exact materials remain open | Phase 2 minimum capability for both fission options under [ADR-0043](adrs/ADR-0043-phase-2-fission-fuel-rod-fabrication.md); alloy family and shared early/mid-Phase-2 zircon access are selected under [ADR-0044](adrs/ADR-0044-phase-2-shared-zircon-supply-for-fission-cladding.md), and a distinct Zr/Hf separation stage is required under [ADR-0045](adrs/ADR-0045-phase-2-zirconium-hafnium-separation-stage.md). Feed recovery/conversion, separation chemistry, alloying, quantities, and build details remain open |
| Fuel Rod Assembly Line | Candidate fixtures and sealing components; detailed materials remain open | Normally item-fed Phase 2 baseline under ADR-0043/0065; later handling/inspection upgrades remain candidates |
| Hafnium Absorber Plate Liner | Phase 2-compatible forming equipment/tooling; suitable hafnium metal from the shared Zr/Hf path | Phase 2 baseline before first fission under ADR-0065; Phase 3 precision upgrades are optional candidates |
| Superconducting Coil Winder | NbTi/Nb₃Sn wire (direct consumption), HfO₂ insulation layers, aluminum formers | Phase 3–4 |
| Precision Optics Station | Electronic-grade polysilicon substrate blanks (for optical test equipment) | Phase 4 |
| Tungsten Armor Tile Molder | Tungsten powder + rhenium additive (0.5% Re improves W ductility at high temp), graphite mold inserts | Phase 4+ |

**Materials consumed:** Stainless steel, zirconium, hafnium, Nb₃Sn wire, HfO₂ dielectric, polysilicon, tungsten, rhenium, graphite. ~9 materials. **Fusion infrastructure is a direct consumer of bridge products + tungsten.**

### Category 11 — Power and Distribution Infrastructure

| Generator / Constructable Type | T1 Materials | Mid-Phase Materials | Late-Phase Materials |
|---|---|---|---|
| Boiler (vanilla retained) | Burner-item fuel and water produce steam | No Prometheus tier progression selected | — |
| Steam Engine (vanilla retained; untiered) | Consumes boiler steam | No Prometheus tier progression selected | — |
| Steam Turbine (vanilla retained through Phase 2) | Converts high-temperature fission steam | Retire after Phase 2 | — |
| Solar Panel Array (MTier 1–3 candidate) | Phase 2 introduction; later tiers and phase gates remain open | T1: steel frame, glass surface, basic conductors, and crystalline-silicon cells from a dedicated PV route based on the selected Phase 2 silicon supply direction; exact grade and cell processing remain open | Candidate upgrades use aluminum mounting brackets and progressively higher-purity or compound-semiconductor cells; exact materials and gates remain open. The initial route does not require CPU wafer/chip fabrication or post-Core-only capability under [ADR-0038](adrs/ADR-0038-select-phase-2-crystalline-silicon-pv.md) |
| Wind Turbine (candidate; phase and scope open) | Steel tower, copper generator winding, basic bearings | Niobium-microalloyed structural plate for larger rotor blades | Titanium-alloy lightweight hub assembly |
| Fission Reactor family (Phase 2 introduction; uranium and thorium options) | Usable normally automated baseline with Phase 2 hafnium controls, required zirconium-alloy rods, suitable vessel/cooling, and ordinary-shielding construction | Later alloy, instrumentation, reflector, and coolant upgrades remain candidates. Boron carbide, beryllium, superconducting wiring, and advanced inspection are not universal first-fission inputs under ADR-0065 | Exact tier count, materials, quantities, and gates remain open |
| Fusion Tokamak (Phase 3 selected route; constructable candidate) | Nb₃Sn magnet coils (dominant material), tungsten armor tiles, lithium-beryllium breeder panel frames, cryogenic insulation layers | **Major bridge-product consumer**: source estimate is ~60 Nb₃Sn spools and ~80 W armor plates per tokamak; phase-compatible construction chain remains open   | N/A |
| Hawking Engine (Phase 4 option) | All Phase 4 materials + Core integration bus connection | See [Power System](power-system.md) and [Endgame Vision](endgame-vision.md); exact Core integration and research gate remain open | N/A |
| Tiered power poles (core) | Materials and tier details TBD | TBD | TBD |

**Materials consumed:** Steel grades, copper, aluminum, silicon, tantalum, niobium alloy, zirconium, hafnium, boron carbide, beryllium, tungsten, Nb₃Sn wire, lithium compounds. ~13 generator materials; tiered-pole material demand remains to be established. **Fission reactor alone is one of the heaviest infrastructure sinks.**

### Category 12 — Military Infrastructure (placeable defense and support systems)

| Turret/Machine | Key Materials | Phase |
|---|---|---|
| Gun Turret tiers | Steel (structural), copper wiring, lead (early), nickel alloy (MTier 3+ trigger mechanism) | Phases 1–4 |
| Laser Turret | Semiconductors (targeting module), precision optics (polysilicon lens), HfO₂ thermal management panels | Phase 2–4 |
| Flamethrower Turret | Steel body, PTFE hose lining, rubber seals, fuel storage tank (stainless steel) | Phase 2–3 |
| Artillery, plasma and railgun families | Candidate construction and ammunition/energy materials remain open | Core family scope selected; phases, tiers and exact inputs TBD |
| Rocket Turret | Candidate launcher, guidance and ammunition materials only; no enriched-uranium requirement | Not selected for Core |
| Ammunition Press / Loading Machine | Steel frame, tungsten-carbide die inserts, copper electrical contacts, lead feedstock | Phase 1–2 |
| HE Formulation Tank | Stainless steel vessel (nitric acid resistant), PTFE seals, glass lining (silica) | Phase 3+ |

**Materials consumed:** Steel grades, copper, tungsten carbide, HfO₂ dielectric, polysilicon optics, PTFE plastics, stainless steel. ~7 materials.

### Category 13 — Logistics & Material Handling (~10 buildings + infrastructure)

| Building | Key Materials per Tier | Phase |
|---|---|---|
| High-Speed Conveyor Belt (Phase 3+) | Reinforced polymer belt (from HDPE/plastic processing), steel rollers, tantalum capacitor motor controller | Phase 3 |
| Electrified Freight Terminal | Steel frame, semiconductor control board, NbTi power regulation wiring, cryogenic-compatible seals | Phase 2–3 |
| Logistics/Construction Bot Hub | Steel housing, battery storage units (lithium/cobalt), advanced circuit controllers, niobium-microalloyed structural upgrades at MTier 4 | Phases 2–3; MTier 4 uses Ti alloy frame |
| AGV Station / Robotic Arm Cell | Packaged ICs (~10 per cell), superconducting cable connections, precision servo motors (copper + tantalum bearings) | Phase 4+ |

**Materials consumed:** Steel, HDPE plastic, tantalum capacitors, NbTi wiring, lithium compounds, cobalt, niobium microalloy, packaged ICs. ~8 materials. **Logistics at high tiers pulls from semiconductor and battery supply chains.**

### Category 14 — Fluid Handling & Transport (~6 buildings)

| Building | Key Materials | Phase |
|---|---|---|
| Pressurized Pipe (MTier 1–3) | T1: basic steel/plastic. T2: reinforced steel + rubber gaskets. T3: stainless steel (chemical transport) or PTFE-lined (corrosive fluids) | Phases 1–4 |
| Heat Exchanger Unit | Copper tubes, aluminum fins (MTier 1+), titanium heat exchanger plates at MTier 3+ (for seawater/brine cooling) | Phase 2+ |
| Centrifugal Compressor / Vacuum Pump | Phase 2-compatible pumping/compression construction and conventional controls; exact configurations open | Required semiconductor vacuum in Phase 2 under ADR-0026; later specialist upgrades optional, with no first-pump dependency on its own semiconductor output |

**Materials consumed:** Steel grades, copper, aluminum, titanium, nickel alloy, PTFE. ~6 materials. **Titanium enters via heat exchangers for corrosive brine/cooling — a natural industrial application.**

### Category 15 — Rubber Processing, Polymer Forming & Composite Fabrication (~6 candidate families)

| Building | Key Materials | Phase |
|---|---|---|
| Rubber Mill | Steel rollers, candidate rubber components and feedstock, electric motor (copper) | Phase 2 candidate; the first required rubber source and equipment cannot assume this mill's own output |
| Fiber Layup Station | Fiberglass winding equipment (ceramic guides), precision resin mixing pumps (PTFE-lined stainless) | Phase 3+ |

**Materials consumed:** Steel, rubber, ceramic guides, PTFE. ~4 materials. **Primarily polymer + steel consumption.**

### Category 16 — Waste Processing & Loopback (~4 buildings)

| Building | Key Materials | Phase |
|---|---|---|
| Tailings Re-Processing Unit | Stainless steel processing vessel, ceramic centrifuge bowls, precision sensor elements (silicon-based) | Phase 2–3 |
| Metal Recovery Circuit | Solvent extraction columns (PTFE-lined stainless), activated carbon filter beds (from coal/graphite), ion-exchange resin | Phase 3+ |
| Gas Flare Stack | Construction materials and recipe requirements remain open | Available no later than Phase 2 silicon reduction; exact gate and any earlier availability remain open |
| Liquid Effluent Clarifier | Construction materials and recipe requirements remain open | Before the first liquid-disposal use; exact phase gate open |
| Nuclear Fuel Reprocessing / Recovery Capability | Phase 2-compatible containment/process equipment; ordinary-shielding startup; entity split open | Phase 2 by first spent-fuel output under ADR-0066 |
| Nuclear-Solid Conditioning / Packaging Capability | Suitable matrix/sealing and ordinary shielding; depleted-oxide shielding is an alternative | Phase 2 by first corresponding output under ADR-0068 |
| Nuclear Deep-Disposal Plant | Powered/material-consuming continuous disposal with slight operating pollution; no tracked storage cap | Phase 2 by first conditioned package under ADR-0068; exact equipment split, throughput, inputs, and emission rate open |

**Materials consumed:** Stainless steel, ceramics, silicon sensors, PTFE, and activated carbon are recovery-route candidates; disposal-facility and nuclear-package materials remain open. Ordinary gas/fluid release follows ADR-0035; nuclear-bearing fractions require recovery/conditioning and continuous nuclear-solid disposal under ADR-0068, not direct generic disposal.

### Category 17 — Research & Measurement Infrastructure (~10 facilities)

| Building | Key Materials | Phase |
|---|---|---|
| Domain Labs (×6) | Six selected bridge materials map one-to-one to the facilities; complete bills remain open. See [Intermediate Products](intermediate-products.md#research-facility-prerequisite-materials). | Phase 2 |
| Planetary Simulation Core | See [Endgame Vision](endgame-vision.md) — Thermal Frame, Computation Cluster, Integration Bus, Calibration Frame | First Core at the Phase 2/3 transition |
| Satellite facilities (compute/memory/observation) | Packaged ICs (dominant), Nb₃Sn cable, thermal interface materials, HfO₂ panels | Phase 3 |

**Materials consumed:** Research-facility prerequisite materials (count unresolved), packaged ICs, Nb₃Sn wire, and HfO₂ dielectric. Approximately 10 candidate materials from research/endgame construction alone.

### Provisional Endgame Assembly and Facility Pathways

These are candidate construction-demand hypotheses, not approved recipes. The outputs are endgame assemblies or facilities; their item/entity classification and material demand remain for Phase 5 coverage and later catalog design.

| Candidate output | Provisional pathway | Intended role |
|---|---|---|
| Processor cluster / compute rack assembly (item/entity form unresolved) | Packaged ICs + boards + cooling and power components -> compute rack | Regional computation |
| Supercomputer facility | Compute racks + high-capacity power/cooling + network equipment -> facility | Large-scale simulation |
| Simulation cluster node | Supercomputer facility + synchronization and precision links -> network node | Distributed simulation |
| Planetary research center | Regional cluster nodes + precision optics + research infrastructure -> center | Endgame objective network |

Component quantities, satellite recipes, and mandatory Hawking Engine subcomponents are not selected; exact requirements remain open.

### Category 18 — Automation & Control Systems (~5 buildings)

| Building | Key Materials per Tier | Phase |
|---|---|---|
| PLC Controller (MTier 1–3) | T1: basic copper wiring + silicon chip controllers. T2: niobium-microalloyed shielding + tantalum capacitors. T3: packaged ICs + semiconductor-grade interconnects | Phases 2–4 |
| Precision Actuator/Servo Motor | Copper winding, tantalum bearings, precision steel gears (tool-steel from tungsten/vanadium additions) | Phase 2–3 |
| Industrial Control Network | Fiber optic cable (silica glass core), ceramic connector housings, niobium-tin signal shielding at MTier 3+ | Phases 2–4 |

**Materials consumed:** Copper, silicon chips, niobium microalloy, tantalum, tool steel, silica glass. ~6 materials. **Tantalum bearings are the subtle link — precision motors in automated plants need corrosion/erosion resistance.**

---

## Unverified Candidate Material Mentions by Category

This source summary preserves proposed material mentions and rough category tallies only. It mixes candidate, selected, and extension uses; neither its counts nor its statements establish actual consumption, production paths, or final coverage. Use the high-level demand map above for current status.

| Material Group | Categories That Consume It | Total Categories Affected |
|---|---|---|
| **Steel grades** (structural, refractory) | 1,2,3,4,5,7,8,9,10,11,12,13,14,15,16,17,18 | **17/18** — nearly universal |
| **Stainless steel** | 1,4,5,6,7,9,10,12,16 | **9** — major infrastructure consumer |
| **Copper** (refined) | 1,4,9,10,11,12,14,18 | **8** — motors, wiring, heat transfer |
| **Niobium microalloy** | 1,3,5,7,9,11,13,18 | **8** — high-strength structural + EMI shielding |
| **Tungsten carbide** | 2,3,4,12,14 | **5** — tooling wear resistance |
| **Titanium alloy** | 1,9,11,14,16 | **5** — lightweight high-strength + corrosive environments |
| **HfO₂ dielectric** | 2,4,7,9,10,12 | **6** — insulation/dielectric across infrastructure |
| **Nb₃Sn wire** (bridge product) | 2,5,7,9,11,17 | **6** — superconducting applications beyond endgame |
| **Electronic-grade polysilicon** (bridge product) | 9,10,11,12 | **4** — optics, sensors, semiconductor chain |
| **Tantalum** (capacitors + bearings) | 1,5,6,7,8,11,13,18 | **8** — corrosion-resistant electronics + precision motors |
| **PTFE/plastics** (chemical resistance) | 5,6,7,8,9,10,12,14,15,16 | **10** — one of the widest-use categories |
| **Nickel alloy** | 3,4,8,10,11,14 | **6** — corrosion/heat resistance |
| **Chrome/molybdenum alloys** | 2,3,8,9,11 | **5** — tooling + heat-resistant structural |
| **Zirconium** | 10,11 | **2** — nuclear-specific but high-volume per unit |
| **Hafnium** | 4,10,11 | **3** — neutron absorber, co-product of zirconium |
| **Graphite/purified carbon** | 4,5,10,11,16 | **5** — electrodes, moderators, refractory |
| **Boron carbide** | 10,11 | **2** — neutron absorber (nuclear-specific) |
| **Lithium compounds** | 11,13 | **2** — energy storage + fusion breeder |
| **Lead alloy** | 7,12 | **2** — electrochemical anodes + ammunition |
| **Gold** (pure) | 9,10,11 | **3** — semiconductor bonding wire, precision contacts |
| **Aluminum alloys** | 11,14 | **2** — heat exchangers, lightweight structural |
| **Beryllium** | 11 | **1** — neutron reflector (nuclear-specific) |
| **Rhenium** | 10 | **1** — tungsten ductility additive (fusion armor) |
| **Silicon** (metallurgical grade) | 9,11 | **2** — solar cells, semiconductor foundation |

---

## Candidate Material-Use Observations

The source estimated approximately 38 infrastructure material uses from a roster of about 50 candidates. That estimate is unverified and is not a normalized count or coverage result. Material placements and source/process gaps may:
- Only apply to extension mods (e.g., advanced battery chemistries beyond Li-ion)
- Serve as bridge/recoverable trace materials with no direct infrastructure use (but still have research or chemical consumer value)
- Need a creative placement before final approval

**Key findings:**

1. **Endgame and ordinary industry may use overlapping materials.** The source's ~15 and ~40 estimates are not established consumption totals; validate actual uses rather than adding materials to meet either figure.

2. **Nb₃Sn wire has candidate infrastructure consumers beyond endgame.** Selected bridge use and candidate separator, electrochemical, cleanroom, and fusion uses must be checked against their actual construction rows. Baseline fission does not require superconducting wiring under ADR-0065; niobium-microalloyed steel is not a superconducting conductor.

3. **Stainless steel appears in several candidate applications.** Neither its category count nor a universal early requirement is validated; service compatibility varies.

4. **Tantalum has a selected CPU-interconnect role and other candidate applications:** capacitors, bearings, shielding, and vessel cladding. Their number and acceptance remain open.

5. **Semiconductor infrastructure creates material demand:** Contemporary cleanroom and chipmaking capability belongs in Phase 2. Hafnium-oxide dielectric, niobium alloys, and tungsten carbide are candidate construction materials; exact equipment materials and gates remain open.

---

## Extended Catalog: Pure-Material Infrastructure-Use Validation

The following source candidates have an open infrastructure placement or a proposed use whose source/process needs validation. Gallium and germanium appear in candidate later solar-cell concepts; beryllium is an optional reflector/multiplier candidate, not a universal fission prerequisite.

| Material | Potential Infrastructure Role or Validation Need | Validation Status |
|---|---|---|
| Gallium | Validate the source/refining path for the proposed GaAs solar-cell contacts; a separate thermometer or sensor use remains optional | Medium — candidate solar use appears in Category 11; source path unverified |
| Germanium | Validate the trace-recovery path for the proposed multijunction solar-cell use; wafer testing and fiber-optic doping remain alternatives | Medium — candidate solar use appears in Category 11; source path unverified |
| Selenium / Tellurium | Candidate photovoltaic cell variants (CdTe panels) or thermoelectric applications; selected Hawking conversion is TPV, with materials open | Candidate uses and source paths require validation |
| Yttrium | Superconducting compound additive (YBCO-type research materials) | Medium — niche but connects to superconductivity lab |
| Cerium / Lanthanum | Photocatalyst components, optical glass polishing compounds | Low-Medium — plausible but may not earn dedicated infrastructure slot |
| Phosphorus / Phosphate compounds | Required feed family for the selected Phase 2 LFP battery cathode under [ADR-0039](adrs/ADR-0039-phase-2-lfp-battery-storage.md); apatite-rich phosphorite and starting-region access are selected under [ADR-0040](adrs/ADR-0040-phase-2-lfp-feed-sources-and-access.md); other polymer uses remain candidates | Source and access selected; phosphate recovery and processing route remain open |
| Boron compounds (non-B₄C forms) | Glass/ceramic manufacturing; optical fiber dopant | Medium — borosilicate glass needs boron oxide precursor |
| Magnesium | Light alloy additive (Al-Mg structural plates); Kroll process reagent for titanium reduction | Medium — already used in aluminum alloys + Ti processing |
| Beryllium | Candidate neutron reflector/multiplier | Optional use and beryl recovery require validation; not required for baseline first fission |
| Vanadium | Steel alloy additive (already counted as microalloy); redox flow battery electrolyte option | Medium — redox battery is a creative energy storage path |
| Indium | Transparent conductive film precursor (ITO coating for cleanroom optics) | Low-Medium — niche but real semiconductor application |
| Cadmium | CdTe solar cell variant; neutron-absorbing compound (replaces some boron applications) | Medium — potential extension mod candidate |

Possible trace-recovery sources include coal for Ge, copper-refining residues for Te/Se, and monazite-bearing concentrates for rare-earth candidates. Actual deposit profiles, separation routes, and consumers remain unverified; no dedicated deposit or universal coproduct is implied.
