# DVA section 1 domestic relationship — section 9(2) target/subject identity closure

**Issue:** U-294  
**Date:** 2 January 2027  
**Definition source unit:** `DVA:s1-def:L186:domestic-relationship`

## Source occurrence and statutory use

The secondary comparison-transcription occurrence index records “domestic relationship” in s 9(2)(a) and (b): the weapon-threat target may be a person in the domestic relationship, and the best-interests subject may be a person in the domestic relationship. These are two distinct consumer branches. The s 1 definition is a relationship between the complainant and respondent, with six alternative statutory routes.

## Defect found

`DVASection9ThreatTargetQualifies` and `DVASection9BestInterestsSubjectQualifies` previously accepted the `personInDomesticRelationship` constructor solely when the target/subject identity equalled the complainant identity. The existing positive regressions explicitly used `relatedPersonEvidence := none` and no domestic-relationship evidence. Thus the model accepted this defined-term route without proving that the complainant and respondent had a DVA-defined domestic relationship.

## Correction

U-294 adds optional typed `DVASection1DomesticRelationshipEvidence` to both target/subject records. The `personInDomesticRelationship` branch now requires the evidence to be present, to identify the same complainant and respondent as the consumer facts, and to satisfy `DVASection1DomesticRelationshipEstablished`. The respondent-self, related-person and other-person alternatives are not given this extra condition.

Positive threat and best-interests fixtures now carry the same relationship evidence. Negative regressions reject absent evidence and evidence for a different respondent. Existing target/subject identity checks remain intact.

## Boundary

This correction does not assert that the threat must be made by means of the seized weapon, does not change the alternative grounds in s 9(2), and does not add relationship evidence to the distinct related-person or other-person routes. The six DVA domestic-relationship routes and U-083 close-relationship interpretation hold remain unchanged. External-law content is not imported.

## Verification

Implementation head is recorded in the commit containing this source note. U-294 remains unaccepted until exact-head full CI passes the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.

## First CI attempt and proof correction

The first exact-head run, [53295586128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295586128), passed the DVA-only import boundary, whitespace, proof-hole scan, toolchain/Lake resolution and full formalisation build (406 targets). The executable model inventory failed because two positive end-of-file examples did not explicitly unfold the new relationship fixture. The two proof scripts now unfold both the DVA relationship predicate and the fixture. No model condition was removed or weakened. This repair is separately committed and requires a fresh exact-head full CI run.


## Exact-head acceptance

The initial implementation run 53295586128 exposed two missing simp unfoldings in positive regression proofs. The proof correction is in commit `13b5f14dd646c6d89bb863ed6fa20c04ac45b70f`. U-294 is accepted at the combined U-294/U-295 repair head `ad3a661665543c206e50ba93875432bdb2239330`; Exact-head full CI [53296127462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296127462) passed all gates, including the 406-target Lean build and executable model inventory, at `ad3a661665543c206e50ba93875432bdb2239330`.
