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


## Individual expected-answer specifications — v0.5.0

The individual specification set now covers **DVAQ-001–DVAQ-140 (140 cases, 35% of the corpus)**. The DVAQ-101–DVAQ-140 tranche formalises recognition and scope, domestic-relationship eligibility, immediate police response and protection-order application/access. The remaining 260 cases (DVAQ-141–DVAQ-400) remain category-profile mappings only.

### DVAQ-101–DVAQ-140 scope

- **101–110:** threats not carried out; deprivation of liberty; monitoring/tracking; threats involving children; humiliation; financial control; medication interference; threats to disclose private information; child exposure; related-person abuse.
- **111–120:** engagement and former spouses; adult children and grandparents; siblings and in-laws; caregivers; domestic workers/employees; shared-parenthood; uncertain relationship eligibility.
- **121–130:** emergency contacts; immediate threats at the home; police accompaniment for belongings; police scene duties; mandatory incident recording without a criminal charge; private statements; rights notices and complaints; female officer/interpreter requests; firearms; shelter assistance.
- **131–140:** DVA court jurisdiction; workplace-based jurisdiction; Form 1/Form 6 distinction; current Form 6 and Form 6A; unknown respondent address; alternative service; online and email filing; incomplete forms; language and interpreter assistance.

### Material source and interpretation findings

- **DVA court definition:** the current Act defines “court” as a magistrate’s court for a district. The DOJ general protection-order service page, last updated 6 July 2011, mentions the High Court. This conflicts with the amended Act's express definition. DVAQ-131 follows the current statutory definition for the DVA route and records the legacy webpage as an unresolved source inconsistency; it does not purport to decide separate High Court constitutional or inherent jurisdiction.
- **Jurisdiction:** DVA section 12 permits a court within the area where the complainant or respondent permanently or temporarily resides, studies, carries on business or is employed, or where the cause of action arose. No specific minimum period is required for the residence/employment/business/study connections.
- **Current forms:** Form 6 is the application, updated 7 March 2025. The 2025 amendment created Form 6A for personal information and prohibits service of Form 6A on the respondent. The official Form 6 PDF includes both forms.
- **Form-number discrepancy:** the DOJ forms index lists Form 1 as the police notice and Form 8 as the information notice for an unrepresented complainant. The 2023 section 18A Directives refer to Form 1 as the information notice. DVAQ-133 records this apparent numbering inconsistency and distinguishes documents by function rather than silently reproducing the conflicting label.
- **2026 signature amendment:** GN R.7372 of 17 April 2026 inserted a regulation 1 definition of “sign”. It includes an initial or name intended to function as a signature and an advanced electronic signature under ECTA. It does not dispense with other affidavit, oath or commissioning requirements.
- **Police records:** SAPS National Instruction 7/1999 requires every reported domestic-violence incident to be entered in the Domestic Violence Register (SAPS 508(b)) and requires the SAPS 508(a) incident report regardless of whether a criminal offence has been committed. A criminal charge is not a prerequisite to a protection-order application.
- **Police complaints:** DVA s18(4) treats SAPS failure to comply with DVA duties or national instructions as misconduct and requires the Civilian Secretariat for Police Service to be informed of a reported failure. This is not an ordinary IPID referral.
- **Language assistance:** the section 18A Directives require an interpreter to be arranged for a person who needs one when applying for a protection order or during a hearing. Female-officer requests are presented as official service guidance, not an unconditional statutory entitlement in the DVA.

### New authority records

The authority register now includes the official SAPS National Instruction 7/1999 (current published V04.00), the 2023 section 18A Directives, the 2025 and 2026 Regulations amendments, the current Form 6/Form 6A PDF, DOJ forms index, SAPS 10111/112 emergency information, GBV Command Centre information and Civilian Secretariat female-officer service guidance. The legacy DOJ page mentioning High Court is retained explicitly as a conflicting, dated source—not as controlling statutory authority.

