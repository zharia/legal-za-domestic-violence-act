# Section 18(2) — complete Directors of Public Prosecutions consultation coverage

**Date:** 23 December 2026  
**Provision:** DVA s 18(2), as substituted by Act 14 of 2021 s 23(a), GG 45824; effective 14 April 2023.

## Statutory requirement

The National Director of Public Prosecutions, in consultation with the Minister and after consultation with the Directors of Public Prosecutions, must determine prosecution policy and issue policy directives regarding any offence arising from an incident of domestic violence.

The existing model already required the Minister consultation and recorded a Boolean for consultation with the Directors of Public Prosecutions. That Boolean could be asserted without identifying which Directors had been consulted. This increment strengthens the consultation interface while avoiding an invented hard-coded officeholder count or list.

## Lean model

`Section18DPPConsultationCoverage` records:
- the required DPP identity set;
- the identities appearing in the consultation record; and
- an explicit evidence input that the required DPP set is complete.

`Section18DPPConsultationCoverageComplete` requires a nonempty, evidenced required set and that every required DPP identity appears in the consultation record.

`Section18PolicyDirectiveCompleteConsultationLink` composes this coverage with the existing `Section18MinisterConsultationDefinitionLink`, preserving the identity/qualification check for the Minister and the policy/directive duty. The model does not itself determine the external statutory officeholder set; that remains an authoritative external input. The complete-set coverage is now also represented in the Act-only module `DVAActOnly/MinisterConsumers.lean` as `DVASection18DPPConsultationCoverageComplete`, composed with the DVA-defined Minister consultation and policy/directive outputs. The timing model requires DPP consultation before policy determination and Minister consultation as part of that determination, but does not impose a relative order between the two consultation stages. No fixed DPP count or identities are imported.

## Regression coverage

- Positive: every identity in the required set appears in the consultation record.
- Negative: one required DPP is omitted.
- Negative: the required DPP universe is not evidenced as complete, even if all currently listed identities appear in the consultation record.
- Generic projection: every DPP in the required set must be found in the consultation record.

## Verification

Exact-head full CI passed [run 51448206935](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448206935) against code head `0af33fa5fd243317a9c0ea7da7128e75e4150898`, including the positive complete-coverage case, omitted-DPP rejection, incomplete-scope rejection, full Lean build and executable model inventory.

## Limits

The model does not hard-code the number or names of Directors of Public Prosecutions, does not infer an officeholder set from a guessed organisational chart, and does not import the complete National Prosecuting Authority Act. The required DPP set and evidence of its completeness remain source-backed external inputs. Independent legal review of the scope of “the Directors of Public Prosecutions” remains outstanding.
