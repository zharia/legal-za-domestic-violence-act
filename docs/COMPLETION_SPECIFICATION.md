> **ACT-ONLY SUPERSESSION NOTICE — 27 DECEMBER 2026:** This specification is governed by `docs/DVA_SCOPE_MANDATE.md`. Any later paragraph in this historical specification that calls for regulations, forms, directives, National Instructions, proclamations, external statutes or case law is superseded and is not an acceptance criterion. The target is exclusively Act 116 of 1998 and the provisions of amending Acts that amend Act 116. The current execution sequence is: (1) isolate an Act-only Lean import/build path, (2) reconcile the permitted Act/amending-Act text, (3) complete provision-level DVA semantics and Schedule coverage, and (4) verify traceability and exact-head CI. The legacy A–F plan and its C/D/E tracks must not be followed.

---

> **ABSOLUTE SCOPE OVERRIDE — 27 DECEMBER 2026:** This specification is subordinate to [the binding DVA Scope Mandate](DVA_SCOPE_MANDATE.md). The only permitted legal subject is the text of South Africa's Domestic Violence Act 116 of 1998 and the provisions of amending Acts that amend that Act. Regulations, forms, directives, Legal Aid rules/manuals, National Instructions, other statutes, case law, policy, guidance, commentary and inferred obligations are excluded. Any contrary workstream or acceptance criterion below is superseded and must be removed or quarantined. No external source may be used to supply substantive DVA propositions. Where permitted text does not establish a fact, record it as unresolved.

---

# Completion specification: Domestic Violence Act formalisation

**Status:** Authoritative work specification; implementation not yet complete  
**Scope:** Review, audit, correct, complete and document the repository's statutory source corpus, ontology and Lean 4 formalisation  
**Target:** South African Domestic Violence Act 116 of 1998 and provisions of amending Acts that amend Act 116; no other legal material  
**Repository baseline audited:** main at 25b1c8d38193cabd557ded7a1305af917abaede4 (19 December 2026)  
**Governing principle:** Legal coverage is not established by an inventory entry, a descriptive rule catalogue, a successful build, or a theorem that merely proves a placeholder. Completion requires traceable, source-grounded semantics and an explicit account of what remains outside the model.

---

## Scope lock and priority of work

This specification is governed by the repository's mandatory [AGENTS.md scope lock](../AGENTS.md#scope-lock--mandatory-not-optional) and the current Act-only source mandate. The legal subject is the current operative **Domestic Violence Act 116 of 1998** and only those provisions of amending Acts that amend it. Regulations, forms, directives, National Instructions, other statutes, case law, policies, commentary and inferred obligations are excluded. External references in the DVA remain uninterpreted symbols where needed to preserve the Act's own wording.

### Current gate disposition — 2 January 2027

- **A1 — principal Act source evidence:** technical source-evidence closure was recorded on 1 January 2027. The 35-component / 49-operation provision-version register, targeted Gazette page-image coverage and discrepancy dispositions are recorded. Independent qualified legal review remains a separate external gate.
- **A2 — amendment chronology/version indexing:** complete within the identified five-amending-Act corpus. The permitted-text interval register records dates only where the Acts themselves provide them; other proclamation-dependent or unstated intervals remain unresolved.
- **A3 — commencement:** s 6A (U-055) and other effective intervals not established by the permitted Act/amending-Act text remain unresolved. This is a documented source-boundary limitation, not authority to search or import excluded proclamations.
- **A5 — definitions:** all 52 candidates are inventoried; 50/52 per-occurrence dispositions are accepted. U-078 (harassment) and U-083 (close relationship) remain open for qualified legal interpretation; both candidate readings are represented. The 72/72 prescribed-use sites are inventoried and operationally joined.
- **Bounded semantic/source evidence:** section 1 detailed semantic tranche 184/184; whole-Act unit-level evidence 720/720; section 1 structural mapping 185/185; ActRule inventory 93/93; DVA-only active-core module reachability 201/201 (199 direct core imports plus two transitive dependencies).
- **Batch 16A:** actor/protected-person continuity is accepted as a bounded technical package. U-177's same-actor/separate-actor legal interpretation remains explicit; both arrangements are represented.
- **Batch 16B:** order/court/proceeding continuity is accepted as a bounded technical package. U-076's s 15 cross-reference anomaly and U-055 commencement holds remain explicit.
- **Batch 16C:** incident/communication/evidence chronology is accepted as a bounded technical package. U-078/U-083 and U-157 consumer-edge/reverse-declaration holds remain explicit.
- **Batch 16D:** statutory alternatives and conditionality are accepted across 11 high-risk route families; exact-head full CI [53349767155](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53349767155) passed.
- **Global assurance:** Batch 16E–16F remains 0/2 accepted. U-157/Batch16E residual concerns per-occurrence consumer-edge completeness, semantic non-vacuity, actual declaration/field consumption, disconnected/redundant facts and reverse-use traceability. The 720/720 unit-evidence and 201/201 reachability results do not prove that global property.
- **External acceptance:** independent qualified South African legal review remains outstanding and cannot be replaced by Lean compilation or CI.

### Required execution order from this checkpoint

1. Preserve A1/A2 and the accepted bounded evidence denominators; do not recreate completed source collations or unit inventories without a specific newly identified defect.
2. Keep A3 commencement/effective-interval questions explicitly unresolved where the permitted texts do not supply a date.
3. Complete U-157/Batch16E per-occurrence consumer/proof/test/reverse-declaration closure and semantic-vacuity/unused-fact review across all 201 reachable DVA-only modules; establish the unique use-site/consumer-edge denominator.
4. Complete Batch 16F correction, active-core projection, regression and final forward/reverse traceability acceptance. Focused U-158–U-246 corrections do not substitute for package-level acceptance.
5. Obtain qualified interpretations for U-078, U-083, U-056, U-076, U-096, U-177 and U-299; preserve alternatives until determined.
6. Obtain independent qualified South African legal review.
7. Reconcile documentation and verify exact-HEAD CI before any completion claim.

The former 19 December 2026 A1–A3 execution queue below is historical planning evidence and is superseded by the dated gate dispositions above. It must not reopen completed A1/A2 work or import excluded commencement instruments.

Every implementation task must identify its DVA provision anchor or cross-cutting acceptance control. A checklist item may not be displaced by a convenient adjacent task. If blocked, record the exact missing permitted evidence and proceed with the next independent in-scope item. Preserve historical progress records; do not rewrite them as if later evidence existed at the earlier date.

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