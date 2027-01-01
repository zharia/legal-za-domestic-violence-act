# Program Increment — Batch 10 (AR-091–AR-093)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 9 AR-081–AR-090 accepted; 62/62 nested units and exact-head CI passed.

## Objective

Close the final three ActRule rows through explicit source-unit reconciliation, current-version/effective-interval disposition, DVA-only semantic model review, positive/negative/boundary regressions, reverse traceability and exact-head full CI. Do not mistake the end of the AR catalogue for whole-Act acceptance.

## Combined source-unit denominator

**22 source units**, drawn from two intentionally distinct inventories:

- **13 nested-register units** in the 693-row register:
  - s 20 component + sole operative sentence: 2;
  - Schedule component + four labelled child units (a), (b), (b)(i), (b)(ii): 5;
  - s 21 component + subsections (1) and (2): 3;
  - s 22 component + short-title and commencement-mechanism nodes: 3.
- **Nine supplemental Schedule units** in the separate Preamble/Schedule source register:
  - four parent enactment groups (CPA, FCA, PHA, SCA);
  - five operative amendment targets (CPA s 40(1)(q), FCA Schedule 2 item 7(e), PHA s 1(2), PHA s 10(5)(a), SCA s 47(1)).

The 22-unit combined denominator is a Batch 10 worklist, not a new whole-Act statutory-unit denominator. The 720-row locator ledger remains the cross-inventory source-path authority.

## Scope

| AR | Statutory scope | Main source/model areas |
|---|---|---|
| AR-091 | s 20 and Schedule | s 20 incorporation sentence; four Schedule parent enactment groups; five third-column amendment targets; four labelled Schedule child units; exact third-column text; DVA-only interfaces to CPA, FCA, PHA and SCA. |
| AR-092 | s 21 | Repeal of PFVA 1993 ss 1, 2, 3, 6 and 7; savings for applications, proceedings and interdicts; deemed DVA matter classes and identity continuity. |
| AR-093 | s 22 | Exact short title; presidential commencement-fixing and Gazette-publication mechanism; no invented commencement date. |

## Source/version and temporal boundaries

1. **s 20 and Schedule:** substituted/inserted by Act 14/2021 s 27. Act 14 s 28(1) makes commencement proclamation-dependent. Under the repository's admitted source boundary, no proclamation is imported; actual effective interval remains unresolved.
2. **s 21:** retained original Act 116/1998 text. The bounded five-instrument amendment corpus identifies no amendment to s 21; preserve original Act source anchor and do not infer repeal/savings effects beyond the enacted text.
3. **s 22:** retained original Act 116/1998 short-title and commencement clause. It supplies a mechanism, not evidence that a commencement proclamation was made.
4. **Schedule external enactments:** formalise only the exact DVA Schedule contribution. Do not import the complete CPA arrest regime, FCA firearms-licensing regime, PHA remedies/procedure or SCA judicial-process law.
5. **Source-image boundary:** reuse the existing visually inspected Gazette folio 66 evidence for the CPA paragraph (q) target; do not claim fresh image inspection.

## Work packages

### 1. Source/version reconciliation
- Join all 22 IDs to the 720-row source-path ledger and their parent/child hierarchy.
- Confirm s 20's current one-sentence text is not confused with the displaced original s 20 CPA amendment.
- Confirm four Schedule parent rows and five operative amendments; retain the two PHA outcomes as children of the PHA s 10(5)(a) replacement, not extra amendment targets.
- Confirm s 21's five PFVA repeals and savings clause against original Act folio 20.
- Confirm s 22 title/mechanism against original Act text.
- Keep s 20/Schedule commencement held under Act 14 s 28(1); do not assign a date.

