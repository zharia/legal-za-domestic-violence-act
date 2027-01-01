# Program Increment — Batch 5 (AR-041–AR-050)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 4 AR-031–AR-040 accepted.

## Objective

Complete the current-Act semantic and nested-unit verification for the next ten rule rows, with source-to-model and reverse traceability, bounded regressions, active-core composition and exact-head full CI. Batch 5 is **not** only s 5C(3), s 6 and s 6A: AR-050 includes s 7(1)–(2).

## Scope

| AR rows | Current Act scope | Principal model areas |
|---|---|---|
| AR-041 | s 5C(3)(a)–(c) | Existing-order recording, non-contradiction, urgent override and limited period |
| AR-042–047 | s 6(1)–(7) | Final-order routes, return-date tracks, evidence, no-show, cross-examination, service, forwarding, repository capture and effect |
| AR-048–049 | s 6A(1)–(3)(a)–(j) | Repository duty, administrator appointment/duties, consultation and directives |
| AR-050 | s 7(1)–(2)(a)(i)–(ii),(b) | Prohibition routes, residence/identity conditions, electronic communication term and additional conditions |

**Nested-unit denominator:** 83 source units (4 s 5C(3), 43 s 6 register rows, 20 s 6A register rows, 15 s 7(1)–(2) units, plus the s 7 component heading).

## Work packages

1. **Source/version reconciliation**
   - Reconcile the 83 canonical unit IDs to the current consolidated Act and permitted Gazette sources.
   - Preserve Act 14/2021 s 28(1) commencement holds; do not infer commencement for s 5C, s 6, s 6A or amended s 7 units.
   - Preserve s 6(3)(b)'s enacted duplicate inner numbering and the corrected s 6A(3)(i) sibling hierarchy.
2. **Semantic review**
   - Validate each mandatory/discretionary trigger, evidential standard, return-date track, recipient/actor identity, service event, time boundary, record object, and cross-reference.
   - Keep s 6(1) prima facie route separate from s 6(1A)/s 6(4) balance-of-probabilities routes.
   - Keep s 6(2A) s 5(3) track separate from s 6(2B) s 5(4) track.
   - Keep s 6(6)(b) enacted capture duty separate from s 6A commencement and operational deployment.
   - Keep s 7(1)(c) best-interests proviso local to (c), and preserve s 7(2)(a)'s resolved both-terms construction.
3. **Model/test completion**
   - Add any missing positive, negative and boundary regressions identified by the source review.
   - Verify s 5C(3) urgent override requires both limited period and opportunity to seek amendment/variation/setting aside.
   - Verify final-order service, forwarding and all four capture objects share order/warrant/clerk/repository identities.
   - Verify s 6A actual appointment, fit-and-proper status, all four appointment criteria, administrator binding, two-party consultation and ten directive subjects.
   - Verify s 7(2)(a) rejects omission of either (i) or (ii), and paragraph (b) remains a recommendation.
4. **Reverse traceability and core integration**
   - Map every source unit to active module, predicate, theorem/regression and back.
   - Confirm all modules are reachable through `DomesticViolenceActCore.lean`.
5. **Verification and acceptance**
   - Run full CI at the exact final code head, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
   - Update this PI, the aggregate plan, unresolved issues, checklist and source review with accepted and outstanding work.

## Known boundaries / no false closure

- s 6A commencement is unresolved under s 28(1); the model does not establish an administrator appointment, issued directives or an operational repository.
- The enacted duplicate numbering in s 6(3)(b) is retained, not silently renumbered.
- Section 9 weapon definitions and external statutory provisions remain opaque DVA-internal/external references where the project scope excludes their substantive text.
- s 6(7) retains its cross-references to s 5C(3)(c) and s 7(7)(b).
- s 7(2)(a) both-terms construction is resolved in U-108; no permissive either-term branch is reintroduced.
- Whole-Act final acceptance, independent South African legal review and the 720-row semantic/reverse-traceability audit remain separate gates.

## Acceptance checklist

