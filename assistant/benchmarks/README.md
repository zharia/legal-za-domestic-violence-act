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

## Future extensions

Workplace/education, sexual/reproductive abuse, cross-border mobility, property-specific disputes, family-law interfaces and institutional complaint pathways remain candidate specialist suites. They should be added as distinct, versioned expansions if empirical evidence or evaluation failures justify them.
