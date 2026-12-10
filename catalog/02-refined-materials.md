# Project Prometheus - Refined Materials

*Status: Phase 6 working catalog; not frozen*

This section lists concentrates, metallurgical intermediates, metals, oxides used as materials,
alloys, carbon materials, silicon grades, ceramics, refractories, glass, cement, and nuclear
oxide powders. It follows the entry schema in [the catalog README](../README.md). Reagents,
acids, gases, chlorides, fluorides, salts, polymers, and fuels are in `03-chemicals.md` and are
referenced as `{Exact Name}`. Ingots, boules, and powders are listed here. Wafers, pellets,
rods, wire, and machined artifacts are components. Process routes follow
[Minerals and Refining](../minerals-and-refining.md) and the ADRs cited in each row.

## Prepared minerals and concentrates

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-001 | Silica sand | Refined | Core | 1 | M | FEED-007 | Crushed and washed quartz for silica brick, glass, cement, smelting flux, and silicon carbide. | CMP-010, MAT-022, MAT-023, MAT-115, MAT-116, MAT-120, MAT-123, MAT-124, MAT-126, MAT-128 |
| MAT-002 | Copper concentrate | Refined | Core | 2 | O | FEED-017, CHM-111 | Chalcopyrite flotation concentrate for matte smelting. | MAT-022 |
| MAT-003 | Nickel concentrate | Refined | Core | 2 | M | FEED-023, CHM-111 | Pentlandite flotation concentrate carrying Cu, Co, and PGM values. [ADR-0083] | MAT-023 |
| MAT-004 | Zinc concentrate | Refined | Core | 2 | M | FEED-021, CHM-111 | Sphalerite flotation concentrate for roast-leach-electrowin; roast SO2 goes to {Sulfuric acid}. | MAT-030, MAT-039 |
| MAT-005 | Lead concentrate | Refined | Core | 2 | M | FEED-022, CHM-111 | Galena flotation concentrate for lead smelting. | MAT-024 |
| MAT-006 | Cassiterite concentrate | Refined | Core | 2 | M | FEED-027 | Gravity tin concentrate for tin smelting. [ADR-0062] | MAT-031, MAT-041 |
| MAT-007 | Columbite-tantalite concentrate | Refined | Core | 2 | M | FEED-028, MAT-031 | Columbite-tantalite concentrate, upgraded with Nb-Ta from tin slag. [ADR-0029] [ADR-0062] | CHM-117 |
| MAT-008 | Scheelite concentrate | Refined | Core | 2 | M | FEED-029 | Gravity and flotation tungsten concentrate. | MAT-026 |
| MAT-009 | Molybdenite concentrate | Refined | Core | 2 | M | FEED-030, CHM-111 | Rhenium-bearing MoS2 flotation concentrate. [ADR-0061] | CHM-120, MAT-077 |
| MAT-010 | Zircon concentrate | Refined | Core | 2 | M | FEED-032 | Gravity, magnetic, and electrostatic zircon concentrate for carbochlorination to {Mixed zirconium-hafnium tetrachloride}. [ADR-0044] [ADR-0086] | CHM-013, CHM-097, CHM-113 |
| MAT-011 | Fluorspar concentrate | Refined | Core | 2 | M | FEED-034 | Acid-grade fluorspar for {Hydrogen fluoride} in a rotary kiln. [ADR-0049] [ADR-0085] | CHM-030 |
| MAT-012 | Phosphate rock concentrate | Refined | Core | 2 | M | FEED-035 | Beneficiated phosphorite for wet-process {Phosphoric acid} (LFP). [ADR-0040] | CHM-029 |
| MAT-013 | Spodumene concentrate | Refined | Core | 2 | O | FEED-036 | Roasted and acid-leached to {Lithium carbonate}; alternative to brine lithium. [ADR-0040] | CHM-040 |
| MAT-014 | Monazite concentrate | Refined | Core | 2 | M | FEED-042 | Caustic-cracked to thorium dioxide with rare-earth concentrate coproduct. [ADR-0060] | CHM-129, CHM-132, MAT-015, RES-029 |
| MAT-015 | Rare-earth concentrate | Refined | Core | 2 | M | FEED-041, MAT-014 | Mixed rare-earth oxides from bastnaesite or monazite cracking. [coproduct] to solvent-extraction separation | MAT-079, MAT-080, MAT-081, MAT-082 |
| MAT-016 | Flake graphite concentrate | Refined | Core | 2 | O | FEED-033 | Flotation-upgraded natural flake; optional battery-graphite feed. [ADR-0081] | MAT-113 |
| MAT-017 | Uranium concentrate | Refined | Core | 2 | O | FEED-043, CHM-024 | Yellowcake (U3O8 reference) from acid leach and solvent extraction; feeds {Uranium hexafluoride}. [ADR-0048] [ADR-0050] | CHM-122 |
| MAT-018 | Platinum-group metal concentrate | Refined | Core | 2 | M | FEED-024, MAT-023, MAT-029 | PGM concentrate from cooperite, nickel-matte residue, and anode slime. | MAT-047, MAT-048, MAT-049 |
| MAT-019 | Beryllium hydroxide | Refined | Core | 2 | O | FEED-044, CHM-024 | Sulfate-route beryl extract for beryllium metal. | MAT-061 |

