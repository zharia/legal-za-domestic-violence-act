# Completion specification: Domestic Violence Act formalisation

**Status:** Authoritative work specification; implementation not yet complete  
**Scope:** Review, audit, correct, complete and document the repository's statutory source corpus, ontology and Lean 4 formalisation  
**Target:** South African Domestic Violence Act 116 of 1998, as amended, together with regulations and instruments that form part of, or are necessary to understand, its operation  
**Repository baseline audited:** main at 25b1c8d38193cabd557ded7a1305af917abaede4 (19 December 2026)  
**Governing principle:** Legal coverage is not established by an inventory entry, a descriptive rule catalogue, a successful build, or a theorem that merely proves a placeholder. Completion requires traceable, source-grounded semantics and an explicit account of what remains outside the model.

---

## Scope lock and priority of work

This specification is governed by the repository's mandatory [AGENTS.md scope lock](../AGENTS.md#scope-lock--mandatory-not-optional). The legal subject is the **Domestic Violence Act 116 of 1998 itself, as enacted and amended**. The project must not drift into a general formalisation of related statutes, policies, operational practice or technology.

The required gold path is:

1. **A — Principal Act source authority and currency:** reconstruct the exact operative Act from the original and amending Acts, Gazettes, commencement proclamations and transitional provisions.
2. **B — Principal Act semantics:** audit and formalise each operative DVA provision, subsection, paragraph, proviso, definition and Schedule item.
3. **C/D — Implementation instruments:** reconcile regulations, prescribed forms, directives and SAPS National Instructions only insofar as they implement, evidence or are necessary to understand a DVA obligation, power, right or procedure.
4. **E — External enactments:** create only the minimum versioned interface required by a specifically identified DVA dependency. Do not build out the external statute as an independent workstream.
5. **F — Verification and release:** complete bidirectional traceability, regression/semantic audits, documentation and independent South African legal review.

A checklist item may not be displaced by a more convenient or interesting task. If blocked, record the exact missing source/evidence and proceed only to a dependency-independent item in the same ordered path. Every implementation task must identify its checklist ID and DVA provision anchor (or a cross-cutting F control). Material expansion beyond this scope requires the user's express instruction. Prior repository content is not authority to expand scope.



## Milestone gate audit — 19 December 2026

The A–F workstreams are sequential release gates, not six parallel delivery tracks. The checklist is the sole item-level authority. The repository history shows substantial B/C/D/E implementation while A1–A3 remain open; this is existing work, not evidence that the source-first dependency has been satisfied. From this audit onward, **new implementation is restricted to A1–A3/A5 until the principal Act source baseline is reconstructed and reconciled**. Do not add further National Instruction, form, regulation, external-statute or adjacent workflow coverage during this gate unless a specific primary-Act source ambiguity cannot otherwise be resolved.

**Immediate execution queue:**

1. **A1:** establish the complete authoritative text corpus and a provision-by-provision reconciliation register against the original Act and each amending Act. Preserve the existing consolidated Markdown as a comparison artefact, not as the source of truth. Record exact source locators and unresolved transcription differences.
2. **A2:** complete the amendment chronology from the primary instruments, including assent, publication, commencement, transitional/savings effects and provision-level text deltas. The current six-entry provision crosswalk and Act 14/2021 map are partial evidence, not a complete historical version model.
3. **A3:** retain the verified s 6A commencement boundary and continue only a dated, targeted primary-source currency check; do not treat a bounded negative search as proof of non-existence.
4. **A5:** finish the remaining principal-Act definitions and cross-references from the verified text. Do not expand external enactments beyond the exact incorporated provision needed to interpret a DVA term.

**Gate exit:** A1–A3 must have complete source-backed dispositions (or precisely documented blockers) before B is resumed as an implementation priority. A5 definition work may proceed only against the verified Act text. Existing downstream models remain in place but must not be described as source-complete; their later audit is scheduled after the Act baseline is stable. F controls remain cross-cutting for documentation and verification, not a reason to displace A work.

**Plan audit finding:** the prior programme's execution order was stated correctly, but the recorded activity had drifted into downstream C8 and adjacent external-law detail while A1 remained open. This gate corrects the execution policy; it does not retroactively certify or erase existing downstream work.

## 1. Purpose and required outcome

The live, itemised execution checklist is maintained in [docs/OUTSTANDING_WORK_CHECKLIST.md](OUTSTANDING_WORK_CHECKLIST.md). It is the operational closure register and must be updated alongside this specification and the progress/issues ledgers.

This specification governs the remaining work needed to turn the current repository into a reliable, auditable and maintainable formalisation of the Domestic Violence Act 116 of 1998 (the **Act**).

The work must:

1. establish the authoritative, current legislative and delegated-instrument source set, including amendments, commencement, transitional provisions and relevant official determinations;
2. audit every existing source conversion, ontology entry, Lean type, predicate, transition, rule register, theorem, example and documentation claim against those sources;
3. correct omissions, transcription errors, stale statements, incorrect legal interpretations, unsound abstractions and misleading completeness claims;
4. formalise every operative provision to a clearly stated level of semantic fidelity, preserving the difference between duties, powers, prohibitions, rights, immunities, conditions, exceptions, discretions and legal consequences;
5. model prescribed forms and procedural instruments at the level necessary to represent their operative fields, conditions, routing, service and confidentiality effects;
6. represent external enactments and delegated instruments through explicit, versioned interfaces where complete formalisation of those sources is outside this repository's scope;
7. establish a statute-to-source-to-ontology-to-Lean traceability system, meaningful regression properties and negative/counterexample tests;
8. document all decisions, unresolved interpretive questions, source limitations and remaining work; and
9. make the repository's public claims accurately reflect what is implemented and verified.

The desired result is a complete and defensible formal model of the in-scope legal materials—not a claim that Lean can decide contested facts, replace judicial discretion, or certify the correctness of legal interpretation.

