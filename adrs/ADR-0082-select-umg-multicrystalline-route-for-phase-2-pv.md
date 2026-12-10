# ADR-0082: Select an Upgraded-Metallurgical Multicrystalline Route for Phase 2 PV

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Power System](../power-system.md), [Minerals and Refining](../minerals-and-refining.md), [Product Catalog](../catalog/README.md), and [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md).

## Context

[ADR-0038](ADR-0038-select-phase-2-crystalline-silicon-pv.md) selected crystalline-silicon PV on a dedicated Phase 2 route that must not depend on CPU wafer, chip, or cleanroom fabrication. It left open the silicon grade, process steps, and whether the route shares an intermediate with electronic-grade polysilicon. Phase 5 blocker P0-4 required a source-to-output path. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. Phase 2 PV shares only **metallurgical silicon** from the submerged-arc furnace ([ADR-0033](ADR-0033-phase-2-submerged-arc-silicon-reduction.md)) with the CPU path.
2. The first PV tier upgrades metallurgical silicon by slag/acid refining and **directional solidification** into **cast multicrystalline ingots**. It does not use the trichlorosilane/electronic-grade polysilicon route of [ADR-0032](ADR-0032-select-trichlorosilane-route-for-phase-2-polysilicon.md).
3. Ingots are sawn into PV wafers and processed into diffused-junction cells with screen-printed metal contacts, then laminated with glass and polymer encapsulant into panels. PV processing does not require a cleanroom.
4. A later PV upgrade may use electronic-grade polysilicon and monocrystalline wafers for higher efficiency. That is the meaningful purity-versus-cost tradeoff; its phase and gate remain open.
5. Exact dopant sources, contact metals, and grades remain recipe-level choices. They must not add a new mineral access deadline earlier than the PV unlock.

## Options Considered

1. **Shared metallurgical silicon, then a UMG multicrystalline PV route.** Selected.
2. **Share electronic-grade polysilicon with the CPU path.** Rejected for the first tier. It would make the PV unlock wait on the trichlorosilane chain and erase the purity tradeoff.
3. **Fully separate PV silicon from quartz.** Rejected. It would duplicate the submerged-arc stage without a gameplay difference.

## Rationale

The selected route gives PV a dedicated, Phase 2-compatible path that branches after a genuinely shared stage. It also creates a visible upgrade decision between cheap, lower-efficiency cast cells and later high-purity monocrystalline cells.

## Consequences

- Positive: P0-4's PV path is complete at capability level and independent of CPU wafers and cleanrooms.
- Trade-offs: A directional-solidification furnace and a wafer-saw stage are added to Phase 2.
- Follow-up: Set cell efficiency, panel output, and the later monocrystalline upgrade gate in Phases 7-8.

## Affected Design and Related Decisions

- Design documents: [Power System](../power-system.md), [Minerals and Refining](../minerals-and-refining.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0038](ADR-0038-select-phase-2-crystalline-silicon-pv.md), [ADR-0032](ADR-0032-select-trichlorosilane-route-for-phase-2-polysilicon.md), [ADR-0033](ADR-0033-phase-2-submerged-arc-silicon-reduction.md).
- Supersedes / superseded by: Resolves the grade, process, and shared-stage questions left open by ADR-0038.