## Metallurgical intermediates and process residues

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-020 | Pig iron | Refined | Core | 1 | O | FEED-001, FEED-002, MAT-107, FEED-008 | Blast-furnace iron; higher-yield steel feed than plate melting; slag coproduct. | MAT-083 |
| MAT-021 | Direct-reduced iron | Refined | Core | 2 | M | FEED-001, FEED-002, CHM-012 | Hydrogen-reduced sponge iron; low-carbon charge for electrical steel. | MAT-087 |
| MAT-022 | Blister copper | Refined | Core | 2 | O | MAT-002, MAT-001, CHM-003 | Matte smelting and converting product; SO2 goes to {Sulfuric acid}; slag coproduct. | MAT-029, MAT-035 |
| MAT-023 | Nickel matte | Refined | Core | 2 | M | MAT-003, MAT-001, MAT-107 | Ni-Cu-Co sulfide matte; SO2 goes to {Sulfuric acid}; slag coproduct. [ADR-0083] | MAT-018, MAT-035, MAT-037, MAT-038 |
| MAT-024 | Lead bullion | Refined | Core | 2 | M | MAT-005, MAT-107, MAT-030 | Impure lead carrying silver and antimony; refined by desilvering and softening. | MAT-040, MAT-045, MAT-050 |
| MAT-025 | Titania slag | Refined | Core | 3 | O | FEED-031, MAT-107 | Electric-smelted ilmenite slag for {Titanium tetrachloride}; iron leaves as pig iron. | CHM-116 |
| MAT-026 | Ammonium paratungstate | Refined | Core | 2 | M | MAT-008, CHM-032, CHM-025 | Purified tungsten intermediate (APT) for tungsten powder. | MAT-056 |
| MAT-027 | Calcined dolomite | Refined | Core | 2 | M | FEED-009 | Doloma for Pidgeon magnesium reduction; CO2 leaves as a gas. [ADR-0086] | MAT-042 |
| MAT-028 | Slag | Refined | Core | 1 | M | FEED-001, MAT-107, FEED-008 | Silicate slag from blast furnace, matte, tin, and ferroalloy smelting. [coproduct] to Portland cement, mineral wool, and {Landfill} | MAT-127, MAT-128, USE-062 |
| MAT-029 | Anode slime | Refined | Core | 2 | M | MAT-034, MAT-022 | Copper-electrorefining residue. [coproduct] to silver, gold, and PGM recovery | MAT-018, MAT-045, MAT-046 |
| MAT-030 | Zinc leach residue | Refined | Core | 2 | M | MAT-004, CHM-024 | Lead-silver-indium residue. [coproduct] to lead bullion smelting and indium recovery | MAT-024, MAT-053 |
| MAT-031 | Tin slag | Refined | Core | 2 | M | MAT-006, MAT-107 | Nb-Ta-rich tin-smelting slag. [coproduct] to niobium-tantalum concentrate | MAT-007 |
| MAT-032 | Bauxite residue | Refined | Core | 2 | M | FEED-026, CHM-035 | Red mud from Bayer digestion. [coproduct] to Portland cement (iron corrective) and {Landfill} | MAT-128, USE-062 |

## Base and structural metals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-033 | Iron plate | Refined | VM | 1 | M | FEED-001, FEED-002 | Vanilla iron plate smelted from hematite or magnetite. | BLD-001, BLD-002, BLD-013, BLD-102, BLD-500, BLD-501, BLD-502, BLD-512, BLD-513, BLD-514, BLD-515, BLD-518, BLD-531, BLD-532, BLD-533, BLD-536, BLD-539, BLD-543, BLD-545, BLD-570, BLD-576, BLD-577, BLD-582, BLD-583, BLD-584, CHM-043, CHM-046, CMP-011, CMP-400, CMP-401, CMP-411, CMP-422, MAT-083, MAT-089, MAT-090, MAT-092, MAT-100, MAT-103, MAT-136, USE-001, USE-005, USE-006, USE-007, USE-008, USE-011, USE-016, USE-021, USE-026, USE-034 |
| MAT-034 | Copper plate | Refined | VM | 1 | M | FEED-003 | Vanilla copper plate smelted from malachite; also electrorefining anode feed. | BLD-541, BLD-546, BLD-564, BLD-570, CHM-047, CMP-001, CMP-003, CMP-004, CMP-068, CMP-069, CMP-409, MAT-029, MAT-035, MAT-095, RES-001, RES-022, USE-005, USE-006, USE-007, USE-009, USE-012, USE-015, USE-016, USE-017, USE-035 |
| MAT-035 | Copper cathode | Refined | Core | 2 | M | MAT-034, MAT-022, MAT-023, CHM-024 | Electrorefined high-purity copper for CPU interconnect, wire, and alloys. [ADR-0029] | BLD-040, CMP-005, CMP-006, CMP-013, CMP-020, CMP-025, CMP-034, CMP-035, CMP-036, CMP-046, CMP-048, CMP-057, CMP-058, CMP-061, CMP-075, CMP-094, CMP-095, CMP-449, MAT-093, MAT-094, MAT-096, MAT-101 |
| MAT-036 | Aluminum ingot | Refined | Core | 2 | M | MAT-073, MAT-111, CHM-045 | Hall-Heroult aluminum; Phase 2 or later only. [ADR-0021] | BLD-549, BLD-550, CMP-007, CMP-020, CMP-021, CMP-031, CMP-032, CMP-045, CMP-046, CMP-047, CMP-048, CMP-049, CMP-054, CMP-079, CMP-407, MAT-044, MAT-054, MAT-092, MAT-098, MAT-099, MAT-104 |
| MAT-037 | Nickel ingot | Refined | Core | 2 | M | MAT-023, CHM-024 | Refined nickel from matte leach and electrowinning. [ADR-0083] | BLD-083, BLD-088, BLD-089, MAT-084, MAT-089, MAT-093, MAT-097, MAT-104, MAT-136, USE-015, USE-020 |
| MAT-038 | Cobalt powder | Refined | Core | 2 | M | MAT-023, CHM-024 | Cobalt from nickel-matte refining. [coproduct] to tungsten carbide binder and superalloy [ADR-0083] | MAT-104, MAT-122 |
| MAT-039 | Zinc ingot | Refined | Core | 2 | M | MAT-004, CHM-024 | Electrowon zinc for silver desilvering, galvanizing, and brass. | MAT-045, MAT-088, MAT-095 |
| MAT-040 | Lead ingot | Refined | Core | 2 | M | MAT-024, CHM-035 | Softened lead for ordinary radiation shielding, solder-free sheathing, and ballast. | BLD-145, CMP-017, CMP-441, CMP-452, CMP-470, RES-008 |
| MAT-041 | Tin ingot | Refined | Core | 2 | M | MAT-006, MAT-107 | Smelted tin for Nb3Sn, bronze, solder, and Zircaloy. [ADR-0062] | BLD-048, CMP-035, CMP-046, CMP-048, CMP-057, MAT-094, MAT-096, MAT-100 |
| MAT-042 | Magnesium | Refined | Core | 2 | M | MAT-027, MAT-090, ~CHM-044 | Pidgeon makeup and MgCl2-electrolysis recycle magnesium; Kroll and metallothermic reductant. [ADR-0086] | CHM-044, MAT-043, MAT-055, MAT-059, MAT-060, MAT-061, MAT-062, MAT-098, USE-013 |
| MAT-043 | Titanium sponge | Refined | Core | 3 | O | CHM-116, MAT-042 | Kroll titanium (Phase 3, following {Titanium tetrachloride}) for alloys and corrosion-resistant heat exchangers. | MAT-099, MAT-105 |
| MAT-044 | Chromium metal | Refined | Core | 2 | M | FEED-025, MAT-036, CHM-038 | Aluminothermic chromium for nichrome and superalloys. | CMP-023, MAT-097, MAT-104 |

