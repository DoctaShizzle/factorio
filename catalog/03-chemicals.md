# Project Prometheus - Product Catalog: Chemicals

*Status: Phase 6 working catalog; not frozen*

This section lists gases, water streams, acids, bases, salts, solvents, extractants, catalysts, polymers, resins, working fluids, process fuels, and nuclear process liquors (prefix `CHM`). Schema, tags, and validation rules are in the [catalog README](../README.md); process ownership stays with [Chemical Products and Processes](../chemical-processes.md). Mined feeds, refined metals, oxides, carbon, glass, and ceramics are in the `FEED` and `MAT` sections and are referenced here as `{Exact Name}`. Gas and fluid coproducts may end in powered, polluting disposal under ADR-0035; only conditioned nuclear solids use the ADR-0068 terminal route.

## Air Separation, Water, and Industrial Gases

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-001 | Steam | Refined | VR | 1 | M | FEED-013 | Boiler and heat-exchanger steam for engines, Phase 2 turbines, reforming, and cracking [ADR-0019] | CHM-011, CHM-059, CHM-060, CHM-061, CHM-068 |
| CHM-002 | Deionized water | Refined | Core | 2 | M | FEED-013, CHM-086, CHM-035, CHM-024 | Ion-exchanged water for electrolysis, wafer rinsing, reactor coolant, polymerization, and isotope enrichment | CHM-018, CHM-090, CHM-095, CHM-104, CMP-022, CMP-027 |
| CHM-003 | Oxygen | Refined | Core | 1 | M | FEED-014 | Air-separation product for reforming, sulfur burning, steelmaking, and oxidations; surplus may be vented [disposal] | CHM-011, CHM-017, CHM-023, CHM-048, CHM-065, CHM-066, CHM-071, CHM-072, CHM-079, CHM-104, CHM-109, CMP-052, MAT-022 |
| CHM-004 | Nitrogen | Refined | Core | 1 | M | FEED-014 | Air-separation product for ammonia synthesis, inert blanketing, and TaN sputtering | CHM-005, CHM-008, CHM-025, CMP-028 |
| CHM-005 | Liquid nitrogen | Refined | Core | 2 | M | CHM-004 | Cryogen for diffusion-pump cold traps, magnet precooling, and cryogenic separators | RES-043 |
| CHM-006 | Crude argon | Refined | Core | 2 | M | FEED-014 | Argon side-column draw from air separation; feeds deoxo purification | CHM-007 |
| CHM-007 | Argon | Refined | Core | 2 | M | CHM-006, CHM-012 | Deoxo-purified inert gas for sputtering, crystal growth, Kroll reduction, and welding | CHM-008, CMP-032, CMP-051, CMP-068, CMP-069, CMP-072, MAT-071 |
| CHM-008 | Cryogenic argon-nitrogen mixture | Manufactured | Core | 2 | M | CHM-007, CHM-004 | High-purity cryogenic mixture; Quantum States bridge product [ADR-0022] | CMP-086, RES-025, RES-044 |
| CHM-009 | Helium | Refined | Core | 2 | M | CHM-050 | Recovered from fuel gas by cryogenic separation; leak testing, inert purge, cryocooler charge; fusion ash may return | CHM-010, CMP-452, CMP-463, CMP-464, CMP-465 |
| CHM-010 | Liquid helium | Refined | Core | 2 | M | CHM-009 | 4 K cryogen for Nb3Sn magnets, Plasma Confinement facility, and Phase 3 Josephson/SFQ compute | RES-008, RES-016, RES-045 |
| CHM-011 | Syngas | Manufactured | Core | 1 | M | CHM-050, CHM-001, CHM-003 | Reformed CO and H2 for hydrogen, methanol, and oxo-butanol | CHM-012, CHM-014, CHM-064, CHM-112 |
| CHM-012 | Hydrogen | Manufactured | Core | 1 | M | CHM-011 | Shift-converted hydrogen; Phase 2 chlor-alkali, fluorine-cell, and D2O cascade hydrogen join this pool | CHM-007, CHM-015, CHM-017, CHM-025, CHM-032, CHM-055, CHM-069, CHM-104, CHM-107, CHM-121, CHM-123, CMP-080, MAT-021, MAT-056, MAT-057, MAT-058, MAT-066, MAT-070, MAT-129 |
| CHM-013 | Carbon monoxide | Manufactured | Core | 2 | M | FEED-007, MAT-107, MAT-010 | [coproduct] of submerged-arc silicon and carbochlorination; to methanol and acetic acid or [disposal] [ADR-0035] | CHM-064, CHM-070 |
| CHM-014 | Carbon dioxide | Manufactured | Core | 1 | M | CHM-011, FEED-008 | [coproduct] of shift and calcination; carbonate solvent, sCO2 Brayton working fluid, surplus [disposal] | BLD-552, CHM-109 |
| CHM-015 | Hydrogen sulfide | Manufactured | Core | 1 | M | FEED-012, CHM-012 | Sour gas from crude hydrotreating; Claus conversion to {Sulfur}, or flare [disposal] | CHM-134 |
| CHM-016 | Chlorination off-gas | Manufactured | Core | 2 | M | CHM-034 | [coproduct] of graphite halogen purification and chlorinator vents; scrubbed to HCl or [disposal] [ADR-0081] | CHM-032 |
| CHM-017 | Hydrogen peroxide | Manufactured | Core | 2 | M | CHM-012, CHM-003 | Anthraquinone-process oxidant for wafer cleaning, copper CMP, and iron phosphate | CHM-043, CHM-104, CMP-027 |

