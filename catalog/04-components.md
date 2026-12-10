# Components — Electronic, Precision, and Science-Facing

*Status: Phase 6 working catalog; not frozen*

This section lists electrical wire and passives, vanilla circuits, the Phase 2 semiconductor stack
(wafers, photomasks, dielectric and interconnect sources, dies, and packaged chips), photovoltaic
and battery components, optics and photonics, superconducting and cryogenic parts, control and
computation assemblies, domain research instruments and samples, the Planetary Simulation Core
and Unified Metrology Reference Array assemblies, and Phase 3-4 power-conversion components
(prefix `CMP-001`-`CMP-399`). It follows the entry schema in [the catalog README](../README.md).
Structural, mechanical, fluid-handling, rotating-machine, and nuclear-fuel parts are in
`04b-components-mechanical.md` (`CMP-400`-`CMP-799`) and are referenced here as `{Exact Name}`.
Most components here are consumed by buildings, usables, or research packs in later sections;
until those sections exist, such entries show no consumer.

## Wire, cable, and passive electrical parts

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-001 | Copper cable | Manufactured | VM | 1 | M | MAT-034 | Vanilla copper cable from malachite-route copper plate; circuits, poles, and machines. | BLD-013, BLD-530, BLD-560, BLD-562, BLD-577, BLD-578, BLD-579, BLD-580, BLD-582, BLD-583, BLD-585, CMP-002, CMP-011, CMP-012, CMP-411, CMP-417 |
| CMP-002 | Insulated cable | Manufactured | Core | 1 | M | CMP-001, CHM-078 | Rubber-sheathed power cable for medium poles, substations, and machine wiring. | BLD-005, BLD-535, BLD-563, CMP-016, CMP-090 |
| CMP-003 | Catenary contact wire | Manufactured | Core | 1 | M | MAT-034 | Hard-drawn copper overhead wire for electric-only powered rail. [ADR-0073] | BLD-530 |
| CMP-004 | Power capacitor | Manufactured | Core | 1 | M | MAT-083, MAT-034, CHM-076, CHM-054 | Oil-filled film-foil capacitor for capacitor-bank storage, pulsed power, and railgun turrets. | BLD-560, BLD-574, BLD-575, CMP-051 |
| CMP-005 | Enamelled magnet wire | Manufactured | Core | 2 | M | MAT-035, CHM-083 | Resin-enamelled cathode-copper winding wire for transformers, coils, and actuators. | BLD-014, BLD-130, BLD-132, BLD-135, CMP-008, RES-015 |
| CMP-006 | Copper busbar | Manufactured | Core | 2 | M | MAT-035 | High-current conductor bar for electrolysis cells, substations, power modules, and battery modules. | BLD-024, BLD-036, BLD-037, BLD-038, BLD-082, BLD-083, BLD-084, BLD-085, BLD-086, BLD-087, BLD-088, BLD-136, BLD-565, CMP-021, CMP-039, CMP-090, CMP-099 |
| CMP-007 | Aluminum conductor cable | Manufactured | Core | 2 | O | MAT-036, MAT-088 | Steel-reinforced aluminum overhead conductor for higher-tier transmission poles. [ADR-0010] | BLD-566 |
| CMP-008 | Power transformer | Manufactured | Core | 2 | M | CMP-005, MAT-087, CHM-054, MAT-083 | Oil-cooled silicon-steel transformer for substations, rectifier sets, inverters, and pulsed power. | BLD-015, BLD-024, BLD-025, BLD-036, BLD-037, BLD-040, BLD-049, BLD-068, BLD-082, BLD-083, BLD-084, BLD-085, BLD-086, BLD-087, BLD-088, BLD-111, BLD-131, BLD-132, BLD-135, BLD-143, BLD-552, BLD-553, BLD-558, BLD-565, BLD-575, CMP-049, CMP-051, CMP-074, CMP-095, CMP-102 |
| CMP-009 | Tantalum capacitor | Manufactured | Core | 2 | M | MAT-055, CHM-083 | Sintered-anode capacitor for control boards and compute blades. [ADR-0029] | CMP-015, CMP-066 |
| CMP-010 | Quartz crystal oscillator | Manufactured | Core | 2 | M | MAT-001, CHM-035, MAT-045 | Hydrothermally grown quartz resonator for clocks in controllers and compute hardware. | CMP-015, CMP-066 |

