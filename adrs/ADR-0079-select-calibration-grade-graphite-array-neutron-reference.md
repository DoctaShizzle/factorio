# ADR-0079: Select Calibration-Grade Graphite as the Array Neutron Reference

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Endgame Vision](../endgame-vision.md), [Intermediate Products](../intermediate-products.md), [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Infrastructure](../infrastructure.md), and [Plan](../plan.md).

## Context

ADR-0017 requires the Unified Metrology Reference Array before first-Core construction. ADR-0037 deferred the Array's neutron-reference material while requiring the selected input to have a pre-Core supply route and no enriched-fission-fuel dependency. The Array also requires a finite, concrete material choice before its physical bill of materials can be finalized.

Calibration-grade graphite is compatible with a carbon/feedstock path and avoids turning uranium, thorium, or enriched fuel into a first-Core prerequisite.

## Decision

1. Use a calibration-grade graphite reference standard as the selected neutron-reference material for the Unified Metrology Reference Array.
2. The reference is a physical, qualified graphite artifact; it is distinct from generic graphite moderator, shielding, battery-anode, refractory, or support material.
3. The graphite reference supply must be reachable and producible before first-Core construction.
4. The supply route must not require enriched uranium, thorium fuel, plutonium, or any operating fission facility.
5. Exact carbon feed, purification, isotope/specification target, forming, finishing, qualification, machine family, product identity, recipe, quantities, and technology gate remain deferred to the product, recipe, and research phases.
6. Other candidate Array materials remain open until the complete pre-Core bill of materials is established.

## Options Considered

1. **Calibration-grade graphite reference standard.** Accepted. It provides a non-fission neutron-reference function and can follow a carbon-purification route.
2. **Deuterium-enriched water.** Rejected for this reference slot. It is already assigned to an isotope/calibration bridge and would add avoidable coupling between the neutron reference and a separate isotope chain.
3. **A fission-derived or fuel-qualified reference.** Rejected because it would conflict with the selected optional-fission and no-enriched-fuel first-Core boundaries.
4. **Continue deferring the reference.** Rejected for this gate. A deferral remains permissible only while explicit downstream work is mandatory; the first-Core material graph now needs a concrete reference role.

## Rationale

A dedicated graphite reference provides a bounded, inspectable physical input that can be sourced from ordinary carbon/graphite supply instead of a mandatory nuclear cycle. Selecting it now closes a hidden first-Core dependency while preserving later purity and process choices.

## Consequences

- Positive: the Array no longer has an unspecified neutron-reference dependency, and the first-Core graph is independent of fission and SFQ compute.
- Negative or trade-offs: Phase 5 coverage must verify an ordinary graphite feed and a pre-Core purification/qualification route; unrelated graphite products cannot substitute for the qualified reference without explicit eligibility.
- Follow-up work: demonstrate source, purification, forming, inspection, and pre-Core access in Phases 5-7; define the reference's product form and technology gate in Phases 6-8.

## Affected Design and Related Decisions

- Design documents: [Endgame Vision](../endgame-vision.md), [Intermediate Products](../intermediate-products.md), [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Infrastructure](../infrastructure.md), and [Plan](../plan.md).
- Related ADRs: [ADR-0017](ADR-0017-phase-2-core-and-bridge-prerequisites.md), [ADR-0022](ADR-0022-phase-2-bridge-mappings-and-core-dependencies.md), [ADR-0077](ADR-0077-domain-packs-not-array-construction-inputs.md).
- Supersedes / superseded by: Supersedes the deferral in [ADR-0037](ADR-0037-defer-array-neutron-reference-material.md) and replaces it with a selected material role. The deferral guardrail remains intact: no enriched-fission-fuel dependency.
