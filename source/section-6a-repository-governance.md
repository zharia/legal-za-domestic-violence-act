# Section 6A — integrated electronic repository governance and commencement

**Primary source:** Domestic Violence Act 116 of 1998, section 6A, inserted by section 12 of Domestic Violence Amendment Act 14 of 2021.  
**Commencement instrument:** Proclamation 117 of 2023, GG 48419, 14 April 2023.  
**Status checked:** 19 December 2026.

## Commencement

Proclamation 117 of 2023 brought the 2021 Amendment Act into operation on 14 April 2023 **except section 6A**. The Justice Department's 2023/24 Annual Report records that section 6A, which concerns development, establishment and maintenance of the integrated repository, had not been finalised. In December 2025 the Minister again stated that section 6A remained excluded and that outstanding steps included parliamentary submission of regulations, finalisation of appointment and a proclamation.

No later proclamation expressly commencing section 6A was located in this targeted official-source review. The model therefore retains `awaitingPresidentialProclamation`. This is not a claim that no such proclamation exists; a Gazette-by-Gazette search remains open.

## Statutory governance requirements

The module `DomesticViolence/Repository.lean` models:

1. Director-General duty to develop, establish and maintain the repository.
2. Appointment/designation of a fit and proper administrator, with due regard to relevant expertise, experience, conscientiousness and integrity.
3. Administrator duties: administration, management and administrative control, ensuring compliance with directives, and accountability to the Director-General.
4. Director-General consultation with the administrator and Information Regulator before issuing directives.
5. All ten mandatory directive subject areas: functional requirements, technical specifications, interfaces, authorised access categories, information security, operation, processing, secure retention/production, capture, and other necessary/expedient matters.

The implementation predicates are conditional on section 6A being commenced. The model explicitly does not treat these uncommenced duties as presently operative.

## Official evidence

- Proclamation 117 of 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf
- Justice Annual Report 2023/24: https://justice.gov.za/reportfiles/Annual-Report-2023-24-DOJCD.pdf
- Minister's National Assembly replies, 3 December 2025: https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html

## Limitations

The actual repository administrator appointment, final section 6A directives, final regulations, parliamentary submission and commencement proclamation are not evidenced as complete in the current source set. The system's current repository fields in other modules are statutory capture requirements, not proof that the integrated repository is operational.


## Appointment duty correction — 25 December 2026

The administrator appointment model now requires the Director-General actually to appoint or designate the administrator, in addition to a fit-and-proper finding and due regard to expertise, experience, conscientiousness and integrity. The earlier implication-only predicate could pass without any appointment. A commenced implementation now fails if appointedOrDesignated is false. The change remains conditional on s 6A commencement and does not assert that an appointment has occurred. The directive subject hierarchy also treats s 6A(3)(i) capture as separate from (h) retention. Source and code detail: source/b1-primary-source-reconciliation-section-6a-2026-12-25.md. Exact-head CI pending in run 51772689590.
