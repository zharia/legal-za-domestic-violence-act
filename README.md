## 31 December 2026 — current implementation checkpoint (supersedes earlier counts below)

**Latest accepted code head:** f16444dfcf8a8bac001ea86560e98d95026770ac on main. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The later documentation/crosswalk updates also passed exact-head full CI [53034081534](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034081534).

**Prescribed-use status:** 72/72 distinct operative use-sites are joined across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The s 19(1)(a)/(d) references are regulation-authority scope descriptions, not additional consumer sites; s 19(1)(e) uses the verb “prescribe”. U-107's prescribed-use audit is closed. Fifteen negative Lean theorems protect the five latest s 9/10/13 joins.

**Semantic batch 1:** AR-001–AR-010 is accepted at the exact-head CI above. The batch corrected s 2A discretionary further-service semantics, designation identity/route evidence, s 2A/s 2B report and recipient identity links, s 2A(3) report-linked immunity, s 3 arrest/assistance separation, and s 3A suspicion identity continuity. The s 13 shared-residence end-to-end model now binds immediate service and personal hand-service to one service-event identity. The full review is recorded in source/b2-ar001-ar010-semantic-review-2026-12-31.md.

**Open issue U-124:** the s 3(3)(b) prescribed list, notice and explanation facts are not yet explicitly recipient-bound to the same DVA-defined complainant; the explanation is not explicitly bound to the same notice. The current actor/assistance interpretation is documented in the AR-010 review. U-124 requires identity-bound recipient and same-notice regressions before AR-010 can be treated as fully closed at the consumer-identity level.

**Remaining work:** continue AR-011–AR-020 (s 3A, s 4 and s 4A), then ten-rule batches through AR-093; complete the remaining section 1 definition-consumer audit beyond “prescribed”; reconcile all 693 nested units to predicates/proofs/tests and the 720-row reverse traceability register; finish semantic-vacuity and cross-section identity review; resolve bounded commencement/interpretation holds; obtain independent South African legal review. A successful Lean build is not legal completeness.

# South African Domestic Violence Act — current-law formalisation

This repository formalises the **current operative text** of South Africa's Domestic Violence Act 116 of 1998, as amended and updated. The target is the Act as it stands, including its Schedule. The project is not a history of the legislation.

## Project status

**Status: IN PROGRESS — NOT COMPLETE**

The active DVA-only Lean formalisation has substantial coverage across the Preamble, section 1 definitions, sections 2–22 and the Schedule. The model includes typed statutory facts, operative predicates, cross-section identity links, positive and negative regressions, and an executable model inventory.

**Latest accepted code head:** `9f79119854` on main. The 72-constructor inventory and five section 9/10/13 joins are present; evidence now binds directly to operational notification, notice and service event identities. Exact-head full CI [53029726861](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029726861) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at code head `84638419042d7693bd114178b37f8e67da83cde6`, including the full Lean build and executable model inventory.

- DVA-only import/scope boundary;
- whitespace validation and proof-hole scan;
- pinned Lean/Lake resolution;
- full Lean build; and
- executable model inventory.

The section 1 “prescribed” master inventory now has 72/72 operational joins across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The section 4A ten-site batch is documented in `source/dva-section1-prescribed-s4a-consumer-closure-2026-12-31.md`; the s 5A subpoena join is in `source/dva-section1-prescribed-s5a-consumer-closure-2026-12-31.md`. The s 9, s 10 and s 13 prescribed-use batches are closed; the s 19 regulation-authority references are explicitly dispositioned as non-consumer uses. U-107 is resolved. The current-only consolidation removed superseded harassment and emotional-abuse models, removed historical selectors from the current section 12 core projections, made the current section 1 court definition the sole active court qualification, and aligned section 17 and the closing-provisions source mappings with the current active predicates. The s 1 harassment model now consumes typed, identity-bound communication evidence for paragraphs (c), (d), (h) and (i). The s 1(1) third-party actor model now requires six separate, identity-bound outsider-route records, with consumer fixtures migrated across the current DVA-only actor modules. These are bounded accepted increments, not a declaration of whole-Act completion.

