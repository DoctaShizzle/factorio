# Project Prometheus - Components: Mechanical, Process, Structural, and Nuclear

*Status: Phase 6 working catalog; not frozen*

This section lists mechanical, structural, fluid-handling, vacuum, cryogenic, thermal-conversion,
nuclear, fusion, and first-Core mechanical components (prefix `CMP`, IDs `CMP-400` onward). It follows
the entry schema in [the catalog README](../README.md). Electrical wire, circuits, semiconductors,
PV, batteries, optics, superconducting conductors and coils, control and compute modules, and
endgame electronic assemblies are in `04-components.md` and are referenced here as `{Exact Name}`.
Ingots, alloys, ceramics, and oxide powders come from `02-refined-materials.md`; polymers, gases,
and working fluids come from `03-chemicals.md`. Most construction components are consumed by
buildings in the `BLD` sections. Fuel forms follow
[Intermediate Products](../intermediate-products.md#nuclear-materials-and-assemblies).

## Structural and construction components

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-400 | Iron gear wheel | Manufactured | VR | 1 | M | MAT-033 | Vanilla gear for belts, inserters, machines, engines, and gearboxes. | BLD-001, BLD-002, BLD-006, BLD-007, BLD-008, BLD-034, BLD-053, BLD-056, BLD-102, BLD-103, BLD-141, BLD-500, BLD-503, BLD-504, BLD-512, BLD-513, BLD-514, BLD-516, BLD-526, BLD-535, BLD-536, BLD-537, BLD-538, BLD-545, BLD-546, BLD-570, BLD-571, BLD-573, BLD-576, CMP-411, CMP-412, CMP-416, RES-001, USE-002, USE-006, USE-007, USE-008, USE-009, USE-010, USE-031, USE-048, USE-061 |
| CMP-401 | Iron stick | Manufactured | VR | 1 | M | MAT-033 | Vanilla rod for rails, poles, and refined concrete reinforcement. | BLD-529, BLD-530, BLD-533, BLD-563, BLD-564, CMP-404 |
| CMP-402 | Steel beam | Manufactured | Core | 1 | M | MAT-083 | Rolled structural section for large buildings, towers, rail structures, and heavy frames. | BLD-101, BLD-111, BLD-140, BLD-148, BLD-520, BLD-530, BLD-534, BLD-555 |
| CMP-403 | Concrete | Manufactured | VM | 1 | M | MAT-128, FEED-005, FEED-013 | Portland-cement concrete with stone aggregate; paving, foundations, shielding, and waste grout. [placeable] [ADR-0068] | BLD-078, BLD-081, BLD-154, BLD-573, CHM-133, CMP-404, CMP-470 |
| CMP-404 | Refined concrete | Manufactured | VM | 1 | M | CMP-403, CMP-401, MAT-083, FEED-013 | Reinforced paving tile for fast movement and heavy foundations. [placeable] [terminal] | BLD-101, BLD-148, BLD-151, BLD-152 |
| CMP-405 | Galvanized lattice section | Manufactured | Core | 2 | O | MAT-088 | Zinc-coated lattice for transmission towers, outdoor masts, and electric-rail catenary supports. [ADR-0073] | BLD-554, BLD-566 |
| CMP-406 | Thermal insulation panel | Manufactured | Core | 2 | M | MAT-127, MAT-083 | Clad mineral-wool panel for kilns, hot ducts, steam lines, and the Thermal Frame. | BLD-017, BLD-019, BLD-023, BLD-026, BLD-046, BLD-555, BLD-556 |
| CMP-407 | Cryogenic insulation panel | Manufactured | Core | 2 | M | MAT-036, MAT-126, CHM-077 | Multilayer aluminized film with glass-fiber spacers for cold boxes, cryostats, and magnet housings. | BLD-070, BLD-147, CMP-061, CMP-062, CMP-087, CMP-089, CMP-092, CMP-451 |
| CMP-408 | Vibration isolation mount | Manufactured | Core | 2 | M | CHM-078, MAT-083 | Damped spring-elastomer mount for precision frames, lithography tools, and metrology instruments. | BLD-113, BLD-114, BLD-115, BLD-116, BLD-126, BLD-129, BLD-138, BLD-144, BLD-148, CMP-478 |
| CMP-409 | Low density structure | Manufactured | VM | 2 | M | MAT-098, MAT-034, CHM-076 | Aluminum-alloy sandwich structure for rocket parts and advanced armor; Phase 2 because aluminum is Phase 2. [ADR-0021] | RES-006, USE-003, USE-038, USE-042, USE-046, USE-049, USE-050, USE-064, USE-065 |
| CMP-410 | Carbon fiber | Manufactured | Core | 3 | O | CHM-087 | Stabilized, carbonized PAN tow for lightweight high-stiffness Phase 3-4 structures and composite frames. | BLD-509, BLD-510 |

## Drives, bearings, and wear parts

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-411 | Electric motor | Manufactured | Core | 1 | M | MAT-033, CMP-400, CMP-001 | Wound induction motor for powered machines, pumps, compressors, and electric locomotives. [ADR-0073] | BLD-003, BLD-004, BLD-008, BLD-010, BLD-011, BLD-013, BLD-014, BLD-015, BLD-017, BLD-019, BLD-020, BLD-028, BLD-033, BLD-043, BLD-050, BLD-051, BLD-052, BLD-058, BLD-059, BLD-062, BLD-063, BLD-064, BLD-069, BLD-072, BLD-075, BLD-081, BLD-097, BLD-105, BLD-106, BLD-107, BLD-108, BLD-109, BLD-110, BLD-111, BLD-112, BLD-115, BLD-118, BLD-119, BLD-120, BLD-122, BLD-125, BLD-138, BLD-140, BLD-535, BLD-538, BLD-574, CMP-413, CMP-431, CMP-432, CMP-446, CMP-452, CMP-469 |
| CMP-412 | Engine unit | Manufactured | VR | 1 | M | MAT-083, CMP-400, CMP-422 | Vanilla combustion engine for cars, tanks, and pumps. | BLD-540, BLD-571, RES-004, USE-001, USE-002 |
| CMP-413 | Electric engine unit | Manufactured | VM | 1 | M | CMP-411, CMP-011, CHM-054 | Motor-based drive for robots and advanced equipment; uses an electric motor instead of an engine unit. | BLD-154, CMP-414, USE-037, USE-038, USE-047 |
| CMP-414 | Flying robot frame | Manufactured | VM | 2 | M | CMP-413, CMP-017, MAT-083, CMP-011 | Vanilla airframe for logistic and construction robots; moves to Phase 2 with the lead-acid battery. | BLD-527, BLD-528, RES-006 |
| CMP-415 | Rolling bearing | Manufactured | Core | 2 | M | MAT-085, MAT-094, CHM-054 | Hardened-steel bearing with bronze cage for pumps, compressors, turbines, gearboxes, and centrifuges. | BLD-010, BLD-051, BLD-106, BLD-108, BLD-110, BLD-115, BLD-125, BLD-506, CMP-416, CMP-417, CMP-431, CMP-445, CMP-448, CMP-450, CMP-455, CMP-456 |
| CMP-416 | Industrial gearbox | Manufactured | Core | 2 | M | CMP-400, MAT-085, CMP-415, CHM-054 | Heavy reduction drive for mills, kilns, crushers, expanders, and geared compressors. | BLD-003, BLD-004, BLD-009, BLD-010, BLD-017, BLD-018, BLD-042, BLD-063, BLD-074, BLD-106, BLD-108, BLD-109, BLD-112, BLD-119, CMP-432, CMP-455 |
| CMP-417 | Permanent-magnet motor | Manufactured | Core | 2 | M | MAT-087, MAT-103, CMP-001, CMP-415 | High-speed NdFeB motor for centrifuges, turbomolecular pumps, and high-tier drives. [ADR-0084] | BLD-509, CMP-445, CMP-448 |
| CMP-418 | Hydraulic cylinder | Manufactured | Core | 2 | M | MAT-084, CMP-423, CHM-054 | Linear actuator for presses, tube mills, heliostat drives, and heavy handling. | BLD-003, BLD-028, BLD-029, BLD-036, BLD-037, BLD-054, BLD-077, BLD-096, BLD-101, BLD-105, BLD-106, BLD-109, BLD-111, BLD-117, BLD-139, BLD-554 |
| CMP-419 | Grinding media | Manufactured | Core | 2 | M | MAT-085 | Forged alloy-steel balls; worn consumable in ball and rod mills. | BLD-010 |
| CMP-420 | Tungsten carbide drill bit | Manufactured | Core | 2 | M | MAT-122, MAT-083 | Carbide-insert bit for hard-rock and underground mining drills. | BLD-003, BLD-004, BLD-101 |
| CMP-421 | Tungsten carbide wear liner | Manufactured | Core | 2 | M | MAT-122, MAT-085 | Carbide-faced jaw plates and liners for hard-ore crushers, mills, and kilns. | BLD-009, BLD-010 |

## Fluid handling, sealing, and process equipment

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-422 | Pipe | Manufactured | VR | 1 | M | MAT-033 | Vanilla iron pipe; placeable fluid line and machine ingredient. [placeable] | BLD-006, BLD-007, BLD-016, BLD-020, BLD-022, BLD-023, BLD-033, BLD-034, BLD-053, BLD-055, BLD-056, BLD-057, BLD-058, BLD-069, BLD-080, BLD-154, BLD-537, BLD-538, BLD-539, BLD-540, BLD-542, BLD-544, BLD-545, BLD-546, BLD-571, CMP-412 |
| CMP-423 | Rubber seal | Manufactured | Core | 1 | M | CHM-078 | Molded SBR seal for pumps, cylinders, filters, and water and oil service. | BLD-011, BLD-072, CMP-418, CMP-427, CMP-439, CMP-446, CMP-447, CMP-453 |
| CMP-424 | Spiral-wound graphite gasket | Manufactured | Core | 2 | M | MAT-084, MAT-109 | Non-PTFE flange seal for HF, R-22, and hot service before PTFE exists. [ADR-0064] [ADR-0078] | BLD-018, BLD-025, BLD-060, BLD-062, BLD-086, CMP-430, CMP-433, CMP-434 |
| CMP-425 | PTFE seal | Manufactured | Core | 2 | M | CHM-095 | Pressed and sintered PTFE seal and gasket for corrosive, cleanroom, and nuclear service. [ADR-0064] [ADR-0085] | BLD-073, BLD-127, CMP-430, CMP-435 |
| CMP-426 | PTFE liner | Manufactured | Core | 2 | M | CHM-095 | Sintered PTFE sleeve and sheet for lined pipe, columns, and vessels. [ADR-0064] [ADR-0085] | BLD-073, BLD-094, BLD-095, BLD-099, BLD-127, BLD-136, BLD-140 |
| CMP-427 | Mechanical shaft seal | Manufactured | Core | 2 | M | MAT-120, MAT-084, CMP-423 | Silicon-carbide-faced rotating seal for pumps and compressors in hazardous service. | BLD-059, BLD-062, BLD-073, BLD-074, CMP-431, CMP-432, CMP-455, CMP-456 |
| CMP-428 | Stainless steel tube | Manufactured | Core | 2 | M | MAT-084 | Seamless tube for heat exchangers, cryogenic lines, and corrosive process piping. | BLD-067, CMP-436, CMP-474 |
| CMP-429 | Chromium-molybdenum pressure tube | Manufactured | Core | 2 | M | MAT-085 | Creep-resistant tube for steam generators, fired heaters, and reformer service. | BLD-004, BLD-054, BLD-542 |
| CMP-430 | Process valve | Manufactured | Core | 2 | M | MAT-095, MAT-084, CMP-424, CMP-425 | Brass or stainless control and isolation valve for process plant and fluid stations. | BLD-021, BLD-025, BLD-026, BLD-035, BLD-041, BLD-044, BLD-047, BLD-052, BLD-059, BLD-060, BLD-062, BLD-064, BLD-065, BLD-066, BLD-068, BLD-074, BLD-075, BLD-076, BLD-079, BLD-090, BLD-091, BLD-092, BLD-094, BLD-095, BLD-099, BLD-117, BLD-119, BLD-128, BLD-133, BLD-134, BLD-547, BLD-548 |
| CMP-431 | Centrifugal pump | Manufactured | Core | 2 | M | MAT-084, CMP-411, CMP-415, CMP-427 | Sealed process pump for acids, coolants, brines, and molten salt. | BLD-011, BLD-012, BLD-028, BLD-029, BLD-036, BLD-038, BLD-043, BLD-054, BLD-060, BLD-066, BLD-072, BLD-075, BLD-076, BLD-077, BLD-078, BLD-079, BLD-081, BLD-084, BLD-085, BLD-088, BLD-091, BLD-117, BLD-126, BLD-127, BLD-136, BLD-553, BLD-555, BLD-556 |
| CMP-432 | Centrifugal compressor | Manufactured | Core | 2 | M | MAT-085, CMP-411, CMP-416, CMP-427 | Geared compressor for air separation, refrigeration, and process gas service. | BLD-021, BLD-035, BLD-041, BLD-042, BLD-065, BLD-070, BLD-071, BLD-079, BLD-552, CMP-451 |
| CMP-433 | Pressure vessel | Manufactured | Core | 2 | M | MAT-086, CMP-424 | High-strength steel shell for reactors, columns, autoclaves, and gas storage. | BLD-029, BLD-047, BLD-054, BLD-062, BLD-074, BLD-094, BLD-146, BLD-547, BLD-548 |
| CMP-434 | Monel HF-service vessel | Manufactured | Core | 2 | M | MAT-093, CMP-424 | Nickel-copper vessel for HF, fluorine-cell, R-22, and TFE startup without PTFE. [ADR-0078] [ADR-0085] | BLD-018, BLD-060, BLD-086, BLD-094, BLD-095 |
| CMP-435 | Glass-lined steel vessel | Manufactured | Core | 2 | M | MAT-083, MAT-124, CMP-425 | Borosilicate-enameled vessel for hot acid, chloride, and high-purity chemical service. | BLD-044, BLD-059 |
| CMP-436 | Shell-and-tube heat exchanger bundle | Manufactured | Core | 2 | M | CMP-428, MAT-083 | Tube bundle for heat exchangers, condensers, evaporators, and fission steam generators. | BLD-021, BLD-035, BLD-041, BLD-061, BLD-065, BLD-066, BLD-067, BLD-068, BLD-074, BLD-079, BLD-091, BLD-092, BLD-146, BLD-151, BLD-152, BLD-542, BLD-552, BLD-553, CMP-099 |
| CMP-437 | Plate-fin heat exchanger core | Manufactured | Core | 2 | M | MAT-098 | Brazed aluminum core for cryogenic air separation, helium liquefaction, and the Thermal Frame. | BLD-070, BLD-071, CMP-089, CMP-451 |
| CMP-438 | Filter cloth | Manufactured | Core | 2 | M | CHM-077 | Polypropylene filter-press cloth; worn consumable in residue, gypsum, and leach filtration. | BLD-044, BLD-077 |
| CMP-439 | HEPA filter | Manufactured | Core | 2 | M | MAT-126, MAT-098, CMP-423 | Glass-fiber particulate filter for cleanrooms, nuclear ventilation, and domain laboratories. [ADR-0026] | BLD-044, BLD-045, BLD-087, BLD-093, BLD-094, BLD-095, BLD-096, BLD-097, BLD-099, BLD-100, BLD-114, BLD-116, BLD-120, BLD-137, BLD-140, BLD-144, BLD-547, BLD-548 |
| CMP-440 | Chlor-alkali membrane | Manufactured | Core | 2 | M | CHM-086, MAT-126 | Glass-reinforced cation-exchange membrane; worn consumable in membrane cells. [ADR-0034] | BLD-083 |
| CMP-441 | Lead-silver anode | Manufactured | Core | 2 | M | MAT-040, MAT-045 | Insoluble anode for zinc, nickel, and copper electrowinning; slowly consumed. | BLD-084 |
| CMP-442 | Nichrome heating element | Manufactured | Core | 2 | M | MAT-097, MAT-119 | Resistance heater for electric furnaces, dryers, and diffusion-pump boilers. | BLD-026, BLD-047, BLD-061, BLD-063, BLD-064, BLD-105, BLD-118, BLD-119, BLD-121, BLD-122, BLD-139, CMP-447 |
| CMP-443 | Molybdenum heating element | Manufactured | Core | 2 | M | MAT-057, MAT-119 | Hydrogen- or vacuum-furnace heater above 1200 C for pellet, carbide, and tungsten sintering. | BLD-027, BLD-048, BLD-049, BLD-050, BLD-096, BLD-100 |
| CMP-444 | High-temperature thermocouple | Manufactured | Core | 2 | M | MAT-102, MAT-106, MAT-119 | Pt-Rh or W-Re sensor in alumina sheath for furnaces, crystal growers, and kilns. | BLD-017, BLD-019, BLD-023, BLD-025, BLD-026, BLD-027, BLD-048, BLD-123, BLD-124, BLD-128, BLD-146 |
| CMP-445 | Gas centrifuge rotor assembly | Manufactured | Core | 2 | M | MAT-098, CMP-417, CMP-415 | Thin-wall aluminum-alloy rotor with motor and bearings for UF6 enrichment cascades. [ADR-0046] | BLD-090 |

## Vacuum and cryogenic equipment

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-446 | Rotary-vane vacuum pump | Manufactured | Core | 2 | M | MAT-083, CMP-411, CMP-423, CHM-055 | Oil-sealed roughing and backing pump; no semiconductor content. [ADR-0084] | BLD-027, BLD-039, BLD-040, BLD-046, BLD-047, BLD-090, BLD-120, BLD-121, BLD-122, BLD-123, BLD-124, BLD-131, BLD-132, BLD-133, BLD-134, BLD-135, BLD-143 |
| CMP-447 | Oil diffusion pump | Manufactured | Core | 2 | M | MAT-084, CMP-442, CHM-090, CMP-423 | Silicone-oil high-vacuum pump with heater; first high-vacuum stage for chipmaking. [ADR-0084] | BLD-027, BLD-040, BLD-090, BLD-130, BLD-131, BLD-132, BLD-133, BLD-135, BLD-143, BLD-144 |
| CMP-448 | Turbomolecular pump | Manufactured | Core | 3 | O | MAT-098, CMP-417, CMP-415, CMP-015 | Oil-free high-vacuum upgrade with high-speed bladed rotor. [ADR-0084] | BLD-039, BLD-093, BLD-116, BLD-137, BLD-551, BLD-559 |
| CMP-449 | Vacuum chamber | Manufactured | Core | 2 | M | MAT-084, MAT-035, MAT-125 | Stainless chamber with copper-gasket flanges and fused-silica viewports. | BLD-027, BLD-039, BLD-040, BLD-121, BLD-123, BLD-124, BLD-130, BLD-131, BLD-132, BLD-133, BLD-134, BLD-135, BLD-142, BLD-143, BLD-144, BLD-147, BLD-557, BLD-558, BLD-559 |
| CMP-450 | Cryogenic turboexpander | Manufactured | Core | 2 | M | MAT-084, MAT-098, CMP-415 | Expansion turbine providing refrigeration for air separation and gas liquefaction. | BLD-070, BLD-071, CMP-451 |
| CMP-451 | Cryogenic refrigeration module | Manufactured | Core | 2 | M | CMP-432, CMP-450, CMP-437, CMP-407, MAT-084 | Insulated cold box for liquid nitrogen, liquid helium, and Thermal Frame cooling loops. | BLD-071, BLD-092, BLD-093, BLD-551, BLD-557, BLD-558, BLD-559 |
| CMP-452 | Cryocooler | Manufactured | Core | 2 | M | MAT-084, MAT-040, CMP-411, CHM-009 | Gifford-McMahon cold head with lead regenerator for local 4 K cooling of instruments. | BLD-142, BLD-147, BLD-575, CMP-064, CMP-089, CMP-096 |

## Thermal power conversion

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-453 | Titanium plate heat exchanger | Manufactured | Core | 3 | O | MAT-099, CMP-423 | Corrosion-resistant brine exchanger heating the geothermal ORC working fluid. [ADR-0018] | BLD-553 |
| CMP-454 | Geothermal well casing | Manufactured | Core | 3 | O | MAT-086, MAT-128 | Cemented high-strength casing for geothermal production and reinjection wells. [ADR-0018] | BLD-553 |
| CMP-455 | Organic Rankine expander | Manufactured | Core | 3 | O | MAT-084, CMP-415, CMP-416, CMP-427 | Sealed isopentane expander for binary geothermal plants. [ADR-0018] | BLD-553 |
| CMP-456 | Supercritical CO2 turbine | Manufactured | Core | 3 | O | MAT-104, MAT-118, CMP-415, CMP-427 | Compact superalloy turbine with YSZ coating for Tokamak and CSP Brayton cycles. [ADR-0018] | BLD-552 |
| CMP-457 | Diffusion-bonded recuperator core | Manufactured | Core | 3 | O | MAT-104, MAT-084 | Compact high-pressure recuperator for the closed sCO2 Brayton cycle. [ADR-0018] | BLD-552 |
| CMP-458 | Heliostat mirror facet | Manufactured | Core | 3 | O | MAT-123, MAT-045, MAT-088 | Silvered glass facet on galvanized frame for CSP heliostat fields. [ADR-0018] | BLD-554, CMP-097 |
| CMP-459 | Solar receiver panel | Manufactured | Core | 3 | O | MAT-104 | Superalloy tube panel absorbing concentrated sunlight into nitrate salt. [ADR-0018] | BLD-555 |
| CMP-460 | Tungsten thermal emitter | Manufactured | Core | 4 | O | MAT-056, MAT-106 | Spectrally controlled refractory emitter feeding TPV receivers on the Hawking route. [ADR-0018] | BLD-557 |

## Fission fuel, control, and shielding

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-461 | Uranium dioxide fuel pellet | Manufactured | Core | 2 | O | MAT-129 | Pressed, sintered enriched UO2 pellet; not a reactor input until clad. [ADR-0042] [ADR-0043] [ADR-0048] | CMP-463 |
| CMP-462 | Zirconium-alloy cladding tube | Manufactured | Core | 2 | O | MAT-100 | Tube-mill Zircaloy cladding for all fission rods. [ADR-0043] [ADR-0044] | CMP-463, CMP-464, CMP-465 |
| CMP-463 | Uranium fuel rod | Manufactured | Core | 2 | O | CMP-461, CMP-462, CHM-009 | Helium-filled clad rod; uranium reactor fuel and thorium startup seed. [replaces: uranium-fuel-cell] [ADR-0043] [ADR-0056] | CMP-466, USE-046 |
| CMP-464 | Thorium blanket rod | Manufactured | Core | 2 | O | MAT-132, CMP-462, CHM-009 | Clad fertile ThO2 rod for the seed-and-blanket reactor. [ADR-0055] [ADR-0060] | CMP-467 |
| CMP-465 | Uranium-233 oxide fuel rod | Manufactured | Core | 2 | O | MAT-133, CMP-462, CHM-009 | Clad bred U-233 oxide rod returned to the thorium reactor. [ADR-0055] [ADR-0066] | CMP-467 |
| CMP-466 | Spent uranium fuel rod | Manufactured | Core | 2 | O | CMP-463 | [coproduct] of uranium reactor and thorium seed burnup; to PUREX reprocessing and cladding recovery. [replaces: depleted-uranium-fuel-cell] [ADR-0057] [ADR-0066] | CHM-128, CHM-131, MAT-134 |
| CMP-467 | Spent thorium fuel rod | Manufactured | Core | 2 | O | CMP-464, ~CMP-465 | [coproduct] of thorium reactor operation; to THOREX reprocessing and cladding recovery. [ADR-0066] | CHM-129, CHM-130, CHM-131, MAT-134 |
| CMP-468 | Hafnium absorber plate | Manufactured | Core | 2 | O | MAT-060 | Formed hafnium absorber; baseline Phase 2 neutron control. [ADR-0065] | CMP-469 |
| CMP-469 | Control rod assembly | Manufactured | Core | 2 | O | CMP-468, MAT-121, MAT-084, CMP-411 | Driven absorber assembly; hafnium baseline, boron carbide optional alternative. [ADR-0065] | BLD-547, BLD-548 |
| CMP-470 | Radiation shielding block | Manufactured | Core | 2 | O | CMP-403, MAT-040, MAT-135 | Gamma shielding from concrete and lead, or DU ceramic alternative; nuclear buildings and casks. [ADR-0063] | BLD-096, BLD-098, BLD-099, BLD-100, BLD-101, BLD-547, BLD-548 |
| CMP-471 | Borated neutron shield | Manufactured | Core | 2 | O | MAT-121, CHM-076 | Boron-carbide-loaded polyethylene slab for reactor, reprocessing, and Tokamak neutron shielding. | BLD-098, BLD-099, BLD-548, CMP-475 |

## Fusion and aneutronic components

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-472 | Lithium breeder blanket | Manufactured | Core | 3 | O | MAT-064, MAT-065, MAT-061, MAT-085 | Cr-Mo steel blanket module breeding tritium; Li-6 and beryllium are optional upgrades. [ADR-0087] | BLD-551, CHM-020 |
| CMP-474 | Divertor cassette | Manufactured | Core | 3 | O | CMP-094, MAT-084, CMP-428 | Water-cooled exhaust module carrying tungsten tiles at the plasma strike points. | BLD-551 |
| CMP-475 | Vacuum vessel sector | Manufactured | Core | 3 | O | MAT-084, CMP-471 | Double-wall stainless torus sector with in-wall neutron shielding. | BLD-551 |
| CMP-476 | Boron-11 fuel pellet | Usable | Core | 4 | O | MAT-066 | Enriched boron fuel target injected into the p-11B reactor with hydrogen. [terminal] [ADR-0080] | — |

## First-Core mechanical assemblies

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-477 | Invar flexure stage | Manufactured | Core | 2 | M | MAT-089, MAT-083 | Low-expansion flexure with fine-pitch screws; mechanical, non-semiconductor fine adjustment. [ADR-0076] | BLD-114, BLD-116, BLD-129, BLD-130, CMP-478 |
| CMP-478 | Invar calibration frame | Manufactured | Core | 2 | M | MAT-089, CMP-477, CMP-408 | Isolated Invar alignment frame for the Calibration Reference Frame and Array mounting. [ADR-0025] [ADR-0076] | CMP-088 |
| CMP-479 | Calibration-grade graphite reference | Manufactured | Core | 2 | M | MAT-112 | Machined, qualified neutron reference for the Unified Metrology Reference Array. [ADR-0079] [ADR-0081] | CMP-084 |
| CMP-480 | Barrel | Manufactured | VR | 1 | O | MAT-083 | Vanilla steel barrel for fluid transport by item logistics and cliff explosives. | USE-063 |

## Open product decisions

- **No separate thorium seed rod.** ADR-0056 gives the seed the same enrichment grade as uranium fuel, so
  the thorium reactor uses Uranium fuel rod as its startup seed. Its discharge is a Spent uranium fuel rod
  for PUREX. Add a distinct seed rod only if the seed geometry or compound later differs.
- **Bred U-233 loop.** Spent thorium fuel rod marks the U-233 rod as a `~` return input, which breaks the
  THOREX cycle. Phase 7 must balance blanket and U-233 rod discharge.
- **No steam-turbine blade set.** Infrastructure keeps the vanilla steam turbine unchanged through Phase 2,
  and the nickel superalloy is Phase 3. The superalloy is used by the sCO2 turbine, recuperator, and
  receiver instead.
- **Not listed:** crucibles (fused silica is consumed directly by MAT-069 and MAT-071), arc-furnace electrodes
  (MAT-110), catalyst cartridges (catalysts are consumed directly), fasteners, reinforced concrete
  sections, architectural glass, cryostat and cold-box shells (built from listed panels and stainless steel),
  rail bogies, a separate traction motor (Electric motor serves), a separate Söderberg paste, and
  tantalum bearings. Infrastructure mentions tantalum bearings, but this catalog does not support them.
- **Carbon fiber** has no consumer in this file. Phase 3-4 buildings (logistics hubs, Hawking structures,
  high-speed conveyors) should consume it, or it should be reconsidered with the PAN and acrylonitrile chain.
- **Beryllium copper, silicon carbide abrasives, and YSZ sensors** are left to the electrical file (contacts,
  wafer sawing, oxygen sensors). This file uses SiC for seal faces and YSZ for turbine coatings only.
- **Chlor-alkali membrane bootstrap.** The first membrane uses sulfonated-polystyrene ion-exchange resin on
  glass fiber, so chlorine does not depend on PTFE. A longer-life PTFE-reinforced membrane (an infrastructure
  T3 idea) is not listed. Revisit it as a building tier rather than as a separate consumable grade.
- **Vanilla items.** Flying robot frame uses {Battery}; the electrical file must keep a Phase 1 vanilla
  battery, or robots move to Phase 2 with LFP cells. Low density structure moves to Phase 2 because it uses
  aluminum alloy. Electric engine unit replaces its engine unit with Electric motor.
- **MAT requirement labels to revisit.** Mandatory components here use materials that 02-refined-materials.md
  marks O: niobium-microalloyed steel (Pressure vessel), brass (Process valve), aluminum alloy (Plate-fin
  core, HEPA frame, turboexpander), polypropylene (Cryogenic insulation panel), mineral wool (Thermal insulation panel), and nichrome with chromium metal (heater for
  the oil diffusion pump). Portland cement is O, and Concrete is O. Either promote these materials to M or
  give the components alternative inputs.
- **Instrument ownership.** High-temperature thermocouple and Cryocooler sit at the
  mechanical/electrical boundary. If 04-components.md defines equivalents, keep one entry and merge the other.
- **Phase 4 mechanical parts.** Only the Tungsten thermal emitter and Boron-11 fuel pellet are listed.
  p-11B confinement, direct-conversion grids, and the exergy-tap field coupler belong to the electrical or
  endgame files.