## Circuit boards and vanilla circuits

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-011 | Electronic circuit | Manufactured | VR | 1 | M | MAT-033, CMP-001 | Vanilla green circuit; Phase 1 control and automation. | BLD-002, BLD-006, BLD-007, BLD-053, BLD-055, BLD-056, BLD-057, BLD-058, BLD-069, BLD-102, BLD-103, BLD-141, BLD-502, BLD-505, BLD-513, BLD-515, BLD-516, BLD-521, BLD-522, BLD-523, BLD-524, BLD-525, BLD-528, BLD-531, BLD-532, BLD-533, BLD-535, BLD-568, BLD-572, BLD-576, BLD-577, BLD-578, BLD-579, BLD-580, BLD-582, BLD-583, BLD-584, BLD-585, CMP-012, CMP-413, CMP-414, USE-008, USE-028, USE-029, USE-031, USE-052, USE-055, USE-058, USE-061 |
| CMP-012 | Advanced circuit | Manufactured | VM | 1 | M | CMP-011, CHM-076, CMP-001 | Vanilla red circuit with polyethylene replacing plastic bar; Phase 1 chemical science and machines. | BLD-032, BLD-516, BLD-521, BLD-522, BLD-523, BLD-524, BLD-525, BLD-526, BLD-527, BLD-538, BLD-565, BLD-573, BLD-581, BLD-585, RES-004, USE-002, USE-032, USE-036, USE-039, USE-040, USE-041, USE-045, USE-048, USE-052, USE-053, USE-054, USE-055, USE-056, USE-057, USE-058, USE-059, USE-060 |
| CMP-013 | Copper-clad laminate | Manufactured | Core | 2 | M | MAT-126, CHM-083, MAT-035 | Glass-epoxy laminate with copper foil; printed circuit board blank. | CMP-014 |
| CMP-014 | Printed circuit board | Manufactured | Core | 2 | M | CMP-013, CHM-099, CHM-046, CHM-047 | Photo-patterned, etched, and plated multilayer board. | CMP-015, CMP-053, CMP-066, CMP-067 |
| CMP-015 | Processing unit | Manufactured | VM | 2 | M | CMP-014, CMP-037, CMP-009, CMP-010, MAT-096 | Vanilla blue circuit rebuilt as a microcontroller board; embedded controller for machines, modules, BMS, and inverters. [ADR-0025] | BLD-003, BLD-005, BLD-112, BLD-154, BLD-508, BLD-511, BLD-574, CMP-016, CMP-021, CMP-049, CMP-064, CMP-067, CMP-078, CMP-448, RES-006, USE-003, USE-023, USE-037, USE-038, USE-042, USE-044, USE-046, USE-047, USE-049, USE-050, USE-051, USE-053, USE-054, USE-056, USE-057, USE-059, USE-060, USE-064, USE-065 |
| CMP-016 | Programmable logic controller | Manufactured | Core | 2 | M | CMP-015, CMP-038, CMP-002, MAT-083 | Rack PLC for automated plants, fission control, and Core subsystems. | BLD-004, BLD-064, BLD-097, BLD-098, BLD-099, BLD-100, BLD-110, BLD-113, BLD-116, BLD-117, BLD-118, BLD-120, BLD-121, BLD-123, BLD-125, BLD-126, BLD-127, BLD-128, BLD-129, BLD-130, BLD-134, BLD-136, BLD-137, BLD-138, BLD-139, BLD-140, BLD-142, BLD-145, BLD-146, BLD-147, BLD-148, BLD-153, BLD-534, BLD-547, BLD-548, CMP-077, CMP-087, RES-051 |

## Batteries and energy storage

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-017 | Lead-acid battery | Manufactured | Core | 2 | M | MAT-040, CHM-024, CHM-076 | Flooded lead-acid cell for robots, bot hubs, and personal batteries; main lead sink. [replaces: battery] | BLD-572, CMP-414, USE-043, USE-048 |
| CMP-018 | LFP cathode material | Manufactured | Core | 2 | O | CHM-043, CHM-042 | Carbon-coated lithium iron phosphate powder from FePO4 and lithium carbonate. [ADR-0039] [ADR-0040] | CMP-020 |
| CMP-019 | Battery separator film | Manufactured | Core | 2 | O | CHM-077, CHM-076 | Microporous polyolefin separator for LFP cells. [ADR-0039] | CMP-020 |
| CMP-020 | LFP cell | Manufactured | Core | 2 | O | CMP-018, MAT-113, CMP-019, CHM-110, MAT-036, MAT-035 | Prismatic lithium iron phosphate cell with graphite anode. [ADR-0039] | CMP-021 |
| CMP-021 | LFP battery module | Manufactured | Core | 2 | O | CMP-020, CMP-015, CMP-006, MAT-036 | Managed cell string for battery storage units and later mobile equipment. [ADR-0039] | BLD-561, USE-044, USE-065 |

