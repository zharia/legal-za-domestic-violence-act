# A5 — peace-officer fourteen-occurrence disposition (U-303)

**Date:** 2 January 2027  
**Status:** ACCEPTED — exact-head full CI [53300234866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53300234866) passed  
**Scope:** every literal “peace officer” occurrence in the current consolidated DVA text, with particular attention to the missing s 18B(2)(e) typed consumer.

## Source and exact occurrence count

A direct case-insensitive scan of `source/domestic-violence-act-116-of-1998.md` finds 14 occurrences:

| Line | Statutory location | Disposition |
|---:|---|---|
| 74 | Arrangement of Sections, s 3 heading | Heading/locator only; not a separate qualification or consumer. |
| 466 (two occurrences) | s 1(1), peace-officer definition and its reference to Criminal Procedure Act s 1 | Definition occurrence plus self-reference to the external definition; `DVASection1PeaceOfficerFacts` retains the external qualification as an opaque proposition. |
| 696 | s 3 section heading | Heading/locator only. |
| 698 | s 3(1) | Arrest power of attending DVA-defined peace officer; same actor, respondent, act and complainant evidence. |
| 699 | s 3(1) | Same subsection's respondent/actor reference; same peace-officer identity is retained through the arrest record. |
| 702 | s 3(2) | Mandatory arrest route; same DVA-defined peace officer and statutory incident/violence conditions. |
| 707 | s 3(3) | Assistance by a non-SAPS peace officer; distinct assisting SAPS member and same incident/actor identity are required. |
| 956 | s 5(3)(a) | Court-directed interim-order service by a peace officer identified by the court; DVA qualification and same directing/identifying court are linked. |
| 1390 | s 6(5)(a) | Final-order service by a peace officer identified by the court; DVA qualification, actor identity and identifying court are linked. |
| 1514 | s 7(2)(a)(ii) | Optional additional protection-order condition requiring accompaniment to a specified place; DVA qualification and accompanying-person identity are linked. |
| 1835 | s 13(1)(a)–(b) | Ordinary document-service actor; DVA qualification and same actor identity are linked. No court-identification condition is added to s 13. |
| 2045 | s 18B(2)(d) | Scene-assistance actor alternative; typed peace-officer route is distinct from the SAPS-member route and bound to the actor identity. |
| 2052 | s 18B(2)(e) | Public-education topic must include institutions where complaints may be lodged against a peace officer. This lacked an explicit typed peace-officer consumer and is repaired by U-303 below. |

Thus **14/14 literal occurrences are classified**, comprising four heading/definition locators and ten operative uses.

## U-303 repair — s 18B(2)(e)

The prior `DVASection18BRequiredDirectiveTopic.publicEducationAndCommunicationInitiative` inventory represented provision of the public-education topic as an opaque proposition. It did not separately connect the statutory phrase “institutions where complaints may be lodged against … a peace officer” to the DVA section 1 peace-officer definition.

Added to `DVAActOnly/Section18BDirectives.lean`:

- `DVASection18BPublicEducationPeaceOfficerComplaintFacts`;
- `DVASection18BPublicEducationPeaceOfficerComplaintCompliant`;
- `dva_s18b_2_e_public_education_includes_DVA_peace_officer_complaint_subject`.

The predicate requires the public-education topic and an institution-availability proposition for every person satisfying `DVASection1PeaceOfficerQualifies`. The person identity is carried by the peace-officer facts. Institution identity, complaint procedure and the external Criminal Procedure Act qualification remain opaque. No specific institution or complaint procedure is invented.

Positive and negative regressions cover a complete public-education complaint-subject link, absence of the public-education topic, and absence of complaint-institution availability for a DVA-qualified peace officer. The active core exposes the extraction theorem, and `Main.lean` prints the new s 18B(2)(e) inventory item.

## Existing operative consumer map

- s 3(1)–(3): `DVAActOnly/Section3ArrestAssistance.lean`; identity-bound arrest/suspicion/belief and distinct non-SAPS peace-officer / assisting-SAPS member routes.
- s 5(3)(a) and s 6(5)(a)–(b): `DVAActOnly/Section5And6ProtectionOrders.lean`; DVA qualification, selected service actor identity and same directing/identifying court.
- s 7(2)(a)(ii): `DVAActOnly/Section7AdditionalConditions.lean`; accompaniment to the specified place by the same qualified peace officer.
- s 13(1)(a)–(b): `DVAActOnly/Section13ServiceAndFees.lean`; DVA qualification and actor identity, without importing the court-identification requirement from ss 5/6.
- s 18B(2)(d): `DVAActOnly/Section18BSceneAssistanceActorLink.lean`; separate peace-officer and SAPS-member actor routes.
- s 18B(2)(e): new bridge in `DVAActOnly/Section18BDirectives.lean`.

## Verification and acceptance

Implementation head: `b3dda585e5d91694cad278891fe0281f1d7db1e7`. Exact-head full CI [53300234866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53300234866) passed all gates, including executable model inventory. Acceptance requires the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, complete Lean build and executable model inventory to pass. The previous main head's CI does not substitute for verification of this implementation head.

## Quantified disposition and limits

**14/14 literal occurrences classified; 10/10 operative uses have a typed consumer disposition after U-303.** This is one term-specific A5 result. It does not establish a global A5 accepted numerator, close the other 51 terms, or close Stage 1 semantic/version/proof/test acceptance across 720 source units. The external peace-officer definition remains an opaque reference exactly as required by the source mandate.