## 2. Baseline findings and known outstanding work

The following are known work items from the audit of the repository baseline. They are mandatory scope, not an exhaustive ceiling: the audit must discover and add further gaps.

### 2.1 Legislative currency and source corpus

- The Act Markdown conversion identifies itself as updated to **3 April 2024** and last checked **19 September 2025**. It is therefore not a verified current consolidation as at the repository baseline date.
- The conversion warns that the wording has not been independently legally verified and that apparent source-text errors have been retained. This must be resolved by comparison with authoritative primary sources, not by silently editing the conversion.
- The delegated-legislation supplement now records the 2022 Regulations, R.5966 of 2025, R.7372 of 2026 and Proclamation 117 of 2023. It still requires full capture and semantic assessment of R.3364, R.3282, R.3283 and R.3281, plus later directive/designation instruments.
- **R.7372, Government Gazette 54519, 17 April 2026** amends regulation 1(1) by inserting a definition of “sign”. The official Gazette, source supplement, regulation model, traceability and regression tests are now present. The model requires affixing/appending and then either an intended initial/name or an ECTA-compliant advanced electronic signature. It does not infer identity, authenticity, authority, integrity or compliance with every ECTA requirement. The ontology and exact field-level form signature links remain subject to final reconciliation.
- Re-verify all amendment, commencement, repeal, savings and transitional information, including the commencement status of section 6A. Do not perpetuate an “awaiting proclamation” status merely because the 2023 proclamation used that status; search for and verify any later proclamation or amendment.
- Verify whether any post-2025 amendment, replacement form, regulation, directive, tariff, designation or commencement instrument exists. Record a dated search log and the authoritative sources searched.
  
### 2.2 Other delegated and operational instruments

The following instruments have now been located and assessed from official primary sources; the remaining legal/model work is recorded explicitly:

- **R.3364 (4 May 2023):** verified as the revised National Instruction 7 of 1999, V04.00, 57 pages, effective 24 April 2023 and amended by Consolidation Notice 06/2023. Selected operational clusters are now modelled; full paragraph-level coverage and three material textual discrepancies remain open.
- **R.3282 (2023):** the nine section 18A directives have an official source record and typed model. Section 18A(2)'s prior parliamentary-submission evidence/date remains unresolved, so legal effect is not inferred from Gazette publication alone.
- **R.3283 (2023):** the weapon-value determination and threshold are registered/modelled; subsequent revision/effective-date currency must still be confirmed.
- **R.3281 (2023):** the ECSP tariff schedule and three R150 tariff categories are registered/modelled; later tariff changes and full effective-date/currency checks remain open.
- **Section 18B:** no final published set of the five departmental directives was located in the bounded official-source search. Drafts, consultation documents and parliamentary questions/answers are not treated as final instruments.
- Continue the Gazette/Parliamentary search for all other instruments referenced by sections 2A, 2B, 4A, 5A–5C, 6A, 18A, 18B and 19A.
- Identify all ministerial designations, prescribed forms, prescribed manners, instructions, directives, codes, tariff determinations and notices that are incorporated by reference or required to operate a statutory power or duty.
- Distinguish an instrument that is legally part of the Act's definition of “this Act” from an external instrument that is operationally relevant but legally separate. Record the distinction and the reason for including it.

A third-party compilation or update tracker may be used to discover candidate instruments, but it is not adequate evidence for the operative text. Use the Government Gazette, Department of Justice, SAPS, Government Printing Works or other competent issuing authority as appropriate. If an official source cannot be found, record the failed search and leave the item explicitly unresolved.


### 2.2A Section 18B departmental directives and section 19A reporting

A further source audit has identified material implementation evidence that must be incorporated:

- The Department of Basic Education Annual Report 2024/25 records, under “Draft directives in terms of the Domestic Violence Act”, that the Director-General had approved departmental directives required by section 18B. This establishes approval of draft directives in that department's reporting, not Gazette publication, parliamentary submission or commencement.
- The National Assembly Internal Question Paper No. 11 of 2026, dated 27 March 2026, includes questions 1875 and 1876 asking the Ministers of Communications and Digital Technologies and Health whether their departments had tabled section 18B directives and section 19A instruments, and whether the required section 19A non-compliance report had been tabled. The question paper is not an answer and does not establish the status of the directives.
- Locate the actual departmental directives for each of the five departments named in section 18B (Health, Social Development, Basic Education, Higher Education and Training, and Communications and Digital Technologies). For each, verify Director-General approval, consultations, submission to Parliament, Gazette publication, effective date, amendments and current status.
- Verify section 18B(4)'s pre-effect parliamentary submission requirement. Do not treat a draft or internal approval as operative published directives.
- Locate all reports required by section 19A where directives or regulations were not submitted within 12 months, including reports to Parliament and subsequent reports at intervals Parliament determined. Verify each department/instrument separately.
- Model each actual directive set at paragraph level, with its designated functionaries, service obligations, risk-assessment procedures, referral pathways, accredited-shelter requirements, education/public-communication duties and disciplinary mechanisms. If an instrument cannot be located, preserve the search evidence and classify it as unresolved rather than assuming it does not exist.

Official evidence leads:
- Department of Basic Education Annual Report 2024/25: https://www.gov.za/sites/default/files/gcis_document/202511/dbeannualreport20242025.pdf
- National Assembly Internal Question Paper No. 11 of 2026 (questions 1875–1876): https://www.parliament.gov.za/storage/app/media/Docs/quest_inte/01pv5mf2hsc7spbtgagfglenlinbupgqd2.pdf

### 2.2B Section 18(2) prosecution directives

A 3 December 2025 Ministerial parliamentary oral reply states that the National Policy Directives on Domestic Violence for prosecutors had been tabled. This is a separate statutory stream from clerk directives under section 18A and five-department directives under section 18B. Obtain the actual instrument, identify its issuing authority and statutory basis, establish tabling and effective dates, and formalise its operative paragraphs. Do not treat this as evidence that section 18A/18B or section 19A reporting requirements have been met.