## Isotopes and Fusion Fuels

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-018 | Deuterium-enriched water | Manufactured | Core | 2 | M | CHM-002 | Electrolytic cascade enrichment; Isotope/Calibration bridge and Tokamak D-D startup feed [ADR-0022] [ADR-0087] | CHM-019, CMP-074, CMP-084, RES-018, RES-030, RES-039 |
| CHM-019 | Deuterium gas | Usable | Core | 3 | M | CHM-018 | Electrolysed from enriched water; Tokamak D-D startup and D-T fuel [terminal] [ADR-0087] | CHM-020, RES-041 |
| CHM-020 | Tritium | Usable | Core | 3 | O | CHM-019, CMP-472 | Bred in the lithium blanket, recovered, stored as fuel for D-T operation [terminal] [ADR-0087] | — |
| CHM-021 | Lithium-6 enriched lithium carbonate | Manufactured | Core | 3 | M | CHM-042 | Optional breeder-efficiency upgrade by chromatographic isotope separation; feeds blanket material [ADR-0087] | MAT-065 |
| CHM-022 | Boron-11 trifluoride | Manufactured | Core | 4 | O | CHM-102 | BF3 enriched in boron-11 by exchange distillation; p-11B fusion fuel precursor [ADR-0080] | MAT-066 |

## Sulfur, Nitrogen, and Mineral Acids

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-023 | Sulfur dioxide | Manufactured | Core | 1 | M | CHM-134, FEED-018, CHM-003 | Sulfur-burner gas; smelter and roaster off-gas is captured into the same stream for acid [ADR-0083] | CHM-024 |
| CHM-024 | Sulfuric acid | Manufactured | VM | 1 | M | CHM-023, FEED-013 | Contact-process acid for leaching, batteries, HF, phosphoric acid, and plating | CHM-002, CHM-029, CHM-030, CHM-040, CHM-047, CHM-086, CHM-102, CHM-117, CMP-017, MAT-017, MAT-019, MAT-030, MAT-035, MAT-037, MAT-038, MAT-039, MAT-062, MAT-121 |
| CHM-025 | Ammonia | Manufactured | Core | 1 | M | CHM-012, CHM-004 | Haber-Bosch product for nitric acid, perrhenate, NF3, developer, and cyanide | CHM-026, CHM-027, CHM-048, CHM-072, CHM-100, CHM-101, CHM-120, CMP-045, CMP-047, MAT-026, MAT-076 |
| CHM-026 | Nitric acid | Manufactured | Core | 1 | M | CHM-025, FEED-013, ~CHM-131 | Ostwald acid for explosives, Zr/Hf and uranium extraction, nitrate salt; recovered from raffinate | CHM-027, CHM-049, CHM-114, CHM-115, CHM-122, CHM-128, CHM-129, CHM-130, CHM-131 |
| CHM-027 | Ammonium nitrate | Manufactured | Core | 1 | O | CHM-025, CHM-026 | Oxidiser salt for blasting explosives | CHM-028, USE-013 |
| CHM-028 | Explosives | Manufactured | VM | 1 | O | CHM-027, CHM-053 | Ammonium nitrate and fuel-oil blasting explosive; vanilla explosives recipe modified | BLD-569, USE-014, USE-018, USE-019, USE-021, USE-022, USE-023, USE-025, USE-027, USE-063 |
| CHM-029 | Phosphoric acid | Manufactured | Core | 2 | M | MAT-012, CHM-024 | Wet-process acid; phosphogypsum coproduct to {Gypsum}; LFP, POCl3, LiPF6 [ADR-0040] | CHM-043, CHM-103, CHM-108 |
| CHM-030 | Hydrogen fluoride | Manufactured | Core | 2 | M | MAT-011, CHM-024 | Rotary-kiln HF; gypsum coproduct to {Gypsum}; R-22, fluorine, etch, Nb/Ta digestion [ADR-0085] | CHM-031, CHM-045, CHM-093, CHM-102, CHM-108, CHM-117, CHM-123, CHM-130, CMP-080, MAT-061, MAT-063 |
| CHM-031 | Fluorine | Manufactured | Core | 2 | M | CHM-030, CHM-037 | KF-HF electrolysis; hydrogen coproduct to hydrogen pool; NF3 and UF6 | CHM-101, CHM-124, CMP-051 |
| CHM-032 | Hydrogen chloride | Manufactured | Core | 2 | M | CHM-034, CHM-012, ~CHM-016, ~CHM-090, ~CHM-091, ~CHM-093, ~CHM-094, ~CHM-096 | Chlor-alkali synthesis makeup plus recovered HCl loop; trichlorosilane, methyl chloride, leaching [ADR-0034] | CHM-079, CHM-081, CHM-088, CHM-096, CHM-097, MAT-026, MAT-047, MAT-048, MAT-049, MAT-053, MAT-064, MAT-065, MAT-068, MAT-079, MAT-080, MAT-081, MAT-082 |

