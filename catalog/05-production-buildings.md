# Project Prometheus - Production Buildings

*Status: Phase 6 working catalog; not frozen*

This section lists production and process buildings (prefix `BLD`, IDs `BLD-001` to `BLD-499`): extraction,
ore preparation, thermal processing, smelting and reduction, glass, petroleum and chemical plant, hydrometallurgy,
electrochemistry, isotope and nuclear fuel-cycle facilities, metal forming and manufacturing, electronics, PV and
battery lines, semiconductor fabrication tools, research facilities, and the Planetary Simulation Core. It follows
the entry schema in the [catalog README](README.md) (see also the [project README](../README.md)); machine families
come from [Infrastructure](../infrastructure.md), and tiers appear only where capability changes under
[ADR-0075](../adrs/ADR-0075-capability-based-machine-family-tiering.md). Inputs list the main construction
ingredients. Logistics, rail, storage, power, defense, and utility buildings are `BLD-500` onward in
`06-logistics-power-defense.md`.

## Extraction

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-001 | Burner mining drill | Constructable | VR | 1 | M | CMP-400, MAT-033, BLD-030 | Vanilla fuel-burning drill for surface deposits. [family: Mining drill] | — |
| BLD-002 | Electric mining drill | Constructable | VR | 1 | M | CMP-011, CMP-400, MAT-033 | Vanilla drill for finite single-mineral surface deposits. [family: Mining drill] | — |
| BLD-003 | Underground deposit extractor | Constructable | Core | 2 | M | CMP-420, CMP-418, CMP-416, CMP-411, MAT-086, CMP-015 | Extracts Tier 2 underground deposits onto belts; not a transport-belt alias. [family: Mining drill] | — |
| BLD-004 | Deep borehole drill | Constructable | Core | 3 | O | CMP-420, CMP-429, CMP-416, CMP-411, CMP-016, MAT-086 | In-situ access to Tier 3 polymineral deposits with mixed mineral output. [family: Mining drill] | — |
| BLD-005 | Prospect scanner | Constructable | Core | 2 | O | CMP-015, CMP-069, CMP-054, CMP-002, MAT-083 | Radiometric and spectral survey revealing hidden deposit depth and grade; not productive. [family: Prospecting] | — |
| BLD-006 | Offshore pump | Constructable | VR | 1 | M | CMP-011, CMP-422, CMP-400 | Vanilla water intake. [family: Offshore pump] | — |
| BLD-007 | Pumpjack | Constructable | VM | 1 | M | MAT-083, CMP-400, CMP-011, CMP-422 | Vanilla oil well; modified to also pump subsurface brine wells from Phase 2. [family: Pumpjack] | — |

## Ore Preparation and Concentration

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-008 | Jaw crusher | Constructable | Core | 1 | M | MAT-083, CMP-400, CMP-411 | Crushes and washes soft ores, quartz to silica sand, and flux stone. [family: Crusher] | BLD-009 |
| BLD-009 | Hard-rock crusher | Constructable | Core | 2 | M | BLD-008, CMP-421, MAT-085, CMP-416 | Tier 2: carbide-lined crushing of hard sulfide, pegmatite, and skarn ores. [family: Crusher] | — |
| BLD-010 | Ball mill | Constructable | Core | 2 | M | CMP-419, CMP-421, CMP-416, CMP-415, CMP-411, MAT-083 | Wet grinding for flotation and leach feed; clinker, powder, and graphite spheroidizing. [family: Grinding mill] | — |
| BLD-011 | Froth flotation cell | Constructable | Core | 2 | M | MAT-084, CMP-411, CMP-431, CMP-423 | Sulfide, molybdenite, phosphate, and graphite flotation; rougher and cleaner banks are configurations. [family: Flotation] | — |
| BLD-012 | Spiral concentrator | Constructable | Core | 2 | M | MAT-126, CHM-083, MAT-083, CMP-431 | Gravity separation for cassiterite, scheelite, zircon sands, chromite, gold, and PGM minerals. [family: Gravity separator] | — |
| BLD-013 | Magnetic drum separator | Constructable | Core | 1 | O | CMP-001, MAT-033, MAT-083, CMP-411 | Low-intensity recovery of strongly magnetic magnetite. [family: Magnetic separator] | — |
| BLD-014 | High-intensity magnetic separator | Constructable | Core | 2 | M | CMP-005, MAT-087, MAT-084, CMP-411 | Tier 2: induced-roll paramagnetic separation of ilmenite, chromite, columbite, and monazite. [family: Magnetic separator] | — |
| BLD-015 | Electrostatic separator | Constructable | Core | 2 | M | CMP-008, MAT-084, MAT-119, CMP-411 | High-tension separation of conductive titanium minerals from zircon and monazite. [family: Electrostatic separator] | — |