### 2. Semantic/model review
- s 20: every Schedule row is incorporated by its own non-empty third-column instruction; reject substituted entry identity or mismatched instruction.
- Schedule: preserve the five target provisions and exact amendment instructions; no generic external-Act inference.
- CPA s 40(1)(q): same suspected person and act; DVA s 1 domestic-violence act; reasonable suspicion and offence-under-any-law remain evidence inputs.
- FCA Schedule 2 item 7(e): only DVA and PHA offence classes; keep external FCA conviction/licensing procedure opaque.
- PHA s 1(2): DVA relief eligibility does not preclude the PHA application.
- PHA s 10(5)(a): preserve the proviso and two disjunctive refusal outcomes; condition/order competence qualifier applies to that limb; same complainant and DVA-order identity.
- SCA s 47(1): distinguish the DVA summons/notice-of-motion exception from civil-subpoena consent; preserve judge-capacity-specific consent authority.
- s 21: exact five-section repeal inventory; savings apply to the predecessor-Act applications/proceedings/interdicts as enacted; preserve deemed matter class and same-matter identity. Do not add a pending-at-commencement condition absent from the text.
- s 22: exact title and mechanism requiring presidential fixing plus Gazette publication; do not assert actual proclamation.

### 3. Tests and active-core integration
- Add/fix positive, negative and boundary regressions for all 22 units where the model expresses a legal condition.
- Verify s 20 and Schedule interfaces are reachable through the active DVA-only core.
- Verify s 21/s 22 are imported from `DVAActOnly.ClosingProvisions`; legacy `DomesticViolence` modules are not active-core evidence.
- Ensure source IDs map to actual predicates/theorems/tests, not merely declaration names.

### 4. Reverse traceability
- Record each of the 22 source units against its module, predicate, theorem/regression and source anchor.
- Record the reverse module-to-source map.
- Keep component headings and Schedule parent groups as structural/grouping units; do not inflate them into independent operative rules.

### 5. Verification and acceptance
- Run exact-head full CI: DVA-only import boundary, whitespace, proof-hole/admitted-proof scan, pinned Lean/Lake resolution, complete formalisation build and executable model inventory.
- Update aggregate plan, completion checklist, unresolved issues, progress and the 93-row crosswalk.
- Batch 10 acceptance must not be described as whole-Act legal completeness.

## Separate whole-programme gates

- Whole-Act 720-row semantic source acceptance and 693-row nested-unit-to-predicate/test/reverse traceability.
- Remaining 52-term s 1 definition-consumer audit (the 72 prescribed-use-site inventory is already closed; this is a broader consumer audit).
- Semantic-vacuity, cross-section identity and source/version consistency review.
- Bounded interpretation questions including U-096 (s 18(1)), U-076 (s 15(2)(c)/(d) literal references), s 5C pending-proceedings timing and other expressly unresolved source interpretations.
- A1 complete source-currency, Gazette visual and amendment-effect review.
- Commencement intervals where the binding source boundary excludes non-amending proclamations.
- Independent South African legal review.
- Any external-statute legal-effect verification beyond the exact DVA Schedule interfaces.

## Acceptance checklist

- [x] 22/22 combined source units reconciled to the 720-row locator ledger and source hierarchy; see `source/b2-ar091-ar093-source-semantic-review-2027-01-01.md`.
- [x] Source/version and effective-interval boundaries verified; s 20/Schedule commencement remains held under Act 14/2021 s 28(1).
- [x] All identified semantic gaps resolved or explicitly held with source-backed disposition; U-154 closes the same-proclamation identity gap in s 22.
- [x] Positive/negative/boundary regressions pass for the recorded DVA-only conditions, including U-154's mismatched-proclamation negative.
- [x] All relevant modules reachable from the active DVA-only core (`DVAActOnly.Schedule`, `DVAActOnly.ClosingProvisions`).
- [x] 22-unit source-to-module/predicate/test matrix and reverse map complete; see `source/b2-ar091-ar093-source-semantic-review-2027-01-01.md`.
- [x] Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).
- [x] Documentation and whole-programme remaining-work matrix updated.


## Acceptance record — 1 January 2027

Batch 10 AR-091–AR-093 is accepted for its 22 combined source units, active DVA-only model/test mapping, reverse traceability and exact-head executable verification. U-154 closes the s 22 same-proclamation identity gap. Full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)). Whole-Act assurance and independent legal review remain separate open gates.
