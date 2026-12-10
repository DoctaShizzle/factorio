# ADR-0083: Select a Pentlandite Nickel Route for Pre-Core Invar

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Minerals and Refining](../minerals-and-refining.md), [Map and World Generation](../map-world-generation.md), [Endgame Vision](../endgame-vision.md), and [Product Catalog](../catalog/README.md).

## Context

[ADR-0076](ADR-0076-invar-mechanical-first-core-alignment.md) selected an Invar frame for the first-Core Calibration Reference Frame. It named hematite and pentlandite as candidate feeds and required Phase 5 to confirm a viable route. Pentlandite is already an eligible copper feed under [ADR-0029](ADR-0029-phase-2-semiconductor-mineral-feed-families.md). The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. Pentlandite-bearing magmatic Ni-Cu sulfide deposits are the selected nickel feed.
2. Pentlandite must be reachable by **mid Phase 2**, before the first Invar requirement, without a starting-region guarantee. Its placement and quantities remain open.
3. The route is: sulfide concentrate → matte smelting (with SO₂ off-gas to sulfuric-acid capture) → nickel refining to nickel metal. Copper and cobalt are recoverable coproducts.
4. Invar is alloyed from iron and nickel in an electric melting furnace, cast or forged, and conventionally machined into the alignment frame.

## Options Considered

1. **Pentlandite matte route.** Selected. It reuses an existing copper-feed family and gives SO₂ a sulfuric-acid sink.
2. **Laterite nickel (high-pressure acid leach).** Rejected for Core. It adds a new feed and a demanding leach process for a single early demand.
3. **Defer nickel feed selection.** Rejected. The first-Core graph needs a concrete source.

## Rationale

Pentlandite already sits in the shield-region geology and supplies copper and cobalt. Making it the nickel source creates a multi-product deposit with a real regional-expansion payoff before the first Core.

## Consequences

- Positive: P0-1's Invar branch has a complete capability path; nickel becomes available for superalloys, stainless steel, and plating.
- Trade-offs: A matte-smelting and nickel-refining stage, plus SO₂ capture, are required in Phase 2.
- Follow-up: Validate access distance in representative worlds, and set quantities and gates.

## Affected Design and Related Decisions

- Design documents: [Minerals and Refining](../minerals-and-refining.md), [Map and World Generation](../map-world-generation.md), [Endgame Vision](../endgame-vision.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0076](ADR-0076-invar-mechanical-first-core-alignment.md), [ADR-0029](ADR-0029-phase-2-semiconductor-mineral-feed-families.md).
- Supersedes / superseded by: Resolves the candidate-feed question left open by ADR-0076.
