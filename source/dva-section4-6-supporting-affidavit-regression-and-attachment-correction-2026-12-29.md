# DVA section 4(6) — supporting-affidavit regression and B1–B2 attachment correction

**Date:** 29 December 2026  
**Source:** DVA s 4(6), retained in the complete substitution of s 4 by Act 14 of 2021 s 7; Act 14/2021, GG 45824, printed p. 24. The exact original and substituted text is collated in `source/section-4-exact-gazette-collation.md`. The effective interval is unresolved under the permitted-source boundary because Act 14/2021 s 28(1) requires an excluded proclamation.

## Audit finding

The B1 nested register contains the distinct operative node `DVA:s-4:L794:6` for s 4(6). The row-level B1–B2 attachment manifest showed that this node had no ActRule attachment, although the active `DVAActOnly.Section4Applications` module already contained the s 4(6) predicate and projection theorems. The code had no local executable examples for this predicate. This was a traceability and regression gap, not an absent module.

## Correction

- Added `DVA:s-4:L794:6` to AR-017, whose scope is now s 4(5)–(6), in the candidate join.
- Updated both AR-017 occurrences in the B2 ActRule crosswalk and the active-module alignment audit.
- Updated the row-level attachment manifest: attached nodes 460 → 461; unattached nodes 233 → 232; total nested nodes remain 693; multiply attached nodes remain 19; unknown IDs remain zero.
- Added executable examples to `DVAActOnly/Section4Applications.lean`:
  1. no affidavit accompanies the application — accepted;
  2. a knowledgeable person's affidavit accompanies the same application — accepted;
  3. an accompanying affidavit whose deponent lacks knowledge — rejected;
  4. an affidavit associated with a different application — rejected.

The model preserves the statutory permissive “may accompany” wording; it does not make an affidavit a universal application prerequisite. The knowledge condition applies only where the affidavit accompanies the application.

## Acceptance boundary

The s 4(6) nested node is now structurally attached to the active DVA-only semantic row and has executable positive, negative and optionality coverage. **Accepted:** exact-head full CI [52571015881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52571015881) passed at `ae9ec0b1142c8998bfa9de7ad83f075e199a28cb`, including the full Lean build and executable model inventory. This correction does not close all s 4 source/version work, the whole-Act Stage 1 audit, reverse traceability or independent legal review.