- [x] 83/83 nested units source-verified and mapped, including the s 7 component heading.
- [x] Every unit linked to an active-core model predicate and regression evidence.
- [x] All identified semantic gaps resolved or explicitly held with source-backed disposition, including U-141's ten-subject s 6A(3) correction.
- [ ] Positive/negative/boundary regressions pass.
- [x] Reverse traceability completed for all Batch 5 units.
- [x] Exact-head full CI passes all gates at `${head}` ([workflow](${ci})).
- [x] Documentation and remaining-work matrix updated.


## s 6A(3) directive coverage — newly identified implementation gap

The B1 source review enumerates ten directive subjects, but the DVA-only code initially carried them as one opaque proposition. This is now corrected in `Section6ARepositoryGovernance.lean`: explicit ten-subject inductive type, required list, completeness plus no-duplicates predicate, and composition with actual directive issuance. Capture (i) and secure retention/subsequent production (h) are separate constructors. Added complete, missing-capture, missing-retention and duplicate regressions, plus a theorem exposing all ten required subjects.

Code commits: `e1b19eb106d51a59c019f995d532c3583c29d646`, `a2f1277ca4ad56bbb8645dc8a6ca8698a1bda240`, `3def07ce5222cbbae0a3abf828208577ed8ac97a`. Exact-head CI is pending; AR-048–049 remains open until full build and executable inventory pass.


## s 6A(3) directive-coverage correction — verified

The typed ten-subject implementation is complete. The DVA-only model now requires all ten s 6A(3)(a)–(j) subjects, with no duplicates, and separately retains the actual issuance, administrator consultation and Information Regulator consultation facts. Paragraph (h) secure retention/subsequent production and paragraph (i) document capture are separate constructors. Positive/negative regressions cover complete, missing-capture, missing-retention and duplicate lists. Exact-head full CI passed at `544cd69e126b3f653aa3c720dcae4b5a746c1982` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055025068)). The s 6A commencement hold remains; no actual administrator appointment or production repository is asserted.


## Batch 5 acceptance — 1 January 2027

All 83 source units have source-to-model and reverse module-to-source mappings. The s 6A(3) ten-subject directive gap (U-141) is closed with typed subjects, complete/no-duplicate coverage and positive/negative regressions. The full exact-head CI passed at `ffe3859e213b823b08725728320383af0891ca01` ([workflow [53055456150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)]). Batch 5 AR-041–AR-050 is accepted. The s 6A commencement hold remains and no operational administrator/repository status is asserted.

**Next active increment:** Batch 6 AR-051–AR-060, covering s 7(3)–(7), s 8(1)–(6) and s 9(1)–(3), 49 nested-source register rows including the s 8 component heading. See `docs/PROGRAM_INCREMENT_BATCH_6_AR051_AR060.md`.


## Batch 5 acceptance record

Batch 5 AR-041–AR-050 is accepted for all 83 source units, including the s 7 structural component. The nested-unit matrix covers s 5C(3), s 6(1)–(7), s 6A(1)–(3)(a)–(j), and s 7(1)–(2). U-141 closed the missing typed coverage for all ten s 6A(3) directive subjects. Exact-head full CI passed at `ffe3859e213b823b08725728320383af0891ca01` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055456150)). Legal status holds remain explicit: Act 14/2021 s 28(1) commencement, external s 9/51A/51C references, and no claim of a live s 6A administrator or repository.


## U-142 — s 7(6) identity correction (1 January 2027)

The s 7(6) child-contact predicate now binds the respondent and order to a typed section 1 protection-order context. Added same-order/same-respondent theorem and negative mismatched-order, mismatched-respondent and invalid-use-context regressions. Code commit `2c059317e620668a8b2de32b67f673c117852b89`. Exact-head CI pending; AR-050 remains reopened until verification passes.


## Final acceptance restored — U-142 verified

The s 7(6) identity gap is closed, including the active-core aggregate theorem and negative mismatch/use-context regressions. Exact-head full CI passed at `1633c86cad84dbbffa017595d3802bd20d130703` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057306628)). **Batch 5 AR-041–AR-050 is re-accepted.** The s 6A commencement hold remains; no operational administrator/repository status is asserted.


The final active-core projection correction was verified at code head `1633c86cad84dbbffa017595d3802bd20d130703` ([53057306628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057306628)); this is the controlling exact-head CI reference for U-142/AR-050.
