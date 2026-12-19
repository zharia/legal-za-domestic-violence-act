# Outstanding work checklist — Domestic Violence Act formalisation

**Review date:** 19 December 2026  
**Branch:** `main`  
**Status:** OPEN — this checklist is the controlling execution register. No item may be marked complete merely because a catalogue entry exists, a source is mentioned, or Lean compiles.

## Closure rules

For each item, record (1) authoritative source and version, (2) paragraph-level locator, (3) ontology/Lean implementation or a reasoned non-mechanisable disposition, (4) positive, negative and boundary tests where applicable, (5) reviewer and review date, and (6) linked CI run. Preserve unresolved legal questions as explicit assumptions or parameters. Never invent the contents of unavailable directives or reports. A missing source after a targeted search is a documented blocker, not a completed task.

## A. Primary legislation, currency and commencement

- [ ] **A1 — Complete authoritative Act consolidation.** Reconcile every section, subsection, paragraph, proviso, definition, Schedule and amendment against official Gazette texts. Base official consolidation currently identifies itself as updated to 14 April 2023; the Government's amendment list identifies Judicial Matters Amendment Act 15 of 2023, but the supplied SAFLII consolidation is updated only to 3 April 2024. Record every textual difference and source page.
- [ ] **A2 — Amendment chronology.** Build a machine-readable chronology for Acts 55 of 2003, 31 of 2008, 1 of 2011, 14 of 2021 and 15 of 2023, including affected text, assent, publication, commencement, transitional and savings provisions.
- [ ] **A3 — Commencement audit.** Verify each commencement proclamation and effective interval, including section 6A. Retain awaiting-proclamation status unless an actual later Gazette proclamation is found. Record negative Gazette searches and their date/scope.
- [ ] **A4 — Effective-dated office holders and institutional responsibility.** Verify Proclamation 199 of 2024 and search for later transfers or amendments; distinguish Minister, Director-General, NDPP, SAPS National Commissioner, Secretariat and each section 18B DG.
- [ ] **A5 — Definitions and interpretive provisions.** Reconcile every defined term and cross-reference, including domestic relationship, domestic violence, complainant, functionary, child, older person, electronic communications and prescribed forms.

## B. Operative statutory semantics