## Chlor-Alkali, Salts, and Bases

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-033 | Sodium chloride brine | Refined | Core | 2 | M | FEED-037, FEED-015, ~CHM-039, ~CHM-082 | Purified saturated brine for chlor-alkali; resaturated depleted brine and process brines return [ADR-0021] | CHM-034, CHM-035 |
| CHM-034 | Chlorine | Manufactured | Core | 2 | M | CHM-033, CHM-036, ~CHM-044 | Membrane-cell chlorine; HCl, carbochlorination, chloroform, graphite purification; MgCl2 electrolysis returns [ADR-0034] | CHM-016, CHM-032, CHM-046, CHM-079, CHM-082, CHM-091, CHM-092, CHM-097, CHM-103, CHM-113, CHM-114, CHM-115, CHM-116, MAT-046, MAT-047, MAT-048, MAT-049, MAT-112 |
| CHM-035 | Sodium hydroxide | Manufactured | Core | 2 | M | CHM-033 | [coproduct] of chlor-alkali; Bayer digestion, epoxy chemistry, resin regeneration, monazite digestion, cryolite, xanthate | CHM-002, CHM-045, CHM-048, CHM-049, CHM-082, CHM-083, CHM-111, CHM-129, CHM-132, CMP-010, MAT-032, MAT-040, MAT-050, MAT-052, MAT-073 |
| CHM-036 | Potassium chloride | Refined | Core | 2 | M | FEED-038 | Potash salt for KOH, potassium heptafluorotantalate crystallisation | CHM-034, CHM-037, CHM-118 |
| CHM-037 | Potassium hydroxide | Manufactured | Core | 2 | M | CHM-036 | Electrolysed from KCl, chlorine coproduct joins chlorine; fluorine-cell electrolyte, nitrate salt, AEM electrolyte | CHM-031, CHM-049 |
| CHM-038 | Soda ash | Refined | Core | 2 | M | FEED-039 | Sodium carbonate for glass batch and lithium carbonate precipitation | CHM-041, CHM-042, MAT-044, MAT-078, MAT-123, MAT-124 |
| CHM-039 | Lithium brine concentrate | Refined | Core | 2 | M | FEED-015, MAT-072 | Evaporated, magnesium-cleaned lithium chloride brine; halite and barren liquor return to NaCl brine [ADR-0040] | CHM-033, CHM-042 |
| CHM-040 | Lithium sulfate solution | Manufactured | Core | 2 | O | MAT-013, CHM-024 | Acid-roast leach of spodumene; regional alternative lithium route [ADR-0040] | CHM-041, CHM-042 |
| CHM-041 | Sodium sulfate liquor | Manufactured | Core | 2 | O | CHM-040, CHM-038 | [coproduct] of spodumene-route carbonation; Liquid Effluent Clarifier [disposal] [ADR-0035] | — |
| CHM-042 | Lithium carbonate | Manufactured | Core | 2 | M | CHM-039, CHM-038, CHM-040 | Battery-grade lithium salt for LFP cathode, LiPF6, and breeder material [ADR-0039] | CHM-021, CHM-108, CMP-018, MAT-064 |
| CHM-043 | Iron phosphate | Manufactured | Core | 2 | M | CHM-029, MAT-033, CHM-017 | Precipitated FePO4 precursor for LFP cathode powder [ADR-0039] | CMP-018 |
| CHM-044 | Magnesium chloride | Manufactured | Core | 2 | O | CHM-114, CHM-115, MAT-042 | [coproduct] of Zr and Hf Kroll reduction; electrolysed back to {Magnesium} and chlorine [ADR-0086] | CHM-034, MAT-042 |
| CHM-045 | Synthetic cryolite | Manufactured | Core | 2 | M | CHM-030, MAT-073, CHM-035 | Cryolite and aluminium fluoride bath makeup for Hall-Heroult cells | MAT-036 |
| CHM-046 | Ferric chloride etchant | Manufactured | Core | 2 | M | MAT-033, CHM-034 | Copper etchant for printed circuit boards; chlorine sink | CMP-014, RES-022 |
| CHM-047 | Copper sulfate electrolyte | Manufactured | Core | 2 | M | MAT-034, CHM-024 | Electrolyte for copper electrorefining and damascene interconnect plating [ADR-0027] | CMP-014, CMP-028 |
| CHM-048 | Sodium cyanide | Manufactured | Core | 2 | M | CHM-050, CHM-025, CHM-003, CHM-035 | Andrussow HCN neutralised with caustic; gold cyanidation leach reagent | MAT-046 |
| CHM-049 | Solar nitrate salt | Manufactured | Core | 3 | O | CHM-026, CHM-035, CHM-037 | Sodium/potassium nitrate blend; CSP thermal-storage inventory [terminal] [ADR-0018] | BLD-556 |

