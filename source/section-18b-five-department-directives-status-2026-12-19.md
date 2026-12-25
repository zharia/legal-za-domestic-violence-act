# Section 18B — five departmental directives: source and evidence audit

**Review date:** 19 December 2026  
**Status:** Statutory architecture formalised; final instrument corpus not obtained. C5 remains open.  
**Scope:** Section 18B of the Domestic Violence Act 116 of 1998, inserted by section 24 of the Domestic Violence Amendment Act 14 of 2021.

## 1. Controlling statutory requirements

Section 18B(1) requires the Directors-General of five departments to publish directives in the Gazette: Health; Social Development; Basic Education; Higher Education and Training; and Communications and Digital Technologies.

The issuing Directors-General must consult the Cabinet members responsible for seven portfolios: health, social development, basic education, higher education, science and innovation, police, and communications and digital technologies. They must also consult the Director-General responsible for Justice and Constitutional Development, the National Director of Public Prosecutions and the National Commissioner of the South African Police Service.

Section 18B(2) requires the directives, without limiting their scope, to provide for all eight statutory subjects:

| Paragraph | Mandatory subject |
|---|---|
| 18B(2)(a) | Services for a complainant who is a child, person with a disability or older person |
| 18B(2)(b) | How functionaries deal with those complainants to protect them against further domestic violence |
| 18B(2)(c) | Services for an adult complainant |
| 18B(2)(d) | Assistance by attending SAPS members or peace officers to complainants and affected children |
| 18B(2)(e) | Public education and communication about the Act, functionary obligations and institutions where complaints may be lodged |
| 18B(2)(f) | Designation of accredited shelters |
| 18B(2)(g) | Standards and minimum service conditions in accredited shelters |
| 18B(2)(h) | Risk-assessment method used to provide or refer complainants for further services |

Section 18B(3) requires adequate disciplinary steps against a functionary or person who fails to comply with a directive. Under section 18B(4), directives must be submitted to Parliament before they take effect. Section 19A(1) separately imposed a twelve-month submission period measured from assent on 25 January 2022 (distinct from publication and commencement on 28 January 2022), with a failure-reporting duty and a late-submission validity rule. The statutory twelve-month date was 25 January 2023; a later submission would not establish timely compliance.

The five issuing departments must not be confused with the seven Cabinet portfolios to be consulted. The latter include Science and Innovation and Police, although those are not among the five named issuing departments.

## 2. Evidence obtained

### 2.1 Department of Basic Education

The Department of Basic Education Annual Report 2024/25, in its institutional programme performance information, records under “Draft directives in terms of the Domestic Violence Act, 2021” that the Director-General had approved the departmental directives required by section 18B.

