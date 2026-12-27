# B1 primary-source reconciliation — DVA section 1(1) "medical practitioner"

**DVA anchor:** s 1(1), definition of "medical practitioner"  
**Amendment:** Act 14 of 2021 s 2  
**Primary source:** GG 45824, printed p. 14  
**Exact-text source:** `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §5  
**Status:** exact Gazette/current-transcription match; Act-only typed model accepted in exact-head full CI 52187191326.

## Enacted structure

One unnumbered definition parent, with no paragraph children. The qualification is that the person is registered as a medical practitioner in terms of the named Health Professions Act.

## Formalisation

`DVAActOnly/MedicalPractitioner.lean` records the person identity and the registration condition. The functionary route consumes the nested record and binds the same identity. Registration is required; the model does not invent additional practice, licence, specialty or current-standing conditions.

## Scope boundary

The referenced external Act and registration regime remain opaque. No external statute content is imported.


Exact-head full CI [52187191326](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187191326) passed at `350bbcc15d6b46336d2430a0a9d60ed35bf2fb5d`.
