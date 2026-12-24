# Section 1(1) — complainant, respondent and third-party actor

**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), official Justice consolidation updated to GG 48419 of 14 April 2023.  
**Audit date:** 19 December 2026.

## Complainant

Section 1(1) defines a complainant as a person who is or has been in a domestic relationship with a respondent and who is or has been subjected or allegedly subjected to domestic violence, including any child in the care of the complainant.

The model separates:
- the principal complainant's domestic relationship;
- whether the principal complainant has been or allegedly has been subjected to domestic violence;
- the person whose complainant status is assessed; and
- whether that person is a child in the care of the principal complainant.

The child-in-care extension does not require the child independently to have been subjected or allegedly subjected to domestic violence. The principal complainant's qualifying status remains necessary.

## Respondent

Section 1(1) defines a respondent as a person who is or has been in a domestic relationship with a complainant and who has committed or allegedly committed an act of domestic violence, or has used or allegedly used a third-party actor to commit or allegedly commit such an act.

The model therefore treats personal commission and third-party use as alternative attribution routes, not cumulative elements.

## Third-party actor

Section 1(1) requires that the third-party actor:
1. is not or has not been in a domestic relationship with the complainant;
2. conspired with, was procured by, or was used by the respondent; and
3. committed or allegedly committed an act of domestic violence, or aided or allegedly aided the respondent in its commission.

The model preserves the outsider condition and the separate respondent-link and conduct limbs.

## Lean and regression coverage

- ComplainantDefinitionAssessment models principal complainant eligibility and the child-in-care extension.
- RespondentDefinitionAssessment models personal commission and third-party use as alternatives.
- ThirdPartyActorDefinitionAssessment requires the actor to be outside the domestic relationship, linked to the respondent, and involved in commission or assistance.
- Verification.lean tests child-in-care inclusion without a separate child-victim requirement, respondent attribution solely through third-party use, and rejection of an actor who is or was in a domestic relationship with the complainant.

## Source locators

Official Justice consolidated Act:
- complainant: s 1(1), lines 138–139;
- respondent: s 1(1), lines 337–340;
- third-party actor: s 1(1), lines 357–363;
- attribution of third-party conduct to respondent: s 1(2)(c), lines 369–375.

Source: https://justice.gov.za/legislation/acts/1998-116.pdf

The model does not determine whether an alleged act occurred or whether the relationship facts are established. Those remain evidence inputs for the competent court.


### Third-party attribution refinement

The core ThirdPartyAttribution structure was also corrected. It now requires that the actor is not or has not been in a domestic relationship with the complainant; that the actor conspired with, was procured by, or was used by the respondent; and that the actor committed or allegedly committed an act, or aided or allegedly aided its commission. Commission and aiding are alternative limbs, not cumulative requirements. The regression suite tests a procured actor who commits the act, a conspirator who aids the act, and rejection where the actor is within the domestic relationship.

## Subsection 1(2) scope boundary — 20 December 2026

The whole-section substitution also enacted s 1(2)(a)–(c). The current model work in this note and `DomesticViolence/Model.lean` addresses the respondent/third-party attribution rule in paragraph (c): an external actor, respondent link and commission-or-aiding route are represented and tested.

It does **not** yet model the separate Protection from Harassment Act remedy in paragraph (a) or the simultaneous application rule in paragraph (b). The Protection from Harassment Act's appearance in the external-law dependency inventory is not itself a formalisation of either rule. These are explicit A5 gaps; do not treat the paragraph (c) model as closing all of s 1(2). The minimum external-law interface and concurrency predicate should be designed only after the A1/A2 source gate is complete; do not formalise the Protection from Harassment Act generally.


## Respondent relationship evidence link — 24 December 2026

The core RespondentDefinitionAssessment still represents personal commission and third-party use as alternatives. A new RespondentDefinitionRelationshipLink in DomesticViolence/Definitions.lean composes that assessment with DomesticRelationshipResidenceDefinitionLink. It requires the evidence to identify the same complainant and respondent, match the selected statutory route, and satisfy the route-specific facts. The close-relationship-and-shared-residence route therefore retains the court assessment and same-party shared-residence conditions. Regressions accept a qualifying marriage route and reject evidence naming a different respondent. This is a definition-level evidence contract; no unsupported claim is made that every downstream respondent consumer is already linked.


**Verification update:** the initial respondent/complainant integration run exposed malformed nested record notation in the s 4 regression fixtures. The fixtures were rewritten using explicit typed evidence-link definitions and the redundant braces were removed. Exact-head CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) is running against code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`; the full Lean build passed and executable model inventory is still running. No acceptance is claimed pending its full result.


**Exact-head acceptance:** full CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed against code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`, including the executable model inventory. The evidence-backed s 4 complainant link and respondent definition relationship link are accepted at that code revision. The separate third-party actor outsider-status evidence gap remains U-086.