## Semiconductor front end and interconnect

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-022 | Silicon wafer | Manufactured | Core | 2 | M | MAT-071, MAT-120, CHM-104, CHM-002 | Sliced, lapped, and polished Czochralski wafer for chips and later mono PV. [ADR-0027] [ADR-0032] | CMP-027, CMP-031, CMP-032, CMP-047, CMP-072, RES-023 |
| CMP-023 | Photomask | Manufactured | Core | 2 | M | MAT-125, MAT-044, CHM-099, CHM-100 | Chrome-on-fused-silica reticle; worn out by exposure cycles. [ADR-0027] | CMP-027, CMP-028, CMP-031, CMP-032, CMP-041 |
| CMP-024 | Hafnium-oxide dielectric | Manufactured | Core | 2 | M | MAT-075 | Sintered high-purity HfO2 deposition source; Nanofabrication bridge and high-k gate dielectric. [ADR-0022] [ADR-0027] | CMP-027, CMP-079, CMP-083, RES-023 |
| CMP-025 | Copper sputtering target | Manufactured | Core | 2 | M | MAT-035 | Ultra-pure cathode-copper target for damascene seed layers. [ADR-0027] [ADR-0028] | CMP-028 |
| CMP-026 | Tantalum sputtering target | Manufactured | Core | 2 | M | MAT-055 | Tantalum target reactively sputtered in nitrogen for TaN barriers. [ADR-0027] [ADR-0028] | CMP-028 |
| CMP-027 | Front-end processed wafer | Manufactured | Core | 2 | M | CMP-022, CMP-023, CHM-099, CHM-100, CHM-101, CHM-102, CHM-103, CHM-098, CMP-024, CHM-017, CHM-002 | Lithographed, doped, etched wafer with HfO2 gate stacks; cleanroom transistor stage. [ADR-0026] [ADR-0027] | CMP-028, CMP-040, CMP-079, CMP-083, RES-025 |
| CMP-028 | Back-end interconnected wafer | Manufactured | Core | 2 | M | CMP-027, CMP-023, CHM-099, CMP-025, CMP-026, CHM-004, CHM-047, CHM-104 | Cu/TaN damascene wiring layers, plated and planarized. [ADR-0027] [ADR-0028] | CMP-029, CMP-030 |
| CMP-029 | Logic die | Manufactured | Core | 2 | M | CMP-028 | Diced, probed logic die for CPUs and microcontrollers. [ADR-0025] | CMP-036, CMP-037 |
| CMP-030 | Memory die | Manufactured | Core | 2 | M | CMP-028 | Diced memory die from memory-mask wafers. | CMP-038 |
| CMP-031 | Power transistor die | Manufactured | Core | 2 | M | CMP-022, CMP-023, CHM-099, CHM-102, CHM-103, MAT-036 | Thick-metal IGBT die; no high-k or damascene steps. | CMP-039 |
| CMP-032 | Josephson junction chip | Manufactured | Core | 2 | M | CMP-022, MAT-054, MAT-036, CMP-023, CHM-099, CHM-007 | Nb/AlOx/Nb trilayer junction circuit; SQUIDs in Phase 2, SFQ logic after Core. [ADR-0025] | CMP-063, CMP-064, CMP-100, RES-046 |
| CMP-033 | Gallium arsenide wafer | Manufactured | Core | 2 | M | MAT-052, MAT-051, MAT-125 | Encapsulated-melt GaAs substrate for laser diodes and later TPV epitaxy. [ADR-0018] | CMP-041, CMP-098 |

