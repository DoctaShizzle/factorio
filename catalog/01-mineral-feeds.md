# Project Prometheus - Mineral Feeds and Resource Fluids

*Status: Phase 6 working catalog; not frozen*

This section lists mined feeds, pumped resource fluids, collected air, and the vanilla raw
resources that remain in play. It follows the entry schema in [the catalog README](../README.md).
Deposit identities and recovery roles come from [Minerals and Refining](../minerals-and-refining.md)
and placement from [Map and World Generation](../map-world-generation.md). Vanilla ores replaced
by Prometheus minerals are marked with `[replaces: ...]` on the replacing feed. Gypsum is listed
once as a feed; HF and phosphoric-acid plants produce the same item as a coproduct.

## Phase 1 surface feeds and vanilla resources

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| FEED-001 | Hematite | Feed | Core | 1 | M | mined | Main Phase 1 iron ore; smelts directly to iron plate or via blast furnace. [replaces: iron-ore] | MAT-020, MAT-021, MAT-028, MAT-033 |
| FEED-002 | Magnetite | Feed | Core | 1 | O | mined | Titanomagnetite iron ore; alternative iron feed and vanadium source by salt roasting. | MAT-020, MAT-021, MAT-033, MAT-078 |
| FEED-003 | Malachite | Feed | Core | 1 | M | mined | Oxidized copper ore; smelts to copper plate; starting-region CPU copper feed. [replaces: copper-ore] [ADR-0031] | MAT-034 |
| FEED-004 | Coal | Feed | VM | 1 | M | mined | Burner fuel and coking coal for coke, coal tar, and pitch. [terminal] | CHM-050, CHM-056, MAT-107, USE-026, USE-028, USE-029 |
| FEED-005 | Stone | Feed | VR | 1 | M | mined | Vanilla rock for stone brick, rails, landfill, and mineral wool. | BLD-030, BLD-529, CMP-403, MAT-114, MAT-127, USE-062 |
| FEED-006 | Wood | Feed | VR | 1 | M | mined | Vanilla wood for early poles and burner fuel. [terminal] | BLD-517, BLD-562, USE-007, USE-009 |
| FEED-007 | Quartz | Feed | Core | 1 | M | mined | Quartz sand or vein; silica sand, fused silica, ferrosilicon, and submerged-arc silicon. [ADR-0029] [ADR-0031] [ADR-0033] | CHM-013, MAT-001, MAT-067, MAT-090, MAT-125 |
| FEED-008 | Calcite | Feed | Core | 1 | M | mined | Limestone for quicklime, cement, and blast-furnace flux; CO2 leaves as a gas. | CHM-014, MAT-020, MAT-028, MAT-072, MAT-128 |
| FEED-009 | Dolomite | Feed | Core | 1 | M | mined | Magnesian limestone; calcined for Pidgeon magnesium makeup and used in glass batch. [ADR-0086] | MAT-027, MAT-123 |
| FEED-010 | Gypsum | Feed | Core | 1 | M | mined | Evaporite gypsum; same item as HF and phosphoric-acid coproduct gypsum; cement retarder and {Landfill}. [ADR-0085] | MAT-128, USE-062 |
| FEED-011 | Native sulfur | Feed | Core | 1 | O | mined | Volcanic sulfur burned to {Sulfur dioxide} for {Sulfuric acid}; alternative to sour-gas and pyrite sulfur. | CHM-134 |

