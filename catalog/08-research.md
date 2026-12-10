# Research Ingredients

*Status: Phase 6 working catalog; not frozen*

This section lists research ingredients (prefix `RES`): conventional science packs, the 42
domain science packs (six domains x seven tiers under ADR-0020), and the simulation datasets
consumed by the Planetary Simulation Core. Schema, tags, and validation rules are in the
[catalog README](README.md); mechanics and gates stay with
[Research and Progression](../research-progression.md) and [Endgame Vision](../endgame-vision.md).
Labs, domain facilities, and the Core building are in the building sections. Domain packs
are research prerequisites only and are never Array or Core construction inputs (ADR-0077).
Following the research-progression tier table, each domain tier consumes the previous tier
of its own domain plus one new, real distinguishing capability input.

## Conventional science packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-001 | Automation science pack | Research | VR | 1 | M | MAT-034, CMP-400 | Vanilla red pack; first conventional research. [research] [ADR-0070] | — |
| RES-002 | Logistic science pack | Research | VR | 1 | M | BLD-513, BLD-500 | Vanilla green pack. [research] [ADR-0070] | — |
| RES-003 | Military science pack | Research | VR | 1 | O | USE-012, USE-026, BLD-567 | Vanilla defense-branch pack; vanilla enemies retained; not on the Core path. [research] [ADR-0071] [ADR-0072] | — |
| RES-004 | Chemical science pack | Research | VR | 1 | M | CMP-412, CMP-012, CHM-134 | Vanilla blue pack; last Phase 1 pack and entry to Phase 2. [research] [ADR-0070] | — |
| RES-005 | Production science pack | Research | VM | 2 | M | BLD-032, USE-058, BLD-529 | Vanilla purple pack, ingredients unchanged; gated to Phase 2 with the utility pack. [research] [ADR-0070] | — |
| RES-006 | Utility science pack | Research | VM | 2 | M | CMP-015, CMP-414, CMP-409 | Vanilla yellow pack moved to Phase 2 by the microcontroller processing unit. [research] [ADR-0070] | — |
| RES-007 | Orbital survey record | Research | VR | 3 | M | USE-065 | Replaces the space science pack: survey data returned by a satellite launch for the planetary survey dataset. [research] [ADR-0090] | RES-050 |

## Superconductivity domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-008 | Superconductivity observation log | Research | Core | 2 | M | CMP-062, CHM-010, MAT-040 | T1: zero resistance and Meissner effect of lead in liquid helium. [research] [ADR-0020] | RES-009 |
| RES-009 | Superconductivity analysis dossier | Research | Core | 2 | M | RES-008, MAT-070, CMP-043 | T2a: four-point resistivity of the polysilicon bridge vs temperature. [research] [ADR-0020] [ADR-0022] | RES-010 |
| RES-010 | Superconductivity condition survey | Research | Core | 2 | M | RES-009, CMP-072 | T2b1: critical temperature and field mapping of niobium films. [research] [ADR-0020] | RES-011 |
| RES-011 | Superconductivity cross-reference study | Research | Core | 2 | M | RES-010, CMP-057 | T2b2: critical current of the plasma-domain Nb3Sn bridge wire under field. [research] [ADR-0017] [ADR-0020] | RES-012 |
| RES-012 | Superconductivity simulation record | Research | Core | 3 | M | RES-011, CMP-078 | T3a: Core model of transitions checked with cross-calibrated sensors. [research] [ADR-0020] | RES-013 |
| RES-013 | Superconductivity calibration report | Research | Core | 3 | M | RES-012, CMP-061 | T3b: model benchmarked against production superconducting bus cable. [research] [ADR-0020] | RES-014, RES-021 |
| RES-014 | Superconductivity synthesis report | Research | Core | 3 | M | RES-013, RES-048, CMP-080 | T3c: converges with quantum-states calibration on a silicon-28 reference. [research] [ADR-0020] | — |

