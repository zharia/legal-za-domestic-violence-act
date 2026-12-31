# Current Act s 1 — complainant, respondent and third-party actor

**Scope:** current operative Domestic Violence Act 116 of 1998, s 1(1) definitions and s 1(2)(a)–(c).  
**Status:** current-law model integrated; U-086 resolved as a bounded evidence correction.

## Complainant

The current definition requires a person who is or has been in a domestic relationship with a respondent and is or has been subjected or allegedly subjected to domestic violence, including the statutory child-in-care route. The model keeps principal complainant eligibility, the person whose status is assessed and the child-in-care extension distinct. The child-in-care route does not impose a separate child-victim requirement.

## Respondent

The current definition requires the domestic-relationship link to the complainant and either personal commission/alleged commission of domestic violence or use/alleged use of a third-party actor. The two attribution routes remain alternatives.

## Third-party actor

The current definition requires all three elements:
1. the actor is not, and has not been, in a domestic relationship with the complainant;
2. the actor conspired with, was procured by, or was used by the respondent; and
3. the actor committed or allegedly committed an act of domestic violence, or aided or allegedly aided the respondent in its commission.

The outsider condition is not established by testing one selected relationship route. It requires evidence addressing all six routes in the DVA domestic-relationship definition for the same actor/complainant pair.

## Current Lean model

- `DVASection1RespondentFacts` preserves the direct-act and third-party-use alternatives.
- `DVASection1ThirdPartyActorRelationshipEvidence` contains separate, identity-bound evidence for marriage, cohabitation, parental responsibility, family relationship, intimate relationship, and close relationship with shared residence.
- `DVASection1ThirdPartyActorOutsiderEvidenceQualifies` requires each route-specific record to identify the same complainant and actor, match its statutory route, and fail to establish that relationship.
- `DVASection1ThirdPartyActorQualifies` then preserves the separate respondent-nexus disjunction and commission-or-aiding disjunction.
- `DVASection1ThirdPartyDeemingQualifies` and the respondent/third-party consumer modules retain same-respondent, complainant and actor identity continuity.
- Section 1(2)(a) Protection from Harassment Act relief and s 1(2)(b) simultaneous application are separate current rules; their external-law content remains opaque.

## Regression coverage and verification

Positive outsider evidence is constructed across all six relationship records. Negative regressions reject each of the six relationship routes independently and reject mismatched complainant identity evidence. Existing positive/negative regressions retain the three respondent-nexus alternatives, the two actor-participation alternatives, respondent attribution, child exposure, unauthorised entry, residual conduct, harassment relief and s 1(2)(c) deeming.

Final integration exact-head full CI [52997096618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52997096618) passed at code head `417ad33e273aca4a220610984aa3198ea2624116`, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The full implementation and regression inventory is recorded in `source/dva-section1-third-party-actor-six-route-outsider-evidence-2026-12-31.md`.

The model does not determine whether an alleged act occurred or whether the relationship facts are established. Those remain evidence questions for the competent court. No external enactment is imported.
