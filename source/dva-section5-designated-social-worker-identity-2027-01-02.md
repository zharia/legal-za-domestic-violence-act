# Section 5(1A)(b) — designated social-worker identity-bound external qualification

**Issue:** U-249  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/Section5ChildInvestigation.lean`  
**Status:** ACCEPTED — exact-head full CI passed.

## Source and legal boundary

Section 5(1A)(b) authorises a court, where the statutory circumstances obtain, to cause an investigation by “a designated social worker as contemplated in section 47 of the Children's Act, 2005”. The relevant enacted wording is in `source/domestic-violence-act-116-of-1998.md`, s 5(1A)(b), lines 924–927 of the current consolidated transcription.

The section 5 actor is expressly a designated social worker under Children's Act s 47. The section 1(1) DVA-defined “social worker” has the separate s 17 Social Service Professions Act registration qualification. The existing section 1 coverage disposition treats the section 5 route as requiring both the DVA social-worker qualification and the section 47 designation; U-249 preserves that cumulative treatment and binds both qualifications to one identified person. It does not import either external Act, reinterpret “designated”, or infer additional qualification criteria.

## Defect

`DVASection5DesignatedSocialWorkerInvestigationFacts` already carried `designatedSocialWorkerIdentity`, but its `designatedSocialWorkerQualificationUnderReferencedActSection47 : Prop` was uncorrelated with that identity. A true qualification proposition could therefore be supplied without the model establishing that it concerned the identified designated worker.

## Correction

Introduced `DVASection5DesignatedSocialWorkerQualificationFacts` with `personIdentity : Nat` and opaque `qualifiesUnderReferencedActSection47 : Prop`. The section 5 facts now also carry the existing canonical `DVASection1SocialWorkerFacts`. The route requires:
- the DVA s 17 social-worker qualification;
- the DVA social-worker evidence identity to equal `designatedSocialWorkerIdentity`;
- the Children's Act s 47 qualification evidence identity to equal `designatedSocialWorkerIdentity); and
- the opaque s 47 qualification proposition.

Both external qualification standards remain uninterpreted; only their common subject identity is joined.

Added `dva_s5_1a_b_designated_social_worker_qualification_is_same_person` and `dva_s5_1a_b_designated_social_worker_DVA_registration_is_same_person`, extracting both identity equalities from the complete section 5(1A)(b) predicate. `DomesticViolenceActCore.lean` exposes both joins through `act_only_core_s5_1a_b_designated_social_worker_requires_same_person_for_s17_and_s47`. The core-projection commit `ed91162c53477526a14586e59f8a610ff9b90b3d` passed exact-head full CI [53250348734](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250348734).

## Regression evidence

- Existing positive designated-social-worker fixture now supplies the same identity in both the route and qualification evidence.
- Existing negative failed-s 47-qualification regression remains.
- New negative mismatch regressions supply a different identity for either the s 17 registration evidence or the s 47 designation evidence, while keeping the other qualification true; both are rejected.
- Existing section 5 child, court, application and investigation conditions remain unchanged.

## Acceptance boundary

This is a bounded identity-continuity correction for the s 5(1A)(b) external designated-social-worker route. It does not formalise the Children's Act s 47 criteria, resolve commencement/version questions for that Act, or establish that the DVA section 1 “social worker” definition governs this separately cross-referenced phrase. It does not close A5/U-157 or the 184-node section 1 audit, global Batch 16A–16F, Stage 1, legal/source/commencement holds or independent South African legal review.

Implementation commits: `d30d67ba` (bind both qualifications), `418b545b` (expose both identity links), `885165d2` (correct s 47 extraction projection). The initial attempts exposed a theorem-projection mismatch and failed CI; they are repair history, not acceptance evidence. Exact-head full CI [53249692654](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249692654) passed at implementation head `885165d276c7d343f91ebce43dd588d74e1bd519`. Documentation-synchronised head `8b10f0b1a98f3ebe75d59758b95505e14a9df763` passed exact-head full CI [53249826336](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249826336), including executable model inventory. U-249 is accepted.
