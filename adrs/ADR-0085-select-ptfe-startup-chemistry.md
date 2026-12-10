# ADR-0085: Select the Phase 2 PTFE Startup Chemistry

*Status: Accepted*
*Decision date: 2026-12-10*
*Last updated: 2026-12-10*

Related documents: [Chemical Processes](../chemical-processes.md), [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md), and [Phase 5 Gap Analysis](../reports/phase-5-gap-analysis.md).

## Context

[ADR-0064](ADR-0064-phase-2-ptfe-bootstrap.md) requires a PTFE-free bootstrap without nuclear HF, and [ADR-0078](ADR-0078-assign-phase-2-ptfe-finishing-equipment.md) assigns finishing to a non-PTFE press and thermal furnace. The upstream reagents and monomer route were open. Phase 5 blocker P0-3 required a credible first-output chain. The user delegated detailed decisions through Phase 6 on 2026-12-10.

## Decision

1. **Hydrogen fluoride:** fluorspar ([ADR-0049](ADR-0049-select-phase-2-fluorspar-feed-for-uf6-conversion.md)) reacts with sulfuric acid in a rotary kiln to give HF. Gypsum is a solid coproduct for construction materials or bounded landfill.
2. **Chloroform:** methane from the oil/gas chain is chlorinated with chlor-alkali chlorine. HCl is a coproduct returned to the HCl makeup loop ([ADR-0034](ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md)).
3. **Monomer:** chloroform and HF give chlorodifluoromethane (R-22) over an antimony-halide catalyst. R-22 pyrolysis gives tetrafluoroethylene (TFE), with HCl as a coproduct.
4. **Polymer:** TFE is polymerized by aqueous suspension in a stainless-steel or glass-lined autoclave that uses non-PTFE seals.
5. **Finishing:** PTFE resin is press-formed and sintered under ADR-0078.
6. HF, R-22, and TFE vessels in this startup chain use Monel/nickel-alloy, steel, or glass-lined construction, not PTFE.

## Options Considered

1. **R-22 pyrolysis route.** Selected. It is the industrial standard and reuses chlor-alkali chlorine and HCl handling.
2. **Direct fluorination of carbon.** Rejected. It needs elemental fluorine electrolysis early and is less controllable.
3. **Use nuclear-recovered HF.** Rejected by ADR-0064.

## Rationale

The route uses only Phase 2 feeds and process families already required elsewhere. It produces coproducts (HCl, gypsum) with existing consumers, and it keeps PTFE strictly downstream of its own startup.

## Consequences

- Positive: P0-3's PTFE half is closed at capability level.
- Trade-offs: Sulfuric acid, methane chlorination, and an antimony catalyst become Phase 2 requirements. The antimony source is assigned in the catalog.
- Follow-up: Set yields, catalyst life, and disposal rates in Phase 7.

## Affected Design and Related Decisions

- Design documents: [Chemical Processes](../chemical-processes.md), [Infrastructure](../infrastructure.md), [Product Catalog](../catalog/README.md).
- Related ADRs: [ADR-0064](ADR-0064-phase-2-ptfe-bootstrap.md), [ADR-0078](ADR-0078-assign-phase-2-ptfe-finishing-equipment.md), [ADR-0049](ADR-0049-select-phase-2-fluorspar-feed-for-uf6-conversion.md), [ADR-0034](ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md), [ADR-0035](ADR-0035-powered-polluting-gas-fluid-disposal.md).
- Supersedes / superseded by: Resolves the upstream reagent and monomer route left open by ADR-0064.