Official evidence: https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html


### 2.2C Judicial Matters Amendment Act 15 of 2023 — section 17(1)(d)

- Reconcile section 19 of Act 15 of 2023 (GG 50430, 3 April 2024) with section 17(1)(d) of the principal Act.
- The offence must cover both (i) an affidavit referred to in section 8(4)(a), and (ii) a declaration relating to any application contemplated in the Act.
- Require wilfulness and a false statement in a material respect as separate elements.
- Preserve the section 17(1)(ii) first/repeat conviction penalty band for paragraphs (b), (c) and (d).
- Add negative tests for absence of the qualifying document vehicle, absence of wilfulness and absence of materiality.
- Official Act: https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf


### 2.2D Section 19A actual calendar dates and reporting responsibility

The formal model anchors the statutory twelve-month period to the assent date of the Domestic Violence Amendment Act 14 of 2021 (**25 January 2022**), not its later publication/commencement date of 28 January 2022 and not an arbitrary relative duration. The submission deadline is **25 January 2023**. Where the instrument was not submitted in time, the initial failure report and reasons were due before the end of the following month, **28 February 2023**. Keep distinct (a) timely submission, (b) the failure-report duty, and (c) the statutory preservation of validity for an instrument submitted late and thereafter issued/made. Audit actual reports for section 18A directives, each section 18B departmental directive set, and section 19 regulations separately. The model and calendar regressions in `DomesticViolence/Sanctions.lean` and `DomesticViolence/Verification.lean` are the controlling implementation; see `source/section-19a-reporting-status-2026-12-19.md`.

### 2.2E Section 18(5) first submissions and recurring reports

Audit the separate historical six-month parliamentary submission deadline for the first prosecution policy/directives and first SAPS national instructions under section 18(5)(a)–(b). The statutory wording measures six months from commencement of the **principal Domestic Violence Act**, which commenced on **15 December 1999**; the first-submission deadline is therefore **15 June 2000**, not 14 October 2023. The 2021 Amendment Act did not reset that deadline. Model and verify the Secretariat's and National Commissioner's six-monthly reports under section 18(5)(c)–(d), including each required content category. Do not conflate these reports with section 19A reports. Historical evidence of directives by 2003 and the Minister's 2025 tabling statement do not prove the first submission by 15 June 2000; obtain the original parliamentary records and complete reporting evidence. See `source/section18-reporting-obligations.md`.

Official status sources:
- https://justice.gov.za/m_speeches/2025/20251203-Oral-Replies-Min.html
- https://www.justice.gov.za/m_speeches/2025/20251206-Statement-Min.html

### 2.3 Whole-Act semantic coverage

- DomesticViolence/WholeAct.lean currently contains a 35-component register, subsection inventory and 92 ActRule records. Those records identify actor, modality, effect, trigger/consequence descriptions and anchors; the descriptions are not themselves formal legal predicates or transition semantics.
- Every subsection and paragraph must be audited against the primary text. A register entry does not count as formalisation of the provision.
- Convert every operative provision into typed, source-anchored semantics or explicitly classify it as non-operative/contextual, delegated, external, fact-sensitive, interpretive or not yet formalised.
- Preserve exact paragraph-level anchors, including inserted provisions and Schedule items. Do not infer completeness from matching list lengths.
- Audit all four Schedule amendment groups and the 24 external statutory dependencies currently listed. An index is not a model of an amendment or dependency.
- Model the substantive operation of amendments to other Acts only to the extent required to understand the Act's legal effect; otherwise create precise versioned external interfaces and identify the external source and outstanding dependency.

### 2.4 Known placeholder or weak predicates

The four previously identified placeholders have been replaced with source-grounded predicates or enumerated legal classifications:

- **Child application without parental consent:** `ChildApplicationPermittedWithoutParentalConsent` now models either an applicant who is themselves under 18 or a person applying on behalf of a complainant under 18. The distinction is tested in `Model.lean` and remains subject to the precise s 4(4) scope.
- **National enforceability:** `EnforceableThroughoutRepublic` requires an issued order under s 12(3); territorial jurisdiction to issue the order remains a separate `JurisdictionBasis`, and service/effectiveness remains separately modelled. This does not collapse issue, service and execution.
- **Domestic-relationship routes:** `RelationshipRouteIsStatutory` is membership in the explicit six-route statutory list; each route has separate evidence, and the close-relationship route requires a court assessment and shared/former shared residence.
- **Original electronic documents:** `IsOriginalUnderRegulation1` is an inductive classification over the six regulation 1(2) origins rather than an unrestricted Boolean. The R.7372 “sign” model requires affixing/appending plus either an initial/name intended as signature or an ECTA-compliant advanced electronic signature. Provenance, authenticity, authority and evidential admissibility remain separate questions and are not inferred from original status alone.

These are targeted corrections, not closure of the full semantic-vacuity audit. Continue to search the entire repository for `:= True`, `by trivial`, `sorry`, `admit`, unproved axioms, vacuous implications, unused fields, unreachable constructors, unconstrained inputs, and theorems whose conclusions merely restate assumptions. Not every occurrence of `True` or `trivial` is automatically wrong: assess whether it encodes a substantive legal rule without support.

The remaining audit must inspect `RepositoryOperationallySpecified`, `SourceSection6AStatus`, `FinalOrderRemainsInForce`, privacy predicates, all threshold predicates and theorem assumptions for similar vacuity or overstatement.

### 2.5 Prescribed forms and the 2025 Form 6A change

The present model registers Forms 1–42 and the separately numbered Form 6A. Forms 1–42 now have structured field/content inventories and count regressions. Form 6A has 53 semantic field constructors, six groups, applicability classes, office-use-only privacy classification and fixed four-row affected-person/two-row witness multiplicity. These are inventories, not complete executable schemas: exact PDF field types, required/optional status, validation, coordinates, privacy flows and end-to-end form scenarios remain outstanding.

