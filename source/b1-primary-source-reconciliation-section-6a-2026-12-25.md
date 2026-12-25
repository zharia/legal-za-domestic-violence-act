# B1 source reconciliation — section 6A integrated electronic repository

**Review date:** 25 December 2026  
**Principal Act provision:** DVA s 6A, inserted by Domestic Violence Amendment Act 14 of 2021, s 12  
**Primary source:** GG 45824, 28 January 2022, printed folios 42–44  
**Commencement:** Proclamation R.117 of 2023, GG 48419, 14 April 2023, expressly excepts s 6A  
**Status:** Bounded source hierarchy and semantic mapping reconciled; commencement remains unverified and s 6A duties remain dormant.

## 1. Source hierarchy and legal effect

The official Gazette wording of Act 14 of 2021 s 12 was checked against the current working transcription. Section 12 inserts the heading “Integrated electronic repository for domestic violence protection orders” and the following structure:

- **s 6A(1):** one operative duty on the Director-General to develop, establish and maintain the integrated electronic repository.
- **s 6A(2):** a parent subsection with two sibling paragraphs:
  - **(a):** Director-General appointment or designation of a fit and proper administrator, with due regard to relevant expertise, experience, conscientiousness and integrity.
  - **(b):** administrator duties, with four nested sibling subparagraphs (i)–(iv): administrative duties; management and administrative control; compliance with s 6A(3) directives; and accountability to the Director-General.
- **s 6A(3):** Director-General duty, in consultation with both the administrator and the Information Regulator, to issue directives covering ten sibling subject areas (a)–(j).

**Hierarchy correction:** paragraph (i), “the capturing of documents in the integrated electronic repository”, is a sibling of paragraph (h), not a child of paragraph (h). Paragraph (h) is the secure-retention/subsequent-production subject; paragraph (i) is the separate capture subject; paragraph (j) is the open “other necessary or expedient” subject. The nested-source register's prior s 6A(3)(h)(i) path was incorrect and is corrected to s 6A(3)(i). The Lean directive inventory already represented capture as its own tenth subject, separate from secure retention.

The ten s 6A(3) subjects are:
1. functional requirements;
2. technical specifications;
3. interface specifications for authorised parties;
4. authorised access persons/categories/classes;
5. information-security standards;
6. repository operation;
7. information processing;
8. secure retention and subsequent production;
9. document capture; and
10. other necessary or expedient matters.

The Gazette text is the controlling source for the hierarchy. The source-unit rows are snapshot locators; the B1 register records the current legal parent/child relation and does not treat source-line proximity as hierarchy.

## 2. Lean semantic mapping

The existing implementation in DomesticViolence/Repository.lean maps the source units as follows:

| Source unit | Semantic anchor | Formal requirement |
|---|---|---|
| s 6A(1) | Section6ARepositoryDutyFacts; Section6ARepositoryDutySatisfied | Development AND establishment AND maintenance |
| s 6A(2)(a) | Section6AAdministratorAppointmentFacts; Section6AAdministratorAppointmentCompliant | Actual appointment/designation AND fit/proper status AND consideration of all four statutory criteria |
| s 6A(2)(b)(i)–(iv) | Section6AAdministratorDutyFacts; Section6AAdministratorDutiesCompliant | All four duties, including accountability to the Director-General |
| s 6A(3) lead-in | Section6ADirectiveIssuanceFacts; Section6ADirectivesCompliant | Consultation with administrator AND Information Regulator AND issue of directives |
| s 6A(3)(a)–(j) | Section6ADirectiveSubject; section6ARequiredDirectiveSubjects; Section6ADirectiveCoverageComplete | All ten directive subjects covered; capture and secure retention remain separate |

The complete implementation predicate composes the repository duty, actual administrator appointment, administrator duties and directive compliance. All implementation duties are conditional on commencement; no s 6A duty is activated while the status remains awaitingPresidentialProclamation.

## 3. Semantic defect found and corrected

The previous Section6AAdministratorAppointmentCompliant predicate was an implication: if an administrator had been appointed, the fit-and-proper and due-regard criteria had to be satisfied. That correctly checked a proposed appointment but did not require the Director-General to make the appointment at all. Consequently, the commenced implementation predicate could pass with appointedOrDesignated = False.

The predicate now requires the actual appointment/designation as well as fit-and-proper status and consideration of all four statutory criteria. The implementation therefore cannot be compliant after commencement without an administrator appointment. Positive extraction and negative missing-appointment regressions were added.

This correction does not claim that s 6A has commenced or that an administrator has in fact been appointed.

## 4. Commencement boundary

Act 14 of 2021 s 12 inserts s 6A, but the Act's commencement is separately governed by s 28. Proclamation R.117 of 2023 fixes 14 April 2023 for the Act except s 6A. The existing official-source audit records the subsequent Justice Gazette-index checks and the 2025 Ministerial confirmation; no later express commencement proclamation has been verified. A bounded negative search is not universal absence proof.

The model retains awaitingPresidentialProclamation. Its five-field proclamation-evidence record and completeness gate are an evidence-structure control, not authentication of a genuine Presidential proclamation. Actual commencement remains a separate A3/source-evidence gate.

## 5. Source and verification references

- Act 14 of 2021, s 12, GG 45824, printed folios 42–44: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf
- Existing commencement audit: source/section-6a-commencement-audit-2026-12-19.md
- Existing proclamation-evidence refinement: source/section-6a-proclamation-evidence-completeness-formalisation-2026-12-24.md

Code commits:
- Mandatory appointment correction: b54d390b4ea43c6f0dd7fd8656c492a549ec437c.
- Regression update: cf3a768d44fa53b051d4ca33e8e7562b67d5df87.

Exact-head full CI is pending. It must include the full Lean build and executable model inventory before this semantic correction is accepted.

## 6. Limits

This tranche reconciles the s 6A B1 source hierarchy and closes one identified s 6A(2)(a) semantic omission. It does not establish actual commencement, appointment, directives, consultation records, repository deployment, security/privacy compliance or authorised access categories. A1/A2 source-currency and independent South African legal review remain separate gates.


## Exact-head acceptance

The mandatory administrator-appointment correction and its negative regression passed exact-head full CI in [run 51772689590](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772689590), code head cf3a768d44fa53b051d4ca33e8e7562b67d5df87. The whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed. The B1 source-register and locator-ledger updates are documentation-only commits after the accepted code head.
