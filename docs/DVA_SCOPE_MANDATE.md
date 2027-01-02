# Binding project mandate — South African Domestic Violence Act only

**Effective:** 27 December 2026  
**Authority:** Explicit user instruction. This mandate overrides conflicting repository documentation, checklists, source manifests, prior milestones, code, tests and historical work descriptions.

## 1. Sole subject

"DVA" means **the Domestic Violence Act 116 of 1998 of South Africa, including amendments to that Act**.

The permitted legal corpus is limited to:
- the enacted text of Act 116 of 1998, including its Schedule; and
- provisions of an amending Act only insofar as they amend, insert, substitute, delete, repeal, save, transition or otherwise expressly alter Act 116 of 1998, including the amending Act's own commencement provision insofar as it governs that DVA amendment.

An amending Act's collateral amendments to other statutes are not part of this project.



## 1A. Current-law-only delivery clarification — 30 December 2026

The deliverable is the **single current operative text of Act 116 of 1998, as amended and updated**, not a historical statute-version library. Do not build, extend or present parallel formal models of repealed, superseded or pre-amendment wording as a project objective. Do not undertake a historical version reconstruction, historical chronology, or provision-by-provision history project.

Amending-Act text may be consulted only to establish the wording and legal effect of the amendment that produces the current Act. Keep only the minimum amendment provenance needed to demonstrate why the current wording is the wording being formalised. Where a commencement or transitional question affects whether a provision belongs to the current operative text and cannot be resolved from the permitted statutory texts, mark that specific provision or interval unresolved; do not fill it from excluded instruments.

Existing version-aware code is not automatically accepted as current-law semantics. Audit each such construct against the current Act: retain only distinctions that are necessary to represent a present operative rule or an unresolved commencement boundary; remove historical alternatives from the active completion target when they have no bearing on the current law. Preserve repository history, but do not count historical-version modelling as completion progress.

The completion denominator is the current Act's operative units: Preamble, definitions and interpretation, sections 2–22, and the Schedule, subject to express repeal, commencement and unresolved-status qualifications established by the permitted statutory text. The objective is complete current-text coverage, semantic fidelity, source traceability and exact-head verification.



## 1B. External operational evidence is not an acceptance gate — 2 January 2027

The DVA may define a term by reference to an external office, instrument, repository, directive, professional status or other statutory concept. The formalisation must preserve the DVA's own condition as an opaque proposition where the permitted DVA text does not supply its content. It must not import the external source or assert the proposition true.

For “capture”, the model may represent the DVA-qualified integrated electronic repository and the s 6A(3)(i) directive-provided manner and format as opaque inputs. Actual establishment, publication, content, appointment, availability or operational performance of those referenced arrangements are not acceptance prerequisites and must not be added to the Act-only completion denominator.

This does not erase a statutory commencement question. Where the permitted Act/amending-Act text does not establish whether or when a provision commenced, retain a provision-specific unresolved commencement boundary. Do not infer a date or operational fact. An unresolved boundary is documented honestly; it does not authorise importing excluded evidence or indefinitely blocking independent Act-only formalisation work.


## 2. Excluded material

Nothing outside that permitted corpus may be treated as a source of DVA law or formalised as DVA content. This expressly excludes:
- every other Act or statute;
- regulations under the DVA, including the Domestic Violence Regulations, 2022;
- prescribed forms, directives, tariffs, determinations, National Instructions, manuals, policies, protocols and administrative procedures;
- case law, judgments, legal commentary, textbooks, guidance, explanatory booklets, FAQs, websites and secondary summaries;
- external legal doctrines or definitions; and
- inferred duties, assumed powers, best practices, recommendations, policy additions or any proposition not stated in the DVA or its amendments.

The DVA's reference to an external statute, instrument, authority, standard or concept does not import that source into the project. At most, retain the literal cross-reference as an uninterpreted external symbol where necessary to represent the DVA's own text. Do not explain, define, expand or formalise the external material.

A commencement proclamation or other instrument that is not itself an amendment to Act 116 is not a permitted substantive source. Where the commencement date of a DVA amendment cannot be established from the permitted Act/amending-Act text, record the effective date as unresolved under this scope restriction. Do not import the external instrument.

## 3. Mandatory proposition test

Every declaration, predicate, test, rule, source note and documentation claim must identify:
1. the exact Act 116 section, subsection, paragraph, proviso, item or Schedule entry represented;
2. the exact amending-Act provision, if the text was changed; and
3. the complete grounding for every substantive element in that permitted text.

If a proposition cannot pass this test, it is out of scope. Do not implement it or count it as DVA progress. Existing out-of-scope code and documentation must be removed from the DVA completion path or explicitly quarantined as legacy/external material. A prior implementation or green CI run does not make it in scope.

## 4. What may be formalised