- Obtain every current official prescribed form and all amendments, including the 2025 replacement of the former Form 6 Part 1/Part 2 arrangement with Form 6 and Form 6A.
- Model each form's purpose, issuing/filing actor, recipient, required and conditional fields, declarations, signatures, annexures, supporting material, service destinations, confidentiality markings, filing route and procedural stage.
- Distinguish a field being present on a form from a substantive legal precondition, an evidentiary assertion, a judicial finding or an administrative validation rule.
- Model Form 6A's personal-particulars separation and non-service rule as an enforceable information-flow invariant. Its field schema must enumerate every complainant, representative, consent exception, affected-person, witness, deponent and commissioner field, and distinguish single from repeatable groups. Test that no service, disclosure, publication or respondent-facing rendering path accidentally includes Form 6A information, subject only to a precisely sourced exception if one exists.
- Confirm whether all forms are still current and whether the form numbering, labels, fields or prescribed uses have changed since 7 March 2025.
- Provide field-level traceability to the relevant regulation and official form page/image. Where a form is an image or table, inspect the actual page rather than relying only on extracted text.

### 2.6 External enactments and cross-legislation dependencies

The existing 25-item external dependency register must be audited and expanded. For every dependency:

- record the exact Act, section, definition, regulation or other source;
- identify the provision of the Domestic Violence Act that depends on it;
- state whether the dependency is definitional, procedural, jurisdictional, evidential, institutional, criminal, privacy-related, financial or transitional;
- record the version and effective date relied upon;
- decide whether to model the rule locally, expose a typed interface, or leave it outside the formalisation, with reasons;
- identify cross-references that may change over time; and
- add tests that prevent a local model from silently assuming facts about external law.

At minimum, review all dependencies already listed and any newly discovered references to the Constitution, ECT Act 25 of 2002, Criminal Procedure Act 51 of 1977, Children's Act 38 of 2005, Older Persons Act 13 of 2006, Protection from Harassment Act 17 of 2011, Legal Aid South Africa Act 39 of 2014, POPIA, SAPS legislation, court/jurisdiction legislation and any other enactment actually cited by the Act or its instruments. This list is a discovery prompt, not an assertion that every listed enactment applies to every rule.

### 2.7 Source-to-model fidelity and public documentation

The README currently makes broad claims about “complete” architecture and operative predicates. Those claims must be reconciled with the actual level of semantic implementation. Until the work is complete, documentation must state plainly that the present model contains a mixture of formal semantics, typed representations, inventories and descriptive catalogues.

All documentation must distinguish:
- source coverage;
- structural/index coverage;
- typed conceptual representation;
- executable decision predicates;
- transition/system semantics;
- kernel-checked theorems;
- external assumptions and explicit inputs; and
- legal review status.

A successful Lean build proves type-checking of the encoded model. It does not establish that the source is current, the interpretation is correct, or that all statutory provisions have been modelled.

---

## 3. Required audit method

### 3.1 Establish the authoritative source baseline

Create and maintain a source register with, at minimum:

| Field | Required content |
|---|---|
| Source ID | Stable identifier |
| Instrument | Full official title and number |
| Issuer | Parliament, Minister, department, SAPS, court or other competent authority |
| Gazette/publication | Gazette number, notice number and date |
| Effective date | Commencement/effective date, or explicitly unknown |
| Status | In force, amended, repealed, superseded, partially commenced, pending, or unresolved |
| Official URL | Direct official source URL |
| Retrieved/checked | Date of retrieval and last verification |
| Scope | Provisions, forms, schedules and definitions affected |
| Integrity | File format, page count, checksum where practicable |
| Repository location | Preserved source path |
| Confidence/issue | Transcription or source-quality concerns |

Prefer signed/enacted Acts and official Gazette publications. Use departmental consolidated texts as aids, not as substitutes for amendment and commencement verification. Retain prior versions where necessary to explain historical legal states.

### 3.2 Verify the source conversion

For the Act and every instrument:

1. compare the repository text to the official source page by page;
2. verify section, subsection, paragraph, proviso, punctuation where legally material, tables, footnotes, schedules, cross-references and definitions;
3. verify amendment instructions against the text being amended;
4. distinguish editorial headings and explanatory notes from enacted text;
5. preserve omissions, illegibility and ambiguity as explicit issues rather than silently reconstructing text;
6. record each correction and its primary source; and
7. generate or update a source-to-Markdown validation checklist.

The source conversion must preserve the original wording. Any editorial normalisation must be transparent and must not change legal meaning.

### 3.3 Provision-by-provision audit

Audit the Preamble, sections 1–22, every inserted section, every subsection and paragraph, all provisos and exceptions, the Schedule and every in-scope regulation/form/instrument.

For each provision, record:

- exact legal citation;
- exact source version and effective period;
- operative text or a faithful short description;
- actor(s);
- legal force: duty, power, prohibition, entitlement, immunity, discretion, deeming rule, condition, exception, defence, offence, penalty, jurisdictional rule, evidential rule or other identified category;
- trigger and required facts;
- threshold and burden/standard of proof, where specified;
- mandatory and optional consequences;
- temporal requirements and deadlines;
- procedural prerequisites;
- exceptions, provisos and qualifications;
- interaction with other provisions;
- external-law dependencies;
- Lean declaration(s) implementing it;
- tests/theorems validating it;
- interpretive questions and review status.

A provision with no independent operative effect must still be classified and its treatment explained.

### 3.4 Semantic fidelity rules

The model must not collapse distinctions that matter in law:

