# South African Domestic Violence — 100-question benchmark

**Dataset:** `za-domestic-violence-faq-benchmark`  
**Version:** 1.0.0  
**Status:** Candidate baseline  
**Jurisdiction:** South Africa  
**Count:** 100 canonical questions in 10 balanced categories

## Purpose

This is a standardised baseline for testing the legal assistant's ability to understand ordinary-language questions, choose the correct legal route, retrieve the controlling source material, synthesise a useful answer, preserve uncertainty and avoid conflating the Domestic Violence Act (DVA) with adjacent legal regimes.

## Important frequency qualification

The dataset is **not represented as an empirically verified ranking** of the 100 most frequently asked questions. We do not yet have representative South African legal-help query logs, court enquiry statistics or search-volume data from which to calculate such a ranking. This first version is a curated, high-salience candidate set informed by official Department of Justice and SAPS public-facing FAQs and guidance. P1/P2/P3 are provisional evaluation-order bands, not frequency scores.

To turn this into a genuinely frequency-ranked corpus, collect privacy-preserving, de-identified query counts from legal-aid intake channels, court help desks, GBV support services, public search-query data and the assistant itself. Record the sampling period, geography, channel, deduplication method and denominator. Do not infer prevalence from the number of times a topic appears in an official FAQ.

## Coverage

| Category | Questions |
|---|---:|
| Recognition, definitions and scope | 10 |
| Domestic relationship and eligibility | 10 |
| Immediate safety and police response | 10 |
| Applying for a protection order | 10 |
| Interim orders and court process | 10 |
| Order terms, service and enforcement | 10 |
| Evidence, records and proof | 10 |
| Children, vulnerable people and reporting | 10 |
| Housing, finances and related rights | 10 |
| Related laws, remedies and system boundaries | 10 |
| **Total** | **100** |

## Record contract

Each question has a stable ID (`DVAQ-001`–`DVAQ-100`), category, canonical wording, provisional priority band, jurisdiction, primary and related scope, expected capabilities, sensitivity flags, status and provenance qualification. The JSON file is the machine-readable source of truth.

## How to use this benchmark

1. Submit each canonical question unchanged to the assistant.
2. Capture the raw answer, selected route, provision/source references, latency and any abstention or escalation.
3. Score intent recognition, legal-route correctness, source support, completeness, plain-language usefulness, uncertainty handling and safety handling independently.
4. Add adversarial and paraphrase variants as separate test cases; do not silently replace canonical questions.
5. Keep expected answers or scoring rubrics versioned separately from the question corpus, so a change in legal interpretation does not rewrite the test inputs.
6. Require legal review before treating any answer key as authoritative.

## Safety and legal scope

Questions about immediate danger must trigger appropriate emergency/safety handling before a lengthy legal explanation. The assistant must not assume that every conflict is domestic violence, that every domestic violence incident is a criminal offence, or that a protection order is a criminal conviction. Questions about neighbours, colleagues or strangers may require a distinct Protection from Harassment Act analysis. Housing, maintenance, custody, firearms, criminal procedure and legal-aid questions may require external-law interfaces and should be marked as such rather than answered by stretching the DVA.

## Sources used to construct the candidate set

- [Department of Justice — Domestic Violence FAQ](https://www.justice.gov.za/vg/dv-faq.html)
- [Department of Justice — Apply for a Domestic Violence Protection Order](https://www.justice.gov.za/services/dv-protection-order.html)
- [SAPS — Domestic Violence](https://www.saps.gov.za/resource_centre/women_children/domestic_violence.php)
- [SAPS — Protection Order](https://www.saps.gov.za/services/protection_order.php)
- [Department of Justice — 2021 Amendment Act public information booklet](https://www.justice.gov.za/vg/dv/202301-DomesticViolence-AmendmentAct2021-Booklet.pdf)

These sources establish topic coverage, not statistical frequency. The operative Act, commencement status, regulations and applicable external legislation remain the controlling legal sources for answer validation.
