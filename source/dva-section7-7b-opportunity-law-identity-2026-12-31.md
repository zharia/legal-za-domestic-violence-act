# Section 7(7)(b) — opportunity under the same other relevant law

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(7)(b)  
**Status:** accepted bounded correction.

## Defect

The prior model required `appropriateReliefUnderOtherRelevantLawIsReferenced`. Section 7(7)(b) requires the court to afford the party concerned an opportunity to seek appropriate relief in terms of the other relevant law; it does not require the protection-order provision or limited-period order expressly to cite or reproduce that law. The prior boolean therefore introduced an unsupported textual-reference condition.

## Correction

Removed the express-reference proposition. The model now uses a typed `DVASection7_7OtherRelevantLaw` reference. It expressly represents the Maintenance Act, 1998, named in the DVA text, and retains an opaque constructor for any other relevant law. The opportunity must concern the same typed law reference identified by the court's statutory opinion. It retains the DVA court qualification, same protection-order/provision identities, court-determined limited period, the order keeping that provision in force for that period, same-period identity, same party identity and the actual opportunity to seek appropriate relief. The external law remains opaque; no content of another statute is formalised.

A negative regression rejects an opportunity linked to a different law identity. Positive and negative limited-period and party/period identity regressions remain.

## Verification

Exact-head full CI [52980219319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52980219319) passed at code head `e60cadd4aa4f92fb926bd4f9da719aff7c375fc9`, including the full Lean build and executable model inventory. The named Maintenance Act case and a mismatched-law negative regression are included.

This accepts only the current s 7(7)(b) model correction; it does not close AR-050 or whole-Act review.
