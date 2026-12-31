# Section 7(2)(b) — recommendation to approach the relevant police station

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(2)(b).  
**Status:** accepted current-Act semantic correction.

## Defect found

The paragraph (b) recommendation facts recorded a `relevantPoliceStationIdentity`, but the compliance predicate did not consume that identity. The operative proposition only said that the recommendation concerned investigation of the matter; it did not explicitly require that the complainant be recommended to approach the relevant police station.

## Correction

The facts now carry both `relevantPoliceStationIdentity` and `recommendedPoliceStationIdentity`. The compliance predicate requires the identities to match and requires the explicit proposition `recommendsComplainantApproachRelevantPoliceStation`, in addition to the requirement that the investigation be with a view to instituting criminal prosecution against the respondent.

A core theorem exposes the same-station and approach requirements. New negative regressions reject a recommendation directed to a different station and a recommendation that omits the approach-to-station element. Existing positive recommendation and negative prosecution-purpose tests remain.

## Verification

Exact-head full CI [52977027017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977027017) passed at code head `ef296e14e1fcfd072b3584437765e0301c7c85bf`, including full Lean build and executable model inventory.

This closes the bounded paragraph (b) target/semantic gap. AR-050 remains open for full section 7 nested-unit and source/reverse-traceability review.
