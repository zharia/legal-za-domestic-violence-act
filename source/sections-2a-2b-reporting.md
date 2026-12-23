# Sections 2A and 2B — primary-source record

**Review date:** 19 December 2026  
**Source status:** statutory text verified against the official Justice consolidation and the 2021 Amendment Act. This is not a Gazette-currency certificate for every delegated form or directive.

## Authoritative statutory sources

1. **Domestic Violence Act 116 of 1998**, official Justice Department consolidation updated to Government Gazette 48419 (14 April 2023):  
   https://www.justice.gov.za/legislation/acts/1998-116.pdf
2. **Domestic Violence Amendment Act 14 of 2021**, Government Gazette 45824 (28 January 2022), sections 4 and 5 inserting sections 2A and 2B:  
   https://www.justice.gov.za/legislation/acts/2021-014.pdf
3. Official Government publication record:  
   https://www.gov.za/documents/acts/domestic-violence-amendment-act-14-2021-english-afrikaans-28-jan-2022

## Section 2A — functionary route

The operative sequence in section 2A(2) is conditional on a functionary obtaining information in the course of their duties/functions and evaluating it. The evaluation must cause the functionary to believe or suspect on reasonable grounds that a child, person with a disability or older person may be a complainant.

The mandatory consequences are distinct:
- without delay, complete a prescribed-form report setting out reasons;
- submit it in the prescribed manner to a social worker or SAPS member;
- conduct the risk assessment contemplated by section 18B.

After evaluation of the risk assessment, providing or referring the complainant for further services is expressed as a power ("may"), not an additional mandatory reporting element.

Section 2A(3) separately provides good-faith reporting immunity and reporter-identity confidentiality, subject to the interests-of-justice exception.

## Section 2B — residual adult-reporting route

Section 2B applies in circumstances other than those contemplated by section 2A(2). An adult person who knows, or believes or suspects on reasonable grounds that domestic violence has been committed against a child, person with a disability or older person must report as soon as possible to a social worker or the South African Police Service as an institution. The epistemic alternatives are not collapsed: the reasonable-grounds qualifier attaches to belief and suspicion, not to the separate knowledge alternative.

The report must use the prescribed form, set out the reasons, and be submitted in the prescribed manner to a social worker or a member of the South African Police Service. Section 2B(3) provides the good-faith immunity and confidentiality protection, subject to the interests-of-justice exception. Section 2B(4) makes failure to comply with subsection (1) an offence.

## Formalisation

DomesticViolence/Reporting.lean models the two routes separately:
- Section 2A includes occupational acquisition, evaluation, reasonable grounds, prompt completion, prescribed form, reasons, recipient, prescribed submission and risk assessment.
- Section 2A further services are a separate optional/power predicate.
- Section 2B includes the residual-route condition, adult reporter, epistemic trigger, prompt reporting, prescribed form, reasons, the initial recipient under s 2B(1), and the prescribed-submission recipient under s 2B(2)(c).
- Good-faith immunity and confidentiality are modelled separately.
- The section 2B offence predicate is limited to omission of the subsection (1) report where the statutory trigger applies. It does not convert an allegation into a criminal finding.

Recipient modelling is stage-specific. Section 2A has one individual recipient: a social worker or SAPS member. Section 2B(1) distinguishes a social worker from the South African Police Service as an institution; section 2B(2)(c) separately requires prescribed submission to a social worker or SAPS member. The initial and prescribed-submission recipient identities are not forced to coincide. The reasonable-grounds belief/suspicion is now represented by `ReasonableGroundsAssessment`: section 2A requires the functionary as decision-maker via `FunctionaryDetermined`; section 2B requires the adult reporter via `AdultReporterDetermined`. A generic determination by the other role cannot satisfy the respective statutory trigger. Belief and suspicion remain alternatives. Section 2B knowledge remains a separate, unqualified alternative. Evidence provenance is modelled separately and is not an added statutory element. The actual evaluation, underlying facts and good faith remain external factual/legal inputs. This module does not model prescribed form fields, report retention, disclosure workflows, the exact risk-assessment methodology, or the content of section 18B directives; those remain open.

## Verification boundary

Regression examples in DomesticViolence/Verification.lean prove that the encoded compliance predicates entail the mandatory conjuncts. They do not establish that any real-world person met the threshold, made a report, or committed an offence. The prescribed-form and directive details must be sourced and formalised separately.

## A5 — recipient definition-use link — 23 December 2026

`ReportRecipientDefinitionLink` qualifies the Section 2A individual recipient and the Section 2B(2)(c) prescribed-submission recipient. Section 2B(1) has its own `Section2BInitialRecipient` distinction: an individual social worker (qualification and identity required) or the SAPS institution (no individual member qualification). The combined Section 2B wrapper requires both stages but does not require the same person at each stage.

Regressions cover the initial social-worker and SAPS-institution alternatives, the prescribed-submission social-worker and SAPS-member alternatives, invalid qualifications/identities, and a combined case with institution-first and distinct member-submission. Exact-head CI passed in [run 51331990804](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51331990804). These links do not prove actual recipient identity or registration/membership, and do not add a report-form schema or risk-assessment methodology.