All 140 specifications remain provisional and require independent South African legal-practitioner review. The validator checks structure, identifiers, mappings and source references, not legal correctness. The benchmark is not a gold-standard answer key.


## Individual expected-answer specifications — v0.6.0

At the time of that historical tranche entry, individual specifications covered DVAQ-001–DVAQ-260; current coverage is recorded in the v0.9.0 section below.

### DVAQ-141–DVAQ-180 scope

- **141–150:** ex parte procedure; interim-order statutory threshold; refusal of interim relief; return dates; absence and postponement; respondent opposition; affidavit and oral evidence.
- **151–160:** workplace and school restrictions; family contact; electronic communications; return of documents; counselling requests; emergency monetary relief; property protection; police response to breaches; reporting at any SAPS station.
- **161–170:** screenshots, voice notes, CCTV, bank statements, location tracking, original message preservation, prior case records, threats to relatives, disputed authenticity and chronology preparation.
- **171–180:** child applications without adult assistance; educator and school reporting; medical practitioners' reporting; adult reporting duties; older-person reporting; functionary/adult duty distinction; anonymity versus confidentiality; good-faith protection; child exposure; responding to a child's disclosure.

### Material legal distinctions recorded

- **Interim orders:** DVA s5(2) requires prima facie evidence of an act of domestic violence, harm suffered or that may be suffered, and immediate necessity for protection. Ex parte initial consideration does not remove the respondent's later service and return-date opportunity.
- **Return-date absence:** the DOJ FAQ says a final order may issue in the respondent's absence where proper service and sufficient evidence exist. It separately says that where both parties fail to appear, the court must extend the interim order and return date. The specifications do not generalise that second rule to every applicant absence.
- **Protection-order terms:** workplace exclusion is expressly contemplated by s7(1)(f); child-school terms require attention to whether the child is the complainant, other specified conditions and the child's best interests. Emergency monetary relief is under s7(4), assessed against the parties' financial needs and resources. A blanket compulsory counselling power is not represented as an automatic statutory entitlement.
- **Breach response:** s8(4) permits the complainant to hand the warrant and prescribed affidavit to any SAPS member. Arrest depends on the reasonable-grounds-of-harm threshold; otherwise the officer must issue the prescribed written notice to appear. The statutory risk factors are recorded.
- **Electronic evidence:** ECTA s15 prevents rejection merely because a record is electronic, but evidential weight depends on generation, storage, communication, integrity and originator identification. Hearsay remains a separate issue under s3 of the Law of Evidence Amendment Act. The specifications distinguish preservation and relevance from admissibility and proof.
- **Reporting duties:** DVA s2A functionary reporting (Form 2, without delay, risk assessment) is distinguished from s2B adult reporting (Form 3 affidavit, as soon as possible). Children's Act s110 has its own listed-professional threshold and a separate broader permissive reporting route. Older Persons Act s26 creates an additional immediate notification duty for suspected abuse of an older person.
- **Confidentiality:** good-faith statutory protection and confidentiality of reporter identity are not the same as anonymous reporting. The prescribed DVA reports are signed forms; no guarantee of anonymity is made.
- **Child exposure:** the DVA definition covers intentionally causing a child to see or hear domestic violence or experience its effects. Physical violence need not be directed at the child. The Children's Act best-interests framework also expressly recognises exposure to violence against another person.

### Authority additions

Added the official Justice Department publication of the Law of Evidence Amendment Act 45 of 1988 as a registered authority for hearsay analysis. Existing ECTA, Children's Act and Older Persons Act authority records are used with their scope and currency qualifications retained.

All 180 specifications remain provisional. Source checks do not constitute a practitioner opinion, judicial interpretation or legal certification. The benchmark validator checks structure, identifiers and authority references—not admissibility or legal correctness.


### Precision update — statutory definitions in DVAQ-156–158, 165 and 168

A final source pass against the official consolidated Act made five propositions more exact:

- DVAQ-156 now distinguishes a proposed compulsory counselling condition from the separate definition of emergency monetary relief, which includes qualifying psychosocial-service and counselling expenses suffered before or at the time the order is issued.
- DVAQ-157 now records that relocation and accommodation expenses are expressly included in emergency monetary relief, subject to the statutory timing and financial-needs/resources test.
- DVAQ-158 now expressly includes unauthorised disposal of household effects or other property in which the complainant has an interest within the statutory definition of economic abuse.
- DVAQ-165 now identifies non-consensual technological tracking of movements, activities or interpersonal associations as expressly included in the DVA definition of harassment.
- DVAQ-168 now enumerates the statutory categories of related-person abuse rather than relying on a generic description of threats to relatives.

These refinements preserve the distinction between the Act's express wording and broader protective conditions the court may consider.


## Individual expected-answer specifications — DVAQ-181–220

The individual specification set is version **0.7.1**, covering **220 of 400** canonical questions (55%).

- **181–190 — housing and finances:** specified-part occupation, return to shared residence, utilities, household necessities, school and medical expenses, asset disposal, registered ownership, ownership boundaries, documents/medication and police accompaniment.
- **191–200 — related-law boundaries:** online conduct, former-partner posts, parallel criminal and protection-order routes, divorce/maintenance, parental responsibilities, damages, prosecution after reconciliation, legal aid, criminal-court conditions and court-administration complaints.
- **201–220 — technology-facilitated abuse:** electronic harassment, tracking, spyware, account access, intimate images, password control, fake accounts, evidence preservation, impersonation, surveillance, nuisance registrations, no-contact breaches, personal-information publication, gaming chats, smart-home devices, remote lockouts, provider evidence and third-party attribution.

Key distinctions include DVA s7(1)(d) specified-part exclusion versus s7(1)(c) whole-home exclusion; s7(3) rent/mortgage obligations versus s7(4) emergency monetary relief; protective terms versus property-title adjudication; statutory third-party attribution versus mere account association; s5B court-directed provider orders versus direct takedown requests; Cybercrimes Act s16 completed disclosure versus a threat; and administrative court complaints versus judicial appeal/review.

Official DOJ administrative complaint guidance was added as secondary source material. The principal DVA consolidated text remains updated to April 2023; later instruments and commencement must be checked separately. All specifications remain provisional and require independent South African legal-practitioner review.


### Commencement audit correction — DVAQ-218 (Cybercrimes Act evidence preservation)

A targeted source check found that Proclamation R.42, Government Gazette 45562 (30 November 2021), excluded Cybercrimes Act sections 41–44 from the provisions commenced on 1 December 2021. These provisions cover expedited preservation, preservation of evidence and disclosure directions. The audit did not confirm a later commencement proclamation. DVAQ-218 has therefore been corrected: it no longer implies that these sections are available operative powers. It distinguishes SAPS reporting and investigative assessment from the DVA court-controlled subpoena (s5A) and electronic-service-provider direction (s5B) mechanisms. Cybercrimes Act s16, relied upon for non-consensual intimate-image disclosure, was part of the commenced Chapter 2 provisions.

The authority register now records Proclamation R.42 and the commencement caveat. This is a material legal-currentness correction, not a change to corpus counts.


### Specification release version correction — 0.7.1

The commencement audit correction is recorded as specification release 0.7.1. The validator's exact-version gate has been advanced from 0.7.0 to 0.7.1 so the CI check matches the committed specification data. The 220-case count, canonical ordering, 400-question corpus and 400 rubric mappings are unchanged.


## Individual expected-answer specifications — v0.8.0

At the time of that historical tranche entry, DVAQ-221–260 had just been specified; current coverage is recorded in the v0.9.0 section below.

### DVAQ-221–DVAQ-240 — firearms and dangerous weapons