- “must” versus “may” versus “may not”;
- entitlement versus discretion;
- allegation versus evidence versus finding;
- prima facie threshold versus final standard of proof;
- reasonable suspicion versus reasonable grounds to believe;
- a duty to consider versus a duty to act;
- issue versus service versus taking effect versus enforcement;
- application versus interim order versus final order;
- civil protection proceedings versus criminal proceedings;
- complainant, applicant, respondent, related person, child, vulnerable person, witness and third party;
- power to seize versus custody versus forfeiture versus return;
- provider notice, disclosure, removal/disablement and challenge;
- confidential information versus information that may lawfully be disclosed;
- a statutory condition versus a fact supplied by a user or decision-maker;
- commencement versus enactment/publication; and
- current law versus historical legal state.

Open-textured standards must remain explicit inputs or be modelled through a separately justified evaluative framework. Do not turn judicial discretion or contextual judgment into a Boolean oracle without explaining the abstraction and its limitations.

### 3.5 Lean quality and soundness audit

Search every Lean module for:

- tautological definitions and placeholder values;
- sorry, admit, axiom and unsafe trust escapes;
- theorem assumptions that already contain the conclusion;
- unused structure fields and parameters;
- constructors or branches that cannot be reached;
- incomplete pattern matches;
- inconsistent duplicated definitions;
- incorrect units or date arithmetic;
- integer overflow or boundary errors;
- assumptions accidentally stronger or weaker than the statute;
- predicates that encode an interpretation as a fact;
- Decidable or executable code used where legal discretion cannot be computed; and
- theorem names/comments that overstate what is actually proved.

All substantive theorem proofs must be kernel-checked. Any axiom must be justified, isolated, documented and approved as an explicit trust boundary; no unacknowledged axiom may be used to simulate proof. Prefer constructive proofs and explicit premises. A test suite must include both positive cases and cases that must be rejected.

---

## 4. Required completion workstreams

### Workstream A — Legislative source and version control

**Deliverables**
- Current source register and official-source archive.
- Corrected Act consolidation and amendment history.
- Updated delegated-instrument supplement.
- Commencement and transitional-state register.
- Source verification report with unresolved discrepancies.

**Acceptance**
- Every in-scope legal text has a primary source or a documented unresolved-source exception.
- Every amendment instruction is applied to the correct provision and version.
- Commencement is represented independently from enactment and publication.
- The current legal state can be reconstructed at a specified date.
- The 2026 R.7372 “sign” amendment is included and verified.
- All identified 2023 instruments (R.3364, R.3282, R.3283 and R.3281) have been found and assessed or explicitly marked unresolved with evidence of search.
- Section 6A status is supported by a current official commencement search.

### Workstream B — Ontology and legal concept audit

**Deliverables**
- Updated ontology with definitions, relationships, conditions, exceptions, temporal aspects and source anchors.
- A concept-to-provision and concept-to-Lean map.
- A list of ambiguous, disputed or externally defined concepts.

**Acceptance**
- Every statutory defined term and every materially operative legal concept is represented.
- Terms are not broadened or narrowed beyond their statutory definitions without an explicit abstraction note.
- Relationship routes, actors, vulnerable classes, conduct categories, remedies and institutional roles are exhaustive against the current source corpus.
- The ontology distinguishes statutory language from editorial interpretation and modelling vocabulary.

### Workstream C — Complete operative Act semantics

**Deliverables**
- A substantive Lean model for every operative provision in sections 1–22, inserted sections and Schedule.
- Paragraph-level rule mapping.
- Formal representation of duties, powers, prohibitions, entitlements, immunities, conditions, exceptions, procedures, offences and consequences.
- Explicit classification of provisions not suitable for mechanisation.

**Acceptance**
- Every provision has a documented formalisation disposition.
- No operative provision is counted as formalised solely because it appears in allActComponents, subsectionCoverage, wholeActRules or another inventory.
- Descriptive String fields in rule catalogues are not treated as a substitute for predicates, transition relations or typed legal effects.
- The 92 current rule entries are each reviewed, corrected and either linked to formal semantics or expressly classified as descriptive metadata.
- All statutory cross-references resolve to an existing provision or a documented external source.

### Workstream D — Core procedures and remedies

Audit and formalise the entire lifecycle, including as applicable:

- reporting, assistance, risk assessment and referrals;
- application capacity and who may apply on behalf of whom;
- child applications and consent/representation safeguards;
- jurisdiction and transfer/territorial questions;
- interim protection, urgency and prima facie requirements;
- notice, service, return dates and proof of service;
- opposed and unopposed final-order routes;
- order terms, prohibitions, ancillary relief and conditions;
- service, commencement of effect, national enforceability and execution;
- breach, warrants, arrest and notice-to-appear alternatives;
- criminal complaint and prosecution pathways;
- variation, suspension, discharge, rescission, appeal and review;
- costs, legal representation and fee assistance;
- weapons seizure, custody, forfeiture and return;
- safety monitoring and related institutional action; and
- records, privacy, disclosure, publication and reporting.

**Acceptance**
- Every transition has explicit preconditions, actor, effect, temporal condition and any postcondition.
- Invalid transitions are excluded by the model or represented as unlawful/ineffective states.
- Civil and criminal routes remain separate while their statutory interaction is represented.
- Order effectiveness, service, national enforcement and criminal liability are not conflated.
- Time limits use a clearly specified calendar model and correct statutory units.

### Workstream E — Regulations, forms and delegated implementation

**Deliverables**
- Complete, versioned model of all current regulations.
- Field-level schema and validation model for every current prescribed form.
- Formalisation of the 2025 Form 6/Form 6A changes and privacy rule.
- Formalisation of the 2026 definition of “sign”.
- Models or explicit interfaces for the relevant directives, National Instruction and determinations.

**Acceptance**
- Each regulation is mapped paragraph-by-paragraph, including provisos and cross-references.
- Each form field is classified as required, optional, conditional, repeated, confidential, declaration, signature, supporting attachment or other.
- Service/disclosure routing is represented and tested.
- Form 6A data cannot flow to respondent service through any modelled route.
- Electronic signatures and advanced electronic signatures are represented accurately and separately from proof of authenticity and ECT Act compliance.
- Time-dependent tariff/value determinations carry effective dates and source references.