## Plasma confinement domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-015 | Plasma confinement observation log | Research | Core | 2 | M | CMP-068, CMP-005 | T1: magnetized glow discharge with a magnet-wire field coil. [research] [ADR-0020] | RES-016 |
| RES-016 | Plasma confinement analysis dossier | Research | Core | 2 | M | RES-015, CMP-057, CHM-010 | T2a: high-field confinement with the Nb3Sn bridge wire at 4 K. [research] [ADR-0020] [ADR-0022] | RES-017 |
| RES-017 | Plasma confinement condition survey | Research | Core | 2 | M | RES-016, CMP-054 | T2b1: emission-spectroscopy mapping of density and temperature. [research] [ADR-0020] | RES-018 |
| RES-018 | Plasma confinement cross-reference study | Research | Core | 2 | M | RES-017, CHM-018, CMP-040 | T2b2: deuterium plasma from isotope-domain D2O with photodiode bolometry. [research] [ADR-0017] [ADR-0020] | RES-019 |
| RES-019 | Plasma confinement simulation record | Research | Core | 3 | M | RES-018, CMP-077 | T3a: Core plant model closing the confinement control loop. [research] [ADR-0020] | RES-020 |
| RES-020 | Plasma confinement calibration report | Research | Core | 3 | M | RES-019, CMP-094 | T3b: plasma-wall erosion benchmark on tungsten test tiles. [research] [ADR-0020] | RES-021, RES-035 |
| RES-021 | Plasma confinement synthesis report | Research | Core | 3 | M | RES-020, RES-013, CMP-080 | T3c: converges with superconductivity calibration on a silicon-28 reference. [research] [ADR-0020] | — |

## Nanofabrication domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-022 | Nanofabrication observation log | Research | Core | 2 | M | CMP-055, MAT-034, CHM-046 | T1: etched copper micrographs under the optical microscope. [research] [ADR-0020] | RES-023 |
| RES-023 | Nanofabrication analysis dossier | Research | Core | 2 | M | RES-022, CMP-024, CMP-022 | T2a: capacitance of HfO2 bridge films deposited on silicon. [research] [ADR-0020] [ADR-0022] | RES-024 |
| RES-024 | Nanofabrication condition survey | Research | Core | 2 | M | RES-023, CMP-073, MAT-046 | T2b1: electron microscopy with LaB6 source and gold-on-carbon resolution standard. [research] [ADR-0020] | RES-025 |
| RES-025 | Nanofabrication cross-reference study | Research | Core | 2 | M | RES-024, CMP-027, CHM-008 | T2b2: cryo-stage inspection of processed transistor stacks with quantum-domain cryogen. [research] [ADR-0017] [ADR-0020] | RES-026 |
| RES-026 | Nanofabrication simulation record | Research | Core | 3 | M | RES-025, CMP-079 | T3a: simulation-designed quantum-dot structures. [research] [ADR-0020] | RES-027 |
| RES-027 | Nanofabrication calibration report | Research | Core | 3 | M | RES-026, CMP-078 | T3b: dimensional models checked with cross-calibrated sensors. [research] [ADR-0020] | RES-028, RES-049 |
| RES-028 | Nanofabrication synthesis report | Research | Core | 3 | M | RES-027, RES-041, CMP-080 | T3c: converges with reaction-dynamics surface chemistry on a silicon-28 reference. [research] [ADR-0020] | — |