- [ ] **B1 — Section-by-section disposition.** For every subsection and paragraph in sections 1–22 and the Schedule, classify it as duty, power, prohibition, entitlement, immunity, condition, discretion, definition, deeming rule, offence, amendment, repeal, savings or commencement.
- [ ] **B2 — Replace descriptive-only catalogue rows.** For each of the 92 ActRule records, implement substantive typed predicates, transition relations or a documented non-mechanisable classification. A string trigger/consequence is not a semantic model.
- [ ] **B3 — Sections 2, 2A and 2B.** Model distinct actor eligibility, knowledge/reasonable suspicion thresholds, evaluation, prescribed reporting, urgency, confidentiality, immunity, exceptions and offence consequences. **Partial:** sections 2A and 2B now have separate typed reporting routes and regression projections in `DomesticViolence/Reporting.lean`; report-form field schemas, risk-assessment methodology, information-flow details and complete section 2 operational semantics remain open.
- [ ] **B4 — Sections 3 and 3A.** Model arrest powers/duties, offence/violence thresholds, scene and private-premises entry, information-holder conditions, audible demand, purpose announcement, necessity/proportionality and evidence handling. **Partial:** `DomesticViolence/ArrestAndEntry.lean` now separates s 3(1) discretionary arrest from s 3(2) mandatory arrest, models s 3(3) non-SAPS assistance conditions and s 3A's report/physical-violence/information-holder entry threshold, audible demand, purpose notice and constrained force. Full CPA interfaces, arrest/custody, operational instruction, use-of-force and evidentiary rules remain open.
- [ ] **B5 — Sections 4 and 4A.** Model applicant eligibility, consent and exceptions, child routes, jurisdiction, ex parte/urgent applications, electronic lodgement, clerk assistance, risk evidence and safety-monitoring eligibility, terms, service and monitoring. **Partial (section 4):** `DomesticViolence/Application.lean` now formalises s 4(1)(a) ex parte prescribed applications, ordinary and urgent filing channels, s 4(2) clerk information duties, s 4(5) urgent consideration gateway, permissive s 4(6) affidavits and s 4(7) repository capture/immediate submission. Existing model covers representative and child applications. Regression examples and source note added. Section 4A now has a separate model for joint-residence eligibility and timing windows, filing, evidence, processing, sworn dual-ground issuance gateway, monitoring terms, service/confidential annexure, clerk notification and repository duties, expiry reporting and National Commissioner instructions. Residual work includes detailed statutory-form validation, complete SAPS operational instructions, external jurisdiction adjudication and a semantic/coverage audit. B5 remains partial, not closed.
- [ ] **B6 — Sections 5 and 6.** Model interim and final order routes separately, prima facie and final thresholds, notice, service, return dates, extensions, absence/non-appearance, discharge, variation and enforcement consequences. **Partial (s 5):** `DomesticViolence/InterimOrders.lean` models s 5(1) consideration, s 5(2) three-part interim threshold, respondent service packet, show-cause and no-interim routes, 10-day/24-hour return-date rules, service-based effectiveness, complainant/warrant/police-station administration and continuing force. **Partial (s 6):** `DomesticViolence/FinalOrders.lean` now separates the post-interim and no-interim non-appearance routes, opposed hearings/adjournment, two distinct complainant non-appearance paths, protected questioning, balance-of-probabilities final finding, service/forwarding/repository administration, service-based effectiveness, limited-period qualifications and appeal/stay distinction. Detailed service/form/repository and external procedure interfaces remain open. B6 remains partial.
- [ ] **B7 — Sections 5A–5C.** Model subpoenas, ECSP directions, scope and particularity, provider response, evidence, extensions/cancellation, removal/disabling access, service, tariffs, costs, refunds and limits on disclosure. **Partial (s 5A):** subpoena essentiality, attendance/continued-attendance/production failure trigger are modelled in `DomesticViolence/InterimOrders.lean`; detailed failure subtypes, service and procedural exceptions remain open. Sections 5B and 5C remain open.
- [ ] **B8 — Sections 7–16.** Complete all order conditions, breach response, arrest/warrants, weapons, seizure/custody/forfeiture, variation/set-aside, jurisdiction, closed proceedings, publication restrictions, service, costs, legal representation, appeal/review and enforcement semantics.
- [ ] **B9 — Sections 17–22 and Schedule.** Reconcile every offence element, fault standard, penalty band, reporting/directive/regulation duty, amendment, repeal, savings, commencement and cross-statute Schedule amendment.
- [ ] **B10 — Open-textured standards.** Represent reasonableness, best interests, material interest, likelihood, necessity, justness and judicial opinion as explicit evidence inputs or judicial determinations; do not silently encode them as Boolean facts without provenance.

## C. Delegated and operational instruments

