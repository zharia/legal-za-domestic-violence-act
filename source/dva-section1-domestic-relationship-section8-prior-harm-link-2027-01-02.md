# DVA section 1 domestic relationship — section 8(5)(d) prior-harm context binding

**Issue:** U-295  
**Date:** 2 January 2027  
**Definition source unit:** `DVA:s1-def:L186:domestic-relationship`

## Statutory use

Section 8(5)(d) requires consideration of the nature and extent of harm previously suffered in the domestic relationship by the complainant or a related person. The DVA-defined relationship is between the complainant and respondent. The section 8 harm assessment therefore needs the same complainant/respondent pair, not merely a subject identity and a statement that prior harm was considered.

## Defect found

`DVASection8HarmAssessmentFacts` previously carried a complainant identity but no respondent identity or section 1 domestic-relationship evidence. `DVASection8HarmAssessmentComplete` checked that the prior-harm subject was the complainant or a DVA-defined related person, but did not bind the “in the domestic relationship” context to the actual respondent in the section 8 breach handover. The response wrapper likewise did not correlate the harm-assessment respondent because no such field existed.

## Correction

U-295 adds respondent identity and required `DVASection1DomesticRelationshipEvidence` to the harm-assessment record. Completeness now requires the relationship evidence to identify the same complainant and respondent and satisfy `DVASection1DomesticRelationshipEstablished`. The section 8 breach-response composition binds the assessment respondent to the respondent in the warrant handover. Existing complainant/related-person subject distinctions and all four statutory harm factors are retained.

Added negative regressions reject a substituted respondent in the harm assessment and a harm assessment detached from the breach-response respondent. The existing positive fixture carries a same-pair family-relationship route.

## Boundary

No additional substantive threshold is imposed on the prior-harm evidence, and the complainant/related-person alternatives remain distinct. The model does not require the related person to be a party to the domestic relationship; the relationship evidence is the complainant/respondent relationship that provides the statutory context. U-083 remains open and no close-relationship construction is selected.

## Verification

U-295 remains unaccepted until exact-head full CI passes the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.

## First CI attempt and proof correction

The first exact-head run [53295806078](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295806078) exposed tuple-projection updates required by the additional relationship fields and missing unfolding of the positive relationship fixture in three regression proofs. The response projections now account for the added respondent-identity conjunct; the proof scripts explicitly unfold the typed relationship evidence. The full build had already confirmed the record/predicate definitions themselves were syntactically valid. A fresh exact-head full CI run is required.


## Exact-head acceptance

The initial U-295 run 53295806078 exposed response tuple projections and missing simp unfolding after adding the respondent-identity/relationship evidence fields. The corrections are in commit `ad3a661665543c206e50ba93875432bdb2239330`. U-295 is accepted at this exact head; Exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed all gates, including the 406-target Lean build and executable model inventory, at `ad3a661665543c206e50ba93875432bdb2239330`.
