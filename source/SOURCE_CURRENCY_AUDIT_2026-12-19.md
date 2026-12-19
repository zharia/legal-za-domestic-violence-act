# Source currency audit — 19 December 2026

**Review date:** 19 December 2026 (South African time)  
**Review scope:** targeted official-source refresh for commencement, ministerial responsibility, regulations and prescribed forms.  
**Result:** new source evidence recorded; this is not a complete Gazette-currency certificate.

## Findings

### 1. Proclamation 199 of 2024 — transfer of ministerial responsibility

Government Gazette 51368 of 11 October 2024, Proclamation 199 of 2024, made under section 97 of the Constitution, transfers the administration and powers/functions for the Domestic Violence Act 116 of 1998 from the Minister of Justice and Correctional Services to the Minister of Justice and Constitutional Development.

Official source: https://www.gov.za/sites/default/files/gcis_document/202410/51368pr199.pdf (the Domestic Violence Act entry appears in the schedule at Gazette page 242).

**Legal treatment:** this is a transfer of administration and statutory powers/functions, not an amendment to the substantive text of the Domestic Violence Act. It affects the responsible-minister metadata and interpretation of later references to the minister responsible for administering the Act. It does not transfer the statutory functions assigned to the NDPP, SAPS National Commissioner, five section 18B Directors-General, or Director-General: Justice.

**Model impact:** the existing generic `minister` actor and `ministerResponsibleForJustice` office descriptions should be versioned to distinguish the pre-transfer and post-transfer office-holder. No historical source text should be silently rewritten. A follow-on typed office/portfolio model and regression tests remain open.

### 2. Current Justice Department prescribed-forms index

The Department of Justice domestic-violence forms page was checked on 19 December 2026:

https://www.justice.gov.za/forms/form_dva.htm

It identifies Forms 1–6 as public-facing forms and marks Form 6 as updated 7 March 2025. It then separately labels a set of forms as issued by court officials only, including Forms 10, 12–17, 20, 22–23, 25, 27–33, 36–37, 39–40 and 42.

The official page does not display every numerical form from 1 through 42 as an available downloadable form. Consequently, a field-level schema programme must be based on the actual extant prescribed forms and their intended issuers, not assume that every integer in the range is a separate applicant-completed form. The official regulations and Gazette Annexure remain the authoritative form source; the departmental index is current administrative status evidence.

### 3. Section 6A commencement

The official commencement evidence located remains Proclamation 117 of 2023, which expressly brought the 2021 Amendment Act into force except section 6A. No later official proclamation expressly commencing section 6A was located in this targeted review.

Official source: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf

**Model treatment:** retain `awaitingProclamation`. Absence from this targeted search is not proof that no later proclamation exists. A complete Gazette index review remains open.

### 4. Regulations and amendments located

The targeted source refresh located the original Domestic Violence Regulations, 2022 (R.3289, 14 April 2023), amendment R.5966 (7 March 2025), and amendment R.7372 (17 April 2026). The Justice Department form page continues to point to the 2022 Regulations and identifies Form 6 as updated on 7 March 2025. No later DVA regulations amendment was located in this targeted review.

Sources:
- R.3289: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf
- R.5966: https://www.gov.za/sites/default/files/gcis_document/202503/52228rg11803gon5966.pdf
- R.7372: https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf

The R.7372 amendment inserts the regulation 1 definition of “sign”; it does not itself commence section 6A.

## Explicit limitations

This audit did not establish:
- publication and commencement of all five departments' section 18B directives;
- completion of section 19A reports or subsequent reporting intervals;
- all six-monthly section 18(5) reports;
- a complete official Gazette search across every relevant department and every Gazette issue through 19 December 2026;
- page-by-page reconciliation of the principal Act and Schedule;
- paragraph-level formalisation of all instruments or forms; or
- independent legal review.

## Required follow-up

1. Add a typed, effective-dated ministerial responsibility record for Proclamation 199 of 2024 and verify any later transfer.
2. Obtain the actual section 18B directive set and parliamentary/Gazette evidence.
3. Obtain section 19A and section 18(5) reports and record each reporting interval separately.
4. Build form schemas from the actual official PDF forms, with issuer/recipient and service classification.
5. Complete the Gazette-by-Gazette amendment and commencement audit.


### 5. Current prescribed-form availability index