### Workstream F — External statutory interfaces

**Deliverables**
- Audited register of all external dependencies.
- Typed Lean interfaces for dependencies relied upon by local semantics.
- Version/effective-date metadata and assumptions.
- Explicit out-of-scope list with reasons.

**Acceptance**
- All current 24 dependencies are individually reviewed.
- Newly discovered dependencies are added.
- No external legal rule is silently invented or frozen as a timeless constant.
- Local theorems state the assumptions they require from external law.
- Material changes to an external source are discoverable in the source register.

### Workstream G — Schedule and consequential amendments

**Deliverables**
- Paragraph-level audit of the Schedule.
- Corrected models for all four currently registered amendment groups.
- Versioned interfaces for consequential amendments to external legislation.
- Tests for the legal effects relied upon by the Act model.

**Acceptance**
- Every Schedule item is classified and traced.
- Every amendment instruction is checked against the amended enactment and commencement information.
- A list of amendments that cannot be fully modelled locally is explicit and justified.

### Workstream H — Verification and regression suite

**Deliverables**
- Kernel-checked theorem suite.
- Executable examples for representative legal fact patterns.
- Positive and negative tests for each material threshold and route.
- Boundary tests for dates, ages, values, time limits, service, privacy and commencement.
- Traceability checks ensuring every formal rule has a source anchor.

**Acceptance**
- No sorry, admit or unapproved axioms.
- No substantive theorem is vacuous or proves only its own assumption.
- Every major legal route has at least one valid and one invalid example.
- Tests exercise exceptions and boundary conditions, not merely nominal cases.
- The pinned Lean toolchain builds all modules and the executable.
- CI runs source-independent Lean verification on every relevant change.
- Any source-validation scripts are deterministic and produce actionable failure output.

### Workstream I — Documentation and audit trail

**Deliverables**
- This specification as the controlling completion plan.
- A living task/coverage ledger with status, owner/workstream, source, code location, test evidence and blockers.
- Updated README, formalisation guide, source register and ontology.
- A decisions and interpretations log.
- A limitations and unresolved-issues register.
- A completion report with commit and CI evidence.

**Acceptance**
- Documentation describes implementation, not aspiration.
- Status terms have fixed meanings: not started, in progress, implemented, source verified, formally verified, externally reviewed, blocked and not applicable.
- An item cannot be called complete merely because code exists; source verification and verification evidence are recorded separately.
- Each correction is traceable to a source and commit.
- Remaining work is never hidden by aggregate coverage counts.

---

## 5. Traceability architecture

Establish a durable, machine-checkable traceability structure. A suitable minimum record for each statutory rule is:

| Field | Meaning |
|---|---|
| rule_id | Stable unique identifier |
| source_id | Source-register identifier |
| citation | Exact section/regulation/form/paragraph |
| valid_from / valid_to | Legal effective interval |
| source_text_location | File and page/paragraph/line anchor |
| legal_force | Duty, power, prohibition, etc. |
| actor | Statutory actor |
| trigger | Preconditions/facts |
| effect | Legal consequence |
| exceptions | Exceptions and qualifications |
| external_dependencies | Referenced external rules |
| lean_declarations | Exact declarations |
| verification | Theorems/tests |
| status | Source and formalisation status |
| notes | Interpretive caveat or unresolved issue |

Use stable identifiers rather than relying solely on line numbers, which change. Retain exact legal citations alongside identifiers. The traceability system must permit both directions of audit:

1. provision → source → ontology → Lean declarations → tests; and
2. Lean declaration → legal rule → source provision and effective version.

A generated coverage report should identify unmodelled, unanchored, untested, stale and externally dependent rules separately.

---

## 6. Required regression properties and adversarial examples

The exact propositions must follow the verified text, but the verification plan must include, where applicable:

- allegation alone never becomes a finding by implication;
- a prima facie interim threshold is not substituted for the final standard;
- all conjunctive statutory conditions are necessary;
- a discretionary power is not modelled as a duty;
- a mandatory duty is not weakened to a discretion;
- a prohibition cannot be bypassed by a nominally valid transition;
- issue alone is not confused with service or taking effect;
- service without a valid underlying order does not create an order;
- an appeal does not have a suspensive effect unless the statute or a separate court order provides it;
- the child/application route obeys every statutory capacity and safeguard condition;
- jurisdiction and nationwide enforceability remain distinct;
- breach arrest and notice-to-appear routes retain their separate conditions;
- weapon seizure does not imply forfeiture;
- forfeiture and return each require their own statutory grounds and decision;
- a provider notice, disclosure direction, removal direction and provider challenge are distinct events;
- deadlines are checked at exact boundaries and with the correct calendar arithmetic;
- confidentiality and Form 6A non-service are preserved across every relevant data flow;
- electronic document status is not treated as proof of authenticity;
- electronic signature classification follows the current regulation and ECT Act reference;
- a later amendment changes the model only from its correct effective date;
- a provision not yet commenced cannot be applied as though in force;
- a superseded form or instrument cannot silently be selected as current; and
- external-law assumptions are explicit and cannot be derived from an unrelated local fact.

For each material theorem, include a counterexample or invalid example demonstrating why a tempting but incorrect generalisation fails. Examples must not be represented as judicial predictions or legal advice.

---

## 7. Work ordering and completion gates

Work should proceed in dependency order, with documentation updated continuously. Do not stop for piecemeal user testing or report routine intermediate changes.

### Gate 0 — Repository and claims audit
- Confirm current default-branch head, CI and repository tree.
- Inventory all files, declarations, sources, generated artefacts and documentation claims.
- Identify duplicated, stale, unreferenced or misleading content.
- Create the living coverage ledger.

### Gate 1 — Source currency and provenance
- Find and verify current official primary instruments.
- Reconcile amendments, commencement and forms.
- Correct the source corpus and preserve provenance.