## Thermal Processing, Carbon, and Powder Forming

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-016 | Shaft kiln | Constructable | Core | 1 | M | MAT-115, MAT-114, MAT-083, CMP-422 | Lime burning, early cement clinker, and silica-brick firing; CO2 vented. [family: Kiln] | — |
| BLD-017 | Rotary kiln | Constructable | Core | 2 | M | MAT-116, MAT-085, CMP-416, CMP-411, CMP-406, CMP-444 | Continuous 1200 C calcining: alumina, doloma, petroleum coke, spodumene, salt roasts, oxides. [family: Kiln] | — |
| BLD-018 | Hydrogen fluoride kiln | Constructable | Core | 2 | M | CMP-434, MAT-093, MAT-116, CMP-416, CMP-424 | PTFE-free fluorspar and sulfuric-acid kiln for HF with gypsum. [family: Kiln] [ADR-0085] | — |
| BLD-019 | Ceramic tunnel kiln | Constructable | Core | 2 | M | MAT-116, MAT-120, CMP-406, CMP-444, MAT-083, CMP-411 | Fires refractory bricks, sintered alumina, YSZ, and DU shielding ceramic. [family: Kiln] | — |
| BLD-020 | Hearth roaster | Constructable | Core | 1 | O | MAT-115, MAT-083, CMP-411, CMP-422 | Basic pyrite and sulfide roasting; off-gas needs separate acid or flare handling. [family: Roaster] [ADR-0035] | — |
| BLD-021 | Fluidized-bed roaster | Constructable | Core | 2 | M | MAT-116, MAT-085, CMP-432, CMP-436, CMP-430 | Tier 2: captured-SO2 roasting of sphalerite, molybdenite with rhenium scrub, and arsenopyrite. [family: Roaster] [ADR-0061] | — |
| BLD-022 | Coke oven battery | Constructable | Core | 1 | M | MAT-115, MAT-114, MAT-083, CMP-422 | Coal to coke with coal tar and coke-oven gas. [family: Coke oven] | — |
| BLD-023 | Carbon baking furnace | Constructable | Core | 2 | M | MAT-116, MAT-083, CMP-406, CMP-444, CMP-422 | Bakes pitch-bonded green carbon: anodes, electrode and graphite blanks. [family: Carbon furnace] [ADR-0081] | — |
| BLD-024 | Acheson graphitizing furnace | Constructable | Core | 2 | M | CMP-006, CMP-008, MAT-116, MAT-083 | Resistance graphitization of carbon blanks and electrodes; Acheson silicon and boron carbide. [family: Carbon furnace] [ADR-0081] | — |
| BLD-025 | Graphite purification furnace | Constructable | Core | 2 | M | MAT-084, CMP-008, CMP-430, CMP-424, CMP-444 | Chlorine halogen purification of graphite blanks; off-gas to scrubbing. [family: Carbon furnace] [ADR-0079] [ADR-0081] | — |
| BLD-026 | Controlled-atmosphere furnace | Constructable | Core | 2 | M | CMP-442, MAT-084, CMP-406, CMP-444, CMP-430, MAT-116 | Hydrogen reduction of W, Mo, Re; LFP calcining; Nb3Sn reaction; anneals; PTFE sintering. [family: Industrial furnace] [ADR-0078] | — |
| BLD-027 | Vacuum furnace | Constructable | Core | 2 | M | CMP-443, CMP-449, CMP-446, CMP-447, CMP-042, CMP-444 | Carbide sintering, tantalum degassing, vacuum brazing, later diffusion bonding. [family: Industrial furnace] [ADR-0084] | — |
| BLD-028 | Hydraulic powder press | Constructable | Core | 2 | M | CMP-418, MAT-085, MAT-083, CMP-431, CMP-411 | Non-PTFE die pressing of PTFE preforms, ceramic bodies, and carbide compacts. [family: Powder press] [ADR-0078] | BLD-029 |
| BLD-029 | Isostatic press | Constructable | Core | 2 | M | BLD-028, CMP-433, CMP-418, CMP-431, MAT-086 | Tier 2: uniform-density forming of fine-grain graphite, ceramics, targets, and carbides. [family: Powder press] [ADR-0081] | — |

## Smelting and Reduction

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-030 | Stone furnace | Constructable | VR | 1 | M | FEED-005 | Vanilla furnace for iron and copper plate, steel, and stone brick. [family: Furnace] | BLD-001, BLD-544 |
| BLD-031 | Steel furnace | Constructable | VR | 1 | O | MAT-083, MAT-114 | Vanilla furnace variant. [family: Furnace] | — |
| BLD-032 | Electric furnace | Constructable | VR | 1 | M | MAT-083, CMP-012, MAT-114 | Vanilla electric furnace; no alumina in Phase 1 build. [family: Furnace] | RES-005 |
| BLD-033 | Blast furnace | Constructable | Core | 1 | O | MAT-115, MAT-114, MAT-083, CMP-422, CMP-411 | Coke ironmaking to pig iron and slag with basic silica refractory. [family: Blast furnace] [ADR-0021] | — |
| BLD-034 | Basic oxygen converter | Constructable | Core | 1 | O | MAT-115, MAT-083, CMP-422, CMP-400 | Oxygen-blown pig iron to steel. [family: Converter] | — |
| BLD-035 | Direct reduction furnace | Constructable | Core | 2 | M | MAT-116, MAT-085, CMP-436, CMP-432, CMP-430 | Hydrogen or syngas reduction of iron ore to DRI. [family: Direct reduction furnace] | — |
| BLD-036 | Electric arc furnace | Constructable | Core | 2 | M | CMP-008, CMP-006, MAT-116, MAT-085, CMP-418, CMP-431 | Steel and alloy steels from DRI, scrap, ferroalloys; tin and titania-slag smelting. [family: Electric arc furnace] | — |
| BLD-037 | Submerged-arc furnace | Constructable | Core | 2 | M | CMP-008, CMP-006, MAT-116, MAT-109, MAT-085, CMP-418 | Carbothermic metallurgical silicon, ferrosilicon, and ferrochrome; CO to flare. [family: Submerged-arc furnace] [ADR-0033] | — |
| BLD-038 | Induction furnace | Constructable | Core | 2 | M | CMP-049, CMP-006, MAT-116, MAT-084, CMP-431 | Clean alloy melting: Invar, Monel, mu-metal, nichrome, bronze, brass, solder, Al and PGM alloys. [family: Induction furnace] | BLD-039 |
| BLD-039 | Vacuum induction melting furnace | Constructable | Core | 3 | O | BLD-038, CMP-449, CMP-448, CMP-446, CMP-042, MAT-117 | Vacuum melting of nickel superalloy, NbTi, and titanium alloy. [family: Vacuum melting furnace] | — |
| BLD-040 | Electron-beam melting furnace | Constructable | Core | 2 | M | CMP-449, CMP-447, CMP-446, CMP-042, CMP-008, MAT-056, MAT-035 | Electron-beam refining of niobium and tantalum; Zr and Hf consolidation. [family: Vacuum melting furnace] [ADR-0062] [ADR-0084] | — |
| BLD-041 | Sulfide smelting furnace | Constructable | Core | 2 | M | MAT-116, MAT-085, CMP-432, CMP-436, CMP-430 | Matte smelting of Cu and Ni concentrates and lead bullion smelting; SO2 captured. [family: Smelting furnace] [ADR-0083] | — |
| BLD-042 | Matte converter | Constructable | Core | 2 | M | MAT-116, MAT-085, CMP-432, CMP-416 | Peirce-Smith converting of copper matte to blister and nickel matte upgrading. [family: Converter] | — |
| BLD-043 | Lead refining kettle | Constructable | Core | 2 | M | MAT-083, MAT-115, CMP-411, CMP-431 | Parkes desilvering and softening: lead ingot, silver crust, and antimony. [family: Refining kettle] [ADR-0085] | — |
| BLD-044 | Precious-metal refinery | Constructable | Core | 2 | M | CMP-435, MAT-124, CMP-430, CMP-438, CMP-439 | Chlorination refining of slimes and PGM concentrate to Ag, Au, Pt, Pd, Rh. [family: Precious-metal refinery] | — |
| BLD-045 | Aluminothermic reduction vessel | Constructable | Core | 2 | M | MAT-116, MAT-083, CMP-439 | Thermite reduction for chromium, niobium, and ferroniobium. [family: Metallothermic reactor] | — |
| BLD-046 | Pidgeon retort furnace | Constructable | Core | 2 | M | MAT-084, MAT-116, CMP-446, CMP-406 | Silicothermic vacuum reduction of calcined dolomite to magnesium. [family: Metallothermic reactor] [ADR-0086] | — |
| BLD-047 | Kroll reduction reactor | Constructable | Core | 2 | M | MAT-084, CMP-433, CMP-446, CMP-442, CMP-430 | Mg reduction of Zr, Hf, later Ti chlorides with vacuum distillation; inert Ta, B, Nd, Be reductions. [family: Metallothermic reactor] [ADR-0086] | — |

