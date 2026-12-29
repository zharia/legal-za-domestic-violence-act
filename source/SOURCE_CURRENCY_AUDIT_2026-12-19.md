> **OUT OF SCOPE — HISTORICAL ONLY (29 December 2026):** This document contains delegated-instrument, prescribed-form, directive, National Instruction, proclamation or external operational-source material excluded by `docs/DVA_SCOPE_MANDATE.md`. It is retained solely for historical provenance. It is not a source of DVA law, a DVA formalisation deliverable, an active-core dependency or a completion blocker. Do not use its external content or proclamation-derived dates to ground active DVA predicates. The controlling permitted-text version record is `source/dva-provision-version-interval-register.md`.

# Source currency and amendment audit — 19 December 2026

**Review date:** 19 December 2026 (South African time)  
**Scope:** targeted official-source refresh for the principal Act's amendment chronology, commencement, ministerial responsibility, regulations, prescribed forms and operational instruments.  
**Result:** source/model increments recorded below. This is **not** a complete Gazette-currency certificate or independent legal opinion.

## 1. Principal Act — amendment and commencement chronology

The Domestic Violence Act 116 of 1998 was assented to on 20 November 1998, published in Government Gazette 19537 on 2 December 1998 and commenced on 15 December 1999 under Proclamation R97, GG 20469.

The amendment chronology reflected in the consolidated Act is:

| Amending instrument | Operative change to DVA | Commencement |
|---|---|---|
| Judicial Matters Second Amendment Act 55 of 2003, s 19 | Inserted DVA s 5(1A), permitting a Family Advocate investigation in the specified circumstances. | 31 March 2005, Proc R13, GG 27406. |
| Jurisdiction of Regional Courts Amendment Act 31 of 2008, s 10(2) | Substituted the DVA definition of “court”. | 9 August 2010, Proc R41, GG 33448. |
| Independent Police Investigative Directorate Act 1 of 2011, s 36(1) | Substituted DVA s 18(4) and amended s 18(5)(c)–(d). | 1 April 2012, Proc R3, GG 35018. |
| Domestic Violence Amendment Act 14 of 2021 | Extensive substantive and procedural amendments, including definitions, protection-order process, service, offences, prosecution/SAPS duties, s 18A, s 18B and s 19A. | Section 26 (inserting s 19A): 28 January 2022. Most remaining provisions: 14 April 2023, Proc R117, GG 48419. Section 12 (s 6A) remains to be proclaimed. |
| Judicial Matters Amendment Act 15 of 2023, s 19 | Substituted DVA s 17(1)(d), extending the false-statement offence to a declaration relating to any application under the Act, in addition to the s 8(4)(a) affidavit. | 3 April 2024, on publication in GG 50430. |

The repository's consolidated Act text is dated 3 April 2024. The Justice Department's hosted principal Act page and the separate amendment instruments must be read together; do not describe a 2023-only consolidation as current. The s 17(1)(d) amendment is modelled in `DomesticViolence/Offences.lean` with regression coverage. Historical statutory dates were corrected: the s 19A 12-month submission date is 25 January 2023 (assent date 25 January 2022), and the first s 18(5) six-month report deadline measured from the principal Act's commencement was 15 June 2000, not a deadline reset by the 2021 Amendment Act.

Official sources:
- Principal Act: https://www.gov.za/documents/domestic-violence-act
- Judicial Matters Second Amendment Act 55 of 2003: https://www.justice.gov.za/legislation/acts/2003-055-Judicial-Matters-Second-Amendment-Act.pdf
- Jurisdiction of Regional Courts Amendment Act 31 of 2008: https://www.gov.za/documents/jurisdiction-regional-courts-amendment-act
- Independent Police Investigative Directorate Act 1 of 2011: https://www.gov.za/documents/independent-police-investigative-directorate-act
- Domestic Violence Amendment Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Judicial Matters Amendment Act 15 of 2023: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf

## 2. Section 6A commencement

Proclamation 117 of 2023 brought the 2021 Amendment Act into force on 14 April 2023 except section 6A. A bounded search of the official Justice constitutional-amendments index and Gazette sources through 19 December 2026 located no later proclamation expressly commencing section 6A. The model retains `awaitingProclamation`.

This is a dated, bounded search result, not proof that no later instrument exists outside the sources searched. A complete Gazette-by-Gazette search remains open.

Official source: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf

## 3. Ministerial responsibility — Proclamation 199 of 2024

Government Gazette 51368 of 11 October 2024, Proclamation 199 of 2024, transfers the administration and powers/functions for the DVA from the Minister of Justice and Correctional Services to the Minister of Justice and Constitutional Development. The transfer took effect immediately before the President assumed office on 19 June 2024; Gazette publication is not the effective date.

The transfer is modelled as an effective-dated ministerial-responsibility interval in `DomesticViolence/Institutions.lean`, with boundary regressions. It does not transfer statutory functions assigned to the NDPP, SAPS National Commissioner, the five section 18B Directors-General or the Director-General: Justice. A bounded search of the official Justice constitutional-amendments index did not identify a later section 97 transfer of this portfolio through 19 December 2026; this is not proof of absence outside the searched index.

Official sources:
- Proclamation 199: https://www.gov.za/sites/default/files/gcis_document/202410/51368pr199.pdf
- Justice constitutional amendments index: https://www.justice.gov.za/legislation/constitution/amendments.html

