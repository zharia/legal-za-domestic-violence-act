# Batch 16B/16C/16E — Section 9(4)(a) prescribed notification evidence joined to the s 6 lifecycle

**Date:** 2 January 2027  
**Provision:** DVA s 9(4)(a), with downstream s 9(4)(b) station-commander decision  
**Modules:** `DVAActOnly/Section9Section6StationCommanderJoin.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The model had a typed prescribed-use consumer, `DVASection9FinalOrderNotificationPrescribedLinked`, and a separate s 9(4)(a)/(b)-to-s 6 final-order lifecycle composition. The latter joined notification identity, respondent, court and final-order trigger to the s 6 lifecycle. It did not require the typed prescribed-use record to contain the exact notification facts used by that lifecycle.

The prescribed-manner evidence could therefore be detached from the clerk notification that grounds the s 9(4)(b) station-commander decision.

## Correction

Added `DVASection9Section6NotificationPrescribedLifecycleFacts` and its compliance predicate. It composes:
1. the existing s 6 final-order capture/service/forwarding lifecycle;
2. the existing s 9(4)(a)/(b) station-commander notification lifecycle;
3. the typed s 9(4)(a) prescribed-notification link; and
4. exact equality between the prescribed-link notification facts and the notification facts used by the joined station-commander lifecycle.

Added extraction proving the prescribed use-site, notification-event identity and protection-order matter identity resolve to the same s 6 final order. Added negative theorems rejecting detached notification facts, a wrong notification event and a wrong final order. Added an active-core projection.

The prescribed evidence remains conditional on the s 9(4)(a) final-protection-order notification trigger. No notification or station-commander duty is imposed where the statutory trigger does not arise.

## Implementation commits

- `0eb06ef0d1d51a017a424f592052dabf801a04be` — add s 9(4)(a) prescribed notification/s 6 lifecycle composition.
- `9ee8f4649faa2bb6f46857a5c0ba86bf43e7f905` — expose the composition in the active core.

## Verification

The first exact-head run [53215796432](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215796432) exposed a missing identity-equality bridge between the prescribed-link notification facts and the lifecycle notification order identity. The proof was corrected by transporting the protection-order identity through the exact notification-record equality. Corrected code head: `c2aadf80b40254fb995b57cc1e00332e715bb5e1`. Exact-head full CI [53215967654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215967654) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-227 is accepted** for this bounded prescribed-notification composition.

## Remaining scope

This is a bounded s 9(4)(a) prescribed-notification composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