## Glass and Mineral Fiber

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-048 | Float glass furnace | Constructable | Core | 2 | M | MAT-117, MAT-116, MAT-041, CMP-443, MAT-083, CMP-444 | AZS-lined melter with tin bath for soda-lime and borosilicate glass. [family: Glass furnace] [ADR-0082] | — |
| BLD-049 | Silica fusion furnace | Constructable | Core | 2 | M | CMP-008, CMP-443, MAT-109, MAT-117 | Electric fusion of quartz to fused silica blanks, tubes, and crucibles. [family: Glass furnace] | — |
| BLD-050 | Glass fiber drawing line | Constructable | Core | 2 | M | MAT-102, MAT-117, CMP-443, CMP-411 | Platinum-rhodium bushing drawing of E-glass fiber. [family: Fiber line] | — |
| BLD-051 | Mineral wool spinner | Constructable | Core | 2 | M | MAT-116, CMP-411, CMP-415, MAT-083 | Melts slag and rock and spins mineral wool; slag sink. [family: Fiber line] | — |
| BLD-052 | Optical fiber draw tower | Constructable | Core | 2 | M | MAT-084, MAT-109, CMP-041, CMP-411, CMP-430 | Chloride vapor-deposited preforms drawn and coated into optical fiber. [family: Fiber line] | — |