## 4. Domestic Violence Regulations, 2022 and amendments

The 37 regulations in R.3289 (GG 48428, 14 April 2023) now have typed model coverage: regulation 1 definitions/original-document/sign rules in `DomesticViolence/Regulations.lean`; substantive predicates for regulations 2–37 in `DomesticViolence/RegulationSemantics.lean`. The model includes the Form 16–42 sequence and the reporting, service, return, alternative-service, ECSP, warrant, breach, appeal/review, assistance and transitional branches.

R.5966 (GG 52228, 7 March 2025) amended regulation 7 and prescribed the separate Form 6A office-use document. The model contains 53 Form 6A semantic fields with group, datatype, applicability, office-use-only privacy and fixed row-count metadata (four affected-person rows and two witness rows). The non-service-on-respondent invariant is enforced.

R.7372 (GG 54519, 17 April 2026) inserted the regulation 1(1) definition of “sign”: affixing/appending a signature, including an electronic signature comprising the signer's initial or name in any font/style/size intended to serve as a signature, and an advanced electronic signature under ECTA 25 of 2002. The model requires affixing/appending plus one of the two statutory routes; detached marks are rejected by regression.

All 37 regulations have typed model coverage, but C1 remains **PARTIAL** pending paragraph-by-paragraph legal reconciliation, form crosswalk validation, the section 13(1)(b) interface, current overlays and independent South African legal review. Typed predicates do not prove that every statutory nuance has been captured.

Official sources:
- R.3289: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf
- R.5966: https://www.gov.za/sites/default/files/gcis_document/202503/52228rg11803gon5966.pdf
- R.7372: https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf

## 5. Prescribed forms

The Justice Department forms index was refreshed on 19 December 2026. It identifies 19 public-facing forms and 23 forms issued by court officials; Form 6 is marked updated 7 March 2025. Form 6A is separately treated as an office-use-only attachment and not an ordinary public-facing form.

The repository now has structured content/field inventories for all Annexure Forms 1–42. Form 6A has a separate 53-field typed model. These are inventories, not complete executable schemas: exact field types/choice values, requiredness, conditional visibility, validation, page coordinates, privacy routing and end-to-end form scenarios remain outstanding.

Sources:
- Justice forms index: https://www.justice.gov.za/forms/form_dva.htm
- Form 6A/R.5966: https://justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf

## 6. Reporting, directives and parliamentary evidence

- **Section 18(5):** the first six-month report deadline is 15 June 2000, measured from the principal Act's commencement. Later six-month periods must be tracked separately.
- **Section 18A/R.3282:** the nine section 18A directives have a source record and typed model. Section 18A(2) requires prior submission to Parliament before the directives take effect. The parliamentary evidence/date for that pre-effect submission remains unresolved; Gazette publication alone is not treated as proof of legal effect.
- **Section 18B:** no complete final set of the five departmental directives was located in the bounded official-source search. Drafts, consultation documents, questions/answers and announcements are not treated as final published directives. The functionary qualification model preserves the DG Health designation conditions and the separate Ministerial Gazette designation route.
- **Section 19A:** the statutory 12-month submission deadline is 25 January 2023; the first failure report was due before the end of February 2023. The required reports and later reporting records remain outstanding in the official-source corpus.
- **Section 18(5)(c)–(d):** six-monthly Secretariat and SAPS National Commissioner reports remain to be acquired and mapped.

## 7. SAPS National Instruction 7/1999

The official Government-hosted R.3364 notice (GG 48517, 4 May 2023) and the complete National Instruction confirm V04.00, effective 24 April 2023, amended by Consolidation Notice 06 of 2023, 57 pages. Selected operational clusters are modelled, including station support, third-party dispatch, Forms 2/3, shelter/medical assistance, safety-monitoring returns, incident records, monthly reporting and provincial oversight. Three material textual discrepancies are recorded in `DomesticViolence/NationalInstructionAudit.lean` and the source audit; they remain unresolved by authoritative SAPS/legal clarification. Paragraph-level coverage remains partial.

Official sources:
- R.3364: https://www.gov.za/sites/default/files/gcis_document/202305/48517gon3364.pdf
- National Instruction: https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf

## 8. Other delegated instruments

R.3281 (ECSP tariff determination), R.3283 (weapon-value determination) and R.3364 (National Instruction) are registered. R.3282 has a nine-directive model, but its pre-effect parliamentary-submission evidence remains unresolved. R.3281/R.3283 effective-date and later-amendment currency checks and R.3364 paragraph-level modelling remain open. The delegated-instrument register records the current evidence and limitations.

## 9. Explicit limitations and required follow-up

This audit did not establish:
- complete Gazette-by-Gazette currency for every relevant department and every Gazette issue through 19 December 2026;
- publication and legal effect of all five departments' section 18B directives;
- completion of section 19A reports or subsequent reporting intervals;
- all six-monthly section 18(5) reports;
- full paragraph-by-paragraph legal reconciliation of the principal Act, Schedule and all regulations;
- complete field-level executable schemas for Forms 1–42 and Form 6A;
- complete external-enactment provision interfaces/effective intervals (the 25-entry typed register is at source/external-dependency-interface-register.md; 24 effective intervals remain unverified); or
- independent South African legal review.

The controlling task map is `docs/OUTSTANDING_WORK_CHECKLIST.md`; progress and exact-code CI evidence are recorded in `docs/COMPLETION_PROGRESS.md`.
