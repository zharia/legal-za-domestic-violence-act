# Section 1 child and care-giver definitions

**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), official Justice consolidation updated to GG 48419 of 14 April 2023.  
**Audit date:** 19 December 2026.

## Child

The Act defines a child as a person under 18 years of age. The boundary is strict: a person aged 17 qualifies; a person aged 18 does not.

## Care-giver

The Act defines a care-giver as any person older than 18 years who, in relation to a child, a person with a disability or an older person:
- takes responsibility for meeting the person's daily needs; or
- is in substantial contact with that person.

The two relationship limbs are alternatives. A care-giver need not both take responsibility for daily needs and be in substantial contact. The age threshold is strictly older than 18; a person exactly 18 years old does not satisfy the definition.

## Lean and regression coverage

Model.lean defines IsChildByAge and CareGiverDefinitionAssessment. The care-giver predicate preserves:
- age strictly greater than 18;
- recipient in one of the three statutory classes; and
- either responsibility for daily needs or substantial contact.

Verification.lean tests:
- 17 qualifies as a child;
- 18 does not qualify as a child;
- a 19-year-old with substantial contact but no daily-care responsibility qualifies as a care-giver;
- a person aged exactly 18 cannot qualify as a care-giver.

## Source locator

Official Justice consolidated Act, s 1(1):
- “care giver”: lines 117–118;
- “child”: lines 119–120.

Source: https://justice.gov.za/legislation/acts/1998-116.pdf

This model formalises the statutory age and alternative relationship thresholds. It does not determine whether a person in a real case has substantial contact or responsibility for daily needs.


## Complainant child-in-care consumer — DVA s 4(1) — 23 December 2026

The s 1 definition of “complainant” includes a child in the care of a principal complainant. The word “child” retains the section 1 age threshold: under eighteen. The earlier ComplainantDefinitionAssessment represented child-in-care status as a proposition but did not consume the age predicate, so an adult dependent could satisfy that extension if the input proposition were asserted.

The core IsChild predicate now resides in Model.lean, where the complainant-definition assessment can depend on it without an import cycle. ComplainantDefinitionAssessment.Qualifies now accepts either the principal complainant or a child in that person's care whose age is under eighteen; in both cases the principal complainant must still have been or allegedly been subjected to domestic violence. The s 4(1) consumer link Section4ComplainantDefinitionLinkedCompliant binds the identified applicant to the person whose complainant status is assessed, while preserving the existing ex parte, prescribed form/manner and jurisdiction gates.

Regressions accept an eligible principal complainant and a 17-year-old child in the principal complainant's care; reject an applicant whose identity differs from the assessed person; reject an 18-year-old care-dependent; and reject a child-in-care case where the principal complainant does not meet the domestic-violence limb. This is a model-level qualification and identity correlation, not proof of age, care facts, identity or the underlying allegation.


## Child definition — section 4(4) independent application capacity — 23 December 2026

The s 4(4) phrase “any child” is now consumed by Section4ChildApplicationCapacityAvailable. The child must satisfy the s 1 under-eighteen definition; the applicant may be the child personally or another person acting on the child's behalf. The provision's express ability to proceed without the consent or assistance of a parent, guardian or any other person is preserved as the absence of such a prerequisite, not converted into a requirement that no assistance or consent be given.

This capacity route is distinct from s 4(1)(a)'s complainant-applicant link and from s 4(3)'s functionary/material-interest representative route. The model does not determine the remainder of the application process or substantive entitlement to an order.


## Complainant relationship-input boundary — U-085 (24 December 2026)

The existing child-in-care model and s 4(1) applicant link remain as described above. A separate audit has identified that `ComplainantDefinitionAssessment` receives a route-labelled `DomesticRelationship` record but does not itself consume the route-specific `DomesticRelationshipEvidence` / `DomesticRelationshipEstablished` predicate. U-085 tracks whether that field is an already-qualified upstream fact or should be linked to same-party evidence, particularly for the court-assessed close-relationship/shared-residence route. This is not a change to the under-eighteen child-in-care rule or to the applicant-identity correlation.