Source: [Department of Basic Education Annual Report 2024/25, parliamentary-hosted PDF](https://www.parliament.gov.za/storage/app/media/Docs/ann_rep/01dx3n75foweprxouo3zdjwopaw5vvq77f.pdf), report page 27 (PDF page 33), extracted lines 1231–1237 in the research record.

**What this establishes:** the Department reported approval of departmental draft directives by its Director-General.

**What it does not establish:** the complete final text; the other four Directors-General' participation; required Cabinet/institutional consultations; Gazette publication; prior parliamentary submission; an effective date; or later amendment/withdrawal history.

### 2.2 Department of Health

A Department of Health KnowledgeHub presentation dated 15 October 2025, titled “Initial management of all victim-survivors of sexual offences”, contains a section headed “Health Directives under the Domestic Violence Act, 1998”. It states that directives had been developed under the Amendment Act and that the Health Department's directives describe the role of the Department and the role of health-care workers when encountering a domestic-violence victim.

Source: [Department of Health KnowledgeHub presentation, 15 October 2025](https://knowledgehub.health.gov.za/system/files/2025-10/Sexual%20Offenses%20Course%20KH%20launch%20presentation%202025-10-15.pdf), especially extracted lines 227–235, 385–389 and 420–421.

**What this establishes:** a Department of Health presentation represented that Health directives had been developed and described their intended subject at a high level.

**What it does not establish:** the final directive text; whether this material forms part of a section 18B directive issued by the five named DGs or is separate Health-only operational material; participation/approval by all five Directors-General; statutory consultations; Gazette publication; prior parliamentary submission; effective date; or amendment/withdrawal history. The slides reproduce the Domestic Violence Amendment Act notice, not a Gazette notice publishing the departmental directives.

### 2.3 Parliamentary questions concerning Health and Communications and Digital Technologies

The National Assembly Internal Question Paper No. 11 of 2026, dated 27 March 2026, records questions addressed to the Ministers of Communications and Digital Technologies and Health asking whether their departments had tabled section 18B directives and section 19A failure reports, and requesting particulars if they had.

Source: [National Assembly Internal Question Paper No. 11 of 2026](https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2hsc7spbtgagfglenlinbupgqd2.pdf), question numbers 1875–1876, printed page 623.

**Evidence boundary:** a question paper proves that questions were asked. It is not the Ministers' answers and does not prove either compliance or non-compliance. The corresponding answers and any tabled documents must be obtained.

### 2.4 Remaining departments

The targeted public-source review did not obtain the final directive text or qualifying Gazette/tabling evidence for Social Development, Higher Education and Training, or Communications and Digital Technologies. This is a bounded search result, not proof that no instrument exists. The DHET's 2020 GBV Policy Framework and later sexual-offences reporting are separate policy/reporting materials; they must not be substituted for a final section 18B instrument.

## 3. Instrument-by-instrument status

| Department | Evidence located | Current evidentiary classification |
|---|---|---|
| Health | 15 October 2025 Department of Health presentation says directives were developed | Development evidence only; final text/publication/tabling unverified |
| Social Development | No qualifying final instrument source obtained in this review | Unverified; existence not disproved |
| Basic Education | 2024/25 Annual Report says DG approved draft departmental directives | Draft-approval evidence only |
| Higher Education and Training | No qualifying final instrument source obtained in this review | Unverified; existence not disproved |
| Communications and Digital Technologies | 27 March 2026 parliamentary question asks whether directives were tabled; no answer obtained in this review | Parliamentary inquiry only; compliance unresolved |

No final directive text demonstrating issuance by all five named DGs has been added to the source corpus. No section 18B Gazette number, publication date, prior parliamentary submission date or commencement date is asserted.

## 4. Formalisation

DomesticViolence/Instruments.lean already models:

- the five issuing Directors-General as separate required participants;
- the seven Cabinet portfolios requiring consultation;
- consultation with the Justice Director-General, NDPP and SAPS National Commissioner;
- Gazette publication and prior parliamentary submission as separate conjunctive conditions;
- all eight section 18B(2)(a)–(h) subjects, plus the disciplinary safeguard in section 18B(3);
- the distinction between valid issuance and complete subject coverage.

DomesticViolence/Section18BStatus.lean adds:

- an exact five-department inventory;
- typed evidence stages distinguishing development mention, draft approval, final text, Gazette publication, parliamentary submission and verified pre-effect submission;
- an instrument-evidence record requiring final text, all consultations, Gazette publication, prior parliamentary submission, effective-date verification and amendment/withdrawal search;
- explicit evidence classifications for the Health presentation and Basic Education annual-report entry.

The evidence-stage values are not claims that a final instrument exists. The model intentionally does not invent missing directive paragraphs or infer legal effect from development activity.

## 5. Outstanding closure evidence

C5 may close only after obtaining and verifying:

1. The complete final directive text or texts, including all schedules/annexures, version and signatories.
2. Evidence that each of the five named Directors-General issued directives under section 18B.
3. Consultation records for each of the seven Cabinet portfolios.
4. Consultation records for the Justice Director-General, NDPP and SAPS National Commissioner.
5. The Gazette notice(s), Gazette number, publication date and full published instrument.
6. The exact parliamentary submission/tabled-paper record and date, before the directives' asserted effective date.
7. The effective-date clause or other legally sufficient commencement evidence.
8. Every subsequent amendment, replacement, withdrawal or supersession.
9. Paragraph-level source-to-Lean mapping for every operative directive clause, with positive, negative and boundary tests.
10. The relevant section 19A failure reports if the 25 January 2023 deadline was missed, plus subsequent reports at intervals Parliament determined.
11. Independent South African legal review.

Until those records are obtained, section 18B's statutory minimum architecture is modelled, but the five departmental instruments are not formally complete and C5 remains open.


## Evidence update — 25 December 2026

The DBE Annual Report 2024/25, printed p. 27, reports that the Director-General approved draft s 18B departmental directives. This is evidence of draft approval only, not final issuance, Gazette publication or prior parliamentary submission. National Assembly Internal Question Paper No. 11 of 2026, dated 27 March 2026, contains NW2083E to C&DT and NW2084E to Health asking whether the directives and s 19A failure reports had been tabled; the paper contains the questions, not the answers. The 6 December 2025 Justice Minister statement about NPA Part 28 is not counted as an s 18B departmental directive. Full source disposition: source/u-003-section-18b-external-directive-evidence-update-2026-12-25.md. U-003 remains critical/open; no finding of blanket non-compliance is made.
