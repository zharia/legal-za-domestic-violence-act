# Section 18(2) prosecution policy and National Policy Directives — evidence register

**Review date:** 19 December 2026  
**Status:** statutory duty modelled; Minister publicly confirmed parliamentary tabling in 2025; complete Part 28 instrument and official tabling/approval record not yet obtained.

## 1. Enacted statutory duty

Section 18(2) of the Domestic Violence Act 116 of 1998, as substituted by section 23(a) of the Domestic Violence Amendment Act 14 of 2021, requires the National Director of Public Prosecutions (NDPP), in consultation with the Minister and after consultation with the Directors of Public Prosecutions, to determine prosecution policy and issue policy directives regarding any offence arising from an incident of domestic violence.

The NDPP's duty is not interchangeable with the separate section 18(1) authorisation gate for refusal or withdrawal of specified prosecutions, or with section 18(3) SAPS National Instructions. Section 18(5)(a) separately requires the NDPP to submit the policy/directives to Parliament; the first policy/directives were due within six months of commencement. The phrase “commencement of this Act” refers to the principal Domestic Violence Act 116 of 1998, which commenced on 15 December 1999. The first-submission deadline was therefore 15 June 2000. Act 14 of 2021 substituted section 18(2) but did not amend the six-month commencement wording in section 18(5)(a). The 2021 substitution did not reset that historical deadline. This does not establish whether the first directives were submitted by 15 June 2000, nor whether the 2025 Part 28 instrument was the first policy/directives contemplated by the subsection.

Primary source: official Justice consolidated Act, section 18(2) and (5):  
https://justice.gov.za/legislation/acts/1998-116.pdf  
Act 14 of 2021, section 23:  
https://www.justice.gov.za/legislation/acts/2021-014.pdf

## 2. Evidence of tabling

### 2.1 Ministerial confirmation

On 3 December 2025, the Minister of Justice and Constitutional Development, responding to questions in the National Assembly, stated that she had tabled the National Policy Directives on Domestic Violence for prosecutors during that year, describing their purpose as ensuring a victim-centred prosecutorial approach.

Sources:
- Official Justice Ministerial oral replies, 3 December 2025: https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html
- National Assembly un-revised Hansard, 3 December 2025, page 35: https://www.parliament.gov.za/storage/app/media/Docs/hansard/01mfgh4vwztobs5lkglfb24ilbpetks6yr.pdf

This is affirmative ministerial evidence that tabling occurred during 2025. It does not identify the exact tabling date, parliamentary paper/ATC reference, full instrument text, NDPP issue date, or the consultation records. It is a later tabling event than the historical 15 June 2000 deadline, but this alone does not establish a breach: the evidence does not show whether the 2025 Part 28 directives were the first policy/directives contemplated by section 18(5)(a), or whether earlier instruments were submitted.

### 2.2 Text and official parliamentary record

Targeted searches of official Justice, NPA and Parliament indexed sources located the Minister's confirmation and Hansard, but did not locate the full Part 28 directive text or the exact parliamentary paper/ATC entry containing it. The absence of an indexed result is not proof that the instrument or record does not exist.

No directive paragraphs are inferred from the stated policy objective. A ministerial description cannot substitute for the actual Part 28 text.

## 3. Formal model

- `DomesticViolence/Prosecution.lean` models the section 18(2) duty: NDPP determination, Minister consultation, consultation with Directors of Public Prosecutions, issuance, and coverage of any offence arising from a domestic-violence incident. `Section18MinisterConsultationDefinitionLink` now connects the Minister consultation event to the section 1 Minister qualification and same-identity token.
- The same module now has `Section18PolicyInstrumentEvidence`, which keeps NDPP issue, both consultation stages, complete text, official tabling record, tabling date and amendment/current-version review as distinct evidence requirements.
- `DomesticViolence/Instruments.lean` records the six-month first-submission deadline of 15 June 2000.
- The actual Part 28 paragraph-level semantic model remains blocked on obtaining the text.

## 4. Closure requirements

C7 remains open until the source corpus contains:
1. the complete final Part 28 text, with paragraph and page locators;
2. NDPP determination/issue record and version date;
3. proof of consultation with the Minister and Directors of Public Prosecutions;
4. the official parliamentary tabling paper/ATC record and exact date;
5. explanation/evidence of the timing relative to the 15 June 2000 historical deadline, including whether the 2025 instrument was the first set contemplated by s 18(5)(a);
6. amendment, replacement or withdrawal history; and
7. paragraph-level Lean formalisation, positive/negative/boundary tests and traceability.

The Minister's 3 December 2025 statement is recorded as a confirmed tabling assertion, not as a substitute for the instrument or the parliamentary record.


## 5. Section 18(5) deadline correction

The controlling date is the principal Act's commencement, 15 December 1999, not the general commencement of Act 14 of 2021 on 14 April 2023. The corrected six-month first-submission deadline is 15 June 2000. The six-monthly Secretariat and National Commissioner reporting obligations remain separate recurring duties. See source/section18-reporting-obligations.md for the complete statutory interpretation, model correction and remaining historical evidence requirements.


### 2.3 Earlier evidence of a Domestic Violence prosecutorial directive

A 2003 National Assembly debate (18 March 2003) refers to a “National Directive on Domestic Violence” and describes its purpose as extending the prosecutorial role to assisting victims and advising them on relief under the Act. This is affirmative historical evidence that a Domestic Violence prosecutorial directive was known by 2003, before the later 2025 tabling statement.

