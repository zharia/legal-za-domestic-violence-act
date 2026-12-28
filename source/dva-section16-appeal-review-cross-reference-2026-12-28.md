# DVA section 16 — appeal and review cross-references

**Date:** 28 December 2026  
**Provision:** DVA s 16, substituted by Domestic Violence Amendment Act 14 of 2021, s 21; effective 14 April 2023  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 16.

## Versioned statutory rule

- **Original s 16:** the appeal and review provisions contemplated in the Magistrates' Courts Act 1944 and Supreme Court Act 1959 apply to proceedings under the DVA.
- **Substituted s 16:** the Magistrates' Courts Act 1944 and Superior Courts Act 2013 are the named cross-references.

## Lean implementation

Added `DVAActOnly/Section16AppealReviewCrossReference.lean` and integrated it into `DomesticViolenceActCore.lean`.

The module records only the named Acts as opaque cross-reference constructors and selects the applicable pair by the 14 April 2023 commencement boundary. It verifies that the applicable cross-references apply to proceedings under the DVA.

## Scope boundary

No contents, definitions, appeal grounds, review tests, procedures or jurisdictional rules from the Magistrates' Courts Act, Supreme Court Act or Superior Courts Act are imported. Only the DVA's own cross-reference is represented.

## Regressions

Positive original pair; positive substituted pair; negative use of the superseded pair after commencement; non-DVA proceedings do not activate the DVA cross-reference.

## Verification

The module and core integration are committed on `main`. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed at code head `9656bfd1ff7d0a81781c7c676070dffac26eea74`, including the full DVA-only Lean build and executable model inventory. **Accepted.**