## Specialty, precious, and minor metals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-045 | Silver ingot | Refined | Core | 2 | M | MAT-024, MAT-039, MAT-029 | Parkes-desilvered and slime silver for PV contact paste, solder, and mirrors. [ADR-0082] | CMP-010, CMP-045, CMP-047, CMP-098, CMP-441, CMP-458, MAT-096 |
| MAT-046 | Gold ingot | Refined | Core | 2 | M | MAT-029, FEED-020, FEED-019, CHM-034, CHM-048 | Chlorination-refined gold for bond wire, contacts, and plating. | RES-024 |
| MAT-047 | Platinum | Refined | Core | 2 | M | MAT-018, CHM-032, CHM-034 | Catalysts, thermocouples, and electrodes. | BLD-083, CMP-043, MAT-102 |
| MAT-048 | Palladium | Refined | Core | 2 | M | MAT-018, CHM-032, CHM-034 | Hydrogen-isotope purification membranes and catalysts. [coproduct] of PGM refining | BLD-093, RES-039 |
| MAT-049 | Rhodium | Refined | Core | 2 | M | MAT-018, CHM-032, CHM-034 | Alloying metal for platinum-rhodium. [coproduct] of PGM refining | MAT-102 |
| MAT-050 | Antimony | Refined | Core | 2 | M | MAT-024, CHM-035 | Recovered by lead softening; feeds {Antimony pentachloride} for R-22. [ADR-0085] | CHM-092 |
| MAT-051 | Arsenic | Refined | Core | 2 | M | FEED-019, MAT-107 | Dopant source for {Arsine} and Phase 4 III-V TPV cells. | CHM-107, CMP-033 |
| MAT-052 | Gallium | Refined | Core | 2 | M | FEED-026, CHM-035 | Recovered from Bayer digestion liquor; III-V semiconductors and Phase 4 TPV cells. | CHM-105, CMP-033 |
| MAT-053 | Indium | Refined | Core | 2 | O | MAT-030, CHM-032 | Recovered from zinc residue; indium bumps, ITO, and Phase 4 TPV cells. | CHM-106 |
| MAT-054 | Niobium ingot | Refined | Core | 2 | M | MAT-076, MAT-036 | Aluminothermic, electron-beam-refined niobium for Nb3Sn, NbTi, and SFQ films. [ADR-0062] | CMP-032, CMP-057, CMP-063, CMP-072, CMP-100, MAT-105 |
| MAT-055 | Tantalum powder | Refined | Core | 2 | M | CHM-118, MAT-042 | Metallothermically reduced capacitor-grade tantalum; also sputter-target feed for TaN barriers. [ADR-0028] [ADR-0029] | CMP-009, CMP-026 |
| MAT-056 | Tungsten powder | Refined | Core | 2 | M | MAT-026, CHM-012 | Hydrogen-reduced tungsten for carbide, contacts, filaments, and fusion armor tiles. | BLD-040, BLD-575, CMP-042, CMP-069, CMP-073, CMP-075, CMP-076, CMP-094, CMP-103, CMP-460, MAT-106, MAT-122, USE-015, USE-020 |
| MAT-057 | Molybdenum powder | Refined | Core | 2 | M | MAT-077, CHM-012 | Molybdenum for sputter targets, heating elements, and glass-melt electrodes. | CMP-443, MAT-136 |
| MAT-058 | Rhenium powder | Refined | Core | 2 | M | CHM-120, CHM-012 | Rhenium metal for superalloys and W-Re thermocouples. | MAT-104, MAT-106 |
| MAT-059 | Zirconium sponge | Refined | Core | 2 | M | CHM-114, MAT-042 | Kroll zirconium for cladding alloy; MgCl2 returns to electrolysis. [ADR-0045] [ADR-0086] | CMP-074, MAT-100 |
| MAT-060 | Hafnium sponge | Refined | Core | 2 | O | CHM-115, MAT-042 | Kroll hafnium metal stock for absorber forming. [ADR-0065] [ADR-0086] | CMP-468 |
| MAT-061 | Beryllium metal | Refined | Core | 2 | O | MAT-019, CHM-030, MAT-042 | Optional reflector and neutron-multiplier metal; beryllium copper. | CMP-472, MAT-101 |
| MAT-062 | Amorphous boron | Refined | Core | 2 | M | FEED-040, CHM-024, MAT-042 | Magnesium-reduced boron for NdFeB and boron dopant chemistry. | CMP-073, MAT-103 |
| MAT-063 | Neodymium metal | Refined | Core | 2 | M | MAT-081, CHM-030 | Fluoride-reduced neodymium for permanent-magnet alloy. | MAT-103 |
| MAT-064 | Lithium metal | Refined | Core | 3 | M | CHM-042, CHM-032 | Molten-chloride electrolysis lithium for Tokamak breeder blankets. [ADR-0087] | CMP-472 |
| MAT-065 | Lithium-6-enriched lithium | Refined | Core | 3 | M | CHM-021, CHM-032 | Optional breeding-efficiency upgrade reduced from Li-6 carbonate. [ADR-0087] | CMP-472, RES-034 |
| MAT-066 | Boron-11-enriched boron | Refined | Core | 4 | O | CHM-022, CHM-012 | Fuel boron for aneutronic p-11B fusion. [ADR-0080] | CMP-476 |

