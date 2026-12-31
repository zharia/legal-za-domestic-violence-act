> **OUT OF SCOPE — LEGACY VERSIONED IMPLEMENTATION (31 December 2026):** This note documents the superseded `DomesticViolence/Offences.lean` model, not the active current-Act formalisation. Its proclamation/date gate and declaration/application/declarant identity-link requirements are not part of the active DVA-only predicate. The current target is `DVAActOnly/Offences.lean`: `DVASection17ParagraphDCurrentTextSatisfied` requires either the s 8(4)(a) affidavit route or a declaration relating to an application contemplated in the Act, together with material falsity and wilfulness. It does not add an identity-continuity element absent from the current statutory wording. See `source/section-17-act-only-text-model-2026-12-27.md`. This note is retained solely as historical development provenance and is not completion evidence.

# Section 17(1)(d) — declaration occurrence evidence

**Date:** 25 December 2026  
**Code commits:** `c893856e57b406fcad135532046ca12f81c8e045`, `e7530775724862d1da27ff1392d2f85b02c4ea58`

## Formalisation increment

The Act 15 of 2023 declaration alternative was already constrained by the 3 April 2024 commencement boundary, the material-falsity and wilfulness requirements, an application under the Act, and identity continuity for the declaration, application and declarant.

The evidence record now additionally distinguishes the **occurrence of a declaration** from the mere existence of a declaration identifier and associated application/declarant metadata. The linked offence predicate requires `declarationMade`. The positive fixture records an actual declaration; a negative regression rejects an otherwise complete record where no declaration was made.

## Legal boundary

This is a refinement of the evidence interface, not a change to the statutory offence elements or commencement date. It does not determine whether the statement was in fact false in a material respect or made wilfully; those remain separately represented findings. Nor does it decide evidential admissibility, credibility or the criminal standard of proof.

The affidavit alternative remains separately linked to the section 8(4)(a) warrant/breach-assessment route. The declaration alternative is not treated as an affidavit, and the two alternatives are not collapsed.

## Verification

**Accepted:** exact-head full CI [51757616235](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51757616235) passed for code head `e7530775724862d1da27ff1392d2f85b02c4ea58`, including whitespace, proof-hole checks, Lake workspace resolution, full Lean build and executable model inventory.
