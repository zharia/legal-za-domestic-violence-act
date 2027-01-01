# Batch 16B — section 10 variation application joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 10(1)  
**Module:** `DVAActOnly/Section10Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

A section 10(1) application is directed at a final protection order issued under section 6. The s 10 application model carried protection-order, court, complainant and respondent identities, but did not explicitly bind them to the actual s 6 final-order service/capture lifecycle. A locally compliant variation application could therefore refer to a different final order or party set from the s 6 lifecycle.

## Correction

Added `DVASection10Section6VariationApplicationLifecycleFacts` and its compliance predicate. It requires a compliant s 6 final-order lifecycle, a compliant and actually made s 10 application, the s 6 order-source condition, and exact equality of order identity, court identity, complainant identity and respondent identity. Added extraction and negative mismatch-rejection theorems for all four identity joins. The active core exposes the combined result.

This composition does not add an application duty; it is conditional on an application actually being made and preserves the existing applicant-role, other-party, written-notice and prescribed-manner conditions.

## Verification

Code commits: `b522d0fae2c73268cdffad954d2e712dd65ac191` (s 10-to-s 6 join module) and `9f4c82c54b2e25da781438c3daf1193bdd24130a` (active-core projection). Exact-head full CI [53197085103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53197085103) passed at code head `9f4c82c54b2e25da781438c3daf1193bdd24130a`, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-196 is closed** for this bounded s 10 application-to-s 6 identity join.