Formalise only the propositions actually stated by the DVA and its amendments: definitions, actors, relationships, duties, powers, rights, prohibitions, conditions, exceptions, discretions, procedures stated in the Act, offences, penalties, remedies, transitional and savings provisions, repeals, Schedule content and amendment/version effects. Preserve statutory actors, modality, triggers, conditions, exceptions and consequences. Do not add conditions or requirements for completeness, plausibility, auditability or desirability.

## 5. Immediate operating consequences

- Freeze all regulation, form, directive, Legal Aid, National Instruction, external-statute and case-law work. No further expansion is authorised.
- Exclude all such work from the DVA formalisation denominator and progress reporting.
- Audit existing modules, imports, dependencies, source files, checklists, ledgers, README entries and CI inventory for scope violations. Remove or isolate violations from the Act-only completion path; preserve the historical record without representing the work as DVA formalisation.
- Rewrite any completion criterion that requires material outside the permitted corpus.
- Every new task must cite an exact DVA provision or be a cross-cutting verification/documentation control necessary solely to ensure faithful formalisation of the Act.
- When permitted text is ambiguous or insufficient, record the unresolved issue. Never fill the gap from external law, commentary, case law, practice or inference.

## 6. Completion test

The sole completion question is:

**Has the text of the South African Domestic Violence Act 116 of 1998, including every amendment to that Act, been faithfully and completely formalised?**

No regulation, form, directive, external statute, case, policy, manual, operational procedure or general legal context is part of that question.

## 7. Correction record

This mandate was added after the repository was found to contain extensive Legal Aid Regulations/Manual modelling, DVA regulation/form/directive work, National Instruction work and external-statute dependencies. Those are not authorised by the user's clarified scope.

**Correction record — 29 December 2026:** the active Lake boundary has been inspected. `lakefile.lean` declares only `DVAActOnly`, `DomesticViolenceActCore` and the `dvaFormalisation` executable; `DomesticViolenceActCore.lean` imports DVA-only modules and explicitly excludes the legacy `DomesticViolence` aggregate. The legacy `DomesticViolence/` tree and root `DomesticViolence.lean` now have explicit quarantine notices and are not part of the active build/import path. The optional `assistant/` corpus and `ontology/` tree are separately labelled as historical/independent work and excluded from DVA completion accounting. The active DVA-only cross-reference modules reviewed for older-person, health-care personnel, peace-officer, weapon, court and clerk definitions preserve external qualifications as opaque inputs. The DVA-only Schedule module represents only the DVA's literal Schedule instructions and not the external target Acts. `source/dva-provision-version-interval-register.md` and `DVAActOnly/AmendmentChronology.lean` use permitted-text commencement treatment; proclamation-required dates remain unresolved except s 19A's publication date expressly stated in Act 14 s 28(2). Four active-module comments were corrected to remove proclamation-derived commencement claims. The scope quarantine register and unresolved-issues reclassification are in `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md` and `docs/UNRESOLVED_ISSUES.md`. Historical source notes and public/assistant material still require the file-by-file quarantine/reconciliation listed in that register; this correction does not claim that every legacy document has already been amended.


**CI/build enforcement — 29 December 2026:** `scripts/check-dva-only-import-boundary.sh` now rejects imports from the legacy `DomesticViolence` tree in active entry points, rejects a legacy Lake library declaration, restricts active-core imports to DVAActOnly/Lean namespaces, and rejects proclamation-derived commencement dates or named commencement proclamations in active `DVAActOnly` code. The Lean workflow now triggers only for active DVA-only Lean files, the core entry points, source/docs, Lake configuration and this boundary script; changes under the quarantined legacy `DomesticViolence/`, `assistant/` and `ontology/` trees no longer trigger DVA formalisation CI. `make check-scope` runs the same local check. Exact-head full CI [52545723283](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52545723283) passed at code head `6bf8afa90ef76ff550feeb6106fa7703207ae90c`, including the new import/commencement boundary check.


**Source-ledger reconciliation — 29 December 2026:** the A1 master ledger and Gazette page-image register now state the proportionate collation standard and no longer require a blanket character-by-character redline. The original-Act and primary-amendment chronology records explicitly treat proclamation-derived commencement dates as unresolved. The dedicated permitted-text interval register remains controlling. The exact-gazette, amendment-audit, retained-text and historical-lineage source notes have been given scope-correction banners so their historical proclamation references cannot be used as active legal authority. U-053 is closed from the enacted DVA text; U-052 (external FCA/CPA rules) and U-054 (proclamation metadata) are quarantined. Actual directives, reports, forms, National Instructions and delegated-instrument evidence have been reclassified out of the DVA completion denominator.


**Clarification recorded 30 December 2026:** the user's current instruction narrows the delivery target to the current amended Act. Historical versions are not a deliverable. Amendment provenance is retained only to substantiate the current wording; historical versions and historical chronology are excluded from the completion denominator.
