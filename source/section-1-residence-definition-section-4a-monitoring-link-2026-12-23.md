# Section 1 “residence” — section 4A safety-monitoring consumer links

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “residence”; s 4A(1) and s 4A(5)–(6).  
**Lean:** `Definitions.lean` — `Residence`, `ResidenceRelation`, `IsDvaResidence`; `Application.lean` — `Section4AResidenceDefinitionLink`, `Section4AResidenceDefinitionLinkedCompliant`, `Section4ANoticeResidenceDefinitionLink`, `Section4ANoticeResidenceDefinitionLinkedCompliant`.  
**Status:** bounded application/notice consumer links implemented; exact-head CI passed in run [51412644023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51412644023), code head `d78dc96b7e0af91f19955c562af97d5e5dabf89b`.

## 1. Section 4A(1) application

The application gateway already requires that the complainant and respondent share a joint residence. It previously represented that fact only as an unqualified proposition. The new `Section4AResidenceDefinitionLink` binds the application to:
- a place satisfying `IsDvaResidence`;
- a `ResidenceRelation` whose residence ID matches that place;
- the same complainant and respondent identities as the application record; and
- the statutory shared-residence fact.

All existing timing windows, applicant status, prescribed-form/manner conditions, court jurisdiction and lodgement requirements remain part of `Section4AApplicationPermitted`.

## 2. Section 4A(5)–(6) notice

The notice-issuing gateway already requires sworn/affirmed information, court-attributed reasonable grounds to believe the parties share a joint residence, court-attributed reasonable suspicion of a personal-safety threat, and correlation of both assessments to the sworn-information record.

The new `Section4ANoticeResidenceDefinitionLink` further correlates typed residence/relation evidence to that same joint-residence assessment record. The relation must identify the same complainant/respondent pair and the same qualifying residence. The existing judicial assessment and same-record requirements are preserved, not replaced by the typed residence evidence.

## 3. Regression coverage

- Positive application: a qualifying residence and same-party shared-residence relation satisfy the link, provided the application itself is compliant.
- Negative application: a relation pointing to a different residence ID is rejected.
- Positive notice: typed residence/relation evidence is linked to the joint-residence assessment and sworn-information record.
- Existing notice regressions continue to reject non-court assessments and assessments detached from the sworn-information record.

## 4. Boundary

This closes the s 4A(1) application and s 4A(5)–(6) notice residence-definition links only. It does not decide the factual question whether people actually share a place; that remains an evidence/judicial-assessment input. The s 3A private-residence entry and s 1 domestic-relationship shared/formerly-shared-residence consumers remain open. A5 remains partial.