## Petroleum and Coal Chemicals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-050 | Fuel gas | Refined | Core | 1 | M | FEED-012, FEED-004, ~CHM-060 | Methane-rich light ends and coke-oven gas; reforming, chloroform, helium, solid fuel [replaces: petroleum-gas] [ADR-0003] | CHM-009, CHM-011, CHM-048, CHM-074, CHM-091, CHM-111 |
| CHM-051 | Naphtha | Refined | Core | 1 | M | FEED-012 | Light distillate for steam cracking and isopentane [replaces: light-oil] [ADR-0003] | CHM-059, CHM-060, CHM-061, CHM-062, CHM-073, RES-037, USE-024 |
| CHM-052 | Kerosene | Refined | Core | 1 | M | FEED-012 | Middle distillate for rocket fuel, solid fuel, and solvent-extraction diluent [ADR-0003] | CHM-074, CHM-075, CHM-112 |
| CHM-053 | Fuel oil | Refined | Core | 1 | M | FEED-012, CHM-056, ~CHM-058 | Residue and tar oils; lubricant, solid fuel, explosives, coking to {Petroleum coke} [replaces: heavy-oil] | CHM-028, CHM-054, CHM-074, MAT-108 |
| CHM-054 | Lubricant | Manufactured | VM | 1 | M | CHM-053 | Vacuum-distilled base oil for machinery and pump oil | BLD-506, CHM-055, CMP-004, CMP-008, CMP-413, CMP-415, CMP-416, CMP-418 |
| CHM-055 | Vacuum pump oil | Manufactured | Core | 2 | M | CHM-054, CHM-012 | Hydrofinished low-vapour oil; consumable charge for rotary-vane roughing pumps [ADR-0084] | CMP-446 |
| CHM-056 | Coal tar | Refined | Core | 1 | M | FEED-004 | [coproduct] of coking alongside {Coke}; tar oils to fuel oil, benzene, pitch, naphthalene | CHM-053, CHM-057, CHM-058, CHM-062 |
| CHM-057 | Coal-tar pitch | Manufactured | Core | 2 | M | CHM-056 | Binder for synthetic graphite and carbon electrodes [ADR-0081] | MAT-109, MAT-110, MAT-111 |
| CHM-058 | Naphthalene | Manufactured | Core | 2 | M | CHM-056 | Tar distillate for photoresist sensitizer; surplus blends back to fuel oil | CHM-053, CHM-099 |
| CHM-059 | Ethylene | Manufactured | Core | 1 | M | CHM-051, CHM-001 | Steam-cracker olefin for polyethylene, styrene, PVC, EVA, and carbonate solvent | CHM-063, CHM-071, CHM-076, CHM-079, CHM-085, CHM-109 |
| CHM-060 | Propylene | Manufactured | Core | 1 | M | CHM-051, CHM-001 | [coproduct] of cracking; Phase 1 surplus recycles to fuel gas; Phase 2 phenol, IPA, epichlorohydrin, PP | CHM-050, CHM-066, CHM-067, CHM-068, CHM-072, CHM-077, CHM-082, CHM-112 |
| CHM-061 | Butadiene | Manufactured | Core | 1 | M | CHM-051, CHM-001 | [coproduct] C4 cut of cracking; synthetic rubber monomer | CHM-078 |
| CHM-062 | Benzene | Manufactured | Core | 1 | M | CHM-051, CHM-056 | Aromatic from pyrolysis gasoline or crude benzol; styrene and cumene-phenol | CHM-063, CHM-066, CHM-067 |
| CHM-063 | Styrene | Manufactured | Core | 1 | M | CHM-062, CHM-059 | Ethylbenzene dehydrogenation; rubber and ion-exchange resin monomer; hydrogen coproduct to pool | CHM-078, CHM-086 |
| CHM-064 | Methanol | Manufactured | Core | 2 | M | CHM-011, CHM-013 | Gateway C1 chemical for formaldehyde, methyl chloride, acetic acid, developer, solvent | CHM-065, CHM-070, CHM-088, CHM-100, CHM-109 |
| CHM-065 | Formaldehyde | Manufactured | Core | 2 | M | CHM-064, CHM-003 | Methanol oxidation product for novolac photoresist and phenolic resin | CHM-099 |
| CHM-066 | Phenol | Manufactured | Core | 2 | M | CHM-062, CHM-060, CHM-003 | Cumene-process phenol; acetone coproduct; resist, bisphenol A, phenolic resin | CHM-081, CHM-099 |
| CHM-067 | Acetone | Manufactured | Core | 2 | M | CHM-062, CHM-060 | [coproduct] of cumene process; bisphenol A, MIBK, frother, resist solvent | CHM-069, CHM-081, CHM-099, CHM-111 |
| CHM-068 | Isopropyl alcohol | Manufactured | Core | 2 | M | CHM-060, CHM-001 | Propylene hydration; wafer drying and cleaning, xanthate collector feed | CHM-111 |
| CHM-069 | Methyl isobutyl ketone | Manufactured | Core | 2 | M | CHM-067, CHM-012 | Extractant for niobium-tantalum separation; recirculated with makeup | CHM-118, CHM-119 |
| CHM-070 | Acetic acid | Manufactured | Core | 2 | M | CHM-064, CHM-013 | Methanol carbonylation; carbon monoxide sink; vinyl acetate | CHM-071 |
| CHM-071 | Vinyl acetate | Manufactured | Core | 2 | M | CHM-059, CHM-070, CHM-003 | Monomer for EVA encapsulant | CHM-085 |
| CHM-072 | Acrylonitrile | Manufactured | Core | 3 | O | CHM-060, CHM-025, CHM-003 | Ammoxidation monomer for carbon-fibre precursor; HCN coproduct flared [disposal] | CHM-087 |
| CHM-073 | Isopentane | Manufactured | Core | 3 | O | CHM-051 | Binary ORC working fluid for geothermal plants [terminal] [ADR-0018] | BLD-553 |
| CHM-074 | Solid fuel | Usable | VM | 1 | M | CHM-053, CHM-052, CHM-050 | Processed dense burner fuel for boilers and vehicles [ADR-0019] | CHM-075 |
| CHM-075 | Rocket fuel | Usable | VM | 1 | M | CHM-074, CHM-052 | High-density vehicle and rocket fuel | USE-064, USE-065 |