Official/parliamentary debate record:
https://www.hansards.org.za/parliamentary/2003/national-assembly/parliamentary-debates-NA-2003-03-18

The Department of Justice 1999 annual report on court efficiency records “National Prosecution Policy and Directives” as a workstream receiving urgent attention before implementation of the Act. This supports contemporaneous development activity but does not prove the final text, NDPP issue date, tabling date or completion of the section 18(5)(a) duty.

Official Justice annual-report record:
https://www.justice.gov.za/reportfiles/1999reports/courtefficiency/1999_courtsefficiency2.htm

Neither source, alone or together, proves that the first policy/directives were submitted to Parliament by 15 June 2000. They also do not establish whether the 2003 “National Directive” is identical to, or a later iteration of, the Part 28 directives tabled in 2025. The full text and submission record remain necessary.


### 2.4 First-year implementation research report (2001)

Parenzee, Artz and Moult, *Monitoring the Implementation of the Domestic Violence Act: First Research Report 2000–2001* (Institute of Criminology, University of Cape Town, 2001), printed page 15, expressly describes “National Prosecution Policy Directives on Domestic Violence” and summarises their expected victim-support functions for prosecutors. The research was conducted from March 2000 to February 2001.

Source:
https://www.academia.edu/32663888/MONITORING_THE_IMPLEMENTATION_OF_THE_DOMESTIC_VIOLENCE_ACT_First_Research_Report_2000_2001

This is stronger historical evidence than the 2003 Hansard reference that a Domestic Violence prosecutorial directive existed during the Act's first implementation years. It does not supply the full directive, its date of issue, proof that it was the first set under s 18(2), or a parliamentary submission record. It therefore does not close the 15 June 2000 s 18(5)(a) deadline question.


### 2.5 NPA 2024/25 Annual Report — current directive and circular evidence

The NPA 2024/25 Annual Report, SOCA section, printed page 101, states that the NPA developed GBV-specific policy directives which prosecutors must observe, and that the directives relate to sexual offences, trafficking, domestic violence, child justice and maintenance. The report does not append the directive text or identify its exact issue, approval or parliamentary submission dates.

The same report records:
- SOCA rolling out a Domestic Violence Protocol to all Thuthuzela Care Centres (printed p. 101); and
- the Gauteng Division releasing Circular 2 of 2024 on domestic violence after civil-litigation training (printed p. 137).

Official NPA Annual Report 2024/25:
https://www.npa.gov.za/sites/default/files/uploads/NPA%202025%20Annual%20Report_2025_v14b.pdf

These are distinct evidence categories: a national GBV policy-directive programme, a SOCA operational protocol for TCCs, and a Gauteng divisional circular. They must not be assumed to be identical to one another or to the Part 28 National Policy Directives on Domestic Violence that the Minister said were tabled during 2025. The full national directive text, the 2024 circular, issue/approval dates and parliamentary submission records remain required.


### 2.6 Correction to the 12 March 2026 ATC entry — not proof of NPA directive tabling

ATC No. 44–2026 (12 March 2026, p. 4) originally listed “Amended National Prosecuting Authority Policy Directives, issued in terms of section 18(2), read with section 18(5)”. ATC No. 68–2026 (21 April 2026, p. 4) expressly states that its entry replaces item 2(a) under the Minister's tablings in the 12 March ATC, and the replacement identifies “Amended Domestic Violence Regulations 2026” under s 19(1).

The 12 March entry therefore cannot be relied upon as proof that the amended NPA policy directives were tabled on that date. The correction identifies the amended regulations as the item. The Minister's separate statement on 3 December 2025 remains evidence that the National Policy Directives on Domestic Violence for prosecutors were tabled during 2025, but the exact 2025 ATC paper and submission record remain outstanding.

Official ATC No. 44–2026:
https://www.parliament.gov.za/storage/app/media/Docs/atc/01ls62wgbmnqipla5yuvb2hhlpm7mnpeg5.pdf

Official correction, ATC No. 68–2026:
https://www.parliament.gov.za/storage/app/media/Docs/atc/01ls62wghxhbaiuiisinaycpyfjmcjeozt.pdf

## 6. Section 1 Minister definition-use link — 23 December 2026

Section 18(2), as substituted by Act 14 of 2021 s 23(a), uses the defined office “Minister” in the NDPP's mandatory consultation duty. The amendment is recorded in the exact Gazette collation at `source/section-18-exact-gazette-collation.md`: GG 45824, printed pp. 56–58; effective 14 April 2023 under Proclamation R.117/2023.

The operative facts now carry `ministerConsultationMinisterIdentity` on the consultation event. `Section18MinisterConsultationDefinitionLink` connects that token to a `MinisterQualification` record and requires `IsDvaMinister`. The linked predicate also requires the complete section 18(2) duty, preserving the separate prior consultation with the Directors of Public Prosecutions.

Verification includes a positive qualified same-identity case and negative cases for an unqualified consultee, identity mismatch and omitted Minister consultation. Exact-head CI passed in [run 51323642304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323642304) for code head `f7dacd90b6a3073b5f0eee60d239dd966f44a80d`.

This is a section 1 actor-definition link only. It does not establish that the Minister was in fact consulted, nor that the NDPP issued the Part 28 directive or submitted it to Parliament. C7 remains open for the complete directive, NDPP issue and consultation records, exact parliamentary tabling record and historical first-submission evidence.