## Petroleum and Chemical Plant

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-053 | Oil refinery | Constructable | VR | 1 | M | MAT-083, CMP-400, MAT-114, CMP-011, CMP-422 | Vanilla refinery running single-crude distillation and lubricant cuts. [family: Oil refinery] [ADR-0003] | — |
| BLD-054 | Delayed coker | Constructable | Core | 2 | M | MAT-085, CMP-429, CMP-433, CMP-418, CMP-431 | Residue coking to needle petroleum coke with gas and distillate. [family: Oil refinery] [ADR-0081] | — |
| BLD-055 | Steam cracker | Constructable | Core | 1 | M | MAT-083, MAT-115, CMP-422, CMP-011 | Cracks naphtha and light gas to ethylene, propylene, butadiene, and aromatics. [family: Cracking furnace] | — |
| BLD-056 | Chemical plant | Constructable | VR | 1 | M | MAT-083, CMP-400, CMP-011, CMP-422 | Vanilla general reactor for mild and moderate chemistry. [family: Chemical reactor] | — |
| BLD-057 | Steam reformer | Constructable | Core | 1 | M | MAT-083, MAT-115, CMP-422, CMP-011 | Fuel gas and steam to syngas; shift to hydrogen and CO2. [family: Reformer] | — |
| BLD-058 | Fixed-bed catalytic reactor | Constructable | Core | 1 | M | MAT-083, CMP-422, CMP-011, CMP-411 | Catalyst-bed service: ammonia, Ostwald, contact acid, methanol, Claus, deoxo. [family: Catalytic reactor] | — |
| BLD-059 | Glass-lined batch reactor | Constructable | Core | 2 | M | CMP-435, CMP-411, CMP-430, CMP-427, MAT-083 | Corrosive fine chemistry: photoresist, TMAH, epoxy intermediates, dopant and MOCVD precursors. [family: Chemical reactor] | — |
| BLD-060 | Fluorochemical reactor | Constructable | Core | 2 | M | CMP-434, MAT-093, CMP-424, CMP-430, CMP-431 | PTFE-free HF service: R-22 with SbCl5, NF3, BF3, LiPF6, fluoride salts. [family: Chemical reactor] [ADR-0085] | — |
| BLD-061 | TFE pyrolysis furnace | Constructable | Core | 2 | M | MAT-093, CMP-442, MAT-116, CMP-436 | R-22 pyrolysis to tetrafluoroethylene with HCl recovery. [family: Cracking furnace] [ADR-0085] | — |
| BLD-062 | Polymerization reactor | Constructable | Core | 2 | M | MAT-084, CMP-433, CMP-427, CMP-424, CMP-411, CMP-430 | Non-PTFE-built reactor: PTFE suspension, PP, PVC, EVA, epoxy, PAN, resin beads. [family: Polymerization reactor] [ADR-0064] | — |
| BLD-063 | Polymer extruder | Constructable | Core | 2 | M | MAT-085, CMP-442, CMP-416, CMP-411 | Melt extrusion of separator film, encapsulant film, cable jacket, and pellets. [family: Polymer extruder] | — |
| BLD-064 | Carbon fiber line | Constructable | Core | 3 | O | CMP-442, MAT-084, CMP-411, CMP-430, CMP-016 | PAN spinning, oxidative stabilization, and carbonization. [family: Fiber line] | — |
| BLD-065 | Fluidized-bed reactor | Constructable | Core | 2 | M | MAT-085, MAT-116, CMP-432, CMP-430, CMP-436 | Carbochlorination, silicon hydrochlorination to TCS, direct-process silanes, STC hydrogenation. [family: Fluidized-bed reactor] [ADR-0086] | — |
| BLD-066 | Distillation column | Constructable | Core | 2 | M | MAT-084, CMP-436, CMP-431, CMP-430 | Fractionation of coal tar, chlorosilanes, fluorocarbons, solvents, and aromatics. [family: Distillation column] | BLD-067 |
| BLD-067 | Chlorosilane purification column | Constructable | Core | 2 | M | BLD-066, MAT-125, MAT-084, CMP-428, CMP-436 | Electronic-grade trichlorosilane purification with high-purity internals. [family: Distillation column] [ADR-0032] | — |
| BLD-068 | Siemens deposition reactor | Constructable | Core | 2 | M | MAT-084, CMP-008, CMP-436, CMP-430, MAT-109 | Hydrogen reduction of TCS on hot rods to polysilicon; HCl and STC recycled. [family: Siemens reactor] [ADR-0032] | — |
| BLD-069 | Air separation unit | Constructable | Core | 1 | M | MAT-083, CMP-411, CMP-422, CMP-011 | Gaseous oxygen and nitrogen from air. [family: Air separation] | BLD-070 |
| BLD-070 | Cryogenic air separation plant | Constructable | Core | 2 | M | BLD-069, CMP-437, CMP-450, CMP-432, CMP-407, MAT-127 | Tier 2: argon column, liquid nitrogen, and cryogenic Ar-N2 mixture. [family: Air separation] [ADR-0022] | — |
| BLD-071 | Helium liquefaction plant | Constructable | Core | 2 | M | CMP-451, CMP-450, CMP-437, CMP-432, MAT-084 | Cryogenic helium recovery from fuel gas and liquefaction to 4 K. [family: Cryogenic plant] | — |

## Hydrometallurgy, Separation, and Disposal

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-072 | Rubber-lined leach tank | Constructable | Core | 2 | M | MAT-083, CMP-423, CMP-411, CMP-431 | Dilute acid, caustic, and cyanide leaching: zinc, uranium, phosphate, beryl, gold, monazite, spodumene. [family: Leach tank] | BLD-073 |
| BLD-073 | PTFE-lined leach reactor | Constructable | Core | 2 | M | BLD-072, CMP-426, MAT-084, CMP-425, CMP-427 | Tier 2: HF and hot concentrated acid digestion of Nb-Ta ores and UMG silicon. [family: Leach tank] | — |
| BLD-074 | Pressure leach autoclave | Constructable | Core | 2 | M | CMP-433, MAT-084, CMP-416, CMP-427, CMP-430, CMP-436 | Bayer digestion, nickel-matte pressure leach, and scheelite soda digestion. [family: Autoclave] | — |
| BLD-075 | Solvent extraction mixer-settler | Constructable | Core | 2 | M | MAT-084, CMP-431, CMP-430, CMP-411 | Zr/Hf, U, Th, Nb/Ta, rare-earth, and indium solvent extraction with recycled solvent. [family: Solvent extraction] [ADR-0086] | — |
| BLD-076 | Ion exchange column | Constructable | Core | 2 | M | MAT-084, CMP-430, CMP-431, MAT-124 | Deionized water, perrhenate, uranium, and gallium recovery on resin beds. [family: Ion exchange] | — |
| BLD-077 | Filter press | Constructable | Core | 2 | M | CMP-438, MAT-083, CMP-418, CMP-431 | Precipitation-filtration recipes and residue dewatering for leach circuits. [family: Filter press] | — |
| BLD-078 | Solar evaporation pond | Constructable | Core | 2 | M | CMP-403, CHM-076, CMP-431 | Brine concentration to lithium brine and salt; slow, low-power. [family: Evaporator] [ADR-0040] | — |
| BLD-079 | Forced-circulation crystallizer | Constructable | Core | 2 | M | MAT-084, CMP-436, CMP-431, CMP-432, CMP-430 | Crystallizes KCl, K2TaF7, APT, copper sulfate, and battery lithium carbonate. [family: Evaporator] | — |
| BLD-080 | Gas flare stack | Constructable | Core | 1 | M | MAT-083, CMP-422, MAT-115 | Powered, polluting disposal of surplus gases. [family: Disposal] [ADR-0035] | — |
| BLD-081 | Liquid effluent clarifier | Constructable | Core | 2 | M | CMP-403, MAT-083, CMP-431, CMP-411 | Powered, polluting disposal of non-nuclear liquid effluents. [family: Disposal] [ADR-0035] | — |