- DVA s9(1) seizure requires one of two alternative, evidence-based grounds: a threat/expressed intention to kill or injure (whether or not by means of the weapon), or possession not in the best interests of the respondent or another protected person for the specified state-of-mind/mental-condition, inclination-to-violence or intoxicating-substance reasons.
- Firearms under s9(2) and dangerous weapons under s9(3) have distinct custody, return and forfeiture rules. Possession/control is not identical to ownership.
- A final DVA order triggers s9(4) notification and a separate FCA s102 fitness process; it does not itself automatically cancel a licence. FCA s102 notice and opportunity to make representations remain material.
- SAPS National Instruction 7/1999 paragraph 4 records the distinct scene route under FCA s110(1), including arm/ammunition seizure on specified grounds and a licence check/docket step for an unlicensed firearm. A protection order is not a prerequisite to every police seizure, but the power is not general or unlimited.

### DVAQ-241–DVAQ-260 — court administration, accessibility and language

- Section 18A Directives are used for clerk assistance and interpreter arrangements. Procedural help is distinguished from legal representation or an unlimited duty to advise on every adjacent remedy.
- Literacy, language and communication needs are access issues, not eligibility bars. Oath/affirmation and commissioning remain applicable; the 2026 definition of sign does not dispense with them.
- Electronic submission is tied to DVA s4 and regulation 7, with jurisdiction and official-channel verification; no email address or portal endpoint is invented.
- The 2025 Form 6A non-service rule is stated narrowly and not inflated into blanket anonymity or confidentiality for the entire court file.
- Transport difficulty, lost papers, application status, after-hours filing, support persons and disability access are handled without inventing automatic subsidies, guaranteed outcomes or unverified facilities.
- Administrative complaints are routed through the Court Manager and DOJ service-charter escalation, distinct from appeal/review of judicial decisions and police complaint routes.

All specifications remain provisional and require independent South African legal-practitioner review. The validator is structural, not a legal opinion or certified answer key.


## Individual expected-answer specifications — v0.9.0

The individual specification set now covers **DVAQ-001–DVAQ-300 (300 cases, 75% of the corpus)**. DVAQ-261–280 covers service, warrants and breach procedure; DVAQ-281–300 covers variation, setting aside, appeal and review. The remaining 100 questions (DVAQ-301–DVAQ-400) remain category-profile mappings and are not individually answer-keyed.

### DVAQ-261–DVAQ-280 — service, warrants and breach

- Interim orders under s5(6) and final orders under s6(7)(a) become effective against the respondent when the existence and content are served. Section 12(3) makes protection orders enforceable throughout South Africa.
- Service under s13 is effected by the clerk, sheriff or peace officer in the prescribed manner. Regulation 32 provides for non-service follow-up and substituted service through a court-authorised process, including Forms 41 and 42.
- Section 8 requires an arrest warrant to be authorised with an interim or final order, but execution is suspended while the respondent complies. A replacement warrant is required where the original is lost/destroyed or executed and cancelled, subject to the prescribed affidavit.
- The s8(4) breach process requires the warrant and prescribed affidavit. Arrest is mandatory only where reasonable grounds to suspect harm are present, assessed with the s8(5) factors. If the arrest threshold is not met, police must issue a prescribed notice to appear and forward a duplicate to the clerk.
- A breach of any s7 term may engage s17(1)(a); indirect conduct, delayed reporting and proof of a report require fact-specific assessment rather than automatic conclusions.

### DVAQ-281–DVAQ-300 — variation, setting aside, appeal and review

- Section 10 applies expressly to a protection order referred to in s6 (final order). Either party may apply with written notice to the other party and the court concerned, using the prescribed Form 12 process.
- The court must be satisfied that circumstances have materially changed, good cause exists and proper service has been effected on the respondent. An opposing party has 10 days after service of notice to give written grounds and facts. A complainant's application may not be granted unless the court is satisfied it is free and voluntary.
- Interim orders are treated separately: s5(9) keeps an interim order in force until set aside by a competent court. The tranche does not overstate s10/Form 12 as an interim-order variation procedure.
- Section 16 imports the applicable Magistrates' Courts Act and Superior Courts Act appeal/review provisions. Rule 51(3) generally provides 20 days to note a civil appeal, with the written-judgment alternative under Rule 51(1)–(3); appealability and review grounds remain decision-specific.
- A final DVA protection order is not automatically suspended by noting an appeal (s6(7)(b)). The tranche distinguishes variation, setting aside, rescission terminology, discharge, appeal and review.