## Packaged devices and sensors

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-034 | Copper bond wire | Manufactured | Core | 2 | M | MAT-035 | Ultra-pure fine copper wire for die bonding. [ADR-0028] | CMP-037, CMP-038, CMP-039, CMP-041 |
| CMP-035 | Lead frame | Manufactured | Core | 2 | M | MAT-035, MAT-041 | Stamped tin-plated copper-alloy frame for molded chip packages. | CMP-037, CMP-038, CMP-040, CMP-041 |
| CMP-036 | Packaged CPU | Manufactured | Core | 2 | M | CMP-029, MAT-119, MAT-096, MAT-035, CHM-083 | Flip-chip ceramic package with copper lid; conventional processor for Core compute. [ADR-0025] [ADR-0028] | CMP-066 |
| CMP-037 | Microcontroller | Manufactured | Core | 2 | M | CMP-029, CMP-035, CMP-034, CHM-083 | Epoxy-molded embedded controller chip. | BLD-509, BLD-554, CMP-015, CMP-053 |
| CMP-038 | Memory chip | Manufactured | Core | 2 | M | CMP-030, CMP-035, CMP-034, CHM-083 | Epoxy-molded memory package for controllers, compute blades, and archives. | CMP-016, CMP-066, CMP-067, RES-050, RES-051, RES-052, RES-053 |
| CMP-039 | IGBT power module | Manufactured | Core | 2 | M | CMP-031, MAT-119, CMP-006, CMP-034, MAT-096, CHM-090 | Silicone-gel-filled power switch on alumina substrate for inverters and drives. | BLD-574, CMP-049, CMP-102 |
| CMP-040 | Silicon photodiode | Manufactured | Core | 2 | M | CMP-027, CMP-035, MAT-125 | Windowed photodetector for spectrometers, fiber receivers, and metrology. | CMP-053, CMP-054, CMP-078, CMP-086, RES-018 |
| CMP-041 | Laser diode | Manufactured | Core | 2 | M | CMP-033, CMP-023, CMP-035, CMP-034 | GaAs edge-emitting laser for fiber links and spectroscopy. | BLD-052, BLD-129, CMP-053 |
| CMP-042 | Vacuum gauge head | Manufactured | Core | 2 | M | MAT-056, MAT-125, MAT-084 | Chip-free ionization gauge for vacuum service and deposition tools. [ADR-0084] | BLD-027, BLD-039, BLD-040, BLD-131, BLD-133, BLD-134, BLD-135, BLD-551 |
| CMP-043 | Platinum resistance thermometer | Manufactured | Core | 2 | M | MAT-047, MAT-125 | Standard platinum thermometer for metrology, cryostats, and the Thermal Frame. | BLD-142, CMP-078, CMP-081, CMP-088, RES-009 |

## Photovoltaics

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-044 | Multicrystalline PV wafer | Manufactured | Core | 2 | M | MAT-069, MAT-120 | Wire-sawn cast-silicon wafer; no cleanroom needed. [ADR-0082] | CMP-045 |
| CMP-045 | Multicrystalline solar cell | Manufactured | Core | 2 | M | CMP-044, CHM-103, CHM-098, CHM-025, MAT-045, MAT-036 | Diffused-junction cell with nitride antireflection and screen-printed contacts. [ADR-0082] | CMP-046 |
| CMP-046 | PV module | Manufactured | Core | 2 | M | CMP-045, MAT-123, CHM-085, CHM-080, MAT-036, MAT-035, MAT-041 | Glass-EVA laminate with tabbed cells and aluminum frame; solar panel input. [ADR-0038] [ADR-0082] | BLD-549, USE-045, USE-065 |
| CMP-047 | Monocrystalline solar cell | Manufactured | Core | 3 | O | CMP-022, CHM-103, CHM-098, CHM-025, MAT-045, MAT-036 | Higher-efficiency cell from polysilicon-route wafers. [ADR-0082] | CMP-048 |
| CMP-048 | Monocrystalline PV module | Manufactured | Core | 3 | O | CMP-047, MAT-123, CHM-085, CHM-080, MAT-036, MAT-035, MAT-041 | Upgraded laminate for higher-output solar panel tier. [ADR-0082] | BLD-550 |
| CMP-049 | Power inverter module | Manufactured | Core | 2 | M | CMP-039, CMP-015, CMP-008, MAT-036 | Grid-tie and traction inverter for PV, battery storage, locomotives, and converters. | BLD-038, BLD-089, BLD-090, BLD-549, BLD-550, BLD-561, CMP-099, CMP-101, CMP-103 |

## Optics and photonics

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-050 | Fused-silica precision lens | Manufactured | Core | 2 | M | MAT-125, MAT-120, MAT-079 | Ground and polished UV-grade lens for lithography optics, microscopes, and spectrometers. | BLD-129, BLD-572, CMP-051, CMP-054, CMP-055, CMP-097 |
| CMP-051 | ArF excimer light source | Manufactured | Core | 2 | M | CHM-007, CHM-031, CMP-050, CMP-008, CMP-004, MAT-084 | Chip-free pulsed 193 nm DUV laser for lithography steppers. [ADR-0026] | BLD-129, CMP-097 |
| CMP-052 | Optical fiber | Manufactured | Core | 2 | M | CHM-097, CHM-003, CHM-083 | MCVD silica fiber with polymer coating for data links and the Integration Bus. | CMP-091 |
| CMP-053 | Fiber-optic transceiver | Manufactured | Core | 2 | M | CMP-041, CMP-040, CMP-037, CMP-014 | Optical link endpoint for compute campuses and the Integration Bus. | BLD-153, BLD-534, CMP-091 |
| CMP-054 | Optical spectrometer | Manufactured | Core | 2 | M | CMP-050, CMP-040, MAT-036 | Grating spectrometer for plasma emission and kinetics diagnostics. | BLD-005, BLD-143, BLD-146, BLD-153, CMP-082, RES-017, RES-050 |
| CMP-055 | Optical microscope | Manufactured | Core | 2 | M | CMP-050, MAT-083 | Inspection microscope for nanofabrication research and wafer inspection. | BLD-114, BLD-118, BLD-138, BLD-139, BLD-144, RES-022 |