## Polymers, Resins, and Silicones

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-076 | Polyethylene | Manufactured | Core | 1 | M | CHM-059 | General plastic for circuits, pipes, tanks, and housings [replaces: plastic-bar] | BLD-078, CMP-004, CMP-012, CMP-017, CMP-019, CMP-409, CMP-471, USE-018, USE-019 |
| CHM-077 | Polypropylene | Manufactured | Core | 2 | M | CHM-060 | Battery separator film, chemical-resistant linings, wafer carriers | CMP-019, CMP-407, CMP-438 |
| CHM-078 | Synthetic rubber | Manufactured | Core | 1 | M | CHM-061, CHM-063 | Emulsion SBR; first rubber source for belts, seals, gaskets, liners, without a rubber mill | CMP-002, CMP-408, CMP-423 |
| CHM-079 | Vinyl chloride | Manufactured | Core | 2 | M | CHM-059, CHM-034, CHM-003, CHM-032 | Balanced dichlorination and oxychlorination monomer; chlorine and HCl sink | CHM-080 |
| CHM-080 | Polyvinyl chloride | Manufactured | Core | 2 | M | CHM-079 | Cable insulation, chemical piping, and backsheet polymer | BLD-084, BLD-085, CMP-046, CMP-048 |
| CHM-081 | Bisphenol A | Manufactured | Core | 2 | M | CHM-066, CHM-067, CHM-032 | Acid-catalysed condensation intermediate for epoxy | CHM-083 |
| CHM-082 | Epichlorohydrin | Manufactured | Core | 2 | M | CHM-060, CHM-034, CHM-035 | Allyl chloride route; salt brine coproduct returns to NaCl brine | CHM-033, CHM-083 |
| CHM-083 | Epoxy resin | Manufactured | Core | 2 | M | CHM-081, CHM-082, CHM-035 | Chip mold compound, laminates, and composite matrix | BLD-012, CMP-005, CMP-009, CMP-013, CMP-036, CMP-037, CMP-038, CMP-052, CMP-059, CMP-060 |
| CHM-085 | Ethylene-vinyl acetate encapsulant | Manufactured | Core | 2 | M | CHM-059, CHM-071 | Encapsulant film for glass-laminated PV panels [ADR-0082] | CMP-046, CMP-048 |
| CHM-086 | Ion-exchange resin | Manufactured | Core | 2 | M | CHM-063, CHM-024 | Sulfonated or aminated polystyrene beads; consumable media for water, perrhenate, uranium recovery | BLD-089, CHM-002, CHM-120, CMP-440 |
| CHM-087 | Polyacrylonitrile | Manufactured | Core | 3 | O | CHM-072 | Spun precursor for {Carbon fiber} composites | CMP-410 |
| CHM-088 | Methyl chloride | Manufactured | Core | 2 | M | CHM-064, CHM-032 | HCl sink; silicone, TMAH, and MOCVD precursor methyl source | CHM-089, CHM-100, CHM-105, CHM-106 |
| CHM-089 | Methylchlorosilanes | Manufactured | Core | 2 | M | MAT-067, CHM-088 | Direct-process (Muller-Rochow) silane mixture for silicones | CHM-090 |
| CHM-090 | Silicone fluid | Manufactured | Core | 2 | M | CHM-089, CHM-002 | Diffusion-pump fluid, thermal grease, sealant base; HCl recovered [ADR-0084] | CHM-032, CMP-039, CMP-065, CMP-070, CMP-447 |

