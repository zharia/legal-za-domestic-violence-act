# Section 18 and 18B source-status review

**Review date:** 19 December 2026  
**Scope:** Section 18(1) and (2), section 18B, and evidence of the instruments required by those provisions. This is a targeted public-source review, not a complete Gazette or parliamentary-record audit.

## 1. Section 18(1): prosecutorial refusal and withdrawal restriction

The current statutory text prohibits a prosecutor from refusing to institute a prosecution or withdrawing a charge in respect of:

1. a contravention of section 17(1)(a); **or**
2. another offence against a person in a domestic relationship where the offence involves infliction of grievous bodily harm or a dangerous wound against the complainant or a related person, **or** the complainant or related person is threatened with a weapon.

The prosecutor may act otherwise only with authority, whether general or case-specific, from a Director of Public Prosecutions, or from a senior member of the prosecuting authority designated in writing by such a Director.

Primary/official text:
- Domestic Violence Amendment Act 14 of 2021, section 23: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Current Justice consolidation (updated to GG 48419, 14 April 2023): https://www.justice.gov.za/legislation/acts/1998-116.pdf
- Current provision rendered with amendment notes: https://www.acts.co.za/domestic_violence_act_1998/18__application_of_act_by_prosecuting_authority_and_members_of_south_african_police_service

**Formalisation added:** `DomesticViolence/Prosecution.lean` represents the offence classes, the alternative aggravating facts for the second class, the prohibited actions, and the authorisation route. Regression theorems require valid authorisation for refusal and withdrawal and distinguish continuation from those prohibited actions. It also formalises the section 18(2) NDPP duty to determine prosecution policy and issue directives after consultation with the Minister and the Directors of Public Prosecutions, with regression theorems for each conjunct. This encodes the statutory issuance duty only; it does not encode or authenticate the actual Part 28 contents. The section 17(1)(a) limb is deliberately not conditioned on the aggravating alternatives; those alternatives qualify the other-offence limb. This scope distinction is material.

**Still open:** confirm the exact current statutory consolidation against Gazette text, and have the interpretation independently reviewed. This model does not formalise the content of section 18(2) directives or prosecutorial discretion beyond this restriction.

## 2. Section 18(2): National Policy Directives for prosecutors

The Minister of Justice and Constitutional Development stated on 3 December 2025 in a National Assembly oral-reply publication that the National Policy Directives on Domestic Violence for prosecutors had been tabled in Parliament. The Minister's 6 December 2025 media briefing refers to the Domestic Violence Policy Directives as Part 28, alongside NPA Sexual Offences Policy Directives Part 27.

Sources:
- 3 December 2025 oral replies: https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html
- 6 December 2025 media briefing: https://www.justice.gov.za/m_speeches/2025/20251206-Statement-Min.html

These statements establish a ministerial representation that the directives had been tabled by December 2025. They do **not** supply the full Part 28 text, prove the exact tabling date, establish the exact date of issue/approval, or demonstrate compliance with the six-month deadline measured from 14 April 2023. No paragraph-level Part 28 model is claimed.

**Still required:** obtain the complete Part 28 directive from the NPA/Parliament, the NDPP approval/issue record, parliamentary tabling record and all amendments; reconcile it against section 18(2) and test each operative paragraph.

## 3. Section 18B: five departmental Directors-General

Section 18B requires the Directors-General for Health, Social Development, Basic Education, Higher Education and Training, and Communications and Digital Technologies to publish directives in the Gazette after the specified Cabinet and institutional consultations. The directives must cover the statutory subject areas and provide for adequate disciplinary steps. They must be submitted to Parliament before taking effect.

Official current Act text and section:
- https://www.justice.gov.za/legislation/acts/1998-116.pdf
- Section text with amendment/commencement notes: https://www.acts.co.za/domestic-violence-act-1998/18b__directives_by_departments

A Department of Basic Education Annual Report 2024/25 says the Director-General had approved draft departmental directives required by section 18B:
- https://www.parliament.gov.za/storage/app/media/Docs/ann_rep/01dx3n75foweprxouo3zdjwopaw5vvq77f.pdf

That is evidence of approved **drafts**, not proof of final Gazette publication, prior parliamentary submission or commencement. Targeted public searches for the final five-department instruments and the required tabling/publication evidence did not locate an authoritative final instrument. This is a search result, not proof that no instrument exists.

**Still required:** obtain all five DGs' final directive instruments, consultation records, Gazette notices, prior parliamentary submission records, effective dates, amendments and withdrawal/supersession history. Do not treat R.3282 section 18A clerk directives as section 18B departmental directives.

## 4. Section 19A and section 18(5) reports

The statutory reporting obligations and deadline models are recorded elsewhere in the repository. The ministerial statements above do not establish the historical timely submission of each required instrument or the full recurring six-monthly reports.

**Still required:** obtain the NDPP, SAPS National Commissioner and Civilian Secretariat records, the relevant parliamentary tabled papers and the actual reports, then model each reporting period and content obligation separately.

## 5. Evidence boundary

A parliamentary question, ministerial answer, annual-report progress entry, approved draft, tabling statement, Gazette publication and operative instrument are different evidentiary objects. This repository records those distinctions. Missing primary evidence remains unresolved rather than being inferred from administrative progress statements.
