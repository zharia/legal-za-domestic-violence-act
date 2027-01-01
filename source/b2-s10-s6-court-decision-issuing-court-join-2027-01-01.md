# Batch 16B — section 10 court-decision court identity joined to the section 6 lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 10(1)–(3)  
**Module:** `DVAActOnly/Section10Variation.lean`, `DVAActOnly/Section10Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 10 variation application was joined to the s 6 final-order lifecycle for the same order, court and parties. The s 10 court-decision facts, however, did not carry an identity for the court making the variation/set-aside order. The model therefore could not independently establish that an issued s 10 order was made by the court to which the application was directed.

## Correction

Added `courtDecisionCourtIdentity` to `DVASection10CourtDecisionFacts`. When `courtOrderIssued` is true, the compliance predicate requires this identity to equal the application court identity. Added a positive extraction theorem and a cross-section composition theorem deriving equality with the s 6 lifecycle's issuing court. Added a negative theorem rejecting an issued order whose decision-court identity differs from the application court, and exposed both positive and negative results through the active core. The positive fixture now supplies the court identity. Existing discretion, merits findings, applicant-role and party/order conditions remain unchanged.

## Source boundary

The identity equality is a model continuity condition between the court receiving the s 10 application and the court issuing the resulting s 10 order. It does not add a statutory numeric identifier, authentication guarantee or new application duty. The rule applies only when an order is actually issued; the model's no-order branch remains conditional.

## Verification

Implementation commit: `ee972a1570583209d161744748403616cfa80dfb`; fixture correction: `293379444089f88d1633faeb708208f82e5e4120`. Exact-head full CI passed at `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, [workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882), including DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-200 is closed** for this bounded court-identity continuity gap.