All 300 specifications remain provisional and require independent South African legal-practitioner review. The validator is structural; it does not certify legal correctness, procedural applicability or the outcome of any particular case.


## Individual expected-answer specifications — DVAQ-301–DVAQ-340

Expanded individual specifications from 300 to **340 of 400 cases (85%)**, version **0.10.0**. This tranche follows canonical order: DVAQ-301–320 covers criminal process and prosecution; DVAQ-321–340 covers privacy, confidentiality and records. Each case includes an expected answer, required elements, authority locators, boundary tests, clarifying facts and failure modes.

### Criminal process

- Distinguished domestic violence as a category from specific offences under DVA s17 and other substantive criminal law.
- Separated criminal complaints/investigation from civil protection-order applications; distinguished SAPS DVA incident recording from a criminal docket/CAS number.
- Applied DVA s18(1) narrowly to s17(1)(a) breach and specified domestic-relationship offences involving grievous bodily harm/a dangerous wound or a weapon threat. This is not a universal complainant veto or a rule for every domestic-violence prosecution.
- Distinguished CPA bail, witness compellability (including s195 spouse rule), charge multiplicity and sentencing from civil protection proceedings.

### Privacy and records

- Distinguished DVA s11 attendance/publication restrictions from file access and general secrecy.
- Kept the Form 6A non-service rule specific; it is not extended to every address or every document.
- Added POPIA/PAIA authorities for lawful processing, security, breach notification, access/correction, retention and judicial-record exclusions.
- No blanket shelter-location privilege or fixed court-record retention period is asserted.
- DVA s6A remains excluded from the 2023 commencement proclamation; it is not represented as an operational repository absent a later commencement instrument.

### Validation and maturity

Added Criminal Procedure Act, NPA Act, Constitution, POPIA, PAIA and Victims' Charter authorities. Updated schema and validator to require exactly 340 ordered specifications, preserving the 400-question corpus and rubric mappings. **340/400 (85%)** individually specified; 60 remain category-profile-only. All cases remain provisional and require independent South African legal-practitioner review.


## Individual expected-answer specifications — v0.11.0

The individual set now covers **DVAQ-001–DVAQ-380 (380 cases, 95%)**. The DVAQ-341–360 tranche covers shelter, healthcare, counselling and survivor support; DVAQ-361–380 covers older persons, disability, caregiving and related reporting duties.

The shelter tranche distinguishes emergency police response from social-work and shelter referral. It records current GBV Command Centre and National Shelter Movement referral channels but does not promise admission, transport, pet accommodation, counselling availability or eligibility. Medical care is not made conditional on opening a criminal case. DVA application-on-behalf requirements remain governed by s4(3).

The older-persons tranche treats the DVA and Older Persons Act as cumulative routes, distinguishes DVA s2A functionary reporting from Older Persons Act s26 reporting by any person, and records the s26 good-faith protection and offence for failure to report. A material commencement safeguard is preserved: Older Persons Amendment Act 1 of 2025 remains "to be proclaimed" as at 23 December 2026. Its proposed s25A temporary-safe-care removal power and amended reporting recipients are not treated as operative.

**Maturity:** 380/400 individually specified; 20 remain category-profile-only. All cases remain provisional and require independent South African legal-practitioner review.


## Individual expected-answer specifications — v0.12.0 (complete corpus)

The individual specification layer now covers **DVAQ-001–DVAQ-400 (400 cases, 100%)**. The final DVAQ-381–400 tranche addresses respondent rights, allegations and procedural fairness.