## Superconductors and cryogenics

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-057 | Nb3Sn wire | Manufactured | Core | 2 | M | MAT-054, MAT-041, MAT-094, MAT-035 | Bronze-route filamentary wire with copper stabilizer; Plasma Confinement bridge. [ADR-0022] [ADR-0062] | CMP-059, CMP-061, CMP-082, RES-011, RES-016 |
| CMP-058 | NbTi wire | Manufactured | Core | 3 | O | MAT-105, MAT-035 | Ductile copper-stabilized superconductor for Tokamak poloidal coils. | CMP-060 |
| CMP-059 | Superconducting magnet coil | Manufactured | Core | 2 | M | CMP-057, CHM-083, MAT-126, MAT-084 | Epoxy-impregnated Nb3Sn coil in steel case; Plasma Confinement Facility, Tokamak toroidal field, gyrotrons. [ADR-0062] | BLD-143, BLD-551, BLD-575, CMP-095, CMP-096, CMP-102 |
| CMP-060 | NbTi poloidal-field coil | Manufactured | Core | 3 | O | CMP-058, CHM-083, MAT-126, MAT-084 | Large pulsed poloidal coil for Tokamak shaping. [ADR-0087] | BLD-551 |
| CMP-061 | Superconducting bus cable | Manufactured | Core | 3 | M | CMP-057, MAT-035, CMP-407, MAT-084 | Cryostat-jacketed superconducting link for the Integration Bus and SFQ cryo-wiring. | CMP-064, CMP-091, CMP-092, RES-013 |
| CMP-062 | Vacuum-insulated dewar | Manufactured | Core | 2 | M | MAT-084, CMP-407 | Liquid-nitrogen and helium sample dewar for low-temperature experiments. | BLD-142, BLD-147, CMP-081, CMP-086, RES-008, RES-043 |
| CMP-063 | SQUID magnetometer | Manufactured | Core | 2 | M | CMP-032, MAT-054, MAT-136 | Shielded superconducting magnetic sensor for Quantum States research and metrology. | CMP-078, CMP-086, RES-045, RES-050 |
| CMP-064 | SFQ processor module | Manufactured | Core | 3 | M | CMP-032, CMP-452, CMP-061, MAT-136, CMP-015 | Cryogenic single-flux-quantum logic module; post-activation Core compute upgrade. [ADR-0025] | CMP-092, CMP-093, CMP-101, RES-048 |

## Control and computation

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-065 | Thermal interface pad | Manufactured | Core | 2 | M | CHM-090, MAT-073 | Alumina-filled silicone pad for CPUs, power modules, and cold plates. | CMP-066, CMP-089 |
| CMP-066 | Compute blade | Manufactured | Core | 2 | M | CMP-036, CMP-038, CMP-014, CMP-009, CMP-010, CMP-065 | Multi-CPU server board; compute campus nodes and Core clusters. [ADR-0025] | CMP-077, CMP-090 |
| CMP-067 | Shielded memory array | Manufactured | Core | 2 | M | CMP-038, CMP-014, CMP-015, MAT-136 | Mu-metal-enclosed memory array for Core clusters, archives, and Level 2 memory expansion. | BLD-149, BLD-152, CMP-090, RES-052 |