## Resource fluids and collected gases

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| FEED-012 | Crude oil | Feed | VR | 1 | M | pumped | Single oil type; fractionated to gas, fuels, petrochemicals, and heavy residue for petroleum coke. [ADR-0003] | CHM-015, CHM-050, CHM-051, CHM-052, CHM-053 |
| FEED-013 | Water | Feed | VR | 1 | M | pumped | Process water, steam, electrolysis, and heavy-water enrichment feed. [ADR-0022] | CHM-001, CHM-002, CHM-024, CHM-026, CMP-403, CMP-404 |
| FEED-014 | Air | Feed | Core | 1 | M | collected | Atmospheric air for combustion and roasting; Phase 2 air separation to {Oxygen}, {Nitrogen}, and {Argon}. [ADR-0022] | CHM-003, CHM-004, CHM-006 |
| FEED-015 | Subsurface brine | Feed | Core | 2 | M | pumped | Starting-region saltwater aquifer; NaCl for chlor-alkali plus lithium, bromine, and boron traces. [ADR-0021] [ADR-0034] [ADR-0040] | CHM-033, CHM-039 |
| FEED-016 | Geothermal brine | Feed | Core | 3 | O | pumped | Hot reservoir fluid at rare hotspots; heats binary ORC working fluid and is reinjected. [terminal] [ADR-0018] | — |

## Phase 2 underground and regional minerals

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| FEED-017 | Chalcopyrite | Feed | Core | 2 | O | mined | Copper-iron sulfide; flotation to copper concentrate; SO2 source for acid. [ADR-0029] | MAT-002 |
| FEED-018 | Pyrite | Feed | Core | 1 | O | mined | Iron sulfide roasted to CHM-023 sulfur dioxide for sulfuric acid without native sulfur. | CHM-023 |
| FEED-019 | Arsenopyrite | Feed | Core | 2 | M | mined | Orogenic-lode sulfide; roasted for arsenic with gold-bearing calcine. | MAT-046, MAT-051 |
| FEED-020 | Native gold | Feed | Core | 2 | M | mined | Lode gold; direct gold source alongside anode-slime recovery. | MAT-046 |
| FEED-021 | Sphalerite | Feed | Core | 2 | M | mined | Zinc sulfide; zinc plus indium-bearing leach residue; zinc is needed for silver desilvering. | MAT-004 |
| FEED-022 | Galena | Feed | Core | 2 | M | mined | Lead sulfide; lead bullion yields lead, silver, and antimony for the PTFE catalyst. [ADR-0085] | MAT-005 |
| FEED-023 | Pentlandite | Feed | Core | 2 | M | mined | Magmatic Ni-Cu sulfide; selected nickel feed with Cu, Co, and PGM coproducts; mid-Phase-2 access. [ADR-0083] | MAT-003 |
| FEED-024 | Cooperite | Feed | Core | 2 | M | mined | Platinum-group sulfide from layered intrusions; direct PGM concentrate feed. | MAT-018 |
| FEED-025 | Chromite | Feed | Core | 2 | M | mined | Chromium ore for ferrochrome (stainless and Cr-Mo steels) and chromium metal. | MAT-044, MAT-091 |
| FEED-026 | Bauxite | Feed | Core | 2 | M | mined | Aluminum ore for Bayer digestion; gallium in liquor; red-mud residue. [ADR-0021] | MAT-032, MAT-052, MAT-073 |
| FEED-027 | Cassiterite | Feed | Core | 2 | M | mined | Tin ore; tin smelting leaves Nb-Ta-rich tin slag. [ADR-0062] | MAT-006 |
| FEED-028 | Columbite-tantalite | Feed | Core | 2 | M | mined | Niobium and tantalum ore shared by Nb3Sn and CPU tantalum paths. [ADR-0029] [ADR-0030] [ADR-0062] | MAT-007 |
| FEED-029 | Scheelite | Feed | Core | 2 | M | mined | Calcium tungstate ore for tungsten carbide, tungsten powder, and later fusion armor. | MAT-008 |
| FEED-030 | Molybdenite | Feed | Core | 2 | M | mined | Rhenium-bearing MoS2 from porphyry deposits; molybdenum for Cr-Mo steel and rhenium bridge. [ADR-0061] | MAT-009 |
| FEED-031 | Ilmenite | Feed | Core | 2 | O | mined | Iron-titanium oxide from placers and titanomagnetite; smelted to titania slag for titanium. | MAT-025 |
| FEED-032 | Zircon | Feed | Core | 2 | M | mined | Heavy-mineral placer sand; shared Zr/Hf source for CPU hafnium and fission cladding. [ADR-0030] [ADR-0044] [ADR-0086] | MAT-010 |
| FEED-033 | Natural graphite ore | Feed | Core | 2 | O | mined | Flake-graphite metamorphic rock; regional alternative for ordinary graphite uses, not the Array. [ADR-0081] | MAT-016 |
| FEED-034 | Fluorspar | Feed | Core | 2 | M | mined | Fluorite ore; sole startup fluorine source for HF, PTFE, cryolite, and UF6 conversion. [ADR-0049] [ADR-0064] [ADR-0085] | MAT-011 |
| FEED-035 | Phosphorite | Feed | Core | 2 | M | mined | Apatite-rich phosphate rock, starting-region guaranteed; LFP phosphate source. [ADR-0040] | MAT-012 |
| FEED-036 | Spodumene | Feed | Core | 2 | O | mined | Lithium pegmatite mineral; regional alternative lithium source to brine. [ADR-0040] | MAT-013 |
| FEED-037 | Halite | Feed | Core | 2 | O | mined | Rock salt; alternative NaCl source for {Sodium chloride brine} and chlor-alkali. | CHM-033 |
| FEED-038 | Sylvite | Feed | Core | 2 | M | mined | Potassium chloride evaporite; feeds {Potassium chloride} toward {Solar nitrate salt}. [ADR-0018] | CHM-036 |
| FEED-039 | Trona | Feed | Core | 2 | M | mined | Natural soda ash; direct {Soda ash} source for glass. | CHM-038 |
| FEED-040 | Borax | Feed | Core | 2 | M | mined | Evaporite borate for borosilicate, B4C, amorphous boron, {Boron trifluoride} dopant, and Phase 4 boron-11. [ADR-0080] | CHM-102, MAT-062, MAT-121, MAT-124 |
| FEED-041 | Bastnaesite | Feed | Core | 2 | O | mined | Carbonatite rare-earth fluorocarbonate; thorium-free rare-earth concentrate source. | MAT-015 |
| FEED-042 | Monazite | Feed | Core | 2 | M | mined | Rare-earth phosphate; selected Th-232 feed with rare-earth coproduct. [ADR-0060] | MAT-014 |
| FEED-043 | Uraninite | Feed | Core | 2 | O | mined | Selected uranium feed for the optional fission route. [replaces: uranium-ore] [ADR-0050] | MAT-017 |
| FEED-044 | Beryl | Feed | Core | 2 | O | mined | Beryllium aluminosilicate; optional beryllium copper, reflector, and neutron-multiplier source. | MAT-019 |

