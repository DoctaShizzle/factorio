# Project Prometheus: Design Coverage and Product-Tree Plan

*Status: Working plan*

## Purpose

Use this plan to bring the design documents into a clean, consistent state and then establish complete coverage of the player-facing production and progression tree:

**mineral feeds -> pure raw materials -> manufactured products -> buildable/usable outputs and research ingredients**

This is an execution roadmap, not a design decision record or a replacement for the domain design documents. It defines the order of work, deliverables, and gates. The detailed product names, recipes, quantities, and technologies are not considered final until their designated phases.

## Scope

The coverage work includes:

- Mineral deposits, mined feeds, and refining outputs.
- Manufactured materials and components used by other products.
- Buildings, machines, infrastructure, and their construction requirements.
- Player and factory utilities, including vehicles and their fuel.
- Weapons and ammunition.
- Armor equipment, utilities, and modules.
- Research ingredients and, later, the technologies that consume or unlock them.
- Endgame and other progression-critical products.
- Other Factorio-style families, including logistics/control items, maintenance consumables, terrain products, biological/agricultural products, and launch/space outputs, must be explicitly classified as in scope, cross-referenced, vanilla retained/modified/replaced, extension, unresolved, or out of scope.

For counting and traceability, distinguish product types from placeable entities, machine families, tiers/variants, recipes, and technologies. An item may have multiple roles; give it one primary category and record other roles as tags.

## Documentation Model

Design documents and ADRs have separate jobs:

- **Design documents** describe the current intended design. They are the source of truth for scope, behavior, systems, dependencies, and current open questions. Keep historical option-by-option deliberation out of them; link to relevant ADRs when rationale matters.
- **ADRs** preserve dated decision history: context, options considered, decision and status, rationale, consequences, and links to affected design documents and related ADRs. Superseded decisions remain available and point to their replacements.
- **Reports** such as the comparative gap analysis remain evidence and analysis, not automatically approved design or ADRs. Accepted findings are recorded as decisions and reflected in current-state design documents.
- **This plan** tracks the work sequence and gates; it is not the source of truth for domain design or a historical decision log.

The ADR location, naming convention, canonical coverage-ledger location, and exact document boundaries are Phase 0 decisions. Do not start a broad migration before agreeing on these conventions.

## Working Rules

- Treat existing inventories and the gap analysis as candidates to verify, not as approved counts or mandatory scope.
- Prefer meaningful engineering choices and progression capabilities over catalog size or recipe count.
- Every mandatory product must have a clear source and a legitimate use. A buildable or usable endpoint may be a terminal goal.
- Review single-consumer intermediates for whether they should instead be a direct recipe input; do not add artificial consumers just to satisfy a numeric rule.
- Every mandatory chain must trace to an approved mineral feed or vanilla starting resource.
- Account for recipe coproducts with a useful consumer, bounded operating buffer, production control, or permitted disposal. Ordinary gas/fluid disposal consumes power and produces pollution under [ADR-0035](adrs/ADR-0035-powered-polluting-gas-fluid-disposal.md). The narrow nuclear-cycle exception under [ADR-0068](adrs/ADR-0068-continuous-nuclear-waste-disposal.md) permits continuous disposal of conditioned residues and surplus depleted oxide with power/material costs, slight pollution, and no tracked storage cap. Free or silent discarding, bypassing required recovery, and unhandled permanent accumulation remain unacceptable.
- Multiple routes are for meaningful tradeoffs, not a requirement for every product.
- Keep core-mod and optional-extension scope explicit.
- Record decisions once in the appropriate ADR and maintain current state in the owning design document.

## Source Documents and Starting Evidence

Use these as inputs to the work, checking their current state during the relevant phase:

- [mod-overview.md](mod-overview.md) — mission, pillars, scope, system map, and current open design questions.
- [minerals-and-refining.md](minerals-and-refining.md) — deposit tiers, recovery candidates, pure-material candidates, and refining route patterns.
- [infrastructure.md](infrastructure.md) — infrastructure inventory and family register, with [support systems](infrastructure-support-systems.md) and [construction materials](infrastructure-construction-materials.md).
- [catalog/](catalog/README.md) — the Phase 6 product catalog.
- [gap-analysis-report-16-11-26.md](reports/gap-analysis-report-16-11-26.md) — current Phase 3 comparative assessment and prioritized gap ledger.
- [gap-analysis-report-11-11-26.md](reports/gap-analysis-report-11-11-26.md) and [market-research-report.md](reports/market-research-report.md) — earlier comparative and market hypotheses, assessed in the updated report.
- [chemical-processes.md](chemical-processes.md), [intermediate-products.md](intermediate-products.md), [military-system.md](military-system.md), [power-system.md](power-system.md), [logistics-system.md](logistics-system.md), [research-progression.md](research-progression.md), [endgame-vision.md](endgame-vision.md), and other linked domain documents — consult as the audit reaches each domain.

The document inventory and its references may change during the documentation cleanup. Record those changes in the source-of-truth map rather than silently duplicating or moving design content.

## Current Status

*Last updated: 2026-12-10*

- **Phases 0-5:** Complete. Their outcomes are summarized below.
- **Phase 6:** The product catalog v1 is complete under [ADR-0089](adrs/ADR-0089-adopt-product-catalog-v1-baseline.md). The final milestone ([ADR-0090](adrs/ADR-0090-first-population-final-milestone.md)) and the minimum simulation facilities ([ADR-0091](adrs/ADR-0091-required-simulation-satellites.md)) are decided.
- **Next:** Phase 6A: confirm the 300-hour target and fill content gaps in game Phases 2-4. The catalog freeze is its exit gate; Phase 7 starts after it.
- **Documentation cleanup (2026-12-10):**
  - Reports, the coverage ledger, and the migration map moved to [reports/](reports/README.md).
  - [Infrastructure](infrastructure.md) was split into [support systems](infrastructure-support-systems.md) and [construction materials](infrastructure-construction-materials.md).
  - The completed phase records in this plan were condensed. Their full text is in Git history before 2026-12-10.

## Phased Work Plan

### Completed Phases 0-5

Decisions are in the [ADR index](adrs/README.md). Evidence is in [reports/](reports/README.md).