## Silicon grades

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-067 | Metallurgical silicon | Refined | Core | 2 | M | FEED-007, MAT-107, MAT-110 | Submerged-arc silicon shared by CPU, PV, and aluminum alloy; CO goes to flare. [ADR-0033] [ADR-0035] | CHM-089, CHM-096, CHM-097, MAT-068, MAT-098 |
| MAT-068 | Upgraded metallurgical silicon | Refined | Core | 2 | M | MAT-067, MAT-072, CHM-032 | Slag- and acid-refined UMG silicon for first-tier PV. [ADR-0082] | MAT-069 |
| MAT-069 | Multicrystalline silicon ingot | Refined | Core | 2 | M | MAT-068, MAT-125 | Directionally solidified cast ingot sawn into PV wafers. [ADR-0082] | CMP-044 |
| MAT-070 | Electronic-grade polysilicon | Refined | Core | 2 | M | CHM-096, CHM-012 | Siemens-deposited polysilicon; Superconductivity bridge and CZ feed; HCl recycles. [ADR-0022] [ADR-0032] | CMP-080, CMP-081, MAT-071, RES-009 |
| MAT-071 | Monocrystalline silicon boule | Refined | Core | 2 | M | MAT-070, MAT-125, CHM-007 | Czochralski boule consuming fused-silica crucibles; sliced into CPU wafers and later mono PV. [ADR-0027] [ADR-0082] | CMP-022 |

## Oxides and mineral compounds

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-072 | Quicklime | Refined | Core | 1 | M | FEED-008 | Calcined lime for silica brick, flux, glass, and slaked lime; CO2 leaves as a gas. | CHM-039, MAT-068, MAT-115, MAT-123, MAT-126 |
| MAT-073 | Alumina | Refined | Core | 2 | M | FEED-026, CHM-035 | Bayer-digested, calcined alumina for aluminum, refractories, ceramics, and catalyst supports. [ADR-0021] | CHM-045, CHM-121, CMP-065, CMP-071, MAT-036, MAT-116, MAT-117, MAT-119, MAT-124, MAT-126 |
| MAT-074 | Zirconia | Refined | Core | 2 | M | CHM-114 | ZrO2 from the zirconium stream; sink for surplus Zr when cladding demand is low. [ADR-0086] | MAT-117, MAT-118 |
| MAT-075 | Hafnium oxide powder | Refined | Core | 2 | M | CHM-115 | Separated HfO2 feeding {Hafnium-oxide dielectric} precursors. [ADR-0022] [ADR-0086] | CMP-024 |
| MAT-076 | Niobium pentoxide | Refined | Core | 2 | M | CHM-119, CHM-025 | Ammonia-precipitated, calcined niobium oxide for niobium metal and ferroniobium. | MAT-054, MAT-092 |
| MAT-077 | Molybdenum trioxide | Refined | Core | 2 | M | MAT-009 | Roasted technical moly oxide added to Cr-Mo steel; SO2 goes to {Sulfuric acid}. | MAT-057, MAT-085 |
| MAT-078 | Vanadium pentoxide | Refined | Core | 2 | O | FEED-002, CHM-038 | Salt-roast vanadium for the sulfuric-acid contact catalyst and titanium alloy. | MAT-099 |
| MAT-079 | Cerium oxide | Refined | Core | 2 | M | MAT-015, CHM-032 | Polishing powder for optics and {CMP polishing slurry}. | CMP-050 |
| MAT-080 | Lanthanum oxide | Refined | Core | 2 | M | MAT-015, CHM-032 | [coproduct] of rare-earth separation; to cracking-catalyst and optical-glass dopant use | CMP-073 |
| MAT-081 | Neodymium oxide | Refined | Core | 2 | M | MAT-015, CHM-032 | NdPr oxide for neodymium metal. | MAT-063 |
| MAT-082 | Yttrium oxide | Refined | Core | 2 | O | MAT-015, CHM-032 | [coproduct] heavy rare-earth fraction; to yttria-stabilized zirconia | MAT-118 |

