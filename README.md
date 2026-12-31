# South African Domestic Violence Act — current-law formalisation

This repository formalises the **current operative text** of South Africa's Domestic Violence Act 116 of 1998, as amended and updated. The target is the Act as it stands, including its Schedule. The project is not a history of the legislation.

## Project status

**Status: IN PROGRESS — NOT COMPLETE**

The active DVA-only Lean formalisation has substantial coverage across the Preamble, section 1 definitions, sections 2–22 and the Schedule. The model includes typed statutory facts, operative predicates, cross-section identity links, positive and negative regressions, and an executable model inventory.

Latest accepted substantive code head: `3652271da16da47b36098918b730f1eff241340e`.

Exact-head full CI [53025572777](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53025572777) passed at that code head, including:

- DVA-only import/scope boundary;
- whitespace validation and proof-hole scan;
- pinned Lean/Lake resolution;
- full Lean build; and
- executable model inventory.

The section 1 “prescribed” master inventory now has 42/42 operational joins across ss 2, 2A, 2B, 3, 4, 4A, 5A and 5B. The section 4A ten-site batch is documented in `source/dva-section1-prescribed-s4a-consumer-closure-2026-12-31.md`; the s 5A subpoena join is in `source/dva-section1-prescribed-s5a-consumer-closure-2026-12-31.md`. The next batches are s 5, s 6, s 8, s 9, s 10, s 13 and s 19. The current-only consolidation removed superseded harassment and emotional-abuse models, removed historical selectors from the current section 12 core projections, made the current section 1 court definition the sole active court qualification, and aligned section 17 and the closing-provisions source mappings with the current active predicates. The s 1 harassment model now consumes typed, identity-bound communication evidence for paragraphs (c), (d), (h) and (i). The s 1(1) third-party actor model now requires six separate, identity-bound outsider-route records, with consumer fixtures migrated across the current DVA-only actor modules. These are bounded accepted increments, not a declaration of whole-Act completion.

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

The active DVA-only section 1 definition requires a matter to be provided for by a regulation made under DVA s 19. The master finite inventory contains 31 use-sites across ss 2, 2A, 2B, 3, 4 and 5B; all 31 are operationally joined to event/matter identities and the s 1/s 19 qualification. The s 5B subset is 19/19 and s 4 adds four further joins. Exact-head full CI [53023363039](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53023363039) passed at `da6af7a8dce5fe390285316838e537613e501018`. The Act-wide scan still records 65 literal occurrences outside the definition; sections 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 must be source-grouped into distinct use-sites and linked or dispositioned. Regulations and forms remain opaque. See [the master consumer inventory and cross-section audit](source/dva-section1-prescribed-cross-section-ss2-3-join-2026-12-31.md).


**A5 status clarification:** the current ss 2, 2A, 2B, 3, 4 and 5B inventory is closed at 31/31 operational joins. The wider cross-section “prescribed” audit and the remaining section 1 definition-consumer checks remain open. See [the Act-wide occurrence inventory](source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md).


**Remaining A5 prescribed-use work:** 31/31 currently inventoried sites are operationally joined across ss 2, 2A, 2B, 3, 4 and 5B. The remaining cross-section audit is ss 4A, 5, 5A, 6, 8, 9, 10, 13 and 19. The 65 literal occurrences outside the definition must still be grouped into distinct statutory use-sites; do not equate occurrence count with use-site count. See [the Act-wide occurrence inventory](source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md).


## Latest A5 increment — s 5B provider application/decision prescribed joins

The s 5B finite use-site inventory contains 19 constructors. All 19 now have operational joins. The earlier proposed s 5B(4)(b) prescribed-form affidavit use was removed after source review: the provider's additional evidence is by affidavit, but its form is not prescribed. See [the full 19-use closure](source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md).


## Latest A5 increment — s 5B(6)(a) removal-order prescribed join

The prescribed removal-order form and manner are bound to the active removal-order identity. This was one of the final integrations required to close all 19 s 5B prescribed-use sites. Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed. Details: [removal-order join](source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md).


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at `03ff4a33dac5378552c4d80f66e44beea1ac2047`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** all 19 of 19 prescribed-use constructors are operationally joined. The wider Act-wide prescribed-use audit, 93-rule semantic review and per-unit 720-source-unit Lean proof/test and reverse-traceability work remain open.


## 31 December 2026 — s 5B prescribed-use closure

<badge color="success">31/31 currently inventoried use-sites operationally joined</badge>

All 19 distinct s 5B prescribed-use constructors are composed with active operational facts and identity anchors; four additional s 4 use-sites are now joined. The master inventory is 31/31 across ss 2, 2A, 2B, 3, 4 and 5B. Exact-head full CI [53023363039](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53023363039) passed at `da6af7a8dce5fe390285316838e537613e501018`, including the executable model inventory. The wider Act-wide A5 consumer audit remains open. See the [s 5B closure](source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md) and [s 4 closure](source/dva-section1-prescribed-s4-consumer-closure-2026-12-31.md).

**Source correction:** s 5B(4)(b) does not prescribe the form of the provider's additional-evidence affidavit; s 5B(6)(c) prescribes the form of the court's request affidavit, while the provider's evidence is by affidavit. The model preserves that distinction.


## 31 December 2026 — cross-section prescribed-use expansion

**31/31 currently inventoried use-sites are now operationally joined** across ss 2, 2A, 2B, 3, 4 and 5B. The master finite inventory in `DVAActOnly/Definitions.lean` has exact-length, duplicate-free and completeness proofs. Each generic prescribed-use evidence record is tagged with a canonical use-site and bound to the operational event/matter identity and the s 1/s 19 definition. The s 5B-specific 19-site inventory maps into this master list.

Exact-head full CI [53022087196](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53022087196) passed at code head `03ff4a33dac5378552c4d80f66e44beea1ac2047`. Details: `source/dva-section1-prescribed-ss2-3-consumer-closure-2026-12-31.md` and `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`.

**Still open:** prescribed-use consumer grouping and joins in ss 4A, 5, 5A, 6, 8, 9, 10, 13 and 19; the 93-rule semantic review; per-unit 720-source-unit Lean proof/test and reverse traceability; bounded interpretation/commencement; independent legal review.
