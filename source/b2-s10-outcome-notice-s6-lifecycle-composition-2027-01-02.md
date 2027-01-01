# Batch 16B/16C/16E — Section 10(3) prescribed outcome notice joined to the s 6 lifecycle

**Date:** 2 January 2027  
**Provision:** DVA s 10(3)  
**Modules:** `DVAActOnly/Section10Section6LifecycleJoin.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The model had a typed prescribed-use consumer for the s 10(3) clerk notice, `DVASection10OutcomeNoticePrescribedLinked`, and a separate s 10(3)-to-s 6 clerk-notice lifecycle join. The latter bound the varied/set-aside outcome, clerk, court, recipients, order and parties to the s 6 final-order lifecycle, but did not require its notice facts to be the same facts used by the prescribed-notice evidence record.

The prescribed notice could therefore be detached from the notice event that the s 6-linked clerk lifecycle described.

## Correction

Extended `DVASection10Section6ClerkNoticePrescribedLifecycleFacts` to include `prescribedOutcomeNoticeFacts`. Its compliance predicate now requires:

1. the existing s 6/s 10 clerk-notice lifecycle;
2. the s 10(1)(a) prescribed application evidence to remain attached to the same application used by the decision;
3. a compliant s 10(3) prescribed outcome-notice link; and
4. exact equality between the prescribed outcome-notice facts and the clerk-notice facts used by the s 6 lifecycle.

Added extraction proving the prescribed outcome notice's use-site, event identity and protection-order matter identity resolve to the same notice event and s 6 final order. Added negative theorems rejecting a detached notice, wrong notice event and wrong order. Added the active-core projection.

The s 10(3) trigger remains conditional on the protection order having been varied or set aside. This does not create a notice duty in the no-order/no-variation branch.

## Implementation commits

- `99a09a26da4d53a429e0401989fff474f2a5f3d6` — bind prescribed s 10(3) notice facts to the s 6 clerk-notice lifecycle.
- `70974cbf74df3dcf524d0c1c95dc2e3cde0733e5` — expose the prescribed outcome-notice join in the active core.

## Verification

Exact code head: `70974cbf74df3dcf524d0c1c95dc2e3cde0733e5`. Exact-head full CI [53215427012](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215427012) was in progress when this record was written. U-226 is **IMPLEMENTED — CI PENDING**. Do not mark accepted until the DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory all pass.

## Remaining scope

This is a bounded s 10(3) prescribed-notice composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