## Alloys

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-083 | Steel plate | Refined | VM | 1 | M | MAT-033, MAT-020 | Vanilla steel from plate melting or pig-iron refining. | BLD-005, BLD-007, BLD-008, BLD-010, BLD-012, BLD-013, BLD-016, BLD-019, BLD-020, BLD-022, BLD-023, BLD-024, BLD-028, BLD-031, BLD-032, BLD-033, BLD-034, BLD-043, BLD-045, BLD-048, BLD-051, BLD-053, BLD-055, BLD-056, BLD-057, BLD-058, BLD-059, BLD-069, BLD-072, BLD-077, BLD-080, BLD-081, BLD-082, BLD-097, BLD-103, BLD-105, BLD-107, BLD-108, BLD-110, BLD-111, BLD-112, BLD-122, BLD-154, BLD-519, BLD-520, BLD-526, BLD-529, BLD-533, BLD-535, BLD-536, BLD-537, BLD-538, BLD-540, BLD-541, BLD-542, BLD-543, BLD-547, BLD-549, BLD-550, BLD-560, BLD-561, BLD-563, BLD-564, BLD-565, BLD-568, BLD-569, BLD-571, BLD-572, BLD-573, BLD-585, CHM-133, CMP-004, CMP-008, CMP-016, CMP-055, CMP-402, CMP-404, CMP-406, CMP-408, CMP-412, CMP-414, CMP-420, CMP-435, CMP-436, CMP-446, CMP-477, CMP-480, MAT-084, MAT-085, MAT-086, MAT-087, MAT-088, USE-001, USE-002, USE-009, USE-010, USE-012, USE-013, USE-014, USE-017, USE-018, USE-019, USE-024, USE-027, USE-028, USE-029, USE-035, USE-036, USE-037, USE-039, USE-040, USE-041, USE-043, USE-045, USE-047, USE-048, USE-051 |
| MAT-084 | Stainless steel | Refined | Core | 2 | M | MAT-083, MAT-091, MAT-037 | Corrosion-resistant chemical, vacuum, cryogenic, and reactor plant metal. | BLD-011, BLD-014, BLD-015, BLD-025, BLD-026, BLD-038, BLD-046, BLD-047, BLD-052, BLD-062, BLD-064, BLD-066, BLD-067, BLD-068, BLD-071, BLD-073, BLD-074, BLD-075, BLD-076, BLD-079, BLD-083, BLD-084, BLD-085, BLD-087, BLD-088, BLD-090, BLD-091, BLD-092, BLD-093, BLD-099, BLD-113, BLD-114, BLD-117, BLD-118, BLD-119, BLD-120, BLD-125, BLD-126, BLD-127, BLD-136, BLD-140, BLD-142, BLD-144, BLD-145, BLD-534, BLD-548, BLD-555, BLD-556, CMP-042, CMP-051, CMP-059, CMP-060, CMP-061, CMP-062, CMP-071, CMP-076, CMP-089, CMP-090, CMP-418, CMP-424, CMP-427, CMP-428, CMP-430, CMP-431, CMP-447, CMP-449, CMP-450, CMP-451, CMP-452, CMP-455, CMP-457, CMP-469, CMP-474, CMP-475 |
| MAT-085 | Chromium-molybdenum steel | Refined | Core | 2 | M | MAT-083, MAT-091, MAT-077 | Creep-resistant pressure and hot-gas service steel. | BLD-009, BLD-017, BLD-021, BLD-028, BLD-035, BLD-036, BLD-037, BLD-041, BLD-042, BLD-054, BLD-063, BLD-065, BLD-096, BLD-106, BLD-109, BLD-146, BLD-506, BLD-507, BLD-574, CMP-415, CMP-416, CMP-419, CMP-421, CMP-429, CMP-432, CMP-472 |
| MAT-086 | Niobium-microalloyed steel | Refined | Core | 2 | M | MAT-083, MAT-092 | High-strength structural and pressure-part steel. | BLD-003, BLD-004, BLD-029, CMP-433, CMP-454 |
| MAT-087 | Electrical steel | Refined | Core | 2 | M | MAT-083, MAT-021, MAT-090 | Silicon steel for transformer and motor cores. | BLD-014, CMP-008, CMP-417 |
| MAT-088 | Galvanized steel | Refined | Core | 2 | O | MAT-083, MAT-039 | Zinc-coated steel for outdoor structures, masts, and catenary. | CMP-007, CMP-405, CMP-458 |
| MAT-089 | Invar | Refined | Core | 2 | M | MAT-033, MAT-037 | Low-expansion Fe-Ni alloy for the first-Core alignment frame. [ADR-0076] [ADR-0083] | BLD-115, CMP-477, CMP-478 |
| MAT-090 | Ferrosilicon | Refined | Core | 2 | M | FEED-007, MAT-033, MAT-107, MAT-110 | Submerged-arc ferroalloy; Pidgeon reductant and electrical-steel addition. | MAT-042, MAT-087 |
| MAT-091 | Ferrochrome | Refined | Core | 2 | M | FEED-025, MAT-107, MAT-110 | Submerged-arc chromium ferroalloy for stainless and Cr-Mo steels. | MAT-084, MAT-085 |
| MAT-092 | Ferroniobium | Refined | Core | 2 | M | MAT-076, MAT-036, MAT-033 | Aluminothermic ferroalloy for niobium-microalloyed steel. | MAT-086 |
| MAT-093 | Monel | Refined | Core | 2 | M | MAT-037, MAT-035 | Ni-Cu alloy for HF, R-22, and TFE startup vessels without PTFE. [ADR-0085] | BLD-018, BLD-060, BLD-061, BLD-086, BLD-094, BLD-095, CMP-434 |
| MAT-094 | Tin bronze | Refined | Core | 2 | M | MAT-035, MAT-041 | Cu-Sn bronze; Nb3Sn bronze-route matrix and bearings. [ADR-0062] | CMP-057, CMP-415 |
| MAT-095 | Brass | Refined | Core | 2 | M | MAT-034, MAT-039 | Cu-Zn alloy for fittings, valves, and cartridge cases. | CMP-430 |
| MAT-096 | Lead-free solder | Refined | Core | 2 | M | MAT-041, MAT-045, MAT-035 | Sn-Ag-Cu solder for circuit and CPU package assembly. [ADR-0027] | CMP-015, CMP-036, CMP-039 |
| MAT-097 | Nichrome | Refined | Core | 2 | M | MAT-037, MAT-044 | Ni-Cr resistance alloy for electric heaters and furnaces. | CMP-442 |
| MAT-098 | Aluminum alloy | Refined | Core | 2 | M | MAT-036, MAT-042, MAT-067 | Al-Mg-Si alloy for lightweight structures and heat exchangers. | CMP-409, CMP-437, CMP-439, CMP-445, CMP-448, CMP-450 |
| MAT-099 | Titanium alloy | Refined | Core | 3 | O | MAT-043, MAT-036, MAT-078 | Ti-6Al-4V for corrosion-resistant heat exchangers and light structures. | CMP-453 |
| MAT-100 | Zirconium alloy | Refined | Core | 2 | O | MAT-059, MAT-041, MAT-033, ~MAT-134 | Zircaloy-type cladding alloy for fuel-rod tube. [ADR-0043] [ADR-0044] | CMP-462 |
| MAT-101 | Beryllium copper | Refined | Core | 2 | O | MAT-061, MAT-035 | High-strength conductive spring alloy for contacts and non-sparking tools. | BLD-574 |
| MAT-102 | Platinum-rhodium alloy | Refined | Core | 2 | M | MAT-047, MAT-049 | Ammonia-oxidation gauze and high-temperature thermocouple alloy. | BLD-050, CMP-444 |
| MAT-103 | Neodymium-iron-boron alloy | Refined | Core | 2 | M | MAT-063, MAT-033, MAT-062 | Magnet alloy for motors and turbomolecular pumps. [ADR-0084] | CMP-417 |
| MAT-104 | Nickel superalloy | Refined | Core | 3 | O | MAT-037, MAT-044, MAT-038, MAT-058, MAT-036 | Re-bearing superalloy for sCO2 Brayton turbines and hot sections. [ADR-0018] | CMP-456, CMP-457, CMP-459 |
| MAT-105 | Niobium-titanium alloy | Refined | Core | 3 | O | MAT-054, MAT-043 | Ductile superconductor alloy for Tokamak poloidal-field conductors. | CMP-058 |
| MAT-106 | Tungsten-rhenium alloy | Refined | Core | 2 | M | MAT-056, MAT-058 | W-Re wire stock for high-temperature thermocouples and furnace sensors. | CMP-444, CMP-460 |

