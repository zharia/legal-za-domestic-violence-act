# South African Domestic Violence Act — current-law formalisation

This repository formalises the **current operative text** of South Africa's Domestic Violence Act 116 of 1998, as amended and updated. The target is the Act as it stands, including its Schedule. The project is not a history of the legislation.

## Project status

**Status: IN PROGRESS — NOT COMPLETE**

The active DVA-only Lean formalisation has substantial coverage across the Preamble, section 1 definitions, sections 2–22 and the Schedule. The model includes typed statutory facts, operative predicates, cross-section identity links, positive and negative regressions, and an executable model inventory.

Latest accepted substantive code head: `1d67fd793cf7b6fc9372309270701ec3ba77e43c`.

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at that code head, including:

- DVA-only import/scope boundary;
- whitespace validation and proof-hole scan;
- pinned Lean/Lake resolution;
- full Lean build; and
- executable model inventory.

The current-only consolidation removed superseded harassment and emotional-abuse models, removed historical selectors from the current section 12 core projections, made the current section 1 court definition the sole active court qualification, and aligned section 17 and the closing-provisions source mappings with the current active predicates. The s 1 harassment model now consumes typed, identity-bound communication evidence for paragraphs (c), (d), (h) and (i). The s 1(1) third-party actor model now requires six separate, identity-bound outsider-route records, with consumer fixtures migrated across the current DVA-only actor modules. These are bounded accepted increments, not a declaration of whole-Act completion.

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

The active DVA-only section 1 definition now requires a matter to be provided for by a regulation made under DVA s 19. The s 5B abstract source-use inventory enumerates 20 distinct current form/manner use-sites and proves list length, no duplicates and constructor completeness. The s 5B(2) prescribed-service use is now joined to the actual direction-service record, with direction identity continuity and a distinct alternative-service branch. The s 5B(3)(b)–(4) application/decision uses are now also operationally joined to a distinct application identity; zero s 5B prescribed-use sites remain unjoined unjoined. An Act-wide scan records 65 uses outside the definition across ss 2–19. Regulations and forms remain opaque. Source: [current s 5B prescribed-use bridge](source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md). Exact-head full CI [53004233383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53004233383) passed.


**A5 status clarification:** the 20 distinct s 5B prescribed-use sites are inventoried, but their connection to the active operational predicates remains outstanding. See [the current prescribed-use audit](source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md).


**Remaining A5 prescribed-use work:** nine of the 20 s 5B use-sites now have accepted operational joins: s 5B(2) service and six s 5B(3)(b)–(4) application/decision uses. The remaining 11 s 5B uses and the uses in ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 remain open. See [the Act-wide occurrence inventory](source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md).


## Latest A5 increment — s 5B provider application/decision prescribed joins

The s 5B finite use-site inventory was corrected from 19 to 20 by separating the application affidavit form from the affidavit form for additional evidence requested by the court. The s 5B(3)(b) provider-application manner and affidavit form, and the s 5B(4) conditional additional-evidence manner/form and outcome-notice form/manner, are now joined to section 1 prescribed evidence using a distinct application identity. Nine of 20 s 5B uses are operationally joined, including the previously accepted s 5B(2) service use; 13 remain. Exact-head full CI [53014917685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53014917685) passed. Details: [application/decision join](source/dva-section1-prescribed-s5b-application-decision-join-2026-12-31.md).


## Latest A5 increment — s 5B(6)(a) removal-order prescribed join

The prescribed removal-order form and manner are now bound to the same active removal-order identity. Positive implication proofs and wrong-event/wrong-matter negative theorems cover both form and manner. Nine of 20 s 5B prescribed uses now have operational joins; 11 remain. Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed. Details: [removal-order join](source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md).


## 31 December 2026 — s 5B(6)(a) prescribed removal-order join — ACCEPTED

Added `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` and imported it into `DomesticViolenceActCore.lean`. The wrapper composes the existing `DVASection5BRemovalOrderTargetQualifies` operational record with section 1 prescribed evidence for both the removal-order form and manner. Both evidence event and matter identities are bound to the actual `removalOrderIdentity`. Four negative theorems reject a substituted form event, form matter, manner event or manner matter. Regulation and form contents remain opaque.

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

**Updated s 5B position:** nine of twenty use-site constructors have operational joins: s 5B(2) direction-service manner; six s 5B(3)(b)–(4) application/decision uses; and s 5B(6)(a) removal-order form and manner. Eleven remain. The wider Act-wide prescribed-use audit, 93-rule semantic review and 720-unit bidirectional traceability exercise remain open.


## 31 December 2026 — s 5B prescribed-use closure

<badge color="success">19/19 operationally joined</badge>

All 19 distinct s 5B prescribed-use constructors are now composed with active operational facts and identity anchors in the DVA-only core. Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including the executable model inventory. The s 5B sub-audit is closed; the wider Act-wide A5 consumer audit remains open. See [the complete 19-use mapping](source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md).

**Source correction:** s 5B(4)(b) does not prescribe the form of the provider's additional-evidence affidavit; s 5B(6)(c) prescribes the form of the court's request affidavit, while the provider's evidence is by affidavit. The model preserves that distinction.