## Electrochemical Processing

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-082 | Hall-Heroult reduction cell | Constructable | Core | 2 | M | MAT-109, MAT-116, CMP-006, CMP-008, MAT-083 | Alumina in cryolite to aluminum, consuming prebaked anodes. [family: Electrolysis cell] [ADR-0021] | — |
| BLD-083 | Chlor-alkali membrane cell | Constructable | Core | 2 | M | CMP-440, MAT-037, MAT-047, MAT-084, CMP-006, CMP-008 | NaCl or KCl brine to chlorine, hydroxide, and hydrogen. [family: Electrolysis cell] [ADR-0034] | — |
| BLD-084 | Electrowinning tankhouse | Constructable | Core | 2 | M | CMP-441, MAT-084, CHM-080, CMP-006, CMP-008, CMP-431 | Electrowins zinc, nickel, cobalt, and gallium from purified solution. [family: Electrolysis cell] [ADR-0083] | — |
| BLD-085 | Copper electrorefinery | Constructable | Core | 2 | M | MAT-084, CHM-080, CMP-006, CMP-008, CMP-431 | Refines copper anodes to cathode with anode-slime coproduct. [family: Electrolysis cell] [ADR-0029] | — |
| BLD-086 | Fluorine electrolysis cell | Constructable | Core | 2 | M | MAT-093, CMP-434, MAT-109, CMP-006, CMP-008, CMP-424 | KF-HF electrolysis to fluorine and hydrogen. [family: Electrolysis cell] | — |
| BLD-087 | Molten-salt electrolysis cell | Constructable | Core | 2 | M | MAT-116, MAT-109, MAT-084, CMP-006, CMP-008, CMP-439 | MgCl2 recycle to Mg and chlorine; neodymium; later lithium metal. [family: Electrolysis cell] [ADR-0086] | — |
| BLD-088 | Alkaline water electrolyzer | Constructable | Core | 2 | M | MAT-037, MAT-084, CMP-006, CMP-008, CMP-431 | Electrolytic cascade enrichment of deuterium-enriched water; hydrogen coproduct. [family: Water electrolyzer] [ADR-0022] | BLD-089 |
| BLD-089 | AEM water electrolyzer | Constructable | Core | 3 | O | BLD-088, CHM-086, MAT-037, CMP-049 | Tier 2: fusion-grade deuterium and hydrogen gas. [family: Water electrolyzer] [ADR-0087] | — |

## Isotope Separation and Nuclear Fuel Cycle

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-090 | Gas centrifuge cascade | Constructable | Core | 2 | M | CMP-445, CMP-446, CMP-447, MAT-084, CMP-049, CMP-430 | UF6 enrichment with tails; later silicon-28 enrichment. [replaces: centrifuge] [family: Centrifuge] [ADR-0046] | — |
| BLD-091 | Lithium isotope separation column | Constructable | Core | 3 | O | MAT-084, CMP-431, CMP-430, CMP-436 | Chromatographic lithium-6 enrichment for breeder upgrade. [family: Isotope separation] [ADR-0087] | — |
| BLD-092 | Boron isotope exchange column | Constructable | Core | 4 | O | MAT-084, CMP-436, CMP-451, CMP-430 | Exchange distillation of BF3 to boron-11 enrichment. [family: Isotope separation] [ADR-0080] | — |
| BLD-093 | Tritium extraction plant | Constructable | Core | 3 | O | MAT-048, CMP-451, CMP-448, MAT-084, CMP-439 | Palladium-membrane and cryogenic recovery of bred tritium and deuterium. [family: Isotope separation] [ADR-0087] | — |
| BLD-094 | Uranium conversion plant | Constructable | Core | 2 | O | CMP-434, MAT-093, CMP-426, CMP-439, CMP-430, CMP-433 | Uranyl nitrate to oxide, UF4, and UF6; uses recovered HF. [family: Nuclear process plant] [ADR-0048] | — |
| BLD-095 | Uranium reconversion and deconversion plant | Constructable | Core | 2 | O | CMP-434, MAT-093, CMP-426, CMP-439, CMP-430 | Enriched UF6 to UO2; depleted UF6 to oxide and recovered HF. [family: Nuclear process plant] [ADR-0053] [ADR-0054] | — |
| BLD-096 | Fuel pellet line | Constructable | Core | 2 | O | CMP-418, MAT-085, CMP-443, CMP-439, CMP-470 | Presses and hydrogen-sinters UO2 and ThO2 pellets. [family: Fuel fabrication] [ADR-0043] | — |
| BLD-097 | Fuel rod assembly line | Constructable | Core | 2 | O | MAT-083, CMP-016, CMP-411, CMP-439 | Item-fed loading, welding, and helium leak testing of uranium and thorium rods. [family: Fuel fabrication] [ADR-0043] [ADR-0065] | BLD-098 |
| BLD-098 | Remote fuel fabrication cell | Constructable | Core | 2 | O | BLD-097, CMP-470, CMP-471, CMP-016 | Tier 2: shielded remote fabrication of gamma-active U-233 oxide rods. [family: Fuel fabrication] [ADR-0055] | — |
| BLD-099 | Spent fuel reprocessing plant | Constructable | Core | 2 | O | CMP-470, CMP-471, MAT-084, CMP-426, CMP-439, CMP-430, CMP-016 | Shielded PUREX and THOREX recovery of U, Th, U-233, cladding, and raffinate. [family: Nuclear process plant] [ADR-0057] [ADR-0066] | — |
| BLD-100 | Waste vitrification plant | Constructable | Core | 2 | O | CMP-443, CMP-470, MAT-117, CMP-439, CMP-016 | Vitrifies raffinate and grouts DU oxide and cladding rejects into packages. [family: Nuclear process plant] [ADR-0068] | — |
| BLD-101 | Deep geological disposal facility | Constructable | Core | 2 | O | CMP-404, CMP-420, CMP-402, CMP-418, CMP-470 | Continuous, powered, slightly polluting disposal of conditioned packages; no storage cap. [family: Disposal] [ADR-0068] | — |