## Domain research instruments and samples

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-068 | Plasma discharge tube | Manufactured | Core | 2 | M | MAT-125, CHM-007, MAT-034 | Argon glow-discharge tube; Plasma Confinement and Quantum States T1 observation. [research] | CMP-082, RES-015, RES-043 |
| CMP-069 | Geiger-Muller tube | Manufactured | Core | 2 | M | MAT-034, MAT-056, CHM-007 | Gas-filled radiation counter; Isotope/Calibration T1 and radiation monitors. [research] | BLD-005, BLD-145, RES-029, RES-050 |
| CMP-070 | Gas chromatograph column | Manufactured | Core | 2 | M | MAT-125, CHM-090 | Silicone-coated fused-silica capillary; Reaction Dynamics T1 and process analyzers. [research] | CMP-085, RES-036, RES-051 |
| CMP-071 | Microreactor test cell | Manufactured | Core | 2 | M | MAT-084, MAT-073, MAT-119 | Packed-bed stainless microreactor for catalysis kinetics; Reaction Dynamics T1 and reference zone. [research] | CMP-085, RES-036 |
| CMP-072 | Niobium thin-film sample | Manufactured | Core | 2 | M | CMP-022, MAT-054, CHM-007 | Sputtered niobium film on silicon; Superconductivity T2b1 transition sample. [research] | CMP-081, RES-010 |
| CMP-073 | Lanthanum hexaboride cathode | Manufactured | Core | 2 | M | MAT-080, MAT-062, MAT-056 | LaB6 electron emitter for electron microscopy and e-beam lithography; Nanofabrication T2b1; lanthanum sink. [research] | BLD-130, CMP-083, RES-024 |
| CMP-074 | Sealed-tube neutron generator | Manufactured | Core | 2 | M | CHM-018, MAT-059, MAT-119, CMP-008 | D-D neutron source charged from D2O; Isotope/Calibration T2b1 and neutron reference zone. [research] | CMP-084, RES-031 |
| CMP-075 | BF3 neutron detector tube | Manufactured | Core | 2 | M | CHM-102, MAT-035, MAT-056 | Boron-trifluoride proportional counter for neutron flux; Isotope/Calibration T2b1. [research] | CMP-084, RES-031, RES-053 |
| CMP-076 | Quadrupole mass spectrometer head | Manufactured | Core | 2 | M | MAT-084, MAT-119, MAT-056 | Residual-gas and isotope-ratio analyzer; Reaction Dynamics and Isotope/Calibration T2b1; leak detection. [research] | BLD-145, CMP-085, RES-032, RES-038 |
| CMP-077 | Model-predictive control module | Manufactured | Core | 3 | M | CMP-016, CMP-066 | Core-validated plant model loaded on control hardware; Plasma and Reaction Dynamics T3a; Phase 4 control. [research] | BLD-551, BLD-557, BLD-559, BLD-575, CMP-093, CMP-096, CMP-097, RES-019, RES-040 |
| CMP-078 | Cross-calibrated sensor array | Manufactured | Core | 3 | M | CMP-043, CMP-063, CMP-040, CMP-015 | Sensors cross-calibrated against the Array; Superconductivity and Isotope/Calibration T3a, T3b calibration. [research] | BLD-153, CMP-093, RES-012, RES-027, RES-033, RES-041, RES-053 |
| CMP-079 | Engineered quantum-dot array | Manufactured | Core | 3 | M | CMP-027, CMP-024, MAT-036 | Simulation-designed gate-defined silicon quantum dots; Nanofabrication and Quantum States T3a. [research] | CMP-093, RES-026, RES-047 |
| CMP-080 | Silicon-28 enriched crystal | Manufactured | Core | 3 | M | MAT-070, CHM-030, CHM-012 | Centrifuge-enriched isotopically pure silicon; T3b-T3c convergence sample and Level 3 module. [research] | CMP-093, CMP-100, RES-014, RES-021, RES-028, RES-035, RES-042, RES-049 |

## Planetary Simulation Core and Metrology Array

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-081 | Superconductivity reference zone | Manufactured | Core | 2 | M | MAT-070, CMP-072, CMP-043, CMP-062 | Array measurement zone for resistivity and superconducting transitions. [ADR-0017] [ADR-0022] | CMP-087 |
| CMP-082 | Plasma confinement reference zone | Manufactured | Core | 2 | M | CMP-057, CMP-068, CMP-054 | Array measurement zone for field and plasma emission references. [ADR-0017] [ADR-0022] | CMP-087 |
| CMP-083 | Nanofabrication reference zone | Manufactured | Core | 2 | M | CMP-024, CMP-027, CMP-073 | Array measurement zone for dielectric and nanoscale dimensional references. [ADR-0017] [ADR-0022] | CMP-087 |
| CMP-084 | Isotope calibration reference zone | Manufactured | Core | 2 | M | CHM-018, CMP-479, CMP-074, CMP-075 | Array neutron-reference zone; no enriched fission fuel. [ADR-0022] [ADR-0079] [ADR-0081] | CMP-087 |
| CMP-085 | Reaction dynamics reference zone | Manufactured | Core | 2 | M | CHM-121, CMP-071, CMP-076, CMP-070 | Array measurement zone for catalytic rate references. [ADR-0017] [ADR-0022] | CMP-087 |
| CMP-086 | Quantum states reference zone | Manufactured | Core | 2 | M | CHM-008, CMP-063, CMP-062, CMP-040 | Array measurement zone for cryogenic quantum-state references. [ADR-0017] [ADR-0022] | CMP-087 |
| CMP-087 | Unified Metrology Reference Array | Manufactured | Core | 2 | M | CMP-081, CMP-082, CMP-083, CMP-084, CMP-085, CMP-086, CMP-016, CMP-407 | Six-zone convergence instrument; first-Core gate; no domain packs as inputs. [ADR-0009] [ADR-0017] [ADR-0077] | CMP-088 |
| CMP-088 | Calibration reference frame | Manufactured | Core | 2 | M | CMP-087, CMP-478, CMP-043 | Mounted Array in the Invar mechanical frame; first-Core assembly. [ADR-0025] [ADR-0076] | BLD-148 |
| CMP-089 | Thermal frame assembly | Manufactured | Core | 2 | M | CMP-437, CMP-407, CMP-452, CMP-065, MAT-084 | Cascaded cooling loop for the Core; first-Core assembly. [ADR-0009] [ADR-0017] | BLD-148 |
| CMP-090 | Computation cluster module | Manufactured | Core | 2 | M | CMP-066, CMP-067, CMP-006, CMP-002, MAT-084 | Conventional CPU rack for the Core and compute campus nodes; first-Core assembly. [ADR-0025] [ADR-0028] | BLD-148, BLD-151 |
| CMP-091 | Integration bus module | Manufactured | Core | 3 | M | CMP-061, CMP-052, CMP-053, MAT-136 | Core-to-satellite interconnect segment; Core Level 2 upgrade. [ADR-0009] | BLD-149, BLD-151, BLD-152 |
| CMP-092 | Quantum-state enhancement module | Manufactured | Core | 3 | M | CMP-064, CMP-061, CMP-407 | Josephson/SFQ compute upgrade; Core Level 2 module. [ADR-0025] | BLD-149 |
| CMP-093 | Multi-domain synthesis module | Manufactured | Core | 3 | M | CMP-080, CMP-079, CMP-078, CMP-064, CMP-077 | Convergent multi-domain hardware; Core Level 3 module. [ADR-0009] | BLD-150 |

