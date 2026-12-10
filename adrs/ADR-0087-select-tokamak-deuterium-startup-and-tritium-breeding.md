# ADR-0087: Select Tokamak Deuterium Startup and Lithium-Blanket Tritium Breeding

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Power System](../power-system.md), [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md).

## Context

[Power System](../power-system.md) records a Phase 3 startup gap: no source for the first tritium is selected, and an unfuelled Tokamak cannot be assumed to breed its own initial fuel. Fission is optional under [ADR-0065](ADR-0065-practical-phase-2-fission-readiness.md), so a fission-irradiation tritium source would create a hidden mandatory dependency. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. The Tokamak can run in a low-output **deuterium–deuterium (D-D) startup mode**, fuelled by deuterium-enriched water from the Isotope/Calibration chain. D-D reactions produce some tritium and neutrons.
2. A **lithium breeding blanket** captures those neutrons to breed tritium. Tritium is recovered from the blanket and exhaust and stored as a fuel item.
3. Once enough tritium is accumulated, the Tokamak switches to full-output **D-T operation**, with the blanket sustaining breeding.
4. Lithium-6 enrichment of blanket lithium is an optional efficiency upgrade, not a startup prerequisite.
5. Fission-irradiated lithium is not a required tritium source.

## Options Considered

1. **D-D startup plus lithium-blanket breeding.** Selected. It is self-contained and fission-free, and it gives the first fusion plant a ramp-up phase.
2. **Tritium from fission-reactor lithium irradiation.** Rejected as mandatory. It would make optional fission a Phase 3 prerequisite. It may return later as an optional accelerator.
3. **A free initial tritium grant.** Rejected. It hides the loop and breaks material accounting.

## Rationale

D-D startup is physically credible and turns the first fusion plant into a staged commissioning project, matching the design intent that the first fusion reactor should feel like a major undertaking.

## Consequences

- Positive: Ledger entry C-016's tritium startup gap is closed at capability level; fission remains optional.
- Trade-offs: Commissioning is slow and needs a tritium recovery/storage stage and blanket handling.
- Follow-up: Set D-D output, breeding ratio, and switch-over thresholds in Phase 7.

## Affected Design and Related Decisions

- Design documents: [Power System](../power-system.md), [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0018](ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md), [ADR-0065](ADR-0065-practical-phase-2-fission-readiness.md).
- Supersedes / superseded by: None.