## Manufacturing and Metal Forming

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-102 | Assembling machine 1 | Constructable | VR | 1 | M | CMP-011, CMP-400, MAT-033 | Vanilla assembler. [family: Assembling machine] | BLD-103 |
| BLD-103 | Assembling machine 2 | Constructable | VR | 1 | M | MAT-083, CMP-011, CMP-400, BLD-102 | Vanilla assembler with fluid recipes. [family: Assembling machine] | BLD-104 |
| BLD-104 | Assembling machine 3 | Constructable | VR | 1 | O | USE-052, BLD-103 | Vanilla assembler variant. [family: Assembling machine] | — |
| BLD-105 | Foundry | Constructable | Core | 2 | M | MAT-116, CMP-411, CMP-418, MAT-083, CMP-442 | Sand and centrifugal casting: pump and valve bodies, mill liners, anodes, grinding balls. [family: Foundry] | — |
| BLD-106 | Rolling mill | Constructable | Core | 2 | M | CMP-416, CMP-415, CMP-418, MAT-085, CMP-411 | Sheet, strip, and foil: electrical steel, stainless, copper strip, Hf plate, Nb and Ta sheet. [family: Rolling mill] | — |
| BLD-107 | Hot-dip galvanizing line | Constructable | Core | 2 | O | MAT-083, MAT-116, CMP-411 | Zinc coating of steel strip and sections. [family: Coating line] | — |
| BLD-108 | Wire drawing machine | Constructable | Core | 2 | M | MAT-122, CMP-416, CMP-415, CMP-411, MAT-083 | Fine and composite wire: magnet, bond, Nb3Sn bronze-route, NbTi, W-Re, contact wire. [family: Wire drawing] [ADR-0062] | — |
| BLD-109 | Seamless tube mill | Constructable | Core | 2 | M | MAT-085, CMP-416, CMP-418, MAT-122, CMP-411 | Pierces and draws stainless, Cr-Mo, and zirconium-alloy cladding tube. [family: Tube mill] [ADR-0043] | — |
| BLD-110 | CNC machining center | Constructable | Core | 2 | M | MAT-122, CMP-415, CMP-411, CMP-016, MAT-083 | Precision machining of bearings, valves, rotors, targets, and graphite references. [family: Machine tool] [ADR-0081] | — |
| BLD-111 | Heavy fabrication shop | Constructable | Core | 2 | M | CMP-402, CMP-418, MAT-083, CMP-008, CMP-411 | Coded welding, forming, and pressure testing of vessels, exchangers, and chambers. [family: Fabrication shop] | — |
| BLD-112 | Coil winding machine | Constructable | Core | 2 | M | CMP-411, CMP-416, MAT-083, CMP-015 | Motor, transformer, and Phase 2 Nb3Sn magnet coils. [family: Coil winder] | BLD-113 |
| BLD-113 | Superconducting coil winding machine | Constructable | Core | 3 | O | BLD-112, MAT-084, CMP-016, CMP-408 | Tier 2: large-bore cryogenic-grade NbTi and precision confinement coils. [family: Coil winder] | — |
| BLD-114 | Precision instrument assembly bay | Constructable | Core | 2 | M | CMP-408, CMP-477, CMP-439, CMP-055, MAT-084 | Vibration-isolated assembly of instruments, reference zones, Array, and Core modules. [family: Precision assembly] [ADR-0076] | — |
| BLD-115 | Optical polishing machine | Constructable | Core | 2 | M | CMP-408, CMP-415, CMP-411, MAT-089 | Grinding and ceria polishing of lenses, mirrors, and photomask blanks. [family: Optics fabrication] | BLD-116 |
| BLD-116 | Ultra-precision optics station | Constructable | Core | 4 | O | BLD-115, CMP-408, CMP-477, CMP-439, CMP-448, CMP-016 | Tier 2: diamond turning and figuring of endgame optical concentrator elements. [family: Optics fabrication] | — |

## Electronics, Battery, and PV Lines

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-117 | PCB fabrication line | Constructable | Core | 2 | M | CMP-418, CMP-431, MAT-084, CMP-430, CMP-016 | Laminate pressing, drilling, ferric-chloride etching, and plating of boards. [family: PCB line] | — |
| BLD-118 | SMT assembly line | Constructable | Core | 2 | M | CMP-016, CMP-411, CMP-055, CMP-442, MAT-084 | Pick-and-place and reflow for controllers, blades, inverters, and transceivers. [family: Electronics assembly] | — |
| BLD-119 | Electrode coating line | Constructable | Core | 2 | O | CMP-442, CMP-416, CMP-411, MAT-084, CMP-430 | Slurry coating and calendering of LFP cathodes and graphite anodes. [family: Battery line] [ADR-0039] | — |
| BLD-120 | Battery cell assembly line | Constructable | Core | 2 | O | CMP-016, CMP-411, MAT-084, CMP-446, CMP-439 | Dry-room stacking, electrolyte filling, and formation of LFP cells. [family: Battery line] [ADR-0039] | — |
| BLD-121 | Solar cell processing line | Constructable | Core | 2 | M | CMP-449, CMP-446, MAT-125, CMP-442, CMP-016 | Texturing, POCl3 diffusion, nitride coating, and silver contacts for solar cells. [family: PV line] [ADR-0082] | — |
| BLD-122 | PV module laminator | Constructable | Core | 2 | M | CMP-442, CMP-446, MAT-083, CMP-411 | Vacuum lamination of cells, EVA, glass, and backsheet into modules. [family: PV line] [ADR-0082] | — |

## Semiconductor Fabrication

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-123 | Czochralski crystal puller | Constructable | Core | 2 | M | CMP-449, CMP-446, MAT-109, CMP-444, CMP-016 | Monocrystalline silicon boules; encapsulated GaAs crystal growth. [family: Crystal grower] [ADR-0027] | — |
| BLD-124 | Directional solidification furnace | Constructable | Core | 2 | M | MAT-109, CMP-449, CMP-446, CMP-444 | Casts multicrystalline silicon ingots from UMG silicon. [family: Crystal grower] [ADR-0082] | — |
| BLD-125 | Multi-wire wafer saw | Constructable | Core | 2 | M | MAT-122, CMP-415, CMP-411, CMP-016, MAT-084 | Slices boules and cast ingots into wafers. [family: Wafer saw] | — |
| BLD-126 | Chemical-mechanical polisher | Constructable | Core | 2 | M | CMP-408, CMP-431, CMP-016, MAT-084 | Wafer polishing and damascene planarization. [family: CMP polisher] [ADR-0027] | — |
| BLD-127 | Wet bench | Constructable | Core | 2 | M | CMP-426, CMP-425, CMP-431, MAT-084, CMP-016 | Cleaning, HF etch, resist develop and strip; built after PTFE bootstrap. [family: Wet process station] [ADR-0064] | — |
| BLD-128 | Thermal diffusion furnace | Constructable | Core | 2 | M | MAT-125, MAT-120, CMP-444, CMP-430, CMP-016 | Oxidation, dopant diffusion, and anneal in fused-silica tubes. [family: Thermal process furnace] | — |
| BLD-129 | ArF lithography scanner | Constructable | Core | 2 | M | CMP-051, CMP-050, CMP-477, CMP-408, CMP-041, CMP-016 | Contemporary deep-UV patterning with resist coat-develop track. [family: Lithography] [ADR-0026] | — |
| BLD-130 | Electron-beam mask writer | Constructable | Core | 2 | M | CMP-073, CMP-449, CMP-447, CMP-005, CMP-477, CMP-016 | Writes chromium-on-fused-silica photomasks. [family: Lithography] [ADR-0084] | — |
| BLD-131 | Plasma etcher | Constructable | Core | 2 | M | CMP-449, CMP-447, CMP-446, CMP-008, CMP-042, MAT-119 | Anisotropic NF3 and chlorine plasma etch and chamber clean. [family: Plasma process tool] [ADR-0084] | — |
| BLD-132 | Ion implanter | Constructable | Core | 2 | M | CMP-449, CMP-447, CMP-446, CMP-008, CMP-005 | Mass-analyzed dopant implantation from BF3 and phosphorus sources. [family: Ion implanter] | — |
| BLD-133 | CVD reactor | Constructable | Core | 2 | M | CMP-449, CMP-446, CMP-447, MAT-109, CMP-042, CMP-430 | Low-pressure and plasma CVD of oxide, nitride, and tungsten films. [family: Deposition tool] [ADR-0084] | BLD-137 |
| BLD-134 | Atomic layer deposition reactor | Constructable | Core | 2 | M | CMP-449, CMP-446, CMP-430, CMP-042, CMP-016 | HfO2 high-k dielectric from hafnium tetrachloride. [family: Deposition tool] [ADR-0022] | — |
| BLD-135 | Sputter deposition system | Constructable | Core | 2 | M | CMP-449, CMP-447, CMP-446, CMP-042, CMP-008, CMP-005 | Magnetron TaN barrier, copper seed, niobium and contact films. [family: Deposition tool] [ADR-0084] | — |
| BLD-136 | Copper electroplating tool | Constructable | Core | 2 | M | CMP-426, CMP-431, MAT-084, CMP-006, CMP-016 | Damascene copper fill from copper sulfate electrolyte. [family: Wet process station] [ADR-0027] | — |
| BLD-137 | MOCVD reactor | Constructable | Core | 4 | O | BLD-133, CMP-448, CMP-439, CMP-016 | Tier 2: III-V epitaxy for TPV cells with arsine scrubbing. [family: Deposition tool] [ADR-0018] | — |
| BLD-138 | Wafer probe and dicing station | Constructable | Core | 2 | M | CMP-055, CMP-016, CMP-408, CMP-411 | Wafer test, inspection, and dicing into dies. [family: Back-end assembly] | — |
| BLD-139 | Semiconductor packaging line | Constructable | Core | 2 | M | CMP-016, CMP-055, CMP-442, CMP-418, MAT-122 | Die attach, wire bond or flip chip, and molding of packaged chips and modules. [family: Back-end assembly] [ADR-0028] | — |
| BLD-140 | Cleanroom air-handling plant | Constructable | Core | 2 | M | CMP-439, CMP-411, CMP-426, MAT-084, CMP-016, CMP-402 | Filtered cleanroom environment for front-end tools; exact mechanic open. [family: Cleanroom] [ADR-0026] | — |