The Department of Justice forms index was refreshed on 19 December 2026. It lists 19 public-facing forms and 23 forms issued by court officials. Form 6A is separately treated as an office-use-only attachment and is not listed as an ordinary public-facing form. The classification and source hierarchy are preserved in [forms-index-2026-12-19.md](forms-index-2026-12-19.md), and all 43 repository form entries are assigned one of the three classes in the Lean model. This does not yet model recipients, procedural stages, service paths or fields for the remaining forms.


### 5. Current official source refresh — forms and National Instruction

The live Justice Department page was checked again on 19 December 2026. It lists 19 public-facing forms (Forms 1–9, 11, 18, 19, 21, 24, 26, 34, 35, 38 and 41), then expressly labels 23 further forms as issued by court officials only. Form 6 is marked updated 7 March 2025. The page says the forms are currently plain PDFs taken from the 2022 Regulations. This confirms the distribution classification already encoded; it does not supply field-level schemas.

The official Government-hosted R.3364 notice (GG 48517, 4 May 2023) and complete National Instruction confirm V04.00, effective 24 April 2023, amended by Consolidation Notice 06 of 2023, 57 pages. The source record is [national-instruction-7-1999-r3364.md](national-instruction-7-1999-r3364.md). Paragraph-level formalisation remains outstanding.

Sources:
- https://justice.gov.za/forms/form_dva.htm
- https://www.gov.za/sites/default/files/gcis_document/202305/48517gon3364.pdf
- https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf


### 6. Judicial Matters Amendment Act 15 of 2023 — missed operative change identified

A fresh amendment review located section 19 of the Judicial Matters Amendment Act 15 of 2023 (GG 50430, 3 April 2024). It substituted section 17(1)(d) of the Domestic Violence Act to add a **declaration relating to any application contemplated in the Act** to the existing section 8(4)(a) affidavit route. The false statement must be wilful and material. The Act commenced on publication, 3 April 2024.

This amendment is not reflected in the Justice-hosted principal Act consolidation, which still labels itself updated to GG 48419 (14 April 2023). The repository model has been corrected in `DomesticViolence/Offences.lean`, with a regression example and source record `source/judicial-matters-amendment-act-15-2023-domestic-violence.md`.

Official sources:
- https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf
- https://www.justice.gov.za/legislation/Factsheet-JMAAct-15-2023.htm

**Currency consequence:** the previous description of the 2023 Justice consolidation as the current operative text was incomplete. The amendment chronology must include Act 15 of 2023 and the principal Act must be reconstructed from the base consolidation plus subsequent amendment Acts/Gazettes. This is a targeted amendment finding, not a complete Gazette-currency certificate.


### 7. Ministerial transfer cross-check and bounded subsequent-instrument search

The official Proclamation 199 of 2024 PDF was checked directly. Its operative clause transfers the administration and statutory powers/functions listed in the schedule from the former Cabinet member immediately before the President assumed office on 19 June 2024 to the successor Cabinet member. The Domestic Violence Act entry is on Gazette page 242 and names the Minister of Justice and Correctional Services as transferor and the Minister of Justice and Constitutional Development as transferee. The Gazette publication date (11 October 2024) is therefore not the effective date used by the model.

The official Justice constitutional amendments index was also checked for subsequent section 97 transfer instruments. It lists the relevant 2024 transfer proclamations but the bounded search did not identify a later transfer of the Domestic Violence Act portfolio through 19 December 2026. This is a dated search result, not proof that no later instrument exists outside the searched index. The model retains the 19 June 2024 effective date and the repository-wide Gazette currency audit remains open.

Official evidence:
- Proclamation 199 of 2024, GG 51368, schedule p. 242: https://www.gov.za/sites/default/files/gcis_document/202410/51368pr199.pdf
- Justice constitutional amendments index: https://www.justice.gov.za/legislation/constitution/amendments.html


### 8. Domestic Violence Regulations amendment — R.7372 of 2026

Government Notice R.7372, GG 54519, 17 April 2026, inserted a definition of “sign” into regulation 1(1). It covers affixing/appending a signature, including an electronic signature comprising the signer's initial or name in any font/style/size intended as a signature, and an advanced electronic signature under ECTA 25 of 2002. Regulations.lean now models the affixing/appending condition separately from intention and ECTA qualification, with a regression that rejects a detached mark. The full Gazette amendment is recorded in source/r3289-regulations-full-formalisation.md.

Official source: https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf
