# DVA section 4A(5)–(6) — consideration-to-issuance continuity

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(5)–(6), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4AIssuanceLifecycle.lean` and integrated it into `DomesticViolenceActCore.lean`.

The bridge composes the s 4A(5) court-consideration record with the s 4A(6) joint-residence/threat threshold. It requires the threshold to concern the exact application considered under subsection (5), and the same court identity. If a notice is issued, the existing s 4A(6) predicate requires the qualified DVA court, oath/affirmation information in the application, the additional-evidence consideration fact, and both reasonable-grounds findings conjunctively.

Issuance remains discretionary. The model does not infer that satisfying the gateway compels the court to issue a notice.

## Regression coverage

- A mismatched application/residence packet cannot be substituted between consideration and issuance.
- The same court identity is required across consideration and the issuance threshold.
- The issuance theorem projects both statutory reasonable-grounds findings and the other express issuance conditions.

## Boundary and verification

No prescribed notice form, external enactment or evidentiary instrument is imported. The court's evaluative findings remain explicit facts, not computed legal conclusions.

Integration commit: `0002b996d01245be5aa68a4e063f502d1fbbee45`. Exact-head full CI is pending; this bridge is not yet accepted.
