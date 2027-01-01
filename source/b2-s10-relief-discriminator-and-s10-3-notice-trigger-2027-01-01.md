# Batch 16D/16E — Section 10 relief abstraction and s 10(3) notice trigger

**Date:** 1 January 2027  
**Provisions:** DVA s 10(1)(a), s 10(2), retained s 10(3)  
**Modules:** `DVAActOnly/Section10Variation.lean`; active-core projections in `DomesticViolenceActCore.lean`

## Finding

`DVASection10CourtDecisionFacts` carried a `DVASection10Relief` enum (`.variation` / `.settingAside`) and a `relief` field, but neither was consumed by the court-decision predicate or the s 10(3) clerk-notice lifecycle. The field was therefore decorative metadata. The retained s 10(3) notice predicate already correlated its `protectionOrderVariedOrSetAside` trigger with `courtOrderIssued`, but the equivalence lacked a named extraction theorem, a targeted negative regression and an active-core projection.

## Source disposition

The source collation `source/section-10-exact-gazette-collation.md` records s 10(1)(a) as permitting either complainant or respondent to apply for variation or setting aside, and s 10(2) as applying the same cumulative court-satisfaction conditions to that application. Retained s 10(3) requires clerk notice if the protection order is varied or set aside. The DVA imposes no different compliance conditions for the two relief forms; their substantive order content remains outside this DVA procedural predicate.

Accordingly, the formalisation abstracts the common outcome as `courtOrderIssued`, with s 10(3)'s `protectionOrderVariedOrSetAside` trigger required to be equivalent to that outcome. The model does not assert that the court must issue an order; the power remains discretionary.

## Correction

- Removed the unconsumed `DVASection10Relief` enum and `relief` field.
- Documented `courtOrderIssued` as the common variation/set-aside outcome trigger consumed by retained s 10(3).
- Added `dva_s10_3_notice_trigger_matches_court_order_issuance`.
- Added `dva_s10_3_notice_rejects_unissued_variation_or_setaside` and a negative fixture rejecting a notice trigger without an issued order.
- Added active-core projections for the trigger equivalence and rejection theorem.
- Preserved the s 10(2) discretionary power, the three cumulative satisfaction findings, complainant free-and-voluntary proviso, and s 10(3) recipient/order/court identity conditions.

## Verification

Implementation commits:
- `daf459945c7da8ffde18d15a309276bce3afc132` — remove unused relief discriminator and document common outcome.
- `bf5beee490d34c9c19843acbb7001931df37a2bd` — named trigger equivalence and negative regression.
- `2de8616ebaa000d91030dc2b2af6c6759d54e8ac` — active-core projections.

Exact-head full CI passed at `2de8616ebaa000d91030dc2b2af6c6759d54e8ac` ([workflow 53210510005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53210510005)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-223 is accepted** for this bounded relief/notice-trigger integrity correction.

## Remaining scope

This is a bounded s 10 relief/notice-integrity correction. It does not close global Batch 16A–16F, U-157, legal interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
