# ADR-0090: Select the First Population Run as the Final Milestone

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Endgame Vision](../endgame-vision.md), [Research and Progression](../research-progression.md), [Power System](../power-system.md), [Product Catalog](../catalog/README.md), and [Plan](../plan.md).

## Context

The [Endgame Vision](../endgame-vision.md) builds a planetary digital twin that hosts populations of information-based entities. The Planetary Simulation Core activates at the end of Phase 2 under [ADR-0017](ADR-0017-phase-2-core-and-bridge-prerequisites.md). Core Levels 2 and 3 are cataloged in Phase 3. The final milestone was open: a win condition, staged commissioning, or a continued sandbox.

[ADR-0089](ADR-0089-adopt-product-catalog-v1-baseline.md) left the rocket silo, rocket part, satellite, and space science pack provisionally extension-only. Phase 4 had no mandatory items. The decision is step 0a of Phase 7 in [plan.md](../plan.md#phase-7--complete-the-recipe-tree).

## Decision

1. **Final milestone: First Population.** After Core Level 3 is commissioned, its information-based model hosts a population tracked by a population meter.
2. **Sustained run.** The population grows only while the network sustains the run's required compute, power, and population-dataset throughput. A shortfall stalls growth and does not erase progress. Rates, decay, and presentation are balance details for Phases 7-8.
3. **Victory and afterwards.** Reaching the population threshold triggers the game's victory. Play then continues as a plain sandbox with no further designed progression.
4. **Phase 4 power is required.** The run's sustained power demand is set so that at least one Phase 4 route is needed: the Hawking engine, the cross-universe exergy tap, or p-¹¹B fusion. The player chooses which; no single route is mandatory.
5. **Rocket chain in Core.** The base-game rocket launches an **orbital survey satellite** in Phase 3. Each launch returns an **orbital survey record**, which replaces the space science pack and feeds the planetary survey dataset. The rocket silo, rocket part, satellite, and record become mandatory. There is still no launch victory.
6. **General-physics model leaves Core.** The proposed general-physical model and its extreme-energy dataset become extension scope.

## Options Considered

1. **Win at Core Level 3 commissioning.** Rejected: one building completion is a weak test of a throughput game.
2. **Model-stage commissioning (planetary, industrial, then population).** Not selected as the structure. Core Levels 1-2 remain progression stages, not separate commissioning goals.
3. **Regional campus commissioning before the final run.** Rejected: high logistics and world-generation cost for little added meaning.
4. **Population meter with a threshold, reached through a sustained run.** Selected.
5. **Continue into a general-physics model after victory.** Rejected in favor of a plain sandbox.

## Rationale

A sustained run tests the whole factory rather than one craft, and fits the vision's "computational civilization" hook. Tying it to Phase 4 power gives Phase 4 a required role without forcing one speculative route. The survey satellite reuses a base-game system for planetary data, so the rocket gains a Core purpose without a second victory.

## Consequences

- Positive: Phase 4 has a required purpose. The endgame has a clear, measurable goal. The rocket has a Core role.
- Trade-offs: The rocket chain makes rocket fuel, solid fuel, radar, and the Phase 2 LFP battery chain mandatory through the satellite. Phases 7-8 must balance the run's power level against the Phase 3 routes.
- Follow-up:
  - Decide the minimum simulation facilities that the run requires (Phase 7 step 0b).
  - Set the population threshold, growth rates, run inputs, and survey-launch cadence in Phases 7-8.
  - Map vanilla infinite research, which used the space science pack, in Phase 8.

## Affected Design and Related Decisions

- Design documents: [Endgame Vision](../endgame-vision.md), [Product Catalog](../catalog/README.md) (`05`, `07`, and `08` sections), [Plan](../plan.md).
- Related ADRs: [ADR-0009](ADR-0009-endgame-assembly-proposals.md), [ADR-0011](ADR-0011-hawking-radiation-endgame-generator.md), [ADR-0017](ADR-0017-phase-2-core-and-bridge-prerequisites.md), [ADR-0018](ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md), [ADR-0039](ADR-0039-phase-2-lfp-battery-storage.md), [ADR-0069](ADR-0069-target-factorio-2-1-base-game.md), [ADR-0080](ADR-0080-replace-stellar-solar-with-aneutronic-fusion.md), [ADR-0089](ADR-0089-adopt-product-catalog-v1-baseline.md).
- Supersedes / superseded by: Amends the provisional rocket-chain scope in ADR-0089.
