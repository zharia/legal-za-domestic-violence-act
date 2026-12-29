# Section 5B(1)(b) — reject empty-only identification particulars

**Date:** 29 December 2026  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(1)(b), GG 45824, printed pp. 32–34.  
**Scope:** bounded refinement of the DVA-only typed particulars predicate. No external source or definition is imported.

## Finding

The previous predicate required each identification-information list to be non-empty when the corresponding information-available condition was true. A non-empty list containing only empty strings nevertheless satisfied that condition. Such a list does not contain information capable of assisting identification.

## Correction

`DVASection5BHasNonEmptyInformation` now requires an existentially present, non-empty string in a list. The s 5B(1)(b)(iii) discloser-identification and (iv) discloser-service-provider identification conditions use this predicate.

The rule is deliberately existential rather than requiring every list element to be non-empty: a valid information entry remains sufficient even if the source record also contains empty placeholders. The s 5B(1)(b)(v) typed host/disclosure clue route retains its own clue qualification and same-communication/provider/service identity checks.

Two negative executable regressions reject a discloser-information list containing only an empty string and a discloser-service-provider-information list containing only an empty string. Existing positive and unavailable-information cases are retained unchanged.

## Verification

Initial code commit `ab47e1f5a98f8885e2c8cce0e350878b7e74a4f3` exposed a Lean simplification failure in the two existing empty-list regressions: the new helper was not unfolded by `simp`. The helper is now marked `[simp]` in corrective code commit `369fedca4a7e0fb1f4578e520915174e310eb0e3`. Exact-head full CI [52593096471](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52593096471) passed at `369fedca4a7e0fb1f4578e520915174e310eb0e3`: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This bounded increment is accepted.

This closes only the identified empty-only-list weakness. It does not close all of s 5B, A5, Stage 1, or independent legal review.