# Section 7(7)(b) — opportunity under the same other relevant law

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(7)(b)  
**Status:** accepted bounded correction.

## Defect

The prior model required `appropriateReliefUnderOtherRelevantLawIsReferenced`. Section 7(7)(b) requires the court to afford the party concerned an opportunity to seek appropriate relief in terms of the other relevant law; it does not require the protection-order provision or limited-period order expressly to cite or reproduce that law. The prior boolean therefore introduced an unsupported textual-reference condition.

## Correction

Removed the express-reference proposition. The model now carries `otherRelevantLawIdentity` and `opportunityOtherRelevantLawIdentity`, requiring the opportunity to concern the same law identified by the court's statutory opinion. It retains the DVA court qualification, same protection-order/provision identities, court-determined limited period, the order keeping that provision in force for that period, same-period identity, same party identity and the actual opportunity to seek appropriate relief. The external law remains opaque; no content of another statute is formalised.

A negative regression rejects an opportunity linked to a different law identity. Positive and negative limited-period and party/period identity regressions remain.

## Verification

Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed at code head `7368b31bb5156412b99ae7bddc6419f3530d6f4d`, including the full Lean build and executable model inventory.

This accepts only the current s 7(7)(b) model correction; it does not close AR-050 or whole-Act review.