## Fluorochemicals and PTFE

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-091 | Chloroform | Manufactured | Core | 2 | M | CHM-050, CHM-034 | Methane chlorination; HCl coproduct to HCl loop [ADR-0085] | CHM-032, CHM-093 |
| CHM-092 | Antimony pentachloride | Manufactured | Core | 2 | M | MAT-050, CHM-034 | Fluorination catalyst; consumed as makeup in R-22 synthesis [ADR-0085] | CHM-093 |
| CHM-093 | Chlorodifluoromethane | Manufactured | Core | 2 | M | CHM-091, CHM-030, CHM-092 | R-22 monomer feed; HCl coproduct; also refrigerant charge [ADR-0085] | CHM-032, CHM-094 |
| CHM-094 | Tetrafluoroethylene | Manufactured | Core | 2 | M | CHM-093 | R-22 pyrolysis monomer; HCl coproduct to HCl loop [ADR-0085] | CHM-032, CHM-095 |
| CHM-095 | PTFE resin | Manufactured | Core | 2 | M | CHM-094, CHM-002 | Suspension-polymerised granular resin for press-and-sinter seals and linings [ADR-0064] [ADR-0078] [ADR-0085] | CMP-425, CMP-426 |

## Silicon and Semiconductor Chemicals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-096 | Trichlorosilane | Manufactured | Core | 2 | M | MAT-067, CHM-032, ~CHM-097 | Distilled chlorosilane for polysilicon deposition and silane; HCl recycled [ADR-0032] | CHM-032, CHM-098, MAT-070 |
| CHM-097 | Silicon tetrachloride | Manufactured | Core | 2 | M | MAT-067, CHM-032, MAT-010, CHM-034 | [coproduct] of chlorosilane and zircon chlorination; hydrogenated to trichlorosilane or fumed-silica slurry | CHM-096, CHM-104, CMP-052 |
| CHM-098 | Silane | Manufactured | Core | 2 | M | CHM-096 | Disproportionated silane for CVD films and PV antireflection nitride | CMP-027, CMP-045, CMP-047 |
| CHM-099 | Photoresist | Manufactured | Core | 2 | M | CHM-066, CHM-065, CHM-058, CHM-067 | Novolac resin with diazonaphthoquinone sensitizer in solvent [ADR-0027] | CMP-014, CMP-023, CMP-027, CMP-028, CMP-031, CMP-032 |
| CHM-100 | TMAH photoresist developer | Manufactured | Core | 2 | M | CHM-064, CHM-025, CHM-088 | Metal-free tetramethylammonium hydroxide developer [ADR-0027] | CMP-023, CMP-027 |
| CHM-101 | Nitrogen trifluoride | Manufactured | Core | 2 | M | CHM-025, CHM-031 | Plasma etch and chamber-clean gas [ADR-0027] | CMP-027 |
| CHM-102 | Boron trifluoride | Manufactured | Core | 2 | M | FEED-040, CHM-030, CHM-024 | p-type dopant source; later boron-11 enrichment feed | CHM-022, CMP-027, CMP-031, CMP-075 |
| CHM-103 | Phosphorus oxychloride | Manufactured | Core | 2 | M | CHM-029, CHM-034, MAT-108 | n-type diffusion dopant for PV and chips; TBP precursor | CHM-112, CMP-027, CMP-031, CMP-045, CMP-047 |
| CHM-104 | CMP polishing slurry | Manufactured | Core | 2 | M | CHM-097, CHM-012, CHM-003, CHM-002, CHM-017 | Fumed-silica oxidising slurry for wafer and damascene planarisation | CMP-022, CMP-028 |
| CHM-105 | Trimethylgallium | Manufactured | Core | 4 | O | MAT-052, CHM-088 | MOCVD precursor for III-V TPV cells [ADR-0018] | CMP-098 |
| CHM-106 | Trimethylindium | Manufactured | Core | 4 | O | MAT-053, CHM-088 | MOCVD precursor for InGaAs TPV cells [ADR-0018] | CMP-098 |
| CHM-107 | Arsine | Manufactured | Core | 4 | O | MAT-051, CHM-012 | Group-V MOCVD precursor for TPV cells; scrubbed, not flared [ADR-0018] | CMP-098 |

## Battery Chemicals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-108 | Lithium hexafluorophosphate | Manufactured | Core | 2 | M | CHM-042, CHM-030, CHM-029 | Electrolyte salt for LFP cells [ADR-0039] | CHM-110 |
| CHM-109 | Carbonate electrolyte solvent | Manufactured | Core | 2 | M | CHM-059, CHM-003, CHM-014, CHM-064 | Ethylene and dimethyl carbonate blend; CO2 sink [ADR-0039] | CHM-110 |
| CHM-110 | LFP battery electrolyte | Manufactured | Core | 2 | M | CHM-108, CHM-109 | Filled into LFP cells [ADR-0039] | CMP-020 |