## Carbon materials

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-107 | Coke | Refined | Core | 1 | M | FEED-004 | Metallurgical coke; {Coal tar} and coke-oven {Fuel gas} are chemical coproducts. | CHM-013, MAT-020, MAT-023, MAT-024, MAT-025, MAT-028, MAT-031, MAT-041, MAT-051, MAT-067, MAT-090, MAT-091 |
| MAT-108 | Petroleum coke | Refined | Core | 2 | M | CHM-053 | Delayed-coking needle coke for graphite, anodes, SiC, and B4C. [ADR-0081] | CHM-103, CHM-113, CHM-116, MAT-109, MAT-111, MAT-120, MAT-121, MAT-122 |
| MAT-109 | Synthetic graphite | Refined | Core | 2 | M | MAT-108, CHM-057 | Formed, baked, and graphitized shared graphite. [ADR-0081] | BLD-037, BLD-049, BLD-052, BLD-068, BLD-082, BLD-086, BLD-087, BLD-123, BLD-124, BLD-133, BLD-547, CMP-424, MAT-110, MAT-112, MAT-113 |
| MAT-110 | Graphite electrode | Refined | Core | 2 | M | MAT-109, CHM-057 | Consumable arc-furnace electrode for silicon and ferroalloys. [ADR-0081] | MAT-067, MAT-090, MAT-091 |
| MAT-111 | Prebaked carbon anode | Refined | Core | 2 | M | MAT-108, CHM-057 | Consumable Hall-Heroult anode. | MAT-036 |
| MAT-112 | Purified graphite blank | Refined | Core | 2 | M | MAT-109, CHM-034 | Halogen-purified blank for {Calibration-grade graphite reference} and moderator use. [ADR-0079] [ADR-0081] | CMP-479, RES-032 |
| MAT-113 | Battery-grade graphite | Refined | Core | 2 | O | MAT-109, MAT-016 | Spheroidized, coated graphite for LFP cell anodes. [ADR-0039] [ADR-0081] | CMP-020 |

