# ADR-0080: Replace Stellar-Scale Solar with Aneutronic Proton–Boron Fusion in Phase 4

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Power System](../power-system.md), [Infrastructure](../infrastructure.md), [Intermediate Products](../intermediate-products.md), [Technical Architecture](../technical-architecture.md), [Product Coverage Ledger](../reports/product-coverage-ledger.md), and [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md).

## Context

[ADR-0018](ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md) selected three Phase 4 route identities: the Hawking Radiation Engine, cross-universe exergy-gradient extraction, and stellar-scale solar collection with beamed transmission. [ADR-0069](ADR-0069-target-factorio-2-1-base-game.md) targets Factorio 2.1 without a required DLC, so the stellar route had no space-platform implementation. Phase 5 recorded this as P0 blocker P0-5 and coverage-ledger entry C-019 (missing).

On 2026-12-10 the user chose to replace the stellar-solar route with another DLC-independent route rather than design an independent space implementation. The user then delegated the choice of replacement, within the established constraints, so that Phase 6 could proceed without further small decisions.

The replacement had to keep at least three distinct Phase 4 routes, avoid steam conversion after Phase 2, require no DLC or space platform, and fit the post-Core principle that Phase 4 exceeds contemporary industrial capability.

## Decision

1. Remove stellar-scale solar collection with beamed transmission from the Phase 4 roster. Keep it only as a historical candidate.
2. Select **aneutronic proton–boron-11 (p-¹¹B) fusion with direct energy conversion** as the third Phase 4 route. The Phase 4 roster is the Hawking Radiation Engine, cross-universe exergy-gradient extraction, and p-¹¹B fusion.
3. The route's identity is:
   - **Fuel:** hydrogen (protons) and boron enriched in boron-11, sourced from a borate (borax) feed through boron-isotope separation. It does not use tritium or a breeding blanket.
   - **Conversion:** direct conversion of charged fusion products through electrostatic/inductive collection, with a thermal-photovoltaic or Brayton secondary stage for radiated losses left open. It does not use steam.
   - **Gate:** Planetary Simulation Core-validated plasma confinement is the post-Core capability that makes the route possible. The exact Core relationship and research gate remain open, as for the other Phase 4 routes.
4. Keep exact confinement geometry, output values, fuel quantities, boron-enrichment level, construction materials, and research gates open.

## Options Considered

1. **Design a DLC-independent stellar implementation** (for example, a scripted off-map collector with a ground receiver). Rejected by the user in favour of replacement; it would add a bespoke space abstraction without a supporting space system in Core.
2. **Antimatter annihilation.** Rejected as a route: it is an energy carrier, not a net primary source, unless an external antimatter source is invented. It remains a reserve concept.
3. **Rotating black-hole (Penrose/Blandford–Znajek) extraction.** Rejected: it overlaps the Hawking route's containment theme and would make two of three Phase 4 routes black-hole-based.
4. **Vacuum or zero-point energy.** Rejected: it overlaps the speculative field-coupling identity of the cross-universe exergy route.
5. **Deep-mantle geothermal.** Rejected: it is an upgrade of the Phase 3 geothermal route, not a distinct identity.
6. **Aneutronic p-¹¹B fusion with direct conversion.** Selected: it requires no DLC, is distinct from the Phase 3 D-T Tokamak (no neutron activation, no tritium breeding, non-thermal direct conversion), and connects to existing mineral (borax), isotope-separation, and plasma domains.

## Rationale

p-¹¹B fusion is a recognised aneutronic fuel cycle. Its very high ignition requirements place it credibly beyond contemporary practice, so a Core-enabled confinement breakthrough is a coherent post-Core gate. Most of its energy is carried by charged alpha particles, which supports a direct-conversion identity rather than a heat engine. This keeps Phase 4 diversity:

- Hawking: a gravitational source with TPV conversion and a finite source lifetime.
- Exergy tap: a speculative exotic source with direct field coupling.
- p-¹¹B: a material-fuelled, logistics-bearing route with direct charged-particle conversion.

The route also gives late-game demand to borax, boron-isotope separation in the Isotope/Calibration domain, and the plasma and superconducting chains, rather than depending on an off-map abstraction.

## Consequences

- Positive: All three Phase 4 routes are implementable on Factorio 2.1 without DLC, which closes coverage entry C-019 at the route-identity level.
- Positive: Borate feeds gain a Phase 4 consumer alongside optional absorber and glass roles.
- Trade-offs: Phase 4 now has two fusion-adjacent identities across phases (D-T Tokamak in Phase 3, p-¹¹B in Phase 4). Their differences — fuel, neutron behaviour, conversion, and the Core gate — must remain visible in gameplay.
- Trade-offs: Launch and space product families lose their only selected Phase 4 consumer; their retention or modification is now governed only by the base-game launch disposition.
- Follow-up: Define the boron-11 enrichment stage, direct-converter construction, confinement equipment, outputs, and the research gate in Phases 6-8.

## Affected Design and Related Decisions

- Design documents: [Power System](../power-system.md), [Infrastructure](../infrastructure.md), [Intermediate Products](../intermediate-products.md), [Technical Architecture](../technical-architecture.md), [Product Coverage Ledger](../reports/product-coverage-ledger.md), [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md), and [Plan](../plan.md).
- Related ADRs: [ADR-0011](ADR-0011-hawking-radiation-endgame-generator.md), [ADR-0018](ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md), [ADR-0069](ADR-0069-target-factorio-2-1-base-game.md).
- Supersedes / superseded by: Partially supersedes ADR-0018 decision item 2 (the stellar-solar route) and the stellar-route sentence of ADR-0069.
