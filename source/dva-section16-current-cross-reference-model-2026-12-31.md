# Section 16 — current amended appeal and review cross-references

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, section 16.  
**Amendment provenance:** section 21 of Act 14 of 2021 substituted section 16; the substituted wording is the current model target.  
**Status:** bounded model correction accepted.

## Current operative text

The current section 16 states that the provisions in respect of appeal and review contemplated in the Magistrates' Courts Act, 1944 (Act 32 of 1944), and the Superior Courts Act, 2013 (Act 10 of 2013), apply to any proceedings in terms of the Domestic Violence Act.

## Model

`DVAActOnly/Section16AppealReviewCrossReference.lean` represents the two Acts named in the current DVA text as opaque cross-reference symbols. It requires the cross-reference application to be attached to proceedings under the DVA and binds the appeal/review application to the same proceeding identity. The active model does not formalise the content of either external Act, their jurisdictional tests, or their procedures. No superseded section 16 wording is represented.

## Regression evidence

- Positive: a DVA proceeding with both current cross-reference sources represented.
- Negative: a mismatched proceeding identity is rejected.
- Negative: omission of one of the DVA-named cross-reference sources is rejected.
- Non-DVA proceedings do not activate the DVA predicate.

## Verification

Exact-head full CI [52955870508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955870508) passed at code head `c655531afc079fcb2caa280b2e8e8e914d06163f`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

This is bounded implementation acceptance. Final source-unit and reverse-traceability reconciliation, semantic-vacuity review and independent review remain whole-Act completion gates.