## Controlling project documents

- [Current Act baseline](docs/CURRENT_ACT_BASELINE.md) — scope, source rules and current-status constraints.
- [Current Act completion checklist](docs/CURRENT_ACT_COMPLETION_CHECKLIST.md) — statutory-unit status and mandatory acceptance gates.
- [DVA scope mandate](docs/DVA_SCOPE_MANDATE.md) — binding source and implementation boundaries.
- [Completion progress](docs/COMPLETION_PROGRESS.md) — dated implementation and verification record.
- [Unresolved issues](docs/UNRESOLVED_ISSUES.md) — open statutory, semantic and evidence questions.
- [Traceability](docs/TRACEABILITY.md) — current statutory units mapped to active predicates and regressions.
- [Whole-Act completion plan](docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md) — execution order and release criteria.
- [Current Act currency check](source/current-act-currency-check-2026-12-31.md) — currency check and permitted-source basis.
- [Section 1 definition-consumer matrix](source/section-1-definitions-coverage-matrix.md) — definition-to-consumer coverage.

## Implementation boundary

The active formalisation is `DVAActOnly/`, with `DomesticViolenceActCore.lean` as its integrated core.

Only the Act's own requirements are formalised. Where the Act refers to another enactment, regulation, form, directive or other external instrument, that reference is represented as an opaque input or literal cross-reference. Its external substantive rules are not imported into the DVA model.

A provision whose commencement cannot be established from the permitted statutory text remains explicitly unresolved. The repository does not infer commencement from excluded instruments.

## Build and verification

The repository pins its Lean toolchain in `lean-toolchain`.

```bash
lake update
make check-scope
lake build
lake exe dvaFormalisation
```

Or run the repository verification target:

```bash
make verify
```

GitHub Actions runs the scope boundary, proof-hole checks, full Lean build and executable inventory on changes to the active formalisation and project documentation.

## What remains before completion

The project is **not ready for release**. Remaining work includes:

1. Complete source-to-model and model-to-source reconciliation for every operative statutory unit, including nested paragraphs, provisos and unnumbered text.
2. Complete semantic review of each current rule's actor, authority, modality, trigger, conditions, exceptions, discretion, timing and consequence.
3. Finish cross-section identity/state integrity and semantic-vacuity review.
4. Resolve or explicitly preserve every commencement-sensitive and interpretive issue within the permitted source boundary.
5. Complete the current-Act definition-consumer audit and reverse traceability.
6. Obtain independent South African legal review, record limitations, and pass exact-head full CI before release.

The checklist and unresolved-issue register are the authorities for what remains. A green build proves that the formalisation compiles and its executable inventory passes; it does not by itself establish legal completeness.

## Working policy

Work directly on `main`. Do not create branches or pull requests without express authorisation. Keep changes current-Act-only, batch related work, add regressions for material boundaries, and update the progress and traceability records as work is accepted.


## Latest accepted current-Act increment — s 1(1) third-party actor outsider evidence

The actor's outsider condition is represented by six separate, identity-bound relationship-route records. All six must be route-correct and must fail to establish a domestic relationship for the same complainant/actor pair. Respondent nexus and actor conduct remain separate statutory OR limbs. Consumer fixtures were migrated across child exposure, unauthorised entry, residual conduct, harassment relief, third-party deeming and respondent evidence linkage. Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at `417ad33e273aca4a220610984aa3198ea2624116`. Details: [s 1 third-party actor six-route evidence](source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md).


## Latest accepted current-Act increment — section 1 “prescribed” and section 5B

