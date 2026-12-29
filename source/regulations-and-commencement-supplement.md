> **OUT OF SCOPE — HISTORICAL ONLY (29 December 2026):** This document contains delegated-instrument, prescribed-form, directive, National Instruction, proclamation or external operational-source material excluded by `docs/DVA_SCOPE_MANDATE.md`. It is retained solely for historical provenance. It is not a source of DVA law, a DVA formalisation deliverable, an active-core dependency or a completion blocker. Do not use its external content or proclamation-derived dates to ground active DVA predicates. The controlling permitted-text version record is `source/dva-provision-version-interval-register.md`.

# Delegated legislation and prescribed forms

This supplement records the official delegated instruments required to operationalise the Domestic Violence Act 116 of 1998. Section 1 defines “this Act” to include the regulations; they are therefore included in the formalisation scope rather than treated as optional commentary.

## Primary instruments

1. **Domestic Violence Regulations, 2022**, Government Notice R. 3289, Government Gazette 48428, 14 April 2023.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf
   - Contains regulations 1–37 and Forms 1–42.
   - Current official form bundle: https://www.justice.gov.za/forms/dva/dv-Form06-J480.pdf (includes the updated Form 6 and Form 6A).
2. **Domestic Violence Regulations, 2022: Amendment**, Government Notice R. 5966, Government Gazette 52228, 7 March 2025.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf
   - Inserts regulation 7(1A), separates complainant/applicant personal particulars into Form 6A, and requires that Form 6A not be served on the respondent. It replaces the former Form 6 Part 1 with Form 6 and Part 2 with Form 6A.
3. **Domestic Violence Amendment Act commencement**, Proclamation Notice 117 of 2023, Government Gazette 48419, 14 April 2023.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf
   - Commenced the 2021 Amendment Act on 14 April 2023 except section 6A. Section 19A commenced separately on 28 January 2022.


4. **Domestic Violence Act: tariff for Electronic Communication Service Providers**, Government Notice R.3281, Government Gazette 48419, 14 April 2023.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3281-DVAA-Tarrifs-ECSP.pdf
   - Sets three section 5B(9) compensation tariffs at R150 each, inclusive of VAT: information to court, information to respondent, and removal/disablement of access. Modelled in `DomesticViolence/Instruments.lean`; later tariff currency still requires review.
5. **Domestic Violence Act: directives in terms of section 18A**, Government Notice R.3282, Government Gazette 48419, 14 April 2023.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3282-DVAA-Directives-S18A.pdf
   - Directives 1–9 govern definitions, compliance/training, after-hours duty, information notices, application assistance, receipt/processing, confidentiality, service/forwarding and misconduct. Selected clusters are modelled in `DomesticViolence/Instruments.lean`; paragraph-level formalisation remains outstanding.
6. **Domestic Violence Act: determination of value of weapon in terms of section 9(3)**, Government Notice R.3283, Government Gazette 48419, 14 April 2023.
   - Official PDF: https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571gon3283-DVAA-ValueOfWeapon.pdf
   - Determines R200 under paragraph (i) of the proviso to section 9(3). Modelled as a dated threshold in `DomesticViolence/Sanctions.lean`; verify later determinations before operational reliance.
7. **Revision of National Instruction 7 of 1999**, Government Notice R.3364, Government Gazette 48517, 4 May 2023.
   - Official notice: https://www.gov.za/sites/default/files/gcis_document/202305/48517gon3364.pdf
   - Revised instruction: https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf
   - SAPS-hosted copy: https://www.saps.gov.za/resource_centre/policies/ni-1999-dv.pdf
   - V04.00 / Consolidation Notice 06 of 2023, effective 24 April 2023. Selected duties and metadata are modelled; full paragraph-level treatment remains outstanding.
8. **Domestic Violence Regulations, 2022: Amendment**, Government Notice R.7372, Government Gazette 54519, 17 April 2026.
   - Official notice: https://www.gov.za/documents/notices/domestic-violence-act-domestic-violence-regulations-2022-amendment-17-apr-2026
   - Official Gazette PDF: https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf
   - Inserts a definition of “sign” in regulation 1(1). It includes an initial or name in any font, style or size when intended as a signature, and an advanced electronic signature as defined in the Electronic Communications and Transactions Act 25 of 2002. This does not itself establish the identity, authority, integrity or authenticity of the person/document.


## 6. Section 18B departmental directives and section 19A reporting — unresolved current status

The section 18B directive requirement must be treated as a separate, critical workstream from the published R.3282 section 18A clerk directives.

- The Department of Basic Education Annual Report 2024/25 records that the Director-General had approved draft departmental directives required by section 18B. This does not establish that the directives were submitted to Parliament, published in the Gazette or took effect.
- National Assembly Internal Question Paper No. 11 of 2026, dated 27 March 2026, questions the Ministers of Communications and Digital Technologies and Health about whether their departments tabled section 18B directives and section 19A instruments, and whether section 19A non-compliance reports were tabled. The question paper is not a ministerial answer and does not establish the answer.
- Annual report: https://www.gov.za/sites/default/files/gcis_document/202511/dbeannualreport20242025.pdf
- Parliamentary question paper: https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2hsc7spbtgagfglenlinbupgqd2.pdf
- No complete set of operative section 18B Gazette directives or section 19A compliance reports has yet been verified in this repository. The five departments and each reporting obligation must be checked individually. Draft approval must not be treated as legal commencement.

## Formal coverage

- `DomesticViolence/Regulations.lean` enumerates all 37 regulations and the prescribed forms, including the additional Form 6A introduced in 2025.
- It formalises the regulatory definition of older-person age thresholds, electronic service channels, original-document status for scanned/electronic/repository/portal documents, electronic oath sequencing, and the Form 6A non-service rule.
- Forms 1–42 now have structured content/field inventories in FormSchemas.lean; Form 6A has a separate 53-field applicability/privacy/fixed-row model. These are not yet complete executable schemas: exact datatypes, requiredness, validation, page coordinates, privacy routing and end-to-end scenarios remain open.
- The Act's own section 6A remains marked as not commenced by the 2023 proclamation. The Department's 3 December 2025 parliamentary reply also described section 6A as not yet commenced: https://www.justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html. A complete 2026 proclamation search remains outstanding, so this status is retained as the last verified source state rather than certified as current law.

## Source and currency caveat

The official Justice Department Act page and official Gazette instruments must be checked for later amendments or commencement notices before operational/legal reliance. The R.7372 amendment is now included in the source register and model. R.3282 has an official source record and a nine-directive model, but the statutory parliamentary-submission condition remains evidentially unresolved. R.3364 (National Instruction 7), R.3283 (weapon-value determination) and R.3281 (ECSP tariff determination) still require complete instrument capture, effective-date assessment and substantive modelling. Section 6A commencement must be re-verified against every later official proclamation before the status is treated as current. The source conversion in this repository is not a certified consolidation. The Lean model proves its encoded propositions, not the legal correctness of an interpretation.
