# Batch 16C/16E — Section 13(1)(c) prescribed-manner evidence bound to the court-order event

**Date:** 1 January 2027  
**Provision:** DVA s 13(1)(c)  
**Modules:** `DVAActOnly/Section13AlternativeService.lean`, `DVAActOnly/Section13AlternativeServiceExecution.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The prescribed-use wrapper for s 13(1)(c) bound its evidence event identity to `DVASection13AlternativeServiceExecutionFacts.serviceAttemptEventIdentity`. That token identifies the alternative-service execution event and is allowed to remain zero where alternative service is not actually effected. But the statutory prescribed-manner reference belongs to the court's finding that service cannot be effected in the prescribed manner, which is part of the alternative-service order gateway. The wrapper therefore used the wrong event anchor and did not guarantee a positive identity for the court-order/finding event.

## Source disposition

The current s 13(1)(c) wording, as recorded in `source/b1-primary-source-reconciliation-section-13-2026-12-24.md`, gives the court a conditional power: if it is satisfied that service cannot be effected in the prescribed manner, it may order service in a specified alternative form or manner. The provision does not make a prior failed service attempt an express prerequisite. The prescribed-manner evidence should therefore be bound to the court-order/finding event and the actual service document, not to a later alternative-service execution event.

## Correction

- Added `alternativeServiceOrderIdentity` to `DVASection13AlternativeServiceOrderFacts`.
- When the court makes an alternative-service order, its event identity must be positive.
- Kept `serviceAttemptEventIdentity` distinct as the identity of the alternative-service execution event; it is positive only when that alternative service is actually effected.
- Changed `DVASection13AlternativeServicePrescribedLinked` to bind prescribed-manner evidence to the alternative-service order identity and the actual document identity.
- Added a negative regression rejecting a zero alternative-service order identity.
- Added active-core projections for the positive order identity and the prescribed evidence/order/document join, including wrong-order-event rejection.
- Did not require an actual failed service attempt before the court may exercise the statutory discretion.

## Verification

Implementation commits:
- `65eaef500dec4c6b1c0f3637454f1cfd84c1d17a` — add positive order event identity and regression.
- `0ff523d762e8615a571ecd9e91a39c66b82a93d2` — distinguish order and execution event comments/fixture.
- `c0be5f9da154bd92b188da7c17d07b4dd8efa207` — bind prescribed evidence to order event.
- `b59a59b109bd52b7b6d20538612253f06a51ead3` — active-core projections.

The first exact-head CI [53211757852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53211757852) exposed two s 13 negative fixtures missing the new order identity. The next CI [53211944243](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53211944243) exposed one remaining negative fixture; the initial correction used a single-occurrence replacement and left that second fixture unchanged. That fixture was corrected in `84e1085dac122bf3d2d47e29850a6cfb6bca45df`. The following CI [53212147582](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53212147582) exposed the separate positive execution fixture, also missing the new nested order identity; it was corrected in `18aacd2e95e48d41995568ab5e77aff3a2ddcbcf`. Exact-head full CI passed at `18aacd2e95e48d41995568ab5e77aff3a2ddcbcf` ([workflow 53212343104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53212343104)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-224 is accepted** for this bounded s 13(1)(c) event-identity correction.

## Remaining scope

This is a bounded s 13(1)(c) event-identity correction. It does not close global Batch 16A–16F, U-157, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
