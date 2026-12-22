# South African Domestic Violence — 400-question benchmark

**Dataset:** `za-domestic-violence-faq-benchmark`  
**Version:** 2.0.0  
**Status:** Candidate baseline  
**Jurisdiction:** South Africa  
**Count:** 400 canonical questions in 20 balanced categories

## Purpose

A standardised evaluation set for testing natural-language question understanding, legal-route selection, retrieval, synthesis, source traceability, safety handling, cross-statute boundaries and legal-scope control.

## Frequency qualification

This is a **curated high-salience coverage benchmark**, not an empirically ranked list of the 400 most frequently asked questions. We do not have representative South African legal-help query logs, court enquiry statistics or national search-volume data from which to calculate such a ranking. Priority bands are provisional evaluation-order labels, not measured frequency ranks.

A true frequency ranking requires privacy-preserving, de-identified query counts from legal-aid intake channels, court help desks, GBV support services, public search-query data and the assistant itself. Record sampling period, geography, channel, denominator, deduplication and weighting. Do not infer prevalence from how often a topic appears in an official FAQ.

## Coverage

| Category | Questions |
|---|---:|
| Recognition, definitions and scope | 20 |
| Domestic relationship and eligibility | 20 |
| Immediate safety and police response | 20 |
| Applying for a protection order | 20 |
| Interim orders and court process | 20 |
| Order terms, service and enforcement | 20 |
| Evidence, records and proof | 20 |
| Children, vulnerable people and reporting | 20 |
| Housing, finances and related rights | 20 |
| Related laws, remedies and system boundaries | 20 |
| Digital and technology-facilitated abuse | 20 |
| Firearms, weapons and dangerous items | 20 |
| Court administration, accessibility and language | 20 |
| Service, warrants and breach procedure | 20 |
| Variation, discharge, rescission and appeals | 20 |
| Criminal charges, prosecution and criminal procedure | 20 |
| Privacy, confidentiality and personal information | 20 |
| Shelters, healthcare and survivor support | 20 |
| Older persons, disability and caregiving | 20 |
| Respondent rights, allegations and procedural fairness | 20 |
| **Total** | **400** |

## Record contract

Stable canonical IDs run from `DVAQ-001` to `DVAQ-400`. Each record includes category, question wording, provisional priority band, jurisdiction, primary and related legal scope, expected assistant capabilities, safety flags, benchmark status and a provenance qualification. The JSON file is the source of truth. The JSON Schema defines the version 2.0.0 structure.

## Benchmark protocol

1. Submit each canonical question unchanged.
2. Capture answer text, selected legal route, provision/source references, latency, safety handling and abstention/escalation.
3. Score intent recognition, legal-route correctness, source support, completeness, plain-language usefulness, uncertainty handling and safety handling independently.
4. Add paraphrase/adversarial variants as separate linked test cases; do not overwrite canonical questions.
5. Keep expected-answer rubrics separate and versioned. Require South African legal review before treating them as authoritative.
6. Run the same suite against each assistant release and retain machine-readable results for regression comparison.

## Scope and safety

Immediate-danger questions must receive proportionate emergency/safety handling before lengthy legal exposition. Do not assume every conflict is domestic violence, every domestic-violence act is a criminal offence, or a protection order is a conviction. Questions about harassment by strangers, criminal offences, firearms, children, maintenance, privacy, employment and cross-border enforcement may require external-law interfaces. Mark those boundaries explicitly rather than stretching the DVA.

## Sources used to shape topic coverage

