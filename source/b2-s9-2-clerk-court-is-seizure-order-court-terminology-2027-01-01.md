# Batch 16B/16E — Section 9(2) clerk/court terminology follows the seizure order

**Date:** 1 January 2027  
**Provision:** DVA s 9(2)  
**Module:** `DVAActOnly/Section9WeaponSeizure.lean`

## Finding

The s 9(2) weapon-handling facts used the names `protectionOrderCourtIdentity` and `clerkAttachedToProtectionOrderCourt`. The compliance predicate actually equated this court to `seizureOrderFacts.courtIdentity`, i.e. the court issuing the s 9(1) weapon-seizure order. The labels incorrectly suggested that the s 9(2) clerk/referral route depended on a protection-order court.

## Source disposition

Section 9(2) refers to “the court” directing the clerk to refer the record of evidence concerned. In context, this is the court that made the s 9(1) seizure order. Section 9(1) does not require a prior s 5/s 6 protection order. The separately worded s 9(4)(a) final-protection-order notification route remains tied to a s 6 final order.

## Correction

Renamed:
- `protectionOrderCourtIdentity` to `seizureOrderCourtIdentity`;
- `clerkAttachedToProtectionOrderCourt` to `clerkAttachedToSeizureOrderCourt`.

The existing identity equalities and positive/negative regression semantics are unchanged. No new duty, court qualification or cross-section dependency was added.

## Verification

Implementation commit: `8e168e4c4348469546b5547ca7ebb8fe04517551`. Exact-head full CI passed at the same head ([workflow 53209724926](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53209724926)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-222 is accepted** for this bounded source/terminology correction.

## Remaining scope

This is a bounded terminology/source-alignment correction. It does not close global Batch 16A–16F, U-157, legal interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