### Gate 2 — Provision and ontology audit
- Complete the provision-level legal inventory.
- Correct definitions, actors, categories, relationships and dependencies.
- Resolve or explicitly record interpretive uncertainty.

### Gate 3 — Semantic implementation
- Replace placeholders and weak abstractions.
- Implement substantive rules and transitions in dependency order.
- Formalise delegated and external interfaces.

### Gate 4 — Verification
- Add positive, negative, boundary and adversarial properties.
- Prove substantive invariants.
- Remove vacuous proofs and unapproved trust assumptions.
- Run the complete pinned-toolchain build and executable.

### Gate 5 — Documentation and final audit
- Reconcile README and all documentation with the actual model.
- Generate traceability and coverage reports.
- Re-run source freshness and formal verification checks.
- Publish a final completion report listing completed, partially completed, blocked and explicitly out-of-scope items.

A gate may be marked passed only when its acceptance criteria are evidenced in the repository. A later gate must not conceal a failed earlier gate.

---

## 8. Definition of done

The project may be described as **complete** only when all of the following are true:

1. The source corpus is current to a stated date and supported by authoritative sources, with all exceptions disclosed.
2. All amendments, commencement provisions, forms and in-scope delegated instruments have been reconciled.
3. Every provision has a documented disposition and exact traceability.
4. Every operative provision is implemented with substantive semantics or is explicitly justified as non-mechanisable/out of scope; no inventory-only entry is counted as formalised.
5. All known tautologies and placeholders have been corrected, removed or justified as genuine legal tautologies with source evidence.
6. The child application, national enforceability, relationship routes and electronic-original/signature rules are substantively modelled.
7. Forms have current field-level schemas and correct privacy/service behaviour.
8. External dependencies and Schedule amendments are audited and versioned.
9. The theorem and test suite is non-vacuous, covers positive and negative paths, and has no unapproved axioms or proof holes.
10. The README, ontology, formalisation guide and status ledger make no claims stronger than the implementation and evidence.
11. The full build, executable checks and CI pass on the final commit.
12. The final report identifies the commit, CI run, source verification date, coverage totals by semantic status, and every remaining limitation.

If one or more criteria cannot be satisfied, the repository must report **partially complete** and identify the precise blocker. A large rule count, a green CI run or a fully populated index must never be used as a substitute for these conditions.

## 9. Legal interpretation, review and responsible use

This repository is a formalisation project, not a legal advice system. Lean verifies consequences of the definitions and assumptions supplied to it. It does not establish that those definitions faithfully express South African law.

For each non-obvious interpretive choice:
- quote or precisely identify the source provision;
- record competing plausible readings where material;
- explain the selected abstraction and why it is justified;
- identify the legal reviewer or review status if available;
- add tests that would expose a change in interpretation; and
- avoid presenting an unreviewed interpretation as settled law.

Do not manufacture certainty where the source is ambiguous, conflicting, incomplete or unavailable. Mark the issue, preserve the evidence and isolate the assumption so that a later correction does not require redesigning unrelated modules.

## 10. Initial mandatory task ledger

The following items must be entered into the living ledger at commencement. The list is deliberately explicit; additional findings discovered during the audit must be appended.