## Open product decisions

- **Pyrolusite dropped.** No manganese consumer path earns a product: steel deoxidation is
  abstracted into steelmaking, and the LFP route needs no manganese. Hematite's manganese
  secondary is not modeled.
- **No separate natural-gas resource.** Single oil type (ADR-0003). Methane for chloroform and
  reforming comes from {Fuel gas} in the chemicals file. Revisit only if associated gas is
  needed as a distinct pumped fluid.
- **No separate seawater or fire-clay feed.** Coastal brine is subsurface brine. Phase 1 basic
  refractory is silica brick from quartz and lime (see 02-refined-materials.md).
- **Gypsum identity.** Mined gypsum and coproduct gypsum (HF, phosphoric acid) are one item.
  Phosphogypsum radioactivity is not modeled.
- **Polymineral deposits** (VMS, BIF, porphyry Cu-Mo, pegmatite, layered intrusion, evaporite,
  orogenic gold) are deposit profiles that yield these feeds, not separate items. Whether the
  UI exposes a mixed "polymineral ore" item needing separation is open.
- **Magnetite phase.** Listed Phase 1 so BIF deposits can feed early iron. It is underground
  in the mineral design; world generation may shift its first access.
- **Uraninite thorium secondary** is not a product (ADR-0050).
- **Dropped trace targets:** coal germanium, sphalerite cadmium, anode-slime selenium and
  tellurium. No consumer path; see 02-refined-materials.md.
