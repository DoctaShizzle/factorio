# ADR-0086: Select Zirconium-Hafnium Separation and Metal Chemistry

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Power System](../power-system.md), [Product Catalog](../catalog/README.md).

## Context

[ADR-0045](ADR-0045-phase-2-zirconium-hafnium-separation-stage.md) requires a distinct Zr/Hf separation stage serving CPU HfO₂, zirconium cladding, and hafnium absorbers, but left chemistry, equipment, and product forms open. Phase 5 blocker P0-3 required a credible first-output chain with independent demand profiles. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. Zircon concentrate is **carbochlorinated** with chlorine and carbon into mixed Zr/Hf tetrachloride.
2. The mixed chloride is separated by **liquid–liquid solvent extraction** into zirconium and hafnium oxide/chloride streams.
3. **Zirconium:** purified ZrCl₄ is reduced with magnesium (**Kroll process**) to zirconium sponge, then alloyed into zirconium-alloy cladding tube. Magnesium chloride is recycled by electrolysis to magnesium and chlorine.
4. **Hafnium:** the hafnium stream gives HfO₂ for the CPU dielectric branch. A separate Kroll reduction gives hafnium metal for absorber forming.
5. The separation stage may run at different ratios than downstream demand. Surplus zirconium oxide is a useful refractory/ceramic material, so unequal demand has a legitimate sink.

## Options Considered

1. **Carbochlorination, solvent extraction, and Kroll reduction.** Selected.
2. **Caustic fusion with fractional crystallization.** Rejected. It is slower and less distinct as a gameplay stage, with a weaker link to the chlorine economy.
3. **Extractive distillation of chlorides.** Rejected for Core. It is credible but adds a separate high-temperature column family for one stream.

## Rationale

The route reuses chlorine, carbon, and magnesium handling. It produces separate Zr and Hf outputs with independent consumers, and it gives surplus ZrO₂ a non-artificial sink in ceramics and refractories.

## Consequences

- Positive: The Zr/Hf part of P0-3 and the hafnium branch of P0-1 are resolved at capability level.
- Trade-offs: Kroll reduction and magnesium/chlorine recycling become Phase 2 capabilities.
- Follow-up: Set ratios and balances in Phase 7.

## Affected Design and Related Decisions

- Design documents: [Minerals and Refining](../minerals-and-refining.md), [Chemical Processes](../chemical-processes.md), [Power System](../power-system.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0044](ADR-0044-phase-2-shared-zircon-supply-for-fission-cladding.md), [ADR-0045](ADR-0045-phase-2-zirconium-hafnium-separation-stage.md), [ADR-0065](ADR-0065-practical-phase-2-fission-readiness.md).
- Supersedes / superseded by: Resolves the chemistry, equipment, and product-form questions left open by ADR-0045.