## Research and Endgame Facilities

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| BLD-141 | Lab | Constructable | VM | 1 | M | CMP-011, CMP-400, BLD-500 | Vanilla lab; also accepts domain packs alongside conventional packs in Phase 2. [family: Lab] | — |
| BLD-142 | Superconductivity Research Lab | Constructable | Core | 2 | M | CMP-062, CMP-452, CMP-043, CMP-449, CMP-016, MAT-084 | Produces Superconductivity domain packs; bridge: electronic-grade polysilicon. [family: Superconductivity Research Lab] [ADR-0022] | — |
| BLD-143 | Plasma Confinement Facility | Constructable | Core | 2 | M | CMP-059, CMP-449, CMP-447, CMP-446, CMP-054, CMP-008 | Produces Plasma Confinement domain packs; bridge: Nb3Sn wire. [family: Plasma Confinement Facility] [ADR-0022] | — |
| BLD-144 | Nanofabrication Laboratory | Constructable | Core | 2 | M | CMP-439, CMP-055, CMP-449, CMP-447, CMP-408, MAT-084 | Produces Nanofabrication domain packs; bridge: HfO2 dielectric. [family: Nanofabrication Laboratory] [ADR-0022] | — |
| BLD-145 | Isotope Separation and Calibration Lab | Constructable | Core | 2 | M | MAT-040, CMP-069, CMP-076, MAT-084, CMP-016 | Produces Isotope/Calibration domain packs; bridge: D2O; ordinary lead shielding. [family: Isotope Separation and Calibration Lab] [ADR-0022] | — |
| BLD-146 | Reaction Dynamics Facility | Constructable | Core | 2 | M | CMP-433, MAT-085, CMP-436, CMP-054, CMP-444, CMP-016 | Produces Reaction Dynamics domain packs; bridge: rhenium catalyst. [family: Reaction Dynamics Facility] [ADR-0022] | — |
| BLD-147 | Quantum States Laboratory | Constructable | Core | 2 | M | CMP-062, CMP-452, CMP-407, MAT-136, CMP-449, CMP-016 | Produces Quantum States domain packs; bridge: cryogenic Ar-N2 mixture. [family: Quantum States Laboratory] [ADR-0022] | — |
| BLD-148 | Planetary Simulation Core | Constructable | Core | 2 | M | CMP-088, CMP-089, CMP-090, CMP-016, CMP-404, CMP-402, CMP-408 | First Core activation with mounted Array; ends Phase 2. [family: Planetary Simulation Core] [ADR-0017] [ADR-0025] [ADR-0076] | BLD-149 |
| BLD-149 | Planetary Simulation Core Level 2 | Constructable | Core | 3 | M | BLD-148, CMP-091, CMP-092, CMP-067 | Upgrade: SFQ enhancement, memory expansion, faster satellite bus. [family: Planetary Simulation Core] [ADR-0025] | BLD-150 |
| BLD-150 | Planetary Simulation Core Level 3 | Constructable | Core | 3 | M | BLD-149, CMP-093 | Upgrade: multi-domain synthesis; hosts the information-based model and the First Population run, the final milestone. [family: Planetary Simulation Core] [ADR-0009] [ADR-0090] | — |
| BLD-151 | Compute campus node | Constructable | Core | 3 | M | CMP-090, CMP-091, CMP-436, CMP-404 | Satellite adding processor capacity over the integration bus; at least one is required, and more speed First Population growth. [family: Simulation satellite] [ADR-0091] | — |
| BLD-152 | Memory archive module | Constructable | Core | 3 | M | CMP-067, CMP-091, CMP-436, CMP-404 | Satellite storing model states and results; at least one is required, and more speed First Population growth. [family: Simulation satellite] [ADR-0091] | — |
| BLD-153 | Regional observation facility | Constructable | Core | 3 | M | CMP-078, CMP-054, CMP-053, CMP-016 | Satellite that produces the model datasets and submits them to the calibration frame; required. [family: Simulation satellite] [ADR-0091] | — |
| BLD-154 | Rocket silo | Constructable | VR | 3 | M | CMP-403, MAT-083, CMP-413, CMP-422, CMP-015 | Vanilla launch facility for the orbital survey satellite; no second victory. [family: Rocket silo] [ADR-0090] | — |

## Open product decisions

- Ore preparation has no crushed- or ground-ore intermediates in `02`; crusher, mill, and separator recipes either
  form concentrate chains directly or Phase 7 must add ground-ore intermediates. Cone crusher, screens, jigs, washers,
  rotary dryer, sinter strand, cupola, spray dryer, rubber mill, injection molding, fiber layup, and tailings or
  sludge recovery units were deliberately not cataloged (no distinct product or capability yet).
- Electrostatic separation and solvent extraction are placed in Phase 2 (Infrastructure lists Phase 3 candidates)
  because zircon concentrate, Zr/Hf separation, and Nb/Ta separation are Phase 2 mandatory.
- Chlor-alkali anodes use platinum-coated nickel and stainless rather than titanium DSA, because titanium is Phase 3.
- Gas flare stack, liquid effluent clarifier, and the nuclear disposal chain are listed here as process/waste
  buildings; confirm `06` does not duplicate them.
- Tritium extraction is treated as a fuel-processing building; the Tokamak itself is in `06`. Confirm the split.
- Gas centrifuge cascade is Req M because Phase 3 silicon-28 enrichment is mandatory, although uranium
  enrichment is optional.
- Deep borehole drill (Phase 3) and Tier 3 polymineral deposit access; open-pit excavator not cataloged.
- Cleanroom represented as an air-handling plant serving adjacent tools; the cleanliness mechanic is open.
- Core Level 2/3 modeled as upgrade entities consuming the previous level; compute, memory, and observation satellites are required for the First Population run (ADR-0091).
- Rocket silo is a mandatory Phase 3 vanilla-replaced building that launches the orbital survey satellite (ADR-0090).
- Domain-lab construction bills are illustrative; bridge products are consumed by pack recipes in `08`.
