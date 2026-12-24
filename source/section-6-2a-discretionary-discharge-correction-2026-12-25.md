# Section 6(2A)(b) — discretionary discharge polarity correction

**Date:** 25 December 2026  
**Checklist:** B2 semantic formalisation / F2 semantic-vacuity and modality audit  
**DVA anchor:** s 6(2A)(b), as substituted by Act 14 of 2021 s 11, GG 45824, printed p. 42; effective 14 April 2023 under Proclamation R.117 of 2023.  
**Source collation:** `source/section-6-exact-gazette-collation.md`.

## Defect

The enacted provision says the court **may** discharge the interim protection order if the complainant does not appear on the extended date. The prior predicate was:

`complainantAbsentOnExtendedDate → interimOrderDischargedOnExtendedDate`

That implication made discharge mandatory whenever the trigger occurred, contrary to the permissive statutory modality and the existing code comment that described discharge as discretionary.

## Correction

`Section6InterimDischargePermitted` now expresses the direction of permission:

`interimOrderDischargedOnExtendedDate → complainantAbsentOnExtendedDate`

The predicate constrains an exercised discharge to the statutory trigger; it does not require the court to exercise the power. The underlying mandatory extension and notice duties under s 6(2A)(a) remain unchanged.

## Regressions

- discharge after complainant non-appearance is permitted;
- non-exercise of discharge remains compliant despite non-appearance; and
- discharge is rejected where the complainant is not absent on the extended date.

## Verification

Code head: `ff9a069d452e0662719f09d903d166453e60bc0c`. Exact-head CI pending. This corrects the bounded s 6(2A)(b) modality only; it does not close the rest of s 6, B2, A1/A3 or independent legal review.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