## Extraction Reagents, Process Liquors, and Catalysts

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-111 | Flotation reagent | Manufactured | Core | 2 | M | CHM-068, CHM-134, CHM-050, CHM-035, CHM-067 | Xanthate collector with alcohol frother; consumed in sulfide-ore flotation | MAT-002, MAT-003, MAT-004, MAT-005, MAT-009 |
| CHM-112 | TBP extraction solvent | Manufactured | Core | 2 | M | CHM-052, CHM-103, CHM-060, CHM-011 | Tributyl phosphate in kerosene; recirculating Zr/Hf, uranium, thorium extractant with makeup | CHM-114, CHM-115, CHM-122, CHM-128, CHM-129, CHM-130 |
| CHM-113 | Mixed zirconium-hafnium tetrachloride | Manufactured | Core | 2 | M | MAT-010, CHM-034, MAT-108 | Carbochlorination product; SiCl4 and CO coproducts [ADR-0086] | CHM-114, CHM-115 |
| CHM-114 | Zirconium tetrachloride | Manufactured | Core | 2 | M | CHM-113, CHM-026, CHM-112, CHM-034 | Hafnium-free Zr stream; Kroll feed or {Zirconia} surplus [ADR-0045] [ADR-0086] | CHM-044, MAT-059, MAT-074 |
| CHM-115 | Hafnium tetrachloride | Manufactured | Core | 2 | M | CHM-113, CHM-026, CHM-112, CHM-034 | Separated Hf stream for HfO2 dielectric and Kroll hafnium [ADR-0045] [ADR-0086] | CHM-044, MAT-060, MAT-075 |
| CHM-116 | Titanium tetrachloride | Manufactured | Core | 3 | O | MAT-025, CHM-034, MAT-108 | Chlorinated titanium feed for Kroll titanium | MAT-043 |
| CHM-117 | Niobium-tantalum fluoride liquor | Manufactured | Core | 2 | M | MAT-007, CHM-030, CHM-024 | HF-sulfuric digest; raffinate fluoride limed back toward HF kiln feed | CHM-118, CHM-119 |
| CHM-118 | Potassium heptafluorotantalate | Manufactured | Core | 2 | M | CHM-117, CHM-069, CHM-036 | MIBK-stripped tantalum salt for sodium reduction to tantalum powder | MAT-055 |
| CHM-119 | Niobium oxyfluoride solution | Manufactured | Core | 2 | M | CHM-117, CHM-069 | Niobium strip liquor; ammonia precipitation to niobium oxide | MAT-076 |
| CHM-120 | Ammonium perrhenate | Manufactured | Core | 2 | M | MAT-009, CHM-025, CHM-086 | Rhenium recovered from roaster off-gas scrub liquor by ion exchange [ADR-0061] | CHM-121, MAT-058 |
| CHM-121 | High-performance rhenium-catalyst powder | Manufactured | Core | 2 | M | CHM-120, MAT-073, CHM-012 | Hydrogen-reduced rhenium on alumina; Reaction Dynamics bridge product [ADR-0007] [ADR-0022] | CMP-085, RES-037 |

## Nuclear Process Chemicals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CHM-122 | Uranyl nitrate solution | Manufactured | Core | 2 | O | MAT-017, CHM-026, CHM-112, ~MAT-131 | Solvent-extraction purified uranium; recovered oxide re-enters here for requalification [ADR-0066] | CHM-123 |
| CHM-123 | Uranium tetrafluoride | Manufactured | Core | 2 | O | CHM-122, CHM-012, CHM-030, ~CHM-127 | Denitrated, reduced, hydrofluorinated green salt [ADR-0048] | CHM-124 |
| CHM-124 | Uranium hexafluoride | Manufactured | Core | 2 | O | CHM-123, CHM-031 | Natural-assay UF6 centrifuge feed [ADR-0048] | CHM-125, CHM-126 |
| CHM-125 | Enriched uranium hexafluoride | Manufactured | Core | 2 | O | CHM-124 | Gas-centrifuge product for UO2 reconversion; fluorine recovered [ADR-0046] [ADR-0051] | CHM-127, MAT-129 |
| CHM-126 | Depleted uranium hexafluoride | Manufactured | Core | 2 | O | CHM-124 | [coproduct] tails; deconverted to {Depleted uranium oxide} and recovered HF [ADR-0052] [ADR-0053] | CHM-127, MAT-130 |
| CHM-127 | Recovered hydrogen fluoride | Manufactured | Core | 2 | O | CHM-126, CHM-125 | Conditioned HF restricted to UF4 conversion; fresh HF remains makeup [ADR-0054] [ADR-0066] | CHM-123 |
| CHM-128 | Recovered uranyl nitrate | Manufactured | Core | 2 | O | CMP-466, CHM-026, CHM-112 | PUREX product; denitrated to {Recovered uranium oxide}; no plutonium product [ADR-0057] [ADR-0066] | MAT-131 |
| CHM-129 | Thorium nitrate solution | Manufactured | Core | 2 | O | MAT-014, CHM-035, CHM-026, CHM-112, ~CMP-467 | Fresh and recovered thorium for {Thorium dioxide} fertile preparation [ADR-0060] [ADR-0066] | MAT-132 |
| CHM-130 | Uranium-233 nitrate solution | Manufactured | Core | 2 | O | CMP-467, CHM-026, CHM-030, CHM-112 | THOREX-recovered U-233 for oxide fuel preparation [ADR-0055] [ADR-0066] | MAT-133 |
| CHM-131 | High-level raffinate | Manufactured | Core | 2 | O | CMP-466, CMP-467, CHM-026 | [coproduct] fission-product liquor; nitric acid recovered; vitrified, never flared or clarified [ADR-0068] | CHM-026, CHM-133 |
| CHM-132 | Trisodium phosphate liquor | Manufactured | Core | 2 | O | MAT-014, CHM-035 | [coproduct] of caustic monazite digestion, decontaminated; Liquid Effluent Clarifier [disposal] [ADR-0035] | — |
| CHM-133 | Conditioned nuclear waste package | Manufactured | Core | 2 | O | CHM-131, MAT-124, MAT-083, CMP-403, MAT-130 | Vitrified or grouted residues sealed for continuous deep disposal [disposal] [ADR-0068] | — |
| CHM-134 | Sulfur | Refined | VM | 1 | M | FEED-011, CHM-015 | Vanilla sulfur from native sulfur or Claus recovery of sour gas; sulfuric acid and chemical science. | CHM-023, CHM-111, RES-004 |