## Isotope calibration domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-029 | Isotope calibration observation log | Research | Core | 2 | M | CMP-069, MAT-014 | T1: counting natural thorium-series activity in monazite; no fission route. [research] [ADR-0020] [ADR-0022] | RES-030 |
| RES-030 | Isotope calibration analysis dossier | Research | Core | 2 | M | RES-029, CHM-018 | T2a: isotopic assay of the D2O bridge. [research] [ADR-0020] [ADR-0022] | RES-031 |
| RES-031 | Isotope calibration condition survey | Research | Core | 2 | M | RES-030, CMP-074, CMP-075 | T2b1: D-D neutron source with BF3 flux counting. [research] [ADR-0020] | RES-032 |
| RES-032 | Isotope calibration cross-reference study | Research | Core | 2 | M | RES-031, CMP-076, MAT-112 | T2b2: moderation benchmark in purified graphite with reaction-domain mass spectrometry. [research] [ADR-0017] [ADR-0020] | RES-033 |
| RES-033 | Isotope calibration simulation record | Research | Core | 3 | M | RES-032, CMP-078 | T3a: Core neutron-transport model checked with cross-calibrated sensors. [research] [ADR-0020] | RES-034 |
| RES-034 | Isotope calibration calibration report | Research | Core | 3 | M | RES-033, MAT-065 | T3b: lithium-6 standard cross-section benchmark. [research] [ADR-0020] | RES-035, RES-042 |
| RES-035 | Isotope calibration synthesis report | Research | Core | 3 | M | RES-034, RES-020, CMP-080 | T3c: converges with plasma-wall data on a silicon-28 reference. [research] [ADR-0020] | — |

## Reaction dynamics domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-036 | Reaction dynamics observation log | Research | Core | 2 | M | CMP-070, CMP-071 | T1: packed-bed reaction rates by gas chromatography. [research] [ADR-0020] | RES-037 |
| RES-037 | Reaction dynamics analysis dossier | Research | Core | 2 | M | RES-036, CHM-121, CHM-051 | T2a: naphtha reforming kinetics over the rhenium bridge catalyst. [research] [ADR-0007] [ADR-0020] [ADR-0022] | RES-038 |
| RES-038 | Reaction dynamics condition survey | Research | Core | 2 | M | RES-037, CMP-076 | T2b1: intermediate and product mapping by mass spectrometry. [research] [ADR-0020] | RES-039 |
| RES-039 | Reaction dynamics cross-reference study | Research | Core | 2 | M | RES-038, MAT-048, CHM-018 | T2b2: H/D exchange over palladium with isotope-domain D2O. [research] [ADR-0017] [ADR-0020] | RES-040 |
| RES-040 | Reaction dynamics simulation record | Research | Core | 3 | M | RES-039, CMP-077 | T3a: Core kinetic plant model in a predictive controller. [research] [ADR-0020] | RES-041 |
| RES-041 | Reaction dynamics calibration report | Research | Core | 3 | M | RES-040, CMP-078, CHM-019 | T3b: kinetic-isotope-effect benchmark with deuterium gas. [research] [ADR-0020] | RES-028, RES-042 |
| RES-042 | Reaction dynamics synthesis report | Research | Core | 3 | M | RES-041, RES-034, CMP-080 | T3c: converges with isotope cross-section data on a silicon-28 reference. [research] [ADR-0020] | — |

## Quantum states domain packs

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-043 | Quantum states observation log | Research | Core | 2 | M | CMP-068, CMP-062, CHM-005 | T1: discrete emission lines and liquid-nitrogen phase transitions. [research] [ADR-0020] | RES-044 |
| RES-044 | Quantum states analysis dossier | Research | Core | 2 | M | RES-043, CHM-008 | T2a: low-temperature phase behavior of the argon-nitrogen bridge mixture. [research] [ADR-0020] [ADR-0022] | RES-045 |
| RES-045 | Quantum states condition survey | Research | Core | 2 | M | RES-044, CMP-063, CHM-010 | T2b1: flux-quantum measurements with a SQUID at 4 K. [research] [ADR-0020] | RES-046 |
| RES-046 | Quantum states cross-reference study | Research | Core | 2 | M | RES-045, CMP-032, MAT-136 | T2b2: superconducting-domain Josephson junctions in mu-metal shielding. [research] [ADR-0017] [ADR-0020] | RES-047 |
| RES-047 | Quantum states simulation record | Research | Core | 3 | M | RES-046, CMP-079 | T3a: Core-designed quantum-dot state spectroscopy. [research] [ADR-0020] | RES-048 |
| RES-048 | Quantum states calibration report | Research | Core | 3 | M | RES-047, CMP-064 | T3b: state models benchmarked with SFQ readout logic. [research] [ADR-0020] [ADR-0025] | RES-014, RES-049 |
| RES-049 | Quantum states synthesis report | Research | Core | 3 | M | RES-048, RES-027, CMP-080 | T3c: converges with nanofabrication calibration on a silicon-28 reference. [research] [ADR-0020] | — |