The active DVA-only section 1 definition requires a matter to be provided for by a regulation made under DVA s 19. The master finite inventory contains 42 use-sites across ss 2, 2A, 2B, 3, 4, 4A, 5A and 5B; all 42 are operationally joined to event/matter identities and the s 1/s 19 qualification. The s 5B subset is 19/19, s 4 adds four joins, s 4A adds ten and s 5A adds one. Exact-head full CI [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) passed at `74a753c9516ed52c60f145fd9c8753e0cc7cd681`. The Act-wide scan still records 65 literal occurrences outside the definition; sections 5, 6, 8, 9, 10, 13 and 19 must be source-grouped into distinct use-sites and linked or dispositioned. Regulations and forms remain opaque. See [the master consumer inventory and cross-section audit](source/dva-section1-prescribed-cross-section-ss2-3-join-2026-12-31.md).


**A5 status clarification:** the 72/72 prescribed-use inventory is closed across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. Section 19(1)(a) and (d) are regulation-authority scope references, not additional consumer sites. U-107 is resolved; the broader section 1 definition-consumer audit remains open. See [the Act-wide occurrence inventory](source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md).


**A5 prescribed-use disposition:** 72/72 operative consumer sites are joined. The two s 19(1) adjective references are classified as regulation-making subject descriptions, not downstream procedural consumers; the verb in s 19(1)(e) is not the defined adjective. See the s 19 disposition and s 9/10/13 closure notes. U-107 is resolved. See [the Act-wide occurrence inventory](source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md).


## Latest A5 increment — s 5B provider application/decision prescribed joins

The s 5B finite use-site inventory contains 19 constructors. All 19 now have operational joins. The earlier proposed s 5B(4)(b) prescribed-form affidavit use was removed after source review: the provider's additional evidence is by affidavit, but its form is not prescribed. See [the full 19-use closure](source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md).


## Latest A5 increment — s 5B(6)(a) removal-order prescribed join

The prescribed removal-order form and manner are bound to the active removal-order identity. This was one of the final integrations required to close all 19 s 5B prescribed-use sites. Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed. Details: [removal-order join](source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md).


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) passed at `74a753c9516ed52c60f145fd9c8753e0cc7cd681`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** all 19 of 19 prescribed-use constructors are operationally joined. The wider Act-wide prescribed-use audit, 93-rule semantic review and per-unit 720-source-unit Lean proof/test and reverse-traceability work remain open.


## 31 December 2026 — s 5B prescribed-use closure

<badge color="success">72/72 prescribed-use sites operationally joined</badge>

All 19 distinct s 5B prescribed-use constructors are composed with active operational facts and identity anchors. The s 4, s 4A, s 5A, s 5, s 6, s 8, s 9, s 10 and s 13 batches complete the master inventory at 72/72 across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. Exact-head full CI [53029936199](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53029936199) passed at `6481d69111daa08489f6c879740169e65b72f68b`, including the executable model inventory. The prescribed-use slice of U-107 is closed; the broader section 1 definition-consumer audit remains open. See the dated source closure notes.

**Source correction:** s 5B(4)(b) does not prescribe the form of the provider's additional-evidence affidavit; s 5B(6)(c) prescribes the form of the court's request affidavit, while the provider's evidence is by affidavit. The model preserves that distinction.


## 31 December 2026 — cross-section prescribed-use expansion

**72/72 currently inventoried use-sites are now operationally joined** across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B, 6, 8, 9, 10 and 13. The master finite inventory in `DVAActOnly/Definitions.lean` has exact-length, duplicate-free and completeness proofs. Each generic prescribed-use evidence record is tagged with a canonical use-site and bound to the operational event/matter identity and the s 1/s 19 definition. The s 5B-specific 19-site inventory maps into this master list.

Exact-head full CI [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at code head `84638419042d7693bd114178b37f8e67da83cde6`. Details: the source closure notes for ss 2–8.

**Still open:** the broader 52-term section 1 definition-consumer audit beyond “prescribed”; the 93-rule semantic review; per-unit 720-source-unit / 693 nested-unit semantic, proof/test and reverse-traceability closure; semantic-vacuity and cross-section integrity; bounded interpretation/commencement; independent South African legal review.