## Ceramics, refractories, glass, and construction materials

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-114 | Stone brick | Refined | VR | 1 | M | FEED-005 | Vanilla stone brick for furnaces, walls, and paving. | BLD-016, BLD-022, BLD-031, BLD-032, BLD-033, BLD-053, BLD-520, BLD-567 |
| MAT-115 | Silica brick | Refined | Core | 1 | M | MAT-001, MAT-072 | Lime-bonded silica refractory; Phase 1 basic refractory without alumina. [ADR-0021] | BLD-016, BLD-020, BLD-022, BLD-033, BLD-034, BLD-043, BLD-055, BLD-057, BLD-080 |
| MAT-116 | Alumina refractory brick | Refined | Core | 2 | M | MAT-073, MAT-001 | High-alumina refractory for Phase 2 furnaces, kilns, and electrolysis cells. [ADR-0021] | BLD-017, BLD-018, BLD-019, BLD-021, BLD-023, BLD-024, BLD-026, BLD-035, BLD-036, BLD-037, BLD-038, BLD-041, BLD-042, BLD-045, BLD-046, BLD-048, BLD-051, BLD-061, BLD-065, BLD-082, BLD-087, BLD-105, BLD-107 |
| MAT-117 | Zirconia refractory brick | Refined | Core | 2 | M | MAT-074, MAT-073 | AZS refractory for glass tanks and high-temperature furnaces; main ZrO2 sink. [ADR-0086] | BLD-039, BLD-048, BLD-049, BLD-050, BLD-100 |
| MAT-118 | Yttria-stabilized zirconia | Refined | Core | 2 | O | MAT-074, MAT-082 | Thermal-barrier coatings, oxygen sensors, and solid electrolytes. | CMP-456 |
| MAT-119 | Sintered alumina ceramic | Refined | Core | 2 | M | MAT-073 | Electrical insulators, ceramic package bodies, and wear parts. | BLD-015, BLD-131, BLD-566, CMP-036, CMP-039, CMP-071, CMP-074, CMP-076, CMP-095, CMP-102, CMP-103, CMP-442, CMP-443, CMP-444 |
| MAT-120 | Silicon carbide | Refined | Core | 2 | M | MAT-001, MAT-108 | Acheson SiC for wafer sawing, grinding, and kiln furniture. | BLD-019, BLD-128, CMP-022, CMP-044, CMP-050, CMP-427 |
| MAT-121 | Boron carbide | Refined | Core | 2 | O | FEED-040, CHM-024, MAT-108 | Optional alternative absorber and abrasive. [ADR-0065] | CMP-469, CMP-471 |
| MAT-122 | Tungsten carbide | Refined | Core | 2 | M | MAT-056, MAT-108, MAT-038 | Cobalt-bonded cemented carbide for drill bits, cutters, and dies. | BLD-108, BLD-109, BLD-110, BLD-125, BLD-139, CMP-420, CMP-421 |
| MAT-123 | Soda-lime glass | Refined | Core | 2 | M | MAT-001, CHM-038, MAT-072, FEED-009 | Float glass for PV cover glass, CSP mirrors, and windows. [ADR-0082] | CMP-046, CMP-048, CMP-458 |
| MAT-124 | Borosilicate glass | Refined | Core | 2 | M | MAT-001, FEED-040, CHM-038, MAT-073 | Labware, sight glasses, and glass-lined vessel enamel. [ADR-0085] | BLD-044, BLD-076, CHM-133, CMP-435 |
| MAT-125 | Fused silica | Refined | Core | 2 | M | FEED-007 | Electrically fused quartz for crucibles, photomask blanks, and lithography optics. | BLD-067, BLD-121, BLD-128, CMP-023, CMP-033, CMP-040, CMP-042, CMP-043, CMP-050, CMP-068, CMP-070, CMP-449, MAT-069, MAT-071 |
| MAT-126 | Glass fiber | Refined | Core | 2 | M | MAT-001, MAT-072, MAT-073 | E-glass fiber for circuit laminates and composites. | BLD-012, CMP-013, CMP-059, CMP-060, CMP-407, CMP-439, CMP-440 |
| MAT-127 | Mineral wool | Refined | Core | 2 | M | MAT-028, FEED-005 | Slag and rock wool for thermal insulation of kilns, pipes, and cold boxes. | BLD-070, CMP-406 |
| MAT-128 | Portland cement | Refined | Core | 1 | M | FEED-008, MAT-001, MAT-028, FEED-010, ~MAT-032 | Clinker cement for {Concrete}; consumes slag, gypsum, and red mud. | CMP-403, CMP-454, MAT-135 |

