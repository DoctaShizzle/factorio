# ADR-0089: Adopt the Product Catalog v1 Baseline

*Status: Accepted under user delegation; open decisions settled by ADR-0090 and ADR-0091; the freeze is the Phase 6A exit gate in [plan.md](../plan.md#phase-6a--confirm-the-300-hour-target-and-fill-era-gaps)*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Product Catalog](../catalog/README.md), [Plan](../plan.md), [Product Coverage Ledger](../reports/product-coverage-ledger.md), [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md), and [Product Taxonomy](../product-taxonomy.md).

## Context

[ADR-0088](ADR-0088-establish-product-catalog-location-and-schema.md) fixes the catalog location, schema, and granularity rules. Phase 6 of [plan.md](../plan.md) requires every product from mineral feeds to research ingredients to be enumerated with a role, source, and consumer or terminal purpose. On 2026-12-10 the user delegated product-level decisions through Phase 6 completion. The target is a playthrough of about 300 hours, with complexity comparable to Bob's/Angel's and credible against Space Exploration.

The catalog was drafted in three dependency-ordered waves and reconciled with [`tools/catalog-check.ps1`](../tools/catalog-check.ps1). The result has 853 entries: 681 are Core new products, inside the ADR-0088 review band. It has no errors, cycles, unresolved references, or orphans. The ten remaining warnings are deliberate alternative routes.

## Decision

1. **Baseline.** The nine section files in [`catalog/`](../catalog/README.md) form catalog v1. Product identity, class, scope, phase, and Req status follow the authority rule in ADR-0088.
2. **Product-level selections adopted with the baseline.** Most are delegated choices; the battery and robot items follow from them.
   - Hematite, malachite, and uraninite replace the vanilla iron, copper, and uranium ores. Wood stays as the only small-pole feed.
   - The four Phase 1 science packs keep their vanilla recipes. Production and utility packs move to Phase 2, because the processing unit becomes a Phase 2 microcontroller board.
   - Phase 1 uses SBR synthetic rubber. Crude-oil processing yields fuel gas, naphtha, kerosene, fuel oil, and lubricant. Sulfur comes from mandatory Claus recovery of hydrotreater sour gas; native sulfur and pyrite are alternatives.
   - A Phase 2 lead-acid battery replaces the vanilla battery. Flying robots, personal batteries, and personal roboports therefore become Phase 2. A Phase 1 capacitor bank replaces the accumulator.
   - The Phase 1 locomotive is electric, under [ADR-0073](ADR-0073-core-electric-only-rail.md). Rolling stock is catalogued with logistics entities, and road vehicles with usables.
   - A tungsten penetrator magazine and cannon shell replace uranium ammunition, because Core enrichment is fuel grade only. The atomic bomb, Spidertron, and combat-robot capsules are extension-only.
   - Each domain-pack tier takes its previous tier plus one new real input. The T3c synthesis reports pass a T3b pack from one domain to the next in a ring.
   - The gas centrifuge cascade replaces the vanilla centrifuge. It is mandatory because Phase 3 silicon-28 enrichment needs it.
   - The Planetary Simulation Core has three tiered building entries. The Unified Metrology Reference Array is a component mounted in the Core.
   - Provisionally, the rocket silo, rocket part, satellite, and space science pack are extension-only (`E`). This stays open until the final-milestone decision.
3. **Alternative routes.** A mandatory product may name optional alternative inputs only when at least one route stays mandatory. The ten validator warnings record such alternatives and are accepted.
4. **Open items.** Each section's `Open product decisions` list carries its unresolved product questions into Phase 7 review. Nothing on those lists becomes a requirement merely by appearing there.

## Options Considered

1. **Wait for user review of every product.** Rejected. The user delegated product-level decisions through Phase 6.
2. **Hit a numeric product target.** Rejected under [ADR-0006](ADR-0006-capability-based-intermediate-scope.md). The review band was used as a sanity check only.
3. **Adopt the validated v1 baseline, keep open lists, and leave the freeze to the user.** Selected.

## Rationale

A validated baseline gives Phase 7 stable IDs for recipes and gives Phase 8 stable IDs for research gating. The delegated selections remove vanilla dependencies that conflict with accepted decisions: uranium ammunition, a Phase 1 vanilla battery with no lead use, and unused coproducts. They also give otherwise idle materials real consumers. Keeping the rocket chain provisional avoids pre-empting the user's final-milestone decision.

## Consequences

- Positive: The full product graph is machine-checked, with a maximum chain depth of 24. Every product has a consumer or justified terminal role.
- Trade-offs: Phase 2 holds most of the catalog: 510 of 681 Core new products. Phase 3 and 4 breadth (89 and 21) is thin, so their playtime must come from scale and research rather than item count.
- Follow-up:
  - Decide the final milestone and the minimum simulation facilities.
  - Freeze catalog v1 before Phase 7 quantities.
  - Align [intermediate-products.md](../intermediate-products.md) on where rolling stock is catalogued.

## Affected Design and Related Decisions

- Design documents: [Product Catalog](../catalog/README.md), [Plan](../plan.md), [Product Coverage Ledger](../reports/product-coverage-ledger.md).
- Related ADRs: [ADR-0006](ADR-0006-capability-based-intermediate-scope.md), [ADR-0016](ADR-0016-late-game-defense-drones.md), [ADR-0020](ADR-0020-seven-distinct-domain-pack-tiers.md), [ADR-0071](ADR-0071-bound-core-defense-roster.md), [ADR-0073](ADR-0073-core-electric-only-rail.md), [ADR-0077](ADR-0077-domain-packs-not-array-construction-inputs.md), [ADR-0088](ADR-0088-establish-product-catalog-location-and-schema.md).
- Supersedes / superseded by: None.
