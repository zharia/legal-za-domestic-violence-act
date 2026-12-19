# Section 18(2) prosecution policy and National Policy Directives — evidence register

**Review date:** 19 December 2026  
**Status:** statutory duty modelled; Minister publicly confirmed parliamentary tabling in 2025; complete Part 28 instrument and official tabling/approval record not yet obtained.

## 1. Enacted statutory duty

Section 18(2) of the Domestic Violence Act 116 of 1998, as substituted by section 23(a) of the Domestic Violence Amendment Act 14 of 2021, requires the National Director of Public Prosecutions (NDPP), in consultation with the Minister and after consultation with the Directors of Public Prosecutions, to determine prosecution policy and issue policy directives regarding any offence arising from an incident of domestic violence.

The NDPP's duty is not interchangeable with the separate section 18(1) authorisation gate for refusal or withdrawal of specified prosecutions, or with section 18(3) SAPS National Instructions. Section 18(5)(a) separately requires the NDPP to submit the policy/directives to Parliament; the first policy/directives were due within six months of commencement. The amended Act commenced on 14 April 2023, so the first-submission deadline was 14 October 2023.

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

This is affirmative ministerial evidence that tabling occurred during 2025. It does not identify the exact tabling date, parliamentary paper/ATC reference, full instrument text, NDPP issue date, or the consultation records. It also indicates a tabling date later than the 14 October 2023 first-submission deadline; the actual date and record must be established before calculating the precise delay.

### 2.2 Text and official parliamentary record

Targeted searches of official Justice, NPA and Parliament indexed sources located the Minister's confirmation and Hansard, but did not locate the full Part 28 directive text or the exact parliamentary paper/ATC entry containing it. The absence of an indexed result is not proof that the instrument or record does not exist.

No directive paragraphs are inferred from the stated policy objective. A ministerial description cannot substitute for the actual Part 28 text.

## 3. Formal model

- `DomesticViolence/Prosecution.lean` models the section 18(2) duty: NDPP determination, Minister consultation, consultation with Directors of Public Prosecutions, issuance, and coverage of any offence arising from a domestic-violence incident.
- The same module now has `Section18PolicyInstrumentEvidence`, which keeps NDPP issue, both consultation stages, complete text, official tabling record, tabling date and amendment/current-version review as distinct evidence requirements.
- `DomesticViolence/Instruments.lean` records the six-month first-submission deadline of 14 October 2023.
- The actual Part 28 paragraph-level semantic model remains blocked on obtaining the text.

## 4. Closure requirements

C7 remains open until the source corpus contains:
1. the complete final Part 28 text, with paragraph and page locators;
2. NDPP determination/issue record and version date;
3. proof of consultation with the Minister and Directors of Public Prosecutions;
4. the official parliamentary tabling paper/ATC record and exact date;
5. explanation/evidence of the timing relative to 14 October 2023;
6. amendment, replacement or withdrawal history; and
7. paragraph-level Lean formalisation, positive/negative/boundary tests and traceability.

The Minister's 3 December 2025 statement is recorded as a confirmed tabling assertion, not as a substitute for the instrument or the parliamentary record.