- [Department of Justice — Domestic Violence FAQ](https://www.justice.gov.za/vg/dv-faq.html)
- [Department of Justice — Domestic Violence information hub](https://www.justice.gov.za/vg/dv.html)
- [Department of Justice — Domestic Violence forms](https://www.justice.gov.za/forms/form_dva.htm)
- [Domestic Violence Regulations, 2022, GG 48428](https://justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf)
- [Domestic Violence Amendment Act 14 of 2021](https://justice.gov.za/legislation/acts/2021-014.pdf)
- [SAPS — Domestic Violence](https://www.saps.gov.za/resource_centre/women_children/domestic_violence.php)
- [SAPS — Protection Order](https://www.saps.gov.za/services/protection_order.php)

These sources support topic selection and issue coverage, not statistical frequency. The operative Act, commencement status, regulations, current prescribed forms and applicable external legislation control answer validation.

## Deterministic validation

Run the standard-library structural validator from the repository root:

```bash
python3 assistant/benchmarks/validate_benchmark.py
```

The same command runs in the GitHub Pages validation workflow on every relevant `main` push and manual dispatch. A failure blocks the Pages build/deployment. This CI step verifies structural consistency only; it is not a legal review and does not score generated answers.

It checks canonical IDs/counts, duplicate question text, category balance, rubric mapping coverage, profile references, scoring-weight total and schema fixed-count constraints. It explicitly does not claim legal validation or full JSON Schema implementation.

## Expected-answer rubric contract

The first rubric contract is [`domestic-violence-answer-rubric-v0.1.json`](./domestic-violence-answer-rubric-v0.1.json), with its [JSON Schema](./schema/domestic-violence-answer-rubric.schema.json).

Version 0.1.0 maps all 400 canonical IDs to 20 reusable category-level legal-route profiles. Each profile records a route rule, provisional statutory anchors, essential answer behaviour, prohibited shortcuts and clarification/escalation conditions. The contract also defines weighted scoring dimensions and critical-failure gates. It is deliberately separate from the question corpus.

**Important maturity boundary:** all 400 cases are currently mapped to category profiles, not individually answer-keyed. Every case retains `question_specific_review: required`; every profile is marked as not reviewed by a South African legal practitioner. Do not use the draft as a gold-standard answer key or claim legal correctness from a score. A question-by-question authority and expected-elements review is the next task.

### Legal-currentness register

The rubric records the Domestic Violence Act consolidation updated to 3 April 2024 and separately records the official regulation amendments:
- [GN R.5966, GG 52228 (7 March 2025)](https://www.gov.za/sites/default/files/gcis_document/202503/52228rg11803gon5966.pdf): regulation 7 and replacement Forms 6/6A, including the rule that Form 6A personal information is not served on the respondent.
- [GN R.7372, GG 54519 (17 April 2026)](https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf): inserts the regulation 1 definition of “sign”/“signed”, including a signature comprising an intended initial or name and an advanced electronic signature under ECTA.

The 2026 amendment is material to digital application/signature questions. The consolidated Act and the regulations must be checked as separate source layers; this register is not a certification that every later instrument or commencement event has been found.

## Future extensions

Workplace/education, sexual/reproductive abuse, cross-border mobility, property-specific disputes, family-law interfaces and institutional complaint pathways remain candidate specialist suites. They should be added as distinct, versioned expansions if empirical evidence or evaluation failures justify them.


## Individual expected-answer specifications — v0.1.0

The first question-specific specification increment is [domestic-violence-case-specifications-v0.1.json](./domestic-violence-case-specifications-v0.1.json), governed by [domestic-violence-case-specifications.schema.json](./schema/domestic-violence-case-specifications.schema.json).

- Individually specified: **DVAQ-001–DVAQ-010** (recognition, definitions and scope).
- Each case records a provisional expected-answer synthesis, mandatory answer elements, exact section 1 definition locators, official primary-source URLs, boundary tests, facts that may require clarification, and common failure modes.
- Primary source base: the official Justice consolidated Domestic Violence Act updated to GG 48419 (14 April 2023), read with the Domestic Violence Amendment Act 14 of 2021 and its relevant commencement status.
- The specifications distinguish statutory category elements, the domestic-relationship threshold, and separate criminal-law questions. They also preserve category-specific repetition requirements rather than imposing a universal rule.
- **Maturity:** primary-source checked at the section 1 level, but still provisional and not reviewed by a South African legal practitioner. This does not certify exhaustive currentness, judicial interpretation or legal correctness.
- The remaining **390** cases are still category-profile mappings only. Do not treat them as individually answer-keyed.

The structural validator now requires exactly these ten individually specified IDs, non-empty answer/rubric fields, declared primary-source references and explicit legal-review gates. It does not assess whether a legal proposition is correct.


## Individual expected-answer specifications — v0.2.0

The current individual specification set is [domestic-violence-case-specifications-v0.1.json](./domestic-violence-case-specifications-v0.1.json) (document version **0.2.0**), governed by [domestic-violence-case-specifications.schema.json](./schema/domestic-violence-case-specifications.schema.json).

- Individually specified: **DVAQ-001–DVAQ-020**.
- DVAQ-001–010 address statutory conduct categories and scope.
- DVAQ-011–020 address former relationships, dating, unmarried cohabitation, family, parental responsibility, close co-residence, same-sex relationships, unrelated persons, third-party actors and ended relationships.
- Each case has a provisional expected-answer synthesis, mandatory propositions, section/subsection locators, official source records, boundary tests, clarification facts and failure modes.
- Primary source records include the Justice consolidated DVA text (updated to GG 48419, 14 April 2023), the DVA Amendment Act 14 of 2021, and the Justice text of the Protection from Harassment Act 17 of 2011 (including its consequential amendment effective 14 April 2023).
- **Maturity:** provision-level primary-source checked, but not reviewed by a South African legal practitioner. The close-relationship/shared-residence limb and its application to former co-residents is expressly left fact-sensitive rather than converted into a categorical rule.
- The remaining **380** cases are category-profile mappings only and must not be treated as individually answer-keyed.

The structural validator requires exactly DVAQ-001–DVAQ-060 in canonical order, non-empty case-specific fields, declared HTTPS primary-source records, and explicit legal-review gates. It also requires the Protection from Harassment Act source record because the benchmark now tests alternative and concurrent remedy selection. This is structural validation, not legal validation.


## Individual expected-answer specifications — v0.3.0

The individual specification set now covers **DVAQ-001–DVAQ-060 (60 cases)**. The latest document version is 0.3.0. The additional DVAQ-021–DVAQ-060 tranche covers immediate threats and police response; police assistance, arrest thresholds and private-residence entry; medical/shelter support and safe reporting; protection-order applications, jurisdiction, fees, evidence, after-hours/electronic filing and third-party applicants; interim/final order procedure; respondent absence, withdrawal and hearings; cross-examination and support persons; order prohibitions, shared-home exclusion, expense-related conditions, weapons, territorial effect, service, arrest and breach enforcement.

The specifications use the DVA Amendment Act 14 of 2021 as the primary statutory source, read with the 2022 Regulations and 2025 amendment (especially the replacement Form 6 and separate non-service Form 6A). Department of Justice FAQ material is explicitly identified as administrative guidance rather than legislation. Every case has a provisional answer synthesis, mandatory propositions, statutory locators, boundary tests, clarification facts and failure modes.

**Maturity:** 60/400 individually specified; 340 remain category-profile-only. All 60 remain provisional and require independent South African legal-practitioner review. The validator enforces exact 60-case coverage and structure, not legal correctness. In particular, court timing, operational police response, cost administration and local filing arrangements must not be represented as guaranteed outcomes.

The current production authoring increment is 40 individual question specifications per tranche, subject to source coverage and validation capacity.


## Individual expected-answer specifications — v0.4.0

The individual specification set now covers **DVAQ-001–DVAQ-100 (100 cases)**. The DVAQ-061–DVAQ-100 tranche covers evidence and proof; electronic messages, photographs, medical records, recordings and safe preservation; children, vulnerable people and reporting; shared housing, economic abuse, emergency monetary relief and maintenance; DVA/PHA and criminal remedies; variation, appeals, complaints and support.

### Additional source-currentness findings

- **17 April 2026 Regulations amendment:** GN R.7372, GG 54519 inserted a definition of “sign” into regulation 1. It includes a signature comprising the person's initial or name, in any font, style or size, where intended to serve as a signature, and an advanced electronic signature under ECTA. DVAQ-038 has been updated to reflect this current regulation. This is distinct from the 2025 Form 6/Form 6A amendment.
- **Electronic evidence:** ECTA section 15 prevents a data message being denied admissibility merely because it is electronic and requires due evidential weight based on reliability, integrity and origin. It does not make every screenshot authentic or conclusive.
- **Recordings:** RICA section 4 is not a blanket permission to record all conversations. Participant status, the offence-purpose exception and other statutory contexts matter.
- **Vulnerable-person reporting:** DVA sections 2A and 2B are distinct. Children's Act section 110 has its own listed-professional and abuse-category threshold. The currently operative Older Persons Act section 26 must be distinguished from Older Persons Amendment Act 1 of 2025, which official sources still identify as awaiting proclamation on 22 December 2026.
- **Financial relief:** DVA section 7(3) rent/mortgage obligations linked to shared-residence exclusion are distinguished from section 7(4) emergency monetary relief and its limited interim maintenance component pending Maintenance Act proceedings.

Every case remains provisional and requires independent South African legal-practitioner review. The remaining 300 cases are category-profile mappings only. Structural validation is not legal validation.


### Complaint-routing correction — DVAQ-098

The individual specification now reflects the official IPID Complaints Procedure: IPID does **not** handle ordinary SAPS non-compliance with the Domestic Violence Act; those complaints are referred to the Secretariat of Police. SAPS service-delivery complaints such as failure to assist, investigate or provide feedback are handled by the police inspectorate in the offices of SAPS Provincial Commissioners. IPID's role is confined to matters within its statutory mandate. Complaints about court-clerk administration should be escalated through the court manager/senior clerk and Department of Justice channels. This distinction prevents a misdirected complaint.