## Open Product Decisions

- **Rubber startup:** synthetic emulsion SBR (butadiene + styrene) is the Phase 1 rubber; natural rubber is not modelled. Carbon-black and sulfur compounding and the later rubber mill stay with the component and building sections.
- **Phase 1 depth:** Phase 1 includes crude fractionation, cracking, SBR, polyethylene, contact sulfuric acid, air separation, reforming, and Haber-Bosch/Ostwald nitrogen chemistry. Chlor-alkali, fluorine, and coal-tar distillation start in Phase 2. Reviewers should confirm this is still approachable.
- **Burner fuels:** Phase 1 processed burner items are {Coke} (MAT) and modified Solid fuel. Coal briquettes, producer gas, and Fischer-Tropsch fuels are not separate products. Liquid and gas streams reach boilers only through Solid fuel (ADR-0019).
- **Vanilla replacements:** petroleum-gas, light-oil, heavy-oil, and plastic-bar are replaced by Fuel gas, Naphtha, Fuel oil, and Polyethylene. Sulfuric acid, lubricant, solid fuel, rocket fuel, and explosives are modified (explosives become ammonium nitrate with fuel oil).
- **Helium source:** cryogenic recovery from fuel gas assumes helium-bearing associated gas. Radiogenic helium from uraninite and fusion helium ash are alternatives. Helium is mandatory because Nb3Sn magnets in Phase 2 need liquid helium; confirm this against the Plasma Confinement facility design.
- **Deuterium enrichment:** this catalog uses an electrolytic cascade because the hydrogen coproduct joins the hydrogen pool. Girdler-sulfide exchange is not modelled.
- **Conditioned nuclear waste** is a Manufactured CHM item tagged `[disposal]` (ADR-0068). It is not a MAT material. Radioactive dissolver off-gas (iodine, krypton) capture is folded into raffinate conditioning and is not a separate product.
- **Zr/Hf extractant:** TBP–nitric acid is used for Zr/Hf separation and shares the uranium and thorium extraction solvent. MIBK is used only for Nb/Ta separation. The MIBK–thiocyanate Zr/Hf route is rejected.
- **Nb/Ta chemistry (MAT boundary):** the Nb-Ta fluoride liquor, K2TaF7, and niobium oxyfluoride stages are here. Tantalum powder, niobium oxide, and metals belong in MAT. Reconcile with 02-refined-materials.md if it models these stages differently.
- **Boron:** BF3 is a mandatory Phase 2 dopant and depends on {Borax} being reachable in Phase 2. That access is not yet guaranteed. The p-11B fuel item downstream of Boron-11 trifluoride belongs in another section.
- **Rhenium catalyst:** this is rhenium on alumina with no platinum, so it avoids a cooperite dependency. Its downstream consumers are Reaction Dynamics facility operation and research.
- **Coproduct sinks to confirm with MAT:** {Gypsum} must accept phosphogypsum and HF-kiln gypsum, and {Zirconia} must accept surplus Zr. Monazite digestion produces rare-earth hydroxide cake, which needs a MAT rare-earth consumer. MAT Bayer alumina is expected to use Sodium hydroxide as its main sink.
- **Not included:** nylon, PMMA, polyimide, SF6, WF6, HMDS, ethylene glycol, bromine, lithium hydroxide, and the C1 tree beyond the listed items. LFP cathode powder belongs to MAT or CMP.
- **Phase timing:** Flotation reagent and Synthetic cryolite are Phase 2. If MAT puts sulfide flotation or aluminium smelting in Phase 1, the phases or inputs here must change.
- **Optional status:** fission, LFP, PV-specific, and fusion chemicals are marked O because those power routes are optional. Change them to M if a route becomes mandatory.
