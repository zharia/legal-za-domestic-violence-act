# Current Act s 1(1) — third-party actor six-route outsider evidence

**Review date:** 31 December 2026  
**Scope:** the current operative Domestic Violence Act 116 of 1998, s 1(1). This is not a historical-version exercise.

## Statutory contract

The current definition requires the third-party actor not to be, and not to have been, in a domestic relationship with the complainant. It separately requires the respondent nexus (conspired with, procured by, or used by the respondent) and the conduct limb (committed or allegedly committed an act of domestic violence, or aided or allegedly aided the respondent in its commission).

The outsider condition is now represented by `DVASection1ThirdPartyActorRelationshipEvidence`: six separate, identity-bound domestic-relationship evidence records for the same complainant and actor, covering marriage, cohabitation, parent/parental responsibility, family relationship, intimate relationship, and close relationship with shared/formerly shared residence. `DVASection1ThirdPartyActorOutsiderEvidenceQualifies` requires all six route records to be correctly party-bound, route-matched, and not to establish the corresponding domestic relationship. It does not infer outsider status from a missing relationship record.

`DVASection1ThirdPartyActorQualifies` composes that outsider contract conjunctively with the independent respondent-nexus and actor-conduct limbs. The statutory OR alternatives within each limb are retained.

## Consumer integration

The current DVA-only consumer fixtures now use the typed six-route actor evidence in:
- `RespondentAttribution.lean` — canonical definition, projections and route-completeness regressions;
- `ChildExposure.lean`;
- `UnauthorisedEntry.lean`;
- `ResidualConduct.lean`;
- `ThirdPartyHarassmentRelief.lean`;
- `ThirdPartyDeeming.lean`; and
- `RespondentDomesticViolenceEvidenceLink.lean`.

The family-route consumer fixtures explicitly populate the family evidence slot rather than placing a single relationship record in a legacy-shaped actor field. Outsider fixtures use a constructor that supplies all six route records; no route is silently omitted.

## Regression and verification

The regression suite includes:
- rejection where each of the six relationship routes is established for the actor and complainant;
- rejection of wrong-party evidence;
- positive outsider evidence with respondent use and actor commission/aiding alternatives;
- preservation of the independent respondent-nexus and conduct disjunctions; and
- consumer-level positive/negative coverage in child exposure, unauthorised entry, harassment relief, respondent evidence linkage and third-party deeming.

Exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at code head `417ad33e273aca4a220610984aa3198ea2624116`, including DVA-only scope checks, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Evidential limitation

These predicates formalise the statutory evidence contract. They do not authenticate facts, determine whether an actor actually had a relationship, or make a judicial finding. Those remain evidence and adjudication matters. This bounded s 1(1) increment does not close the full 52-term definition-consumer audit, whole-Act source/semantic/reverse-traceability work, commencement questions, or independent South African legal review.
