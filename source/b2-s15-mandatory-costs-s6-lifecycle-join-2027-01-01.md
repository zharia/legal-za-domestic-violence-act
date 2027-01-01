# Batch 16B — section 15(2) mandatory costs joined to the actual section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA s 15(2), read with s 6.  
**Module:** `DVAActOnly/Section15Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 15(2) mandatory-costs predicate carried a boolean final-order trigger and separate final-order, court and respondent identities. It could be satisfied without demonstrating that those identities belonged to the actual s 6 final order whose issuance triggers the mandatory costs duty.

## Correction

Added `DVASection15MandatoryCostsSection6LifecycleFacts` and its compliance predicate. The composition requires the full s 6 final-order form/service/forwarding/capture lifecycle, the s 15(2) mandatory-costs predicate, and equality of the trigger, final-order identity, issuing court and respondent. Added extraction and negative mismatch-rejection theorems for order, court and respondent; exposed the composition through the active core. The four statutory cost categories and the s 15(1) discretionary-costs test are unchanged.

## Source boundary

This is an identity and trigger continuity requirement. It does not add a new costs category, alter the four enumerated categories, or conflate the mandatory s 15(2) duty with the discretionary s 15(1) test.

## Verification

Implementation commit: `d454d3fc98d8f190c8496a5810e31c034034b734`. Exact-head full CI passed at `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`, [workflow 53200217900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200217900), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-204 is closed** for this bounded s 15(2)-to-s 6 continuity gap.
