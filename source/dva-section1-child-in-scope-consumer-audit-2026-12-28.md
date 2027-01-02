# DVA section 1 “child” — in-scope consumer audit — 28 December 2026

## Scope and source rule

This audit covers only Act 116 of 1998 and provisions of amending Acts that amend it. It classifies literal “child/children” hits in the repository current DVA text transcription. The transcription is a navigation aid; it does not replace the permitted enacted Act/amending-Act sources. Where an amendment commencement depends on a proclamation, its effective date remains unresolved because proclamations are outside scope.

The DVA definition is “a person under the age of 18 years”. The model is `DVASection1Child ageInYears := ageInYears < 18`. Age 17 is within the definition; age 18 is not.

## In-scope DVA consumer map

| DVA provision | Use of “child” | Existing Act-only model |
|---|---|---|
| s 1(1), “complainant” | Includes any child in the care of a qualifying complainant | `DVASection1ComplainantEvidence.childInCare` in `DVAActOnly/Complainant.lean`; requires the child under 18 and in the primary complainant's care without inventing separate relationship/DV evidence for the child. `DVASection1ComplainantPersonIdentity` returns the child identity for this route, while the primary complainant remains separately identified and qualified. |
| s 1(1), “care giver” | The defined care-recipient class includes a child | `DVASection1CareRecipientQualifies` consumes `DVASection1ProtectedPersonQualifies`; its `.child` branch consumes `DVASection1Child`. `DVASection1CareGiverQualifies` binds the same care-recipient identity and separately requires the caregiver to be older than 18 and either daily-needs responsibility or substantial contact. |
| s 1(1), “domestic relationship” | Parties are parents of a child or have/had parental responsibility for that child | `DVASection1ParentChildRelationshipEvidence` in `DVAActOnly/Relationships.lean`, composed through `DVAActOnly/RespondentParentChildRelationshipLink.lean` and `DVAActOnly/ParentChildRelationshipComplainantLink.lean`; the latter joins the enriched record to the same relationship evidence used by the direct complainant. Both parties must identify the same under-18 child and retain their own parent/parental-responsibility evidence. Exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed. |
| s 1(1), “expose a child to domestic violence” | Intentional causation of a child to see, hear or experience effects of domestic violence | `DVASection1ChildExposureQualifies` in `DVAActOnly/ChildExposure.lean`, integrated into the sixteen-form domestic-violence umbrella; same child and underlying DVA event are bound. |
| s 1(1), “emergency monetary relief” | Maintenance beneficiary may be a child in the complainant care, with respondent duty of care and pending proceedings under the named external Act | `DVASection1EmergencyMaintenanceQualifies` in `DVAActOnly/EmergencyMonetaryRelief.lean`; class/evidence match and under-18 predicate. `dva_s1_emergency_maintenance_child_beneficiary_requires_under_18` now exposes the child constructor and strict age boundary. The external maintenance proceedings remain opaque. |
| s 2A(2) | Protected person for the functionary reporting trigger may be a child | `DVASection2AReportingTrigger` in `DVAActOnly/Section2AFunctionaryReporting.lean` consumes `DVASection1ProtectedPersonEvidence` and `DVASection1ProtectedPersonQualifies`. |
| s 2B(1) | Person subjected to domestic violence may be a child; adult reporter route applies | `DVASection2BFailureOffence` in `DVAActOnly/Reporting.lean` consumes the same DVA protected-person evidence and qualification. |
| s 4(3)(b)(i) | Written-consent exception where complainant is a child and court considers application in child best interests | `DVASection4ChildBestInterestsConsentException` in `DVAActOnly/Section4Applications.lean`; same complainant identity, DVA child qualification and court best-interests opinion. The section 4(3) on-behalf application now also composes the application with `DVASection1ComplainantQualifies` and binds the actual complainant identity through `DVASection4OnBehalfComplainantDefinitionLinked`; for a child-in-care complainant, the identity is the child, with the primary complainant separately retained. |
| s 4(4) | A child may apply personally, or any person may apply on behalf of a child, without consent or assistance of parent, guardian or other person | `DVASection4ChildIndependentApplicationPermitted`; separate self/on-behalf routes and under-18 qualification. |
| s 5(1A)(a)–(b) | Investigation may concern a child affected by/involved in proceedings | `DVASection5FamilyAdvocateInvestigationQualifies` and `DVASection5DesignatedSocialWorkerInvestigationQualifies` in `DVAActOnly/Section5ChildInvestigation.lean`; same child/court, under-18 status and route-specific DVA conditions. Named external professional qualifications remain opaque. |
| s 7(4), via s 1 “emergency monetary relief” | Child may be maintenance beneficiary | `DVASection7EmergencyMonetaryReliefOrderMayBeMade` in `DVAActOnly/Section7EmergencyMonetaryRelief.lean` composes the defined relief item with the court order power, party identities and financial-needs/resources consideration. |
| s 7(5)(c) | If complainant or related person is a child, physical, home and work addresses must not be disclosed until the children court inquiry is held | `DVASection7ChildAddressNonDisclosureCompliant` in `DVAActOnly/Section7ChildSafeguards.lean`; preserves the exact address list and DVA-stated inquiry event. |
| s 7(6) | Court may refuse respondent contact with a child or order contact if satisfied it is in the child best interests | `DVASection7ChildContactPowerQualifies`; same child identity, under-18 status, court satisfaction and the two statutory outcomes. |