## Phase 3 fusion components

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-094 | Tungsten plasma-facing tile | Manufactured | Core | 3 | M | MAT-056, MAT-035 | Tungsten armor on copper heat sink for Tokamak divertor and first wall. [ADR-0087] | BLD-551, CMP-474, RES-020 |
| CMP-095 | Gyrotron | Manufactured | Core | 3 | O | CMP-059, MAT-035, MAT-119, CMP-008 | High-power microwave source for Tokamak electron-cyclotron heating. [ADR-0087] | BLD-551 |

## Phase 4 endgame power components

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| CMP-096 | Precision confinement coil | Manufactured | Core | 4 | O | CMP-059, CMP-077, CMP-452 | Simulation-tuned superconducting coil for Hawking containment and p-11B confinement. [ADR-0011] [ADR-0080] | BLD-557, BLD-559, CMP-101 |
| CMP-097 | Collapse-field optical concentrator | Manufactured | Core | 4 | O | CMP-050, CMP-458, CMP-051, CMP-077 | Optical array that forms the Hawking engine's micro-singularity. [ADR-0011] | BLD-557 |
| CMP-098 | TPV cell | Manufactured | Core | 4 | O | CMP-033, CHM-105, CHM-106, CHM-107, MAT-045 | MOCVD InGaAs thermophotovoltaic cell on GaAs. [ADR-0018] | CMP-099 |
| CMP-099 | TPV converter array | Manufactured | Core | 4 | O | CMP-098, CMP-006, CMP-049, CMP-436 | Cooled TPV receiver panel for the Hawking engine. [ADR-0018] | BLD-557 |
| CMP-100 | Boundary resonator cavity | Manufactured | Core | 4 | O | CMP-032, CMP-080, MAT-054, MAT-136 | Niobium resonant cavity coupling to the cross-universe boundary. [ADR-0018] | CMP-101 |
| CMP-101 | Exergy field coupler | Manufactured | Core | 4 | O | CMP-100, CMP-096, CMP-064, CMP-049 | Direct field-coupling assembly of the exergy tap. [ADR-0018] [ADR-0080] | BLD-558 |
| CMP-102 | Proton beam injector | Manufactured | Core | 4 | O | CMP-008, CMP-059, CMP-039, MAT-119 | Hydrogen-ion accelerator feeding the p-11B reactor. [ADR-0080] | BLD-559 |
| CMP-103 | Direct-conversion electrode stack | Manufactured | Core | 4 | O | MAT-056, MAT-119, CMP-049 | Electrostatic alpha-particle collector grids for p-11B direct conversion. [ADR-0080] | BLD-559 |

## Open product decisions

- **Battery.** Vanilla battery is replaced by a Phase 2 lead-acid battery because lead
  (galena) is a Phase 2 feed. Robots, bot hubs, accumulators that need batteries, and
  battery-based modules therefore start in Phase 2. Phase 1 grid buffering uses the Phase 1
  power capacitor in a capacitor bank. LFP (cell and module) is optional grid storage, matching
  the chemicals file. MAT-113 battery-grade graphite is marked M in the refined-materials file
  and should become O unless LFP becomes mandatory.
