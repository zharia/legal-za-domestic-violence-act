# A5 per-use disposition — section 1 “domestic relationship”

**Issue:** U-294/U-295  
**Date:** 2 January 2027  
**Canonical source unit:** `DVA:s1-def:L186:domestic-relationship`  
**Literal-hit count:** 10 in the repository secondary comparison-transcription index.

## Complete occurrence classification

| No. | Source occurrence | Disposition and active model |
|---:|---|---|
| 1 | s 1 “complainant” (line 150) | `DVASection1DirectComplainantQualifies` requires the same complainant/respondent identities and `DVASection1DomesticRelationshipEstablished` on the typed evidence. The child-in-care complainant route retains the primary complainant's relationship qualification. |
| 2 | s 1 “domestic relationship” definition (line 194) | Six alternative routes are represented by `DVASection1DomesticRelationshipRoute`, with six canonical paragraph source units and route/source-unit round trips in `DVAActOnly/Relationships.lean`. The close-relationship/shared-residence route remains distinct. |
| 3 | s 1 “elder abuse” (line 287) | `DVASection1ElderAbuseDomesticRelationshipLinked` requires the same complainant/respondent pair and the DVA domestic-relationship predicate; the Older Persons Act s 30(2) qualification remains opaque. |
| 4 | s 1 “respondent” (line 517) | `DVASection1RespondentQualifies` binds the respondent to the same complainant and typed DVA domestic-relationship evidence, alongside the separate domestic-violence/attribution requirements. |
| 5 | s 1 “third party actor” (line 573) | `DVASection1ThirdPartyActorOutsiderEvidenceQualifies` requires the actor not to be in any of the six DVA domestic-relationship routes with the complainant. The negative relationship condition is not replaced by a bare outsider label. |
| 6 | s 6(3)(b) witness request (line 1366) | The `domesticRelationshipWitnessRequest` branch requires typed relationship evidence, binds the requesting-party identity to its complainant identity and binds the respondent identity. This is the current formalisation of the statutory witness route; the use of the defined term for a witness who is not otherwise the complainant remains a legal-context question for qualified review, not an invitation to broaden the definition in code. |
| 7 | s 8(5)(d) prior harm (line 1664) | U-295 requires `DVASection1DomesticRelationshipEvidence` in the harm-assessment record, matches complainant and respondent identities, proves the six-route predicate and binds the assessment respondent to the respondent in the breach handover. See `source/dva-section1-domestic-relationship-section8-prior-harm-link-2027-01-02.md`. |
| 8 | s 9(2)(a) threat target (line 1683) | U-294 requires typed same-party domestic-relationship evidence for the `personInDomesticRelationship` threat-target branch. Missing evidence and a substituted respondent are rejected. See `source/dva-section1-domestic-relationship-section9-target-link-2027-01-02.md`. |
| 9 | s 9(2)(b) best-interests subject (line 1687) | U-294 applies the same typed same-party evidence requirement to the `personInDomesticRelationship` best-interests subject branch. Respondent-self, related-person and other-person alternatives remain separate. |
| 10 | s 18(1)(b) offence against a person in a domestic relationship (line 1943) | `DVASection18ComplainantIdentityLinked` requires `DVASection1ComplainantQualifies` and binds the complainant identity. The latter proves the DVA relationship between complainant and respondent. `offenceAgainstPersonInDomesticRelationship` remains a separate offence-scope fact; it is not treated as a replacement for the typed DVA complainant qualification. |

## Acceptance and limits

All 10/10 literal hits in the secondary comparison transcription have a provision-level disposition and active model/opaque-boundary explanation. U-294 and U-295 are accepted at implementation/documentation head `ad3a661665543c206e50ba93875432bdb2239330`; exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full 406-target build and executable model inventory.

U-083 remains open for the interpretation of “with regard to” and the five close-relationship criteria. The witness wording in s 6(3)(b) is preserved as currently modelled and is not independently certified by this formalisation. U-299 records this as an explicit open legal-scope hold; see `source/dva-section6-3-b-witness-domestic-relationship-definition-scope-hold-2027-01-02.md`. Primary-source/effective-interval reconciliation remains under A1/B1. This closes the bounded occurrence disposition for this one term, not global A5/U-157, Stage 1 or independent legal review.