## Excluded literal hits

These occurrences are deliberately not formalised as child consumers:

- **Actual s 18B directives and their text/procedures:** excluded. The Act's own s 18B(2) command and its three child-related minimum-topic categories are represented by `DVASection18BChildTopicCoverageForDVAChildClass`, which consumes `DVASection1Child`; age-17, age-18 and omitted-topic regressions are present. This is not a model of any directive instrument.
- **Actual s 19 regulations and Legal Aid South Africa rules:** excluded. The DVA's s 19(1)(c) statutory child beneficiary class is represented only as part of the Act's regulation-making subject; no legal-aid rule or regulation is modelled.
- **Preamble/long-title mention of women and children:** contextual text, not an operative use of the section 1 defined term.

No Children Act, Maintenance Act, Mediation in Certain Divorce Matters Act, Legal Aid enactment, regulation, directive, procedure or external child-law test is imported.

## Audit conclusion and remaining acceptance work

The identified in-scope child consumers in the section 1 care-giver, complainant, domestic-relationship, exposure and emergency-maintenance definitions, and in ss 2A, 2B, 4, 5, 7, 18B(2) and 19(1)(c), have corresponding Act-only models. This is a bounded consumer inventory based on the current DVA transcription, not proof that the entire section 1 definition-use audit or whole Act is complete.

Remaining acceptance work: verify each consumer operative version/effective interval from permitted Act/amending-Act text; reconcile source hierarchy and exact text under A1/B1; inspect downstream identity joins and tests; and obtain independent legal review. Effective dates dependent on external proclamations remain unresolved. The term-level occurrence/consumer audit is accepted by U-367 within the Act-only corpus. The Act 14/2021 s 2 effective interval remains unresolved; independent qualified South African legal review remains a whole-project release gate.

## Verification state

The original child-consumer tranche passed exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242). The later s 18B(2) statutory topic link passed [52330056198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52330056198). The s 19(1)(c) child beneficiary link, including same-recipient age evidence, passed [52332505303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332505303) at code head `4827c0575369b4f009acc018cc244c07128733c8` and documentation-head CI [52332553136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332553136).

## 30 December 2026 — child consumer link correction

The section 1 complainant child-in-care route does expose a complainant identity projection: `DVASection1ComplainantPersonIdentity` returns the child identity, while the qualifying primary complainant remains separately represented. The earlier sentence saying no such projection was invented is superseded. The parent/parental-responsibility domestic-relationship route is now joined to the same direct-complainant relationship record by `DVAActOnly.ParentChildRelationshipComplainantLink.lean`, with same-child, under-18 and both-party parental-link tests. The s 18B(2) three-topic child class is explicitly linked to the DVA under-18 predicate. Exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed the full build and executable inventory. U-367 completes the A5 source/consumer reverse-traceability matrix; the effective interval remains separately unresolved.


## U-248 identity-bound child evidence — 2 January 2027

The DVA under-18 predicate remains `DVASection1Child age := age < 18`; U-248 now wraps child status evidence with the person identity and binds it to the report subject, care recipient or maintenance beneficiary. The s 2A/s 2B, caregiver, s 4 on-behalf and s 7(4)(b) consumers use the identity-bound evidence path. Canonical source unit: `DVA:s1-def:L115:child`; detailed proof/test and consumer mapping: `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md`. Exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed; U-364/U-367 complete the paragraph-level source and exhaustive per-use review; the effective interval remains unresolved and separately qualified.
