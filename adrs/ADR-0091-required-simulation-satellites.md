# ADR-0091: Require Compute, Memory, and Observation Satellites for the First Population Run

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Endgame Vision](../endgame-vision.md), [Product Catalog](../catalog/README.md), and [Plan](../plan.md).

## Context

[ADR-0090](ADR-0090-first-population-final-milestone.md) makes the First Population run on Core Level 3 the final milestone. The run needs sustained compute, power, and population datasets. The [Endgame Vision](../endgame-vision.md) proposes satellite facilities around the Core: compute campus nodes, memory archive modules, regional observation facilities, and a calibration sub-network formed by the domain labs. Catalog v1 listed the three satellite buildings as optional. The vision's principles call for a distributed network but warn against arbitrary busywork. This is step 0b of Phase 7 in [plan.md](../plan.md#phase-7--complete-the-recipe-tree).

## Decision

1. **Required satellites.** The run requires at least one compute campus node, one memory archive module, and one regional observation facility.
2. **Observation facilities make the datasets.** Regional observation facilities produce the planetary survey, industrial process, and emergent-behavior datasets and submit them to the calibration frame.
3. **Growth scales with the network.** Population growth rate scales with connected compute and memory capacity. More satellites speed the run, but a minimum network can complete it.
4. **No forced distance.** Satellites connect to the Core through integration-bus segments. No minimum distance or regional placement rule applies; power, cooling, logistics, and land use shape the layout.
5. **Domain labs are an optional bonus.** Domain labs can act as the calibration sub-network and improve run efficiency or fidelity. They are not required during the run.

## Options Considered

1. **Fixed minimum count per satellite type.** Rejected: a count gate adds busywork without a scaling decision.
2. **One of each, with no scaling.** Rejected: it removes the reason to grow the network.
3. **Minimum distance or separate regions.** Rejected: arbitrary placement rules and extra world-generation dependency.
4. **Required domain labs during the run.** Rejected: it keeps all six domain chains running as a fixed tax at the end.
5. **One of each required, growth scales with compute and memory, bus-connected, labs optional.** Selected.

## Rationale

A small required network makes the final run reachable; scaling makes building more satellites a real choice about speed. Letting the integration bus, power, and cooling shape the layout keeps the distributed feel without arbitrary rules.

## Consequences

- Positive: The satellite buildings have a required role, and the datasets have a producing facility.
- Trade-offs: The integration bus and satellite inputs are now on the mandatory endgame path.
- Follow-up: Set scaling curves, bus capacity or range, satellite power and cooling, and the lab bonus in Phases 7-8.

## Affected Design and Related Decisions

- Design documents: [Endgame Vision](../endgame-vision.md), [Product Catalog](../catalog/README.md) (`05` and `08` sections), [Plan](../plan.md).
- Related ADRs: [ADR-0009](ADR-0009-endgame-assembly-proposals.md), [ADR-0025](ADR-0025-phase-2-cpu-supply-and-superconducting-core-compute.md), [ADR-0090](ADR-0090-first-population-final-milestone.md).
- Supersedes / superseded by: None.
