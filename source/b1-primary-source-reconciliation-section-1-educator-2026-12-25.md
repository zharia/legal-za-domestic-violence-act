# B1 primary-source reconciliation — section 1 “educator” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “educator”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8  
**Status:** bounded source hierarchy and semantic composition reconciled; incorporated education-law currency remains an E2 dependency.

## 1. Source operation and hierarchy

Act 14/2021 s 2 substitutes section 1 in full and introduces the current educator wording. The definition is one unnumbered term beneath s 1(1), with no enacted paragraph children.

The term covers any person who:
- teaches, educates or trains other persons; **or**
- provides professional educational services, including professional therapy and educational psychological services;

at the specified statutory institution classes: public and independent schools; public and private colleges; public and private further-education-and-training institutions within the FET Colleges Act; and public and private higher-education institutions within the Higher Education Act.

The phrase “including a person who is appointed to exclusively perform extracurricular duties” is an express inclusion within the class of persons. It prevents an appointment limited to extracurricular duties from being an automatic exclusion. It does not remove the educational-activity and listed-institution requirements.

## 2. Semantic disposition

The existing model separates:
- the institution class, using the closed `EducatorInstitution` type;
- the educational activity, using `EducatorActivity`; and
- the exclusive-extracurricular appointment fact.

`IsDvaEducatorActivity` preserves the disjunction between teaching/educating/training and professional educational services, including the two express service examples. `IsDvaEducator` requires a qualifying activity; the typed institution field limits the institution to the statutory classes. The extracurricular appointment is retained but is not a disqualifier.

Existing regressions cover professional therapy, educational psychological services and an exclusively extracurricular appointee. The institution categories are represented as a type-level source boundary, not inferred from a job title.

## 3. External dependencies and limits

The institution categories incorporate the South African Schools Act 84 of 1996, Further Education and Training Colleges Act 16 of 2006 and Higher Education Act 101 of 1997. This bounded B1 note validates the DVA's source hierarchy and the current type-level mapping; it does not certify the present registration/status of any particular institution or the currency of every incorporated enactment. Those remain E2 source-version and factual-evidence obligations.

The model does not decide whether a particular person actually performed an educational activity at a qualifying institution. Those facts remain inputs.

## 4. Acceptance

- [x] Validate one unnumbered definition parent and no paragraph children.
- [x] Preserve the activity OR and the professional-service examples.
- [x] Preserve the closed statutory institution classes.
- [x] Preserve exclusive extracurricular appointment as an inclusion, not a disqualifier.
- [ ] Complete incorporated education-statute version and current-institution status audit under E2.
- [ ] Independent legal review of the full incorporated-definition boundary.

**This closes one bounded B1 definition hierarchy only; A5, E2 and Act-wide acceptance remain open.**


The current model build passed in run 51771861073. ECA version/licensing and event-level service/provider joins remain open external and consumer obligations.