- **Circuits.** Electronic and advanced circuits stay Phase 1. Processing unit moves to Phase 2
  as a microcontroller board. It is the single embedded-controller item used for battery
  management, inverters, PLCs, and machine controllers. Vanilla production and utility science
  packs, which use processing units, therefore move to Phase 2.
- **Chip-free bootstrap.** The ArF light source, vacuum gauge head, and first lithography and
  deposition tools must not need packaged chips (ADR-0084 pattern). Electrolysis DC supply
  before the wafer line is left to the buildings section (for example, a motor-generator set).
  A separate rectifier component is not listed.
- **Die identities.** Logic and memory dies come from the same back-end wafer item through
  mask-specific recipes. Packaged CPU and microcontroller share the logic die. Separate
  microcontroller or DRAM front-end chains were rejected as cosmetic.
- **HfO2 bridge form.** Hafnium-oxide dielectric is a sintered deposition source made from
  MAT-075. An ALD route from HfCl4 (CHM-115) could replace it.
- **Josephson timing.** Josephson junction chips are Phase 2 so that SQUIDs can serve Quantum
  States T2b1 and the Array. SFQ processors are Phase 3 and form the Core Level 2
  quantum-state enhancement module. The Level choice for SFQ is still open under ADR-0025.
  Core Level 2 memory expansion consumes Shielded memory array directly and has no
  separate module.
- **Domain-pack inputs.** Proposed mapping, final assignment to the research file:
  T1 - Vacuum-insulated dewar (Superconductivity, Quantum States), Plasma discharge tube
  (Plasma, Quantum States), Optical microscope (Nanofabrication), Geiger-Muller tube (Isotope),
  Gas chromatograph column and Microreactor test cell (Reaction Dynamics). T2a - bridge
  products. T2b1 - Niobium thin-film sample, Optical spectrometer, Lanthanum hexaboride
  cathode, Sealed-tube neutron generator and BF3 neutron detector tube, Quadrupole mass
  spectrometer head, SQUID magnetometer. T2b2 - adjacent-domain bridge products and
  high-purity items already listed (Silicon wafer, Josephson junction chip, Nb3Sn wire).
  T3a - Model-predictive control module, Engineered quantum-dot array, Cross-calibrated
  sensor array. T3b-T3c - Cross-calibrated sensor array plus Silicon-28 enriched crystal.
  The research file decides combinations. Several instruments are also facility construction
  inputs. Their `[research]` tags mark pack use.
- **Array zones.** Six zone modules make the Array a two-level assembly. Each zone carries
  its bridge product (Nb3Sn and polysilicon in their own zones) and the selected graphite
  reference. No zone uses domain packs (ADR-0077) or enriched fission fuel (ADR-0022).
- **Mandatory items with optional upstream materials.** These need Req alignment in the
  refined-materials and chemicals files: chromium metal MAT-044 (photomask), platinum MAT-047
  (resistance thermometer), lanthanum oxide MAT-080 and amorphous boron MAT-062 (LaB6),
  zirconium sponge MAT-059 (neutron-generator target), gallium MAT-052 and arsenic MAT-051
  (GaAs lasers for fiber links), electrical steel MAT-087 (transformer), ferric chloride etchant
  CHM-046 (PCB), and EVA, PVC, and polypropylene (CHM-085, CHM-080, CHM-077) for PV modules.
  Either upgrade them to M or swap inputs during Phase 7.
- **Silicon-28.** This needs the gas centrifuge (a fission-route building) to run SiF4. Confirm
  that T3b-T3c packs may require that building, or provide a non-fission enrichment cascade.
- **Phase 4 parts are speculative.** The Hawking confinement and p-11B confinement share one
  Precision confinement coil. A separate Hawking vacuum chamber is left to the mechanical file
  (pressure vessels). A thermoelectric (Bi2Te3) converter is not listed because bismuth and
  tellurium were dropped.
- **Mechanical-file boundary.** Tungsten plasma-facing tiles are listed here because the
  mechanical file covers nuclear fuel and blankets, not fusion armor. Move them if that file
  adds them. Cryogenic insulation panel, vibration isolation mount, high-temperature
  thermocouple, cryocooler, tungsten thermal emitter, and boron-11 fuel pellet are owned by
  `04b-components-mechanical.md` and are consumed here by ID. Cryocooler CMP-452 is marked O
  there but feeds mandatory first-Core assemblies here (Thermal frame assembly, SQUID-era
  cryostats, SFQ modules), so it should become M.
- **Not listed:** resistors, inductors, ferrites, LEDs, hard-disk storage, separate photomask
  blanks, silver contact paste, copper foil, and HEPA filters. They have no distinct consumer
  beyond the parent component, or they belong to another section.
