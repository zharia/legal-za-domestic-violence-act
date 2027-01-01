# Batch 16B — section 9(4)(a) notification joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provision:** DVA ss 6(5)–(6) and 9(4)(a)  
**Modules:** `DVAActOnly/Section6CaptureLifecycle.lean`; `DVAActOnly/Section9WeaponSeizure.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 9(4)(a) notification model already required the clerk's notification to concern a final protection order issued under s 6, and it bound the notification facts to the s 9 identity record. However, `finalProtectionOrderIssuedUnderSection6` was a standalone proposition and the s 9 order identity was not joined to the actual s 6 final-order lifecycle identity. The predicate therefore did not prove that the notified order was the same order represented by the s 6 lifecycle. Respondent and court continuity across that boundary were likewise not established by the composition.

## Correction

Added `DVASection9Section6FinalOrderNotificationLifecycleFacts` and `DVASection9Section6FinalOrderNotificationLifecycleCompliant`. The composition requires both underlying lifecycle predicates and joins:

- s 9 protection-order identity to the s 6 final-order identity;
- s 9 respondent identity to the respondent in the s 6 service facts;
- s 9 court identity to the issuing court in the s 6 lifecycle;
- the s 9 notification trigger to the s 6 final-order-issued trigger; and
- the s 9 “issued under section 6” proposition to that same s 6 trigger.

Added a positive identity-extraction theorem, negative mismatch-rejection theorems for order/respondent/court identities, and an active-core projection. The existing s 9 notification model remains independently available; the new composition is the explicit end-to-end cross-section assurance layer.

## Source and abstraction boundary

Section 9(4)(a) applies when a final protection order has been issued against the respondent in terms of s 6. Section 6's final-order lifecycle already identifies the order, respondent and issuing court. Joining those existing identities is a model-consistency requirement, not an additional statutory numeric-ID duty. No new legal actor, recipient, timing or notification requirement is introduced.

Primary DVA wording and amendment disposition: `source/section-9-exact-gazette-collation.md`; s 6 source/model boundary: `source/sections-7-9-protection-orders-warrants-weapons.md` and `source/b2-s6-final-order-court-continuity-2027-01-01.md`.

## Verification

Code commits: `ea5d84bb9b07162c9dd73eeb0ed060b693fc5a0a` (s 9 join) and `2600fa91623faec9b3e3181c4ebe4337c2a912f5` (active-core projection). The module-level full CI [53193153101](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193153101) passed. Exact-head full CI for the active-core commit [53193173174](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193173174) passed all gates, including the executable model inventory. U-189 is closed for this bounded s 6-to-s 9 cross-section identity join.

This bounded join does not close Batch 16B globally, Batch 16A/16C/16D/16E/16F, U-157 substantive assurance, legal interpretation/commencement holds or independent legal review.
