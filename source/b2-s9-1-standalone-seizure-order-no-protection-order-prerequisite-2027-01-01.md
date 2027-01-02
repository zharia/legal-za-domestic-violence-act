> **Current acceptance — 2 January 2027:** U-219 is accepted. Exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed at `a38450628ebb5b87d53c54f7f6c5254933491b82`, including the executable model inventory. The pending status and “do not close” wording below are historical checkpoint text and are superseded by this verification.

# Batch 16B/16E — Section 9(1) standalone weapon-seizure order

**Date:** 1 January 2027  
**Provision:** DVA s 9(1)  
**Module:** `DVAActOnly/Section9WeaponSeizure.lean`

## Finding

`DVASection9WeaponSeizureOrderFacts` carried a `protectionOrderIdentity` field, but the field was not consumed by the s 9(1) required/compliant predicates, the s 9(2) custody/referral compositions, or any downstream s 9(4) lifecycle. Repository-wide code search found no consumer of `seizureOrderFacts.protectionOrderIdentity`. The field was therefore disconnected metadata rather than an enforced identity relation.

## Source disposition

The permitted current-text collation, `source/section-9-exact-gazette-collation.md`, records s 9(1) as a court-ordered seizure power/duty triggered by the court's satisfaction on evidence of a qualifying weapon, possession/control and either statutory ground. It does not state that a s 5 interim protection order or s 6 final protection order must already exist.

The Act separately and expressly makes s 9(4)(a) notification conditional on a final protection order having been issued under s 6. That condition belongs to the distinct s 9(4) notification/fitness lifecycle and remains modelled there. It must not be back-projected into s 9(1).

## Correction

- Removed the unused `protectionOrderIdentity` field from `DVASection9WeaponSeizureOrderFacts` and its positive fixture.
- Added `dva_s9_1_standalone_seizure_order_has_no_protection_order_prerequisite`, an explicit positive regression for the s 9(1) route without any protection-order reference.
- Preserved the independent s 9(4)(a)/(b) final-order notification trigger and its existing s 6 order/court/respondent lifecycle joins.
- No new statutory condition, external-law qualification or real-world identity assertion was introduced.

## Verification

Implementation commits:
- `3992e1c3669b2987520a0264a7855429ef474fa0` — remove disconnected metadata.
- `90052201b2afb9bbad2f3dce76df6205219124cb` — named positive regression.

Exact-head full CI passed at `90052201b2afb9bbad2f3dce76df6205219124cb` ([workflow 53209085304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53209085304)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-219 is accepted** for this bounded metadata/source-alignment correction.

## Remaining scope

This is a bounded s 9(1) model-integrity correction only. It does not close the wider Batch 16A–16F audit, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
