# ADR-0084: Select a Chip-Free Phase 2 Semiconductor Vacuum Bootstrap

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md), and [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md).

## Context

[ADR-0026](ADR-0026-phase-2-contemporary-semiconductor-capability.md) places contemporary CVD/PVD in Phase 2. [Infrastructure](../infrastructure.md) requires that the first semiconductor-vacuum equipment must not need chips whose fabrication needs that equipment. Ledger entry C-005 required a process-compatible vacuum family. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. The first Phase 2 high-vacuum service uses **oil-sealed rotary-vane roughing pumps** backing **oil diffusion pumps**. Both are built from conventional metals, motors, seals, and a hydrocarbon or silicone pump fluid, with relay/analog controls.
2. Neither pump requires packaged chips, semiconductor-grade sensors, or cleanroom-made parts.
3. Dry pumps and turbomolecular pumps are later, optional upgrades. They may require precision bearings and electronic controllers, including chips, because a working chip line already exists by then.
4. Exact pressures, pump-fluid chemistry, tiers, and recipes remain open.

## Options Considered

1. **Rotary-vane plus diffusion pumps first; dry and turbomolecular pumps later.** Selected.
2. **Turbomolecular pumps first.** Rejected. Their controllers create a chip self-dependency at startup.
3. **A single generic vacuum machine.** Rejected. It loses the visible bootstrap-then-upgrade progression and contamination tradeoff.

## Rationale

Diffusion pumps are a historically credible, electronics-free route to high vacuum. They break the vacuum/chip cycle while leaving a meaningful later upgrade: oil-free, cleaner vacuum.

## Consequences

- Positive: C-005 and the vacuum part of P0-1 are resolved at capability level.
- Trade-offs: A pump-fluid consumable is introduced; contamination risk can motivate the later upgrade.
- Follow-up: Set pump tiers and gates in Phases 7-8.

## Affected Design and Related Decisions

- Design documents: [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0026](ADR-0026-phase-2-contemporary-semiconductor-capability.md), [ADR-0075](ADR-0075-capability-based-machine-family-tiering.md).
- Supersedes / superseded by: None.