- [ ] **C1 — Regulations R.3289 (2023).** Verify all 37 regulations and Annexure against official Gazette, with each subregulation modelled at operative level and source-linked.
- [ ] **C2 — Amendment R.5966 (2025).** Verify every change to regulation 7 and Form 6; model supersession and effective date without retaining obsolete form wording as current.
- [ ] **C3 — Amendment R.7372 (2026).** Verify regulation 1 definition of “sign”; distinguish signature intention, electronic-signature status and advanced electronic signature qualification under ECTA. Do not infer identity/authenticity/integrity merely from the definition.
- [ ] **C4 — Section 18A / R.3282.** Model every directive and its issuer, publication, parliamentary submission, effective date, addressee, obligation, service standard, disciplinary consequence and amendment/withdrawal.
- [ ] **C5 — Section 18B departmental directives.** Obtain actual instruments for Health, Social Development, Basic Education, Higher Education and Training, and Communications and Digital Technologies. Verify all five DGs, seven Cabinet portfolios, three additional consultees, Gazette publication, prior parliamentary submission, effective dates and amendments. Draft approval or a parliamentary question is not operative publication.
- [ ] **C6 — Section 19A reporting.** Locate and verify each failure report and subsequent report intervals for each responsible DG and the Minister; distinguish reports from questions, answers and annual-report references.
- [ ] **C7 — Section 18(2) prosecution policy/directives.** Obtain complete National Policy Directives on Domestic Violence for prosecutors, exact approval and parliamentary tabling evidence, commencement and amendments; model paragraph by paragraph.
- [ ] **C8 — Section 18(3) National Instruction 7/1999.** Formalise the complete 57-page V04.00 revision published by R.3364 / Consolidation Notice 06 of 2023, effective 24 April 2023. Map all 21 topics and every operative paragraph; reconcile with the Act, regulations and superseded instructions.
- [ ] **C9 — R.3281 ECSP tariff.** Verify each tariff event, amount, VAT treatment, payer, trigger, effective period, refund and later revision.
- [ ] **C10 — R.3283 weapon value determination.** Verify threshold, statutory trigger, valuation date, effective period and subsequent revision; model temporal applicability.
- [ ] **C11 — Other notices/designations/instructions.** Search all instruments incorporated by ss 2A, 2B, 4A, 5A–5C, 6A, 18, 18A, 18B and 19; record official source and current status or failed search.

## D. Forms, records and information flows

- [ ] **D1 — Prescribed form inventory.** Reconcile all Forms 1–42 and the separately numbered Form 6A against the Regulations Annexure and current Justice Department index. Preserve the 19 public-facing / 23 court-official / Form 6A office-use classification only as current administrative distribution metadata.
- [ ] **D2 — Form 6.** Build a complete field-level schema for the current 7 March 2025 version, with conditions, repeated sections, attachments, signature/oath and service fields.
- [ ] **D3 — Forms 1–5 and 7–42.** Build field-level schemas for each actual extant prescribed form; include type, cardinality, required/optional/conditional, actor, recipient, stage, source page and validation constraints.
- [ ] **D4 — Form 6A.** Reconcile all 53 mapped entries against every PDF page and field; verify conditionality, repeatability, commissioner certification and separation from documents served on the respondent.
- [ ] **D5 — Information-flow and privacy analysis.** Model capture, access, disclosure, transmission, service, repository, publication and retention. Verify each statutory exception and role-based access rule.
- [ ] **D6 — Electronic procedure.** Model electronic signatures, electronic service, scanned/electronic originals, online portal, audiovisual oath/affirmation sequence and system failure/alternative routes.

## E. External enactments and cross-statute interfaces

- [ ] **E1 — Dependency inventory.** Validate all 25 registered external statutes and identify missing instruments.
- [ ] **E2 — Per-statute interfaces.** For every dependency, record exact relied-on provisions, current source/version, incorporated definitions, powers, offence/penalty interfaces, precedence and effective intervals.
- [ ] **E3 — Schedule amendments.** Formalise each amendment made by the Act's Schedule, including amended text, target enactment, commencement and interaction with later amendments.
- [ ] **E4 — ECTA 25 of 2002.** Model only the relevant electronic-signature provisions and distinguish ordinary electronic signatures from advanced electronic signatures; do not assume that R.7372 displaces other statutory requirements.

## F. Formal verification, tests and governance