## Simulation datasets

| ID | Name | Class | Scope | Phase | Req | Inputs | Role | Consumers |
|---|---|---|---|---|---|---|---|---|
| RES-050 | Planetary survey dataset | Research | Core | 3 | M | CMP-038, CMP-063, CMP-069, CMP-054, RES-007 | Orbital, magnetic, radiometric, and spectral assay survey for the planetary model; Core input. [research] [ADR-0090] | — |
| RES-051 | Industrial process dataset | Research | Core | 3 | M | CMP-038, CMP-016, CMP-070 | Logged plant operating data for the industrial model; Core input. [research] | — |
| RES-052 | Emergent-behavior dataset | Research | Core | 3 | M | CMP-067, CMP-038 | Archived population runs; sustained Core input for the First Population run. [research] [ADR-0090] | — |
| RES-053 | Extreme-energy experiment dataset | Research | Ext | 3 | E | CMP-038, CMP-078, CMP-075 | Calibrated extreme-energy records for a general-physics model; extension only, outside Core progression under ADR-0090. [research] [ADR-0018] [ADR-0090] | — |

## Open product decisions

- **Previous-tier packs as inputs.** The research-progression tier table states each tier
  uses the prior tier's output, so every domain tier consumes its own previous tier. This
  multiplies upstream demand; Phase 7 may replace it with a technology prerequisite instead.
- **T3c convergence.** Each T3c pack consumes one adjacent domain's T3b pack in a ring
  (Superconductivity from Quantum States, Plasma from Superconductivity, Isotope from Plasma,
  Reaction Dynamics from Isotope, Nanofabrication from Reaction Dynamics, Quantum States from
  Nanofabrication) plus the Silicon-28 enriched crystal. This makes the gas centrifuge needed
  for all T3c packs (see the components-file Silicon-28 decision).
- **Req alignment for upstream optional items.** Mandatory packs use Gold ingot MAT-046 and
  Palladium MAT-048 (Phase 2), and Deuterium gas CHM-019, Lithium-6-enriched lithium MAT-065,
  and Tungsten plasma-facing tile CMP-094 (Phase 3). The utility pack uses Low density
  structure CMP-409 and Flying robot frame CMP-414, and the production pack uses Productivity
  module USE-058. These should become M, or the pack inputs
  should be swapped in Phase 7.
- **Conventional packs.** Automation, logistic, military, and chemical packs keep vanilla
  recipes in Phase 1. Production and utility packs keep vanilla ingredients but move to Phase 2
  (processing unit and lead-acid battery are Phase 2). Overhauling pack recipes with Prometheus
  intermediates is left to Phase 7 under ADR-0070.
- **Orbital survey record.** Replaces the space science pack under ADR-0090 and feeds the
  Planetary survey dataset. Mapping vanilla infinite research, which used space science, is a
  Phase 8 task.
- **Datasets and findings.** Four dataset items follow the endgame-vision model stages.
  Model findings unlock technologies directly and are not items. The Emergent-behavior dataset
  depends on the open Core Level 2 gate. The Extreme-energy dataset is extension scope because ADR-0090 drops the
  general-physics model from Core. No separate Phase 4 research item is defined.
- **No conventional-pack inputs to domain packs.** Domain packs are made in domain facilities
  from instruments, samples, and bridge products. They run beside conventional packs in labs
  in Phase 2 and feed the Core in Phase 3.
