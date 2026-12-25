# Section 1 “court” definition → section 4A application and safety-monitoring notice

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 4A(1)(b), (4)–(6).  
**Primary source:** Act 14 of 2021 s 8, GG 45824, printed pp. 24–26; effective 14 April 2023 under Proclamation R.117 of 2023. Exact collation: `source/section-4a-exact-gazette-collation.md`.

## Gap

The s 4A application model preserved the independent territorial-jurisdiction condition, and the s 4A(6) notice gateway required both court-attributed findings. However, neither the court receiving the application nor the court making an issued-notice decision was identity-linked to the section 1 DVA court qualification. The court-assessment label alone did not establish that the actor was a Magistrates' Court for a district contemplated by the Magistrates' Courts Act.

## Implementation

`Section4AApplicationFacts` now carries optional `applicationCourtIdentity`; `Section4ANoticeIssuanceFacts` carries optional `decisionCourtIdentity`. `Section4ACourtDefinitionLink` composes the existing application permission and notice lifecycle with `CourtQualification` / `IsDvaCourt`.

The link requires the application court identity to equal the qualification identity and requires `IsDvaCourt`. If a notice is actually issued, the decision-court identity must equal the application-court identity. The no-notice outcome remains valid without a fabricated decision-court identity; the court receiving the application must still be a qualified DVA court. The separate territorial-jurisdiction condition remains independent.

## Regressions

Positive same-court application/notice path; non-DVA court rejection; application/qualification identity mismatch; different notice-decision court rejection; no-notice boundary without a fictitious decision-court identity.

## Boundaries

The identity values are correlation tokens, not authentication of a real court, proof of appointment or territorial-jurisdiction facts. This closes only the s 4A application/notice court-definition link; it does not formalise every s 4A subunit, prove the underlying sworn information or validate external procedural instruments.

## Verification

Initial exact-head build exposed an invalid theorem projection over the conjunction; it was replaced with explicit conjunction elimination without changing the predicate. **Accepted:** exact-head full CI [run 51825814800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51825814800) passed for corrected code head `b06285fda89566095714b88adfee802f5e5e7518`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