## Nuclear materials

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| MAT-129 | Enriched uranium dioxide | Refined | Core | 2 | O | CHM-125, CHM-012 | UO2 powder for {Uranium dioxide fuel pellet} and the thorium startup seed. [replaces: uranium-235] [ADR-0042] [ADR-0048] [ADR-0056] | CMP-461, USE-023 |
| MAT-130 | Depleted uranium oxide | Refined | Core | 2 | O | CHM-126 | Deconverted tails; HF returns as {Recovered hydrogen fluoride}; surplus goes to {Conditioned nuclear waste package}. [replaces: uranium-238] [ADR-0053] [ADR-0054] [ADR-0063] [ADR-0068] | CHM-133, MAT-135 |
| MAT-131 | Recovered uranium oxide | Refined | Core | 2 | O | CHM-128 | Denitrated reprocessed uranium returned to uranyl nitrate purification for requalification. [ADR-0057] [ADR-0066] | CHM-122 |
| MAT-132 | Thorium dioxide | Refined | Core | 2 | O | CHM-129 | Fertile ThO2 from fresh and recovered thorium for thorium blanket fuel. [ADR-0055] [ADR-0060] | CMP-464 |
| MAT-133 | Uranium-233 dioxide | Refined | Core | 2 | O | CHM-130 | Bred U-233 oxide for thorium-cycle oxide rods. [ADR-0023] [ADR-0066] | CMP-465 |
| MAT-134 | Recovered cladding metal | Refined | Core | 2 | O | CMP-466, CMP-467 | Qualified Zr-alloy scrap returned to zirconium alloy; rejects go to conditioning. [ADR-0066] [ADR-0068] | MAT-100 |
| MAT-135 | Depleted uranium shielding ceramic | Refined | Core | 2 | O | MAT-130, MAT-128 | DU-aggregate shielding for nuclear buildings and casks; ordinary shielding remains available. [ADR-0063] | CMP-470 |
| MAT-136 | Mu-metal | Refined | Core | 2 | M | MAT-037, MAT-033, MAT-057 | Hydrogen-annealed nickel-iron-molybdenum alloy for magnetic shielding of SQUIDs, Josephson circuits, and metrology modules. | BLD-147, CMP-063, CMP-064, CMP-067, CMP-091, CMP-100, RES-046 |

## Open product decisions

- **Boundary choices.** Coke, petroleum coke, synthetic graphite, quicklime, APT, and oxide
  powders are listed here. Pitch, tar, chlorides (ZrCl4, HfCl4, TiCl4, MgCl2), fluoride liquors,
  K2TaF7, niobium oxyfluoride, ammonium perrhenate, lithium salts, nitrate solutions, and
  catalysts are in the chemicals file. Inputs that resolve there use CHM IDs.
- **No Bayer liquor, boric acid, or sodium product.** Alumina and gallium take bauxite plus
  sodium hydroxide directly. Boron carbide, amorphous boron, and borosilicate take borax plus
  sulfuric acid or soda ash directly. Tantalum powder takes K2TaF7 with magnesium as the
  reductant instead of sodium. Add the intermediates only if a recipe needs them.
- **Titanium is Phase 3.** {Titanium tetrachloride} is Phase 3, so titania slag, titanium
  sponge, and titanium alloy are Phase 3. Titania slag has no consumer until TiCl4 accepts it
  alongside ilmenite.
- **Feed names used by the chemicals file.** {Apatite} in phosphoric acid should become
  Phosphate rock concentrate (MAT-012). Chemical references to {Spent uranium fuel rod} and
  {Spent thorium fuel rod} must match the components file.
- **HfO2 split.** Hafnium oxide powder is listed here. The ADR-0022 bridge
  {Hafnium-oxide dielectric} (deposition-grade precursor/film) belongs to the chemicals or
  components file.
- **Graphite artifact.** This file stops at the purified graphite blank. Machining and
  qualification into {Calibration-grade graphite reference} is a component. Reactor-moderator
  graphite reuses the purified blank instead of a separate grade.
- **Silicon forms.** Ingots and boules are listed here. PV wafers, CPU wafers, and cells are
  components. A separate solar-grade polysilicon is not listed. The later monocrystalline PV
  upgrade uses the monocrystalline boule (ADR-0082).
- **Fuel forms.** Oxide powders are listed here. Pellets, rods, seed assemblies, and
  conditioned packages are components.
- **Residue returns use `~`.** Red mud to cement, recovered cladding to Zircaloy, and MgCl2 to
  magnesium are shown as recycle inputs. Recovered thorium returns through {Thorium nitrate solution}. Red mud also needs
  {Landfill}, and slag and gypsum need it too. Landfill plus cement is a bounded but
  player-driven sink. Phase 7 must check that unequal Bayer, smelting, HF, and phosphoric-acid
  outputs are absorbed.
- **Tailings not modeled.** Concentration stages are treated as yielding only concentrate;
  gangue is abstracted. Revisit if a tailings or backfill mechanic is wanted.
- **Dropped:** manganese (no pyrolusite), cadmium, germanium, selenium, tellurium, tool steel
  (covered by tungsten carbide), separate scandium or other rare earths, and a chromite
  concentrate stage. Each lacks a distinct consumer path.
- **Optional/mandatory labels to verify.** PV (UMG, multicrystalline ingot, soda-lime glass,
  silver) and LFP graphite are marked M because the brief lists them as mandatory chains.
  Fission-only materials are O. Lithium metal is M only if the Tokamak is a mandatory Phase 3
  route. Boron-11 is O pending the ADR-0018 Phase 4 minimum.
- **Magnesium makeup.** Pidgeon reduction from calcined dolomite with ferrosilicon is chosen
  for startup and makeup. Bittern MgCl2 from brine is an alternative left to the chemicals file.
- **Ammonia timing.** APT, niobium oxide, and the chemicals-file ammonium perrhenate require {Ammonia} by early Phase 2 for the
  rhenium bridge (T2a). The chemicals file places ammonia in Phase 1, which satisfies this.
- **Pig iron and DRI** are optional yield and low-carbon routes. Steel stays reachable from
  iron plate alone in Phase 1.
- **Lanthanum consumer** is weak (a catalyst and an optical-glass dopant). Keep it as a coproduct
  only if the chemicals file adopts a lanthanum-bearing catalyst. Otherwise a bounded handling
  rule is needed.