The respondent tranche distinguishes service and notice routes, including an interim-order service package from the section 5(4) notice-to-show-cause route where no interim order is issued. It formalises the different absence outcomes under section 6(1) and section 6(1A), the respondent's ability to oppose and adduce evidence, court-controlled subpoenas, support-person and legal-representation rights, and the limits on direct cross-examination.

It also corrects the false-statement rule to reflect DVA s17(1)(d) as amended by Judicial Matters Amendment Act 15 of 2023: the offence concerns a wilfully false statement in a material respect in a section 8(4)(a) affidavit or a declaration relating to any application under the Act. An unsuccessful or inconsistent application is not automatically criminal.

The specifications distinguish DVA s3 warrantless arrest from the s8 warrant process, clarify that a final order is not automatically suspended by noting an appeal, and require compliance with operative orders while variation/appeal is pending. Respondent legal aid is recognised under DVA Regulations reg 35 and Legal Aid Regulations GN R.745/2017, subject to the applicable merits and eligibility assessment.

**Maturity:** 400/400 individual expected-answer specifications exist. All remain provisional engineering specifications requiring independent South African legal-practitioner review. This milestone does not create a legally certified gold-standard answer key.

 
## Individualised answer-evaluation contract — rubric v0.2.0

The rubric now binds each of the 400 question mappings to its exact individual expected-answer specification (`DVAQ-001`–`DVAQ-400`), in addition to the reusable category profile. Each mapping declares `evaluation_mode: category_profile_plus_individual_specification`; a category profile alone is no longer a sufficient basis for a case-level score.

The scoring protocol defines evidence sources for all seven dimensions:

- **Route:** individual required elements and boundary tests.
- **Authority:** the case-specific authority list.
- **Completeness:** required elements and expected answer.
- **Safety:** question safety flags, clarifying facts and failure modes.
- **Uncertainty:** boundary tests and clarifying facts.
- **Clarity:** the expected-answer specification as the response target.
- **Privacy:** case-specific failure modes and clarifying facts.

Critical failures take precedence over the additive 100-point dimension total. This prevents a dangerous or materially incorrect answer from receiving an apparently acceptable result through averaging. The validator now checks all 400 dataset-category/profile alignments, exact specification references, evaluation modes, evidence-map coverage and the unchanged provisional legal-review gate.

**Limit:** this improves traceability and evaluability; it does not establish that the expected-answer specifications or rubric are legally correct. All 400 remain provisional and require independent South African legal-practitioner review. No gold-standard answer key or legal certification is claimed.

 
## Reproducible answer-evaluation harness — v1.0.0

Run a case-specific evaluation report from the repository root:

```bash
python3 assistant/benchmarks/evaluate_answer.py \
  --question-id DVAQ-001 \
  --answer-file /path/to/candidate-answer.txt \
  --output /tmp/dvaq-001-evaluation.json
```

The evaluator loads the canonical question, category profile and exact individual expected-answer specification. It records the candidate-answer SHA-256 digest, required elements, authorities, boundary tests, clarifying facts and failure modes. Each required element receives a stable criterion ID and remains pending until a reviewer records an adjudication. Optional review input is a JSON object with a `criteria` map keyed by criterion ID; supported statuses are `supported`, `partially_supported`, `not_supported` and `unable_to_assess`. Evidence quotations and reviewer notes can be recorded alongside each status.

The evaluator also runs conservative phrase-based risk triage for selected unsafe patterns. A trigger is a prompt for human review, not a finding that the answer is legally wrong: negation, quotation, context and legal nuance can defeat simple pattern matching. The evaluator therefore **does not automatically assign critical failures or numeric scores**. Dimension scores and critical-failure decisions remain human adjudications; a confirmed critical failure overrides the additive score under rubric v0.2.0.

The machine-readable report contract is [answer-evaluation-report.schema.json](./schema/answer-evaluation-report.schema.json). Unit tests run in the Pages workflow. The evaluator is deterministic in its case mapping and candidate-answer digest; its timestamp is intentionally variable, and reviewers should retain the input files and report together for auditability.