| Phase | Objective | Completed | Outcome and evidence |
|---|---|---|---|
| 0 - Conventions | Separate current design, decision history, and coverage data | 2026-11-12 | [Documentation conventions](documentation-conventions.md), [product taxonomy](product-taxonomy.md), [documentation map](documentation-map.md), drs/, and 	emplates/. The pilot was [map-world-generation.md](map-world-generation.md). |
| 1 - Pilot and migration | Migrate design documents to current state plus ADRs | 2026-11-12 | The user accepted the pilot. The [migration map](reports/migration-map.md) records content moves; [ADR-0001](adrs/ADR-0001-geological-biome-layout.md)-[ADR-0016](adrs/ADR-0016-late-game-defense-drones.md) hold migrated history. Machine Systems was subsumed into Infrastructure. Missing-source references were resolved without inventing content. |
| 2 - High-impact decisions | Resolve or bound cross-domain decisions and align the Power System | Unknown (before 2026-11-16) | [ADR-0017](adrs/ADR-0017-phase-2-core-and-bridge-prerequisites.md)-[ADR-0068](adrs/ADR-0068-continuous-nuclear-waste-disposal.md) record the decisions. Deferred details are carried forward below. |
| 3 - Gap verification | Give a disposition to every gap-report recommendation | 2026-11-16 | The [Phase 3 gap analysis](reports/gap-analysis-report-16-11-26.md) is frozen as an analysis baseline, not an approved item list. |
| 4 - Infrastructure alignment | Align the constructable and usable family scope | 2026-11-16 | The [family register](infrastructure.md#family-scope-and-counting-register), the [construction-demand map](infrastructure-construction-materials.md#high-level-construction-demand-and-supply-status), and the [product-family checklist](intermediate-products.md#factorio-product-family-coverage-checklist) cover this scope. [ADR-0069](adrs/ADR-0069-target-factorio-2-1-base-game.md)-[ADR-0078](adrs/ADR-0078-assign-phase-2-ptfe-finishing-equipment.md) record version, vanilla-overhaul, defense, enemies, rail, dispatch, tiering, Invar alignment, Array-pack, and PTFE-finishing decisions. |
| 5 - Coverage gate | Prove full capability coverage before the catalog | 2026-12-10 (accepted under user delegation) | The [coverage ledger](reports/product-coverage-ledger.md) has 61 entries. The [Phase 5 gap analysis](reports/phase-5-gap-analysis.md) gave a conditional pass. All P0 blockers were closed at capability level by [ADR-0079](adrs/ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md)-[ADR-0087](adrs/ADR-0087-select-tokamak-deuterium-startup-and-tritium-breeding.md): graphite, stellar replacement by p-11B fusion, PV, nickel, vacuum, PTFE, Zr/Hf, and Tokamak startup. |

### Carried-Forward Constraints and Deferrals

These deferrals were set in Phases 2-5. They bind later phases. The ADRs hold the full conditions; do not assume anything they leave open.

| Topic | Binding decisions | Deferred detail | Resolve in |
|---|---|---|---|
| Uranium enrichment target | [ADR-0051](adrs/ADR-0051-defer-phase-2-uranium-enrichment-target.md), [ADR-0056](adrs/ADR-0056-share-uranium-fuel-enrichment-grade-with-thorium-seed.md) | Numeric U-235 target, which also applies to the thorium seed. Treat 3-5% as background only. | Phase 7, before enrichment or fuel quantities |
| Nuclear recovery and disposal | [ADR-0052](adrs/ADR-0052-require-phase-2-depleted-uf6-tails-handling.md)-[ADR-0054](adrs/ADR-0054-select-depleted-uf6-output-fates.md), [ADR-0057](adrs/ADR-0057-require-phase-2-reprocessing-for-spent-uranium-fuel.md), [ADR-0063](adrs/ADR-0063-select-depleted-uranium-oxide-reuse.md), [ADR-0066](adrs/ADR-0066-select-phase-2-nuclear-recovery-flows.md), [ADR-0068](adrs/ADR-0068-continuous-nuclear-waste-disposal.md) | Forms, chemistry, yields, throughput, and emission rates. Never accumulating waste storage; no plutonium or military link. | Phase 7 |
| Thorium and monazite recovery | [ADR-0055](adrs/ADR-0055-select-phase-2-thorium-oxide-seed-blanket-architecture.md), [ADR-0060](adrs/ADR-0060-select-phase-2-monazite-thorium-feed.md) | Recovery chemistry, grades, residues, and deposit assignment | Phase 7; world-generation validation |
| PV and LFP production | [ADR-0038](adrs/ADR-0038-select-phase-2-crystalline-silicon-pv.md)-[ADR-0040](adrs/ADR-0040-phase-2-lfp-feed-sources-and-access.md), [ADR-0082](adrs/ADR-0082-select-umg-multicrystalline-route-for-phase-2-pv.md) | Grades, cell and pack design, capacities, and efficiencies. Initial LFP storage needs no cobalt or nickel. | Phases 7-8 |
| Zr/Hf, cladding, and absorbers | [ADR-0044](adrs/ADR-0044-phase-2-shared-zircon-supply-for-fission-cladding.md), [ADR-0045](adrs/ADR-0045-phase-2-zirconium-hafnium-separation-stage.md), [ADR-0065](adrs/ADR-0065-practical-phase-2-fission-readiness.md), [ADR-0086](adrs/ADR-0086-select-zirconium-hafnium-separation-chemistry.md) | Combined CPU, cladding, and absorber demand balance at independent rates | Phase 7 |
| First Core, Array, and bridges | [ADR-0017](adrs/ADR-0017-phase-2-core-and-bridge-prerequisites.md), [ADR-0022](adrs/ADR-0022-phase-2-bridge-mappings-and-core-dependencies.md), [ADR-0061](adrs/ADR-0061-select-phase-2-molybdenite-rhenium-feed.md), [ADR-0062](adrs/ADR-0062-select-phase-2-niobium-tin-bridge-feeds.md), [ADR-0076](adrs/ADR-0076-invar-mechanical-first-core-alignment.md), [ADR-0077](adrs/ADR-0077-domain-packs-not-array-construction-inputs.md), [ADR-0079](adrs/ADR-0079-select-calibration-grade-graphite-array-neutron-reference.md), [ADR-0081](adrs/ADR-0081-select-synthetic-graphite-route-for-array-reference.md), [ADR-0083](adrs/ADR-0083-select-pentlandite-nickel-route-for-invar.md), [ADR-0084](adrs/ADR-0084-select-phase-2-semiconductor-vacuum-bootstrap.md) | Quantities and gates. Each bridge must be available by its first facility use and T2a, with no self-bootstrap or cross-domain cycle. | Phases 7-8 |
| PTFE and trunk process details | [ADR-0064](adrs/ADR-0064-phase-2-ptfe-bootstrap.md), [ADR-0078](adrs/ADR-0078-assign-phase-2-ptfe-finishing-equipment.md), [ADR-0085](adrs/ADR-0085-select-ptfe-startup-chemistry.md) | Equipment configurations and balances | Phase 7 |
| Sodium hydroxide surplus | [ADR-0034](adrs/ADR-0034-select-chlor-alkali-coproducts-for-hcl-makeup.md), [ADR-0035](adrs/ADR-0035-powered-polluting-gas-fluid-disposal.md) | Optional useful consumer. Surplus disposal costs power and causes pollution. | Phase 7 |
| Power implementation | [ADR-0018](adrs/ADR-0018-phase-3-and-4-power-route-roster-and-conversion.md), [ADR-0019](adrs/ADR-0019-phase-1-and-2-power-progression.md), [ADR-0058](adrs/ADR-0058-keep-custom-power-diagnostics-and-stabilization-out-of-core.md), [ADR-0059](adrs/ADR-0059-exclude-blackout-meltdown-gameplay-from-phase-2-core-fission.md), [ADR-0080](adrs/ADR-0080-replace-stellar-solar-with-aneutronic-fusion.md), [ADR-0087](adrs/ADR-0087-select-tokamak-deuterium-startup-and-tritium-breeding.md) | Constructable statistics, coolants, efficiencies, and gates. Keep at least three options in each of Phases 3 and 4, and no meltdown loop. | Phases 7-8 |
| Core upgrades | [ADR-0017](adrs/ADR-0017-phase-2-core-and-bridge-prerequisites.md), [ADR-0025](adrs/ADR-0025-phase-2-cpu-supply-and-superconducting-core-compute.md) | Core Level 2/3 gates. Upgrade materials never feed the first-Core bill of materials. | Phase 8 |
| Military | [ADR-0014](adrs/ADR-0014-capability-based-ammunition.md), [ADR-0015](adrs/ADR-0015-sustained-power-for-defense.md), [ADR-0016](adrs/ADR-0016-late-game-defense-drones.md), [ADR-0071](adrs/ADR-0071-bound-core-defense-roster.md), [ADR-0072](adrs/ADR-0072-retain-vanilla-enemies-and-pollution.md) | Ammunition recipes, power values, and gates. Assume no nuclear ammunition and no second victory. | Phases 7-8 |
| Rail and machine tiers | [ADR-0073](adrs/ADR-0073-core-electric-only-rail.md)-[ADR-0075](adrs/ADR-0075-capability-based-machine-family-tiering.md) | Powered-rail adapter: grid accounting, safe stopping, automatic resumption, saves, and performance | Implementation |
| Technical packaging | [ADR-0069](adrs/ADR-0069-target-factorio-2-1-base-game.md), [Technical Architecture](technical-architecture.md) | Performance benchmarks. No Core path may depend on an extension or external mod. | Implementation |
| World generation | [ADR-0005](adrs/ADR-0005-map-scale-and-discovery-distances.md), [ADR-0061](adrs/ADR-0061-select-phase-2-molybdenite-rhenium-feed.md), [ADR-0062](adrs/ADR-0062-select-phase-2-niobium-tin-bridge-feeds.md), [Map and World Generation](map-world-generation.md) | Distances, placement, and a starting-area package. Selected access deadlines remain binding. | Map validation |
| Endgame milestone | [Endgame Vision](endgame-vision.md), [ADR-0089](adrs/ADR-0089-adopt-product-catalog-v1-baseline.md) | Milestone selected in [ADR-0090](adrs/ADR-0090-first-population-final-milestone.md). Satellites selected in [ADR-0091](adrs/ADR-0091-required-simulation-satellites.md). Population threshold, run rates, and satellite scaling remain. | Phases 7-8 |

### Phase 6 — Complete the Product Catalog

**Status: Complete as catalog v1 (2026-12-10).** The freeze is the [Phase 6A](#phase-6a--confirm-the-300-hour-target-and-fill-era-gaps) exit gate.

The location, schema, and granularity rules are selected under [ADR-0088](adrs/ADR-0088-establish-product-catalog-location-and-schema.md), and the catalog lives in [catalog/](catalog/README.md). [ADR-0089](adrs/ADR-0089-adopt-product-catalog-v1-baseline.md) adopts the v1 baseline. It has 853 entries, of which 681 are Core new products: 61 in Phase 1, 510 in Phase 2, 89 in Phase 3, and 21 in Phase 4. `tools/catalog-check.ps1` reports 0 errors, cycles, unresolved references, or orphans, and a maximum chain depth of 24.

The complexity and playtime check is in the [Phase 5 gap analysis](reports/phase-5-gap-analysis.md#phase-6-catalog-update-2026-12-10). It finds breadth and depth suitable for about 300 hours, unconfirmed until recipe quantities exist.

**High-level decisions:** The final milestone and the minimum simulation facilities were decided in [Phase 7 step 0](#phase-7--complete-the-recipe-tree). After them, Core new products are 680 (88 in Phase 3).

Product-level open items are listed at the end of each catalog section.

**Objective:** Enumerate the approved products across the complete tree.

**Prerequisites:** Phase 5 coverage gate approved.

**Work:**
- Catalog mined feeds, pure raw/refined materials, chemical products, manufactured intermediates, directly usable products, constructables, and research ingredients.
- For each entry, capture its primary class, source, consumers or terminal role, phase, mandatory/optional status, and relevant capability dependencies.
- Reconcile duplicates and naming across domain documents; distinguish a product from the building or machine that produces it.
- Include vehicles/fuel, weapons/ammo, armor utilities/modules, and research ingredients rather than treating infrastructure as the whole constructable tree.
- Apply performance, learnability, and complexity constraints when deciding whether a candidate merits its own product.

**Outputs:** Complete approved product catalog and unresolved product decisions.

**Exit criteria:** Every mandatory catalog entry has a role, source, and consumer or terminal purpose; no confirmed coverage requirement is left without a product representation.

**Checkpoint and gate:** Freeze the catalog version before assigning detailed recipe quantities. The freeze now follows Phase 6A. Changes after it must identify affected recipes and research.

### Phase 6A — Confirm the 300-Hour Target and Fill Era Gaps

**Status: Not started.** Added on 2026-12-10 at the user's request: confirm the target before recipe work.

**Objective:** Show, with a stated model, that the catalog supports a playthrough of about 300 hours at the intended complexity. Fill content gaps in game Phases 2-4 where it does not.

**Prerequisites:** Phase 6 catalog v1 as amended by [ADR-0090](adrs/ADR-0090-first-population-final-milestone.md) and [ADR-0091](adrs/ADR-0091-required-simulation-satellites.md). The [Phase 5 gap analysis](reports/phase-5-gap-analysis.md#300-hour-target-assessment) is the starting evidence.

**Work:**
1. **Time budget.** Set target hours with tolerances for each era (Phase 1: 30-40, Phase 2: 180-200, Phases 3-4: 70-100), for each of the six domain journeys, and for each major milestone: first Core, Core Level 2, Core Level 3, and the First Population run. State the player profile: an experienced Factorio 2.1 player with a named reference modset.
2. **Playtime model.** Assign provisional, budget-level quantities: order-of-magnitude raw demand per milestone, research cost per tier, and building counts. These are not final recipes. Convert them into estimated hours per era and milestone, and separate necessary repetition from engineering decisions. Record the model in `reports/`, with a tool if needed.
3. **Gap fill in game Phases 2-4.** Where an era or domain falls below its budget, or relies mainly on repetition, add decision content rather than bigger numbers. Examples: Phase 3 domain T3 journeys with real route choices, Core Level 2 work with its own logistics problems, and meaningful Phase 4 power choices. Where Phase 2 is over budget or hard to follow, simplify or give each domain journey a visible payoff. Record each gap fill as a catalog amendment, with an ADR when significant. `tools/catalog-check.ps1` must stay clean.
4. **Representative slices.** Trace representative player journeys through all three eras as paper-timed slices: actions, builds, estimated time, and payoff. Check comprehension and abandonment risks as well as completion time. In-game timed slices need a playable build, so they remain a validation step after implementation.

**Outputs:** Time budget, playtime-model report, slice walkthroughs, gap-fill catalog amendments and ADRs, and an updated 300-hour assessment.

**Exit criteria:** Each era's modeled estimate is within its budget tolerance, and the total is about 300 hours. No era relies mainly on repetition. Every gap fill is recorded in the catalog, with an ADR when significant.

**Checkpoint and gate:** The user accepts the 300-hour confirmation. Then the catalog freeze (former step 0c) closes this phase, and Phase 7 may begin.

### Phase 7 — Complete the Recipe Tree

**Objective:** Connect every approved product to its production process.

**Status: Not started.** Blocked by Phase 6A. Step 0a and 0b are done.

**Prerequisites:** Phase 6A complete and the catalog frozen ([ADR-0089](adrs/ADR-0089-adopt-product-catalog-v1-baseline.md) as amended).

**Step 0 — Entry decisions and catalog freeze (user):** These are the only user decisions needed before recipe work. Record each one in its own ADR, then update [Endgame Vision](endgame-vision.md), the catalog, and [ADR-0089](adrs/ADR-0089-adopt-product-catalog-v1-baseline.md)'s status.

| # | Decision | Options | Catalog impact |
|---|---|---|---|
| 0a | Final milestone | **Done:** First Population run under [ADR-0090](adrs/ADR-0090-first-population-final-milestone.md) | The rocket chain becomes Core through an orbital survey satellite. At least one Phase 4 power route is required. The general-physics model becomes an extension. |
| 0b | Minimum simulation facilities | **Done:** compute, memory, and observation satellites under [ADR-0091](adrs/ADR-0091-required-simulation-satellites.md) | The three satellite buildings become mandatory. Growth scales with compute and memory. No forced distance. Domain labs give an optional bonus. |
| 0c | Catalog freeze | **Moved** to the [Phase 6A](#phase-6a--confirm-the-300-hour-target-and-fill-era-gaps) exit gate | Freezes product IDs after the gap fill. Later changes must name the affected recipes and research. |

Optionally review the delegated selections in ADR-0089 at the same time; any reversal becomes a new ADR. Recipe work begins after the Phase 6A freeze; `tools/catalog-check.ps1` must still pass after the amendments.

**Work:**
- Define inputs, outputs, quantities, machine/process family, phase, prerequisites, and coproducts for each recipe.
- Trace base inputs to mineral feeds or vanilla starting resources.
- Identify alternate routes only where the routes offer meaningful tradeoffs.
- Map each recipe to machine capabilities and flag missing or unjustified machine families.
- Quantify coproduct destinations, production throttling, recovery losses, makeup, and loops for equilibrium. Include ordinary gas/fluid disposal costs and the power, conditioning materials, throughput, and small nonzero emissions of continuous nuclear disposal; no lifetime storage-capacity calculation is required.

**Outputs:** Recipe tree, machine/process mapping, coproduct map, and balance issues.

**Exit criteria:** Every mandatory product is producible at its intended progression point; every recipe has supported inputs and a compatible process; coproducts have legitimate handling.

**Checkpoint and gate:** Freeze a validated recipe graph before finalizing technology dependencies.

### Phase 8 — Complete the Research Roster

**Objective:** Define the technologies and research ingredients that gate the approved product and recipe graph.

**Prerequisites:** Phases 6 and 7 approved.

**Work:**
- Define conventional, domain, and simulation-gated research items and their production chains.
- Define each technology's phase, prerequisites, research requirements, and explicit unlocks.
- Map vanilla technologies and items as retained, modified, replaced, or extended.
- Check that progression does not require a technology or domain facility to produce its own required inputs, that cross-domain dependencies do not form cycles, and that every important capability has an intentional gate.
- Avoid setting a technology-count target before the roster is derived from required capabilities.

**Outputs:** Research ingredient catalog, technology roster, dependency graph, and vanilla mapping.

**Exit criteria:** Each technology unlocks a defined capability; all required ingredients are producible before use; no required product or capability is left inaccessible.

**Checkpoint and gate:** Freeze the research graph before integrated consistency review.

### Phase 9 — Integrated Consistency Review and Publication

**Objective:** Validate the complete current-state design across documents.

**Prerequisites:** Phases 1-8 complete.

**Work:**
- Check product/source/consumer links, recipe inputs/outputs, machine capability, construction requirements, research gates, phase order, and core/extension boundaries.
- Check names, definitions, counts, links, and claims across domain documents.
- Confirm each design document describes current state and links to ADRs rather than embedding its decision history.
- Move accepted decisions into ADRs and update the owning current-state design document.
- Record deferred items and known limitations explicitly.

**Outputs:** Consistent design-document set, linked ADRs, validated canonical catalog/recipe/research data, and a remaining-work list.

**Exit criteria:** No unresolved blocker breaks a mandatory progression path; remaining uncertainties are explicitly recorded and do not masquerade as settled design.

**Checkpoint and gate:** Publish a dated baseline. Any later change should update the affected ADR (if a decision changes), owning design document, and impacted parts of the product/recipe/research graph.

## Requirement-to-Phase Trace

| Requirement | Primary phases |
|---|---|
| Separate historical ADR material from clean current design | 0-1, verified again in 9 |
| Review and resolve high-impact cross-domain decisions, including Power System alignment | 2 |
| Check the gap analysis against intended complexity and scope | 3 |
| Align infrastructure and all other buildable/usable outputs | 4 |
| Establish complete coverage before detailed lists | 5 |
| Enumerate products from mineral feeds through research ingredients | 6 |
| Confirm the 300-hour target and fill era content gaps | 6A |
| Define production processes and recipe dependencies | 7 |
| Define research ingredients, technologies, and unlocks | 8 |
| Verify end-to-end consistency and preserve decision history | 9 |

## State Transfer, Checkpoints, and Recovery

Maintain a canonical coverage ledger and decision/ADR index as the work progresses. Each phase checkpoint should record:

- Approved scope, terminology, and counts or counting rules.
- Decisions made, with links to ADRs.
- Current document owners and versions.
- Accepted, rejected, deferred, and unresolved gap entries.
- Coverage or graph entries completed and their dependencies.
- Open blockers and the next phase's entry criteria.

If a gate fails, stop at that boundary, report the specific missing evidence or conflict, and revise only the affected scope. If a later decision changes, reopen the impacted nodes and their upstream/downstream dependencies; do not silently rewrite unrelated phases or erase superseded decisions.
