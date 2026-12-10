# ADR-0081: Select a Synthetic-Graphite Route for the Array Neutron Reference

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Endgame Vision](../endgame-vision.md), [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Product Catalog](../catalog/README.md), and [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md).

## Context

[ADR-0079](ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md) selected a calibration-grade graphite reference for the Unified Metrology Reference Array but left its carbon feed, purification, forming, and qualification route open. Phase 5 blocker P0-2 required an ordinary, pre-Core, fission-free route. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. Produce the reference from **synthetic graphite**: petroleum coke from the single-oil chain ([ADR-0003](ADR-0003-single-oil-type.md)) with a coal-tar pitch binder is formed, baked, and graphitized in a high-temperature graphitization furnace.
2. Purify the graphitized blank by **halogen (chlorine) purification** using chlor-alkali chlorine ([ADR-0034](ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md)). The chloride off-gas is a coproduct that goes to HCl recovery or ordinary powered disposal under [ADR-0035](ADR-0035-powered-polluting-gas-fluid-disposal.md).
3. Machine and qualify the purified blank into the reference artifact through conventional precision machining and a metrology inspection step. Qualification does not require a neutron source or operating reactor.
4. Synthetic graphite is a shared Phase 2 material. It also serves submerged-arc furnace electrodes and LFP anode material. Only the purified, qualified artifact may fill the Array reference role.
5. Natural flake graphite from graphite-bearing deposits remains a regional alternative feed for ordinary graphite uses. It is not required for the Array.

## Options Considered

1. **Synthetic graphite from petroleum coke and pitch.** Selected. It uses guaranteed oil and coal-derived feeds and avoids a new access deadline.
2. **Purified natural flake graphite as the only route.** Rejected as mandatory. It would make a mountain-range deposit a first-Core access requirement.
3. **Thermal purification only (no halogen).** Rejected. It does not give chlor-alkali chlorine a meaningful consumer and is less credible for nuclear-grade boron removal.

## Rationale

The route is fission-free, reachable before the first Core, and reuses existing oil, coal, and chlor-alkali capability. It also produces a shared graphite material with several real consumers, rather than a single-use chain.

## Consequences

- Positive: P0-2 has a complete capability-level route; graphitization and halogen purification become reusable stages.
- Trade-offs: A graphitization furnace family and a purification process are required before the first Core.
- Follow-up: Set quantities, purity targets, and research gates in Phases 7-8.

## Affected Design and Related Decisions

- Design documents: [Endgame Vision](../endgame-vision.md), [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0079](ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md), [ADR-0034](ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md), [ADR-0035](ADR-0035-powered-polluting-gas-fluid-disposal.md).
- Supersedes / superseded by: Resolves the route left open by ADR-0079 item 5.
