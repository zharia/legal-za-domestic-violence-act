# Section 5(1A)(b) — designated social-worker identity-bound external qualification

**Issue:** U-249  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/Section5ChildInvestigation.lean`  
**Status:** Implemented; exact-head executable model inventory pending.

## Source and legal boundary

Section 5(1A)(b) authorises a court, where the statutory circumstances obtain, to cause an investigation by “a designated social worker as contemplated in section 47 of the Children's Act, 2005”. The relevant enacted wording is in `source/domestic-violence-act-116-of-1998.md`, s 5(1A)(b), lines 924–927 of the current consolidated transcription.

This is a distinct external qualification route. It must not be silently equated with the section 1(1) DVA-defined “social worker” route, whose external qualification is under s 17 of the Social Service Professions Act. U-249 preserves the exact s 47 reference and does not import the Children's Act, reinterpret “designated”, or infer any additional qualification criteria.

## Defect

`DVASection5DesignatedSocialWorkerInvestigationFacts` already carried `designatedSocialWorkerIdentity`, but its `designatedSocialWorkerQualificationUnderReferencedActSection47 : Prop` was uncorrelated with that identity. A true qualification proposition could therefore be supplied without the model establishing that it concerned the identified designated worker.

## Correction

Introduced `DVASection5DesignatedSocialWorkerQualificationFacts` with:
- `personIdentity : Nat`;
- `qualifiesUnderReferencedActSection47 : Prop`.

The section 5 qualification predicate now requires the nested qualification identity to equal `designatedSocialWorkerIdentity`, and separately requires the opaque s 47 qualification proposition. The qualification remains an external input; only its subject identity is modelled.

Added `dva_s5_1a_b_designated_social_worker_qualification_is_same_person`, extracting the identity equality from the complete section 5(1A)(b) predicate.

## Regression evidence

- Existing positive designated-social-worker fixture now supplies the same identity in both the route and qualification evidence.
- Existing negative failed-s 47-qualification regression remains.
- New negative mismatch regression supplies a different identity with a true opaque qualification proposition and is rejected.
- Existing section 5 child, court, application and investigation conditions remain unchanged.

## Acceptance boundary

This is a bounded identity-continuity correction for the s 5(1A)(b) external designated-social-worker route. It does not formalise the Children's Act s 47 criteria, resolve commencement/version questions for that Act, or establish that the DVA section 1 “social worker” definition governs this separately cross-referenced phrase. It does not close A5/U-157 or the 184-node section 1 audit, global Batch 16A–16F, Stage 1, legal/source/commencement holds or independent South African legal review.

Implementation commit: `8e1edfaf3dbb4b045f0d29507ff2f730ce561c44`. Exact-head workflow [53249527992](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249527992) passed the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, Lake resolution and full Lean build; executable model inventory was still running when this source record was prepared. Do not accept U-249 until that gate and the documentation-synchronised exact-head run pass.