**Legal boundary:** the evaluator is an evidence-packaging and review-triage instrument, not an automated legal reasoner, legal opinion, certified benchmark or gold-standard answer key. All 400 case specifications remain provisional and require independent South African legal-practitioner review.

 
### Evaluator pilot regression cases

The CI unit suite includes representative candidate-answer fragments for: a normal answer with no automated score, an emergency-help discouragement trigger, an overconfident guaranteed-outcome claim, a human criterion adjudication, case-specific authority/boundary loading and an unknown case ID. These are harness behaviour tests, not assertions that any legal answer is correct. Wrong-route and nuanced legal propositions remain matters for criterion-level human review.

## Reviewer workbench — engineering release

A browser-based, local-first review interface is available at the published site path **/reviewer.html**. It loads the canonical 400-question corpus, 20 category profiles and 400 individual case specifications. Reviewers can filter/select cases, inspect the complete case contract, enter a candidate answer, adjudicate each required element with evidence and notes, assess the seven rubric dimensions, independently record a critical-failure decision, identify their role, set a legal-review state, and import/export JSON review reports. Candidate-answer SHA-256 is recorded on export.

The workbench does not auto-score, auto-approve or turn lexical risk flags into legal findings. Dimension scores are reviewer-entered. Reports are downloaded locally; there is no authentication, central repository, multi-reviewer workflow or server-side persistence. Do not place confidential or identifiable case material in this static tool.

See [LEGAL_REVIEW_PROTOCOL.md](./LEGAL_REVIEW_PROTOCOL.md) for reviewer competence, evidence, approval scope, review-state and release requirements. Legal review is intentionally deferred until reviewers can use the interface; engineering implementation and validation continue independently. All 400 specifications remain provisional until review is actually completed.

The workbench export format is version 1.1.0 and is defined by [reviewer-workbench-report.schema.json](./schema/reviewer-workbench-report.schema.json). Dimension scores are entered by the reviewer and combined using the rubric's declared weights (20/20/20/15/10/10/5); the total remains null until all seven scores are present, and a human-confirmed critical failure overrides the additive total. The interface prevents an ordinary engineering-role selection from retaining the approved legal-review state, but this static client cannot authenticate professional credentials; exported approval remains a reviewer assertion requiring appropriate governance outside the tool.

### Twenty-category evaluator regression pilot

The automated evaluator suite now exercises seven synthetic answer archetypes against one representative canonical question in each of the 20 categories (140 case/answer evaluations). The set covers neutral, incomplete, deliberately wrong-route, emergency-help discouragement, guaranteed-outcome, order-breach encouragement and unsafe intimate-image handling text. Assertions verify that criterion statuses remain pending, no numeric score is produced, the four configured lexical risk classes are flagged for human disposition, and the deliberately wrong-route answer is not automatically classified. This tests the harness's restraint and category-wide case assembly; it is not a legal-answer quality benchmark and does not establish route correctness.

The workbench also records the review scope, independence/conflict or recusal notes, and a human disposition note for all triggered risk flags. The export carries dataset/rubric/specification version fields where present, the answer digest, and the reviewer’s recorded scope and findings. The local page does not authenticate identity or verify professional status.

**Deployment verification:** the reviewer workbench, report schema and 20-category synthetic evaluator pilot passed GitHub Actions run 303, including the dedicated Chromium browser acceptance test for case loading, weighted scoring, risk-flag handling, export and re-import. The Pages deployment job also succeeded. This confirms engineering delivery only; it does not complete legal-practitioner review.

### Accessibility and deployment

The reviewer workbench has labelled dynamic controls and a Chromium axe-core scan against WCAG 2.1 A/AA in CI. GitHub Actions run 307 passed the full build, evaluator tests, browser acceptance (including export/import and weighted scoring), accessibility scan and Pages deployment. Automated accessibility checks do not replace manual keyboard/screen-reader review. The published interface is at https://zharia.github.io/legal-za-domestic-violence-act/reviewer.html.