- [ ] **F1 — Source-to-Lean traceability.** Introduce stable source IDs, paragraph locators, versions and effective intervals; generate forward and reverse coverage reports. Every Lean rule must point to a source and every operative source paragraph must have a disposition.
- [ ] **F2 — Semantic-vacuity audit.** Review every definition, predicate, theorem, assumption and axiom for vacuity, circularity, unused fields, over-broad quantification and hidden assumptions. Static keyword scans alone do not close this.
- [ ] **F3 — Assumption and discretion register.** Enumerate facts supplied by users, court determinations, external system inputs and legally open-textured standards; document which conclusions depend on them.
- [ ] **F4 — Scenario suite.** Add positive, negative, boundary, exception, temporal, procedural and adversarial scenarios for every material route, including counterexamples to invalid transitions.
- [ ] **F5 — Cross-section invariants.** Verify consistency between eligibility, application, order issuance, service, effectiveness, breach, arrest, weapon and appeal/review states.
- [ ] **F6 — CI quality gates.** Run pinned Lean toolchain build and executable, deterministic inventory/traceability checks, formatting/lint and tests. Preserve logs and artifact; do not claim green without a successful run for the exact code commit.
- [ ] **F7 — Documentation reconciliation.** Align README, ontology, source corpus, formalisation guide, completion specification, progress ledger, traceability, decisions and unresolved issues.
- [ ] **F8 — Independent South African legal review.** Obtain qualified independent review of source fidelity, statutory interpretation, procedural consequences, offence elements, commencement and model limitations; record sign-off and issue resolution.
- [ ] **F9 — Release decision.** Only after all critical items are closed, publish a versioned release with scope statement, known limitations, source manifest, proof/test results and reviewer sign-off.

## Current verified partials (do not mistake for closure)

- Sections 4/4A, 5/5A and 6 have dedicated Lean modules and source notes (`source/section-4-application.md`, `source/sections-5-5a-interim-orders.md`, `source/section-6-final-protection-order.md`). Their checklist packages remain partial pending full field/operational schemas, exhaustive scenario coverage and legal review.

- 92 Act rule catalogue rows exist, but many remain descriptive.
- Sections 2A and 2B now have a separate reporting model, primary-source record and regression projections; this is partial B3 progress, not closure. Exact-code CI run [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed for commit `956a9ed97c9076770a1ef0cb9135be7f84f3d54e` (full build and executable inventory), including the distinct section 2B knowledge / reasonable-grounds belief / reasonable-grounds suspicion alternatives.
- Section 18(1) prosecutorial refusal/withdrawal safeguards have a typed Lean model and regression theorems, verified by run 50406698768 for the section 18(1) test commit. Section 18(2) consultation, policy-determination and directive-issuance duties now also have a typed model; the exact-code CI run [50409059704](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50409059704) passed with the full aggregate and regression suite. The Part 28 text and issuance records remain outstanding.
- The section 18B statutory framework is represented; the Basic Education 2024/25 Annual Report records approved drafts, but final five-department Gazette directives and prior parliamentary submission evidence remain unverified.
- Section 19A dates and responsible offices are represented; actual reports remain unverified.
- Form 6A has a 53-entry field inventory; remaining form schemas are incomplete.
- National Instruction 7/1999 V04.00 is indexed but not paragraph-level formalised.
- 25 external statutory dependencies are listed but not fully interfaced.
- A static scan found no obvious proof-hole placeholders; a semantic-vacuity review remains open.
- Earlier runs passed, but their executable entry point imported only the Instruments module and did not compile the new Prosecution module or regression suite. The build graph has now been corrected: Main imports the full aggregate and Verification. Full-graph run [50407298541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50407298541) passed for code commit `837217c092b85daec5dce9853fc00fda5cf06741`. The latest full-graph run [50411152816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50411152816) also passed for commit `9a1178063ade50492759ef05c51511c7ec432564`, including the sections 3/3A module and regression suite. This closes compilation/inventory verification for that exact code state; it does not close legal completeness, semantic-vacuity, source coverage or independent-review items.

## Execution ledger

Update each checkbox in this file only when its closure evidence is committed. Add a dated entry to `docs/COMPLETION_PROGRESS.md`, update `docs/UNRESOLVED_ISSUES.md`, and link relevant source/Lean/test evidence. Do not delete closed items; retain their closure commit and evidence.
