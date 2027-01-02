# DVA protected-person identity-bound evidence across reporting and care consumers — 2 January 2027

**Issue:** U-248  
**Status:** ACCEPTED — implementation head `9274c502efa62326b3782819a19da4910c47fb9c` passed exact-head full CI [53247920356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53247920356); documentation-synchronised head `1d57b13c0255c7d6097052d728a92e008b290a9f` passed exact-head full CI [53248355700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53248355700).  
**Primary DVA anchors:** s 1(1) protected-person classes; s 2A(2); s 2B(1); s 1(1) care-giver; s 7(4)(b).

## Defect

The active DVA-only model represented a child, person with a disability or older person through DVASection1ProtectedPersonEvidence, but the evidence object itself carried no person identity. In s 2A and s 2B the report subject had no separately joined identity, so the protected-person qualification could not be shown to belong to the same person about whom the functionary/adult had information. The care-recipient and emergency-maintenance consumers had an outer identity field, but their nested status evidence was not identity-bound to it. In s 7(4) the existing beneficiaryEvidenceIdentity join was not tied to an identity carried by the nested evidence object.

This was a model-level identity-continuity defect. It does not establish that any real report, beneficiary or person's protected status was wrong.

## Correction

Added DVASection1ProtectedPersonFacts in DVAActOnly/Definitions.lean. It carries personIdentity alongside the underlying DVASection1ProtectedPersonEvidence status evidence. The canonical ofDisability constructor keeps disability status and identity in one value. The external Older Persons Act qualification remains opaque.

- **s 2A(2):** DVASection2AFunctionaryReportingFacts now carries protectedPersonIdentity and identity-bound protectedPersonEvidence. DVASection2AProtectedPersonEvidenceLinked requires the evidence identity to equal the report-subject identity and the status evidence to qualify. An extraction theorem exposes the equality.
- **s 2B(1)–(4):** DVASection2BFailureFacts now carries protectedPersonIdentity and identity-bound evidence. DVASection2BProtectedPersonEvidenceLinked is required by the residual offence predicate, the s 2B procedure link and the s 2B recipient-definition link. The s 2A exclusion remains a same-reporter exclusion; no unsupported same-subject condition is added across the two independent facts records. An extraction theorem exposes the equality.
- **Care-giver / care recipient:** DVASection1CareRecipientFacts now uses identity-bound status evidence and requires its identity to equal personIdentity. The care-giver projection theorem exposes this equality. The section 2A care-giver consumer and section 4 application fixture use the same wrapper.
- **s 7(4)(b) emergency maintenance:** DVASection1EmergencyMaintenanceFacts now carries identity-bound beneficiary evidence. Its nested evidence identity must equal beneficiaryEvidenceIdentity, which must equal beneficiaryIdentity. A theorem exposes the nested evidence join; the prior beneficiary/evidence equality is retained. Section7EmergencyMonetaryRelief and DomesticViolenceActCore projections were updated.

## Regression and proof surface

Positive child, disability and older-person examples continue to exercise all three statutory protected-person classes. New negative regressions reject:
- s 2A report subject identity different from protected-person evidence identity;
- s 2B report subject identity different from protected-person evidence identity;
- care-recipient identity different from status-evidence identity; and
- emergency-maintenance evidence identity different from beneficiaryEvidenceIdentity, even when the remaining beneficiary conditions are met.

Identity extraction theorems are present for s 2A, s 2B, care-recipient/care-giver and emergency maintenance. The base status predicates and external Older Persons Act qualification remain otherwise unchanged. ReportingProtection and Section2BRecipientDefinitionLink require the identity-bound predicate in their s 2B link paths; Functionary, Section2AFunctionaryReporting, Section4Applications, Section7EmergencyMonetaryRelief and DomesticViolenceActCore projections were migrated. The s 17(4) offence projection now exposes the s 2B protected-person identity equality. Main.lean's executable inventory now prints the protected-person and social-worker identity-bound consumer paths.

## Source and scope boundary

The enacted s 2A(2) and s 2B(1) wording uses one person as the subject of the information/knowledge and the protected class. Current source text: source/domestic-violence-act-116-of-1998.md. Section 1 class semantics: source/dva-section1-protected-person-definitions-2026-12-27.md. Emergency-maintenance source and prior beneficiary join: source/dva-section1-emergency-monetary-relief-2026-12-28.md.

No Older Persons Act definition, age threshold, maintenance rule or external evidentiary standard is imported. No s 2A/2B commencement hold is resolved by this type correction. Prescribed form/manner and independent legal review remain separate.

## Acceptance

Implementation head: 9274c502efa62326b3782819a19da4910c47fb9c passed exact-head full CI [53247920356](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53247920356), including the complete 336-module Lean build and executable model inventory. The documentation-synchronised head 1d57b13c0255c7d6097052d728a92e008b290a9f passed exact-head full CI [53248355700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53248355700). U-248 is accepted. Earlier runs 53245389929, 53245946692, 53246517326, 53246905345, 53247216397, 53247414843 and 53247711082 exposed proof/fixture/projection defects; all were corrected before the accepted implementation head.