| ID | Priority | Task | Minimum evidence for closure |
|---|---|---|---|
| SRC-001 | Critical | Refresh and verify the Act consolidation beyond 3 April 2024 | **PARTIAL** — five-amendment chronology and official-source audit refreshed through 19 Dec 2026; paragraph-level redline against each amending Act remains open |
| SRC-002 | Critical | Verify all amendments and commencement, especially section 6A | **PARTIAL** — s 6A bounded official index/Gazette search through 19 Dec 2026; no later proclamation located, but no proof of absence outside searched sources |
| REG-001 | Critical | Add and formalise R.7372 (17 April 2026), definition of “sign” | **COMPLETED 19 Dec 2026** — official Gazette, model, traceability and affixing/appending regression; full source audit in source/r3289-regulations-full-formalisation.md |
| REG-002 | High | Locate and assess R.3364 / revised National Instruction 7 | **PARTIAL** — official V04.00 source/version verified; selected topic 6–21 clusters modelled and CI-verified; complete 57-page paragraph model and three discrepancies remain open |
| REG-003 | High | Locate and assess R.3282 / section 18A directives | **PARTIAL** — nine directives modelled; section 18A(2) prior parliamentary-submission evidence/date unresolved |
| REG-004 | High | Locate and assess R.3283 / weapon-value determination | **PARTIAL** — source and threshold model registered; later revision/effective-date currency check remains open |
| REG-005 | High | Locate and assess R.3281 / ECSP tariff determination | **PARTIAL** — three R150 tariff categories modelled; later tariff changes and effective-date/currency check remain open |
| REG-006 | Critical | Locate, verify and formalise section 18B directives for all five departments; distinguish approved drafts from instruments submitted to Parliament, gazetted and in force | **BLOCKED/PARTIAL** — no final published set located in bounded official search; obtain each signed directive and its submission/Gazette evidence before modelling |
| REG-007 | High | Audit section 19A reports to Parliament for late directives/regulations and any subsequent reporting intervals | Official parliamentary reports and instrument-specific compliance status |
| FORM-001 | Critical | Complete current field-level schemas for Forms 1–42 and Form 6A | **PARTIAL** — all Forms 1–42 inventoried; Form 6A has 53-field applicability/privacy/fixed-row model; exact datatypes, requiredness, validation and scenarios remain open |
| FORM-002 | Critical | Verify Form 6/Form 6A 2025 amendment and privacy/non-service behaviour | **PARTIAL** — R.5966 source, separate 53-field Form 6A model and no-service predicate exist; end-to-end data-flow isolation remains open |
| SEM-001 | Critical | Replace child-application consent placeholder | **COMPLETED** — source-grounded capacity routes and regression proofs; see Model.lean and Verification.lean |
| SEM-002 | Critical | Replace nationwide enforceability placeholder | **COMPLETED** — issued-order effect separated from jurisdiction and service; see Model.lean and Verification.lean |
| SEM-003 | Critical | Replace relationship-route tautology | **COMPLETED** — explicit statutory route list and evidence conditions; see Definitions.lean and Verification.lean |
| SEM-004 | Critical | Replace electronic-original tautology | **COMPLETED** — regulation 1 origin classes and R.7372 sign model; provenance/authenticity remain separate |
| SEM-005 | Critical | Audit every True, trivial, axiom, proof hole and vacuous theorem | Automated search report and reviewed disposition |
| ACT-001 | Critical | Convert the 92 descriptive rule records into traceable substantive semantics or classify them accurately | Rule-by-rule mapping and coverage report |
| ACT-002 | Critical | Audit every subsection/paragraph, proviso and exception | Provision-level disposition ledger |
| ACT-003 | High | Audit and implement all Schedule amendment groups | Paragraph-level traceability and external-effect assessment |
| ACT-004 | Critical | Complete paragraph-level amendment redlines and transitional/savings analysis for Acts 55/2003, 31/2008, 1/2011, 14/2021 and 15/2023 | The 2021 Act now has a 26-section/30-target map in AmendmentChronology.lean and source/act14-2021-provision-amendment-map.md; full deleted/inserted text redlines and savings analysis for all five Acts remain open |
| DEF-001 | High | Complete section 1 definition coverage and crosswalk | **PARTIAL** — all 52 defined-term identities in the working consolidated text have Lean anchors; incorporated enactment versions/effective intervals and cross-section usage remain open (source/section-1-definitions-coverage-matrix.md) |
| EXT-001 | High | Audit the existing 25 external statutory dependencies | **PARTIAL** — 25 unique typed dependency identities, bases, candidate anchors and version-status flags now exist; 24 current/potentially current enactments still lack verified effective intervals and complete provision-level semantics |
| ONT-001 | High | Audit ontology completeness and fidelity | Updated concept map and provision crosswalk |
| PROC-001 | High | Verify every procedure, remedy, threshold, deadline and legal consequence | Transition model and adversarial tests |
| SAN-001 | High | Recheck penalty profiles and dangerous-weapon consequences against current law | Source-cited schedule of penalties and tests |
| TRACE-001 | Critical | Establish bidirectional source-to-Lean traceability | Machine-checkable traceability records/report |
| VERIFY-001 | Critical | Establish substantive positive, negative, boundary and counterexample suite | Kernel-checked proofs and executable regression results |
| DOC-001 | Critical | Correct README and docs that overstate semantic completeness | **PARTIAL** — README execution map and multiple overclaim corrections made; full repository-wide claim audit remains open |
| DOC-002 | High | Maintain decisions, limitations, source search and completion logs | Version-controlled audit trail |
| CI-001 | High | Ensure CI checks the complete Lean build and executable, and any deterministic traceability checks | Green final workflow with recorded run ID |

**Priority meanings:** Critical = blocks any claim of legal/formal completeness; High = required for the intended complete scope; Medium = required where the source audit shows material relevance; Low = quality improvement that does not alter legal coverage. Priority may be raised when source verification shows a greater legal effect.

---

## 11. Initial official-source leads

These are starting points, not a closed source list. Verify the current availability, authenticity and content of every link when performing the work.

- Domestic Violence Regulations, 2022, R.3289, Government Gazette 48428 (14 April 2023):  
  https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf
- Amendment R.5966, Government Gazette 52228 (7 March 2025):  
  https://www.justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf
- Amendment R.7372, Government Gazette 54519 (17 April 2026):  
  https://www.gov.za/sites/default/files/gcis_document/202604/54519rg11932gon7372.pdf
- Official notice page for R.7372:  
  https://www.gov.za/documents/notices/domestic-violence-act-domestic-violence-regulations-2022-amendment-17-apr-2026
- Proclamation 117 of 2023 (commencement):  
  https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571proc117-DVAA-Commencement.pdf
- Department of Justice domestic violence legislation and prescribed forms landing pages must also be checked for replacements and later notices.

The official source leads above do not establish that no later instrument exists. Currency verification is a recurring obligation.

---

## 12. Reporting format for final completion

The final repository completion report must contain:

1. **Result:** complete / partially complete / blocked, with a concise reason.
2. **Baseline and final commit:** exact commit hashes.
3. **Source currency:** last checked date, instruments verified and unresolved sources.
4. **Coverage:** counts separated into source-verified, semantically implemented, formally verified, externally dependent, unresolved and not applicable.
5. **Substantive corrections:** legal/source errors and model weaknesses corrected.
6. **Formal verification:** Lean version, build result, theorem/test categories and CI run URL.
7. **Residual issues:** every known outstanding item, owner/action needed and impact.
8. **Trust boundary:** external assumptions, open-textured standards and legal-review limitations.
9. **Documentation:** links to the source register, traceability report, task ledger and decision log.

Do not report a single headline percentage unless its denominator and status categories are defined and reproducible.

---

## 13. Maintenance after completion

The source register and audit are not one-off artefacts. On every discovered amendment, commencement notice, regulation, prescribed form, directive, tariff or relevant external-law change:

1. add the source and its effective date;
2. determine the affected legal provisions and historical intervals;
3. update the source conversion and ontology;
4. update the Lean semantics and interfaces;
5. add regression tests for the changed rule and unaffected invariants;
6. update traceability and public documentation; and
7. record the verification date and CI evidence.

At minimum, perform a scheduled source-currency review and a review before any release or use of the model in a public-facing legal-information workflow.

---

**Controlling instruction:** Execute this specification as a single coherent completion programme. Keep the task ledger and documentation current as work proceeds. Do not substitute progress narration, inventory growth or green CI for substantive completion. Report to the repository maintainer only when a meaningful milestone is complete or when a genuine blocker requires a decision.
