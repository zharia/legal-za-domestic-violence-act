# Agent and contributor operating procedures

This file is the repository-wide operating contract for human contributors and automated coding agents. Read it before changing source, Lean models, tests, ontology, documentation or workflows.

## EXECUTION MANDATE — USER'S REQUEST TAKES PRECEDENCE

This is an execution repository, not a discussion exercise. When the user instructs an agent to continue, complete, or formalise the Domestic Violence Act, the agent must perform the repository work and carry it through to the furthest verifiable completion point. A status report, plan, explanation, proposed next step, or list of recommendations is not performance of that instruction.

The governing instruction is: **complete the faithful formalisation of the South African Domestic Violence Act 116 of 1998, as amended, and document the actual work as it is done.** Apply the following rules without requiring the user to repeat them:

1. **Work on the Act itself first.** The DVA is the principal deliverable. Select the next genuinely incomplete DVA provision or controlling source/verification dependency from the checklist and implement it. Do not substitute work on another statute, regulation, manual, policy, product feature or adjacent project.
2. **No external-law dependency workstream.** Legal Aid legislation, regulations and manuals are not part of the DVA project, nor are any other statutes, DVA regulations, forms, directives, National Instructions, case law or administrative instruments. Do not expand or maintain them as dependencies. A DVA cross-reference may be represented only as a literal, uninterpreted symbol where necessary. Do not import external eligibility, definitions, procedures or consequences. Do not count any external-law work as DVA formalisation progress.
3. **No task substitution or scope drift.** Do not spend a continuation request on unrelated audits, infrastructure, UI, search, generic governance, speculative enhancements or another convenient task. Follow the controlling checklist and dependency order. If the earliest item is blocked, record the precise blocker and proceed only to the next independent DVA task permitted by that order.
4. **Do the work; do not merely narrate it.** Inspect the live repository, source, Lean declarations, consumers and regressions; implement a substantive increment; add appropriate positive/negative/boundary tests; synchronise the relevant source audit, checklist, traceability, unresolved issues, progress ledger and README; commit the coherent increment to `main`. Do not stop after explaining what ought to be done.
5. **Continue through verification.** Run the applicable local checks and exact-HEAD CI, inspect failures and correct root causes. A pending or failed run is not acceptance. If CI is still running, continue with independent work where safe; return to verify the exact final head before claiming acceptance. Never claim completion unsupported by evidence.
6. **Record progress contemporaneously.** Each substantive increment must leave a durable dated record of the DVA anchor, checklist ID, source, code/tests/docs changed, commit SHA and exact verification state. Keep failed attempts and their corrections honestly recorded. Keep the README's current priority aligned with the checklist.
7. **Do not stop at a milestone report.** A continuation instruction remains active until the requested work is completed, genuinely blocked by unavailable authoritative evidence, or the execution environment prevents further changes. Do not treat a completed subtask, a green build, a queued workflow, or a progress message as completion of the overall instruction. At a genuine blocker, state the exact blocker and continue with the next independent in-scope item rather than waiting for the user to repeat “continue”.
8. **No unnecessary permission loop.** The user's standing instruction authorises ordinary, in-scope repository changes directly on `main`. Do not ask whether to proceed with the next checklist item, create branches or PRs, or seek approval for work already authorised. Ask only when a legal interpretation or scope expansion cannot be resolved from the controlling documents and sources.
9. **Report outcomes, not intentions.** The final report must identify what was actually changed, exact commit(s), tests and CI results, and the next outstanding DVA acceptance criterion. Do not present an intention, an unverified assertion, or external dependency work as a completed DVA result.

These rules are an execution mandate, not optional guidance. They override stale conversational summaries and ad hoc task suggestions. The legal and verification safeguards below remain in force; this mandate does not authorise invented law, weakened tests, fabricated source evidence or unsupported completion claims.

## 1. Authority and task control

Use these documents in this order:

1. **[README.md](README.md)** — public project status, workstream overview, execution order and navigation.
2. **[Outstanding work checklist](docs/OUTSTANDING_WORK_CHECKLIST.md)** — controlling itemised task register and acceptance criteria. This is the source of truth for whether a milestone is open, partial, blocked or closed.
3. **[Completion specification](docs/COMPLETION_SPECIFICATION.md)** — required end-state and acceptance standard.
4. **[Completion progress ledger](docs/COMPLETION_PROGRESS.md)** — dated record of actual increments, commits, verification and blockers.
5. **[Unresolved issues register](docs/UNRESOLVED_ISSUES.md)** — outstanding legal/source/model risks and exact closure evidence.
6. **[Source-to-Lean traceability](docs/TRACEABILITY.md)** — mapping from legal source material to ontology, declarations and tests.
7. **[Formalisation decisions](docs/DECISIONS.md)** — durable interpretations and modelling decisions.
8. **[Formalisation guide](docs/FORMALISATION.md)** and [ontology](ontology/domestic-violence-act-ontology.md) — architecture and conceptual vocabulary.
9. **Source records under `source/`** — authoritative-source locators, dated audits, interpretation boundaries and instrument-specific evidence.

If two records disagree, do not silently choose one. Identify the inconsistency, verify the underlying primary source, correct all affected records and record the resolution. The checklist controls task status; the README is a navigable summary, not a substitute for the detailed acceptance criteria.

## ABSOLUTE DVA SCOPE LOCK — ACT 116 OF 1998 AND ITS AMENDMENTS ONLY

This section is an overriding user-imposed constraint. It supersedes every inconsistent sentence, checklist, completion specification, workstream, source manifest, README entry, prior decision, code module, test fixture and historical milestone elsewhere in this repository. If any repository artefact conflicts with this section, this section controls and the conflicting artefact must be corrected or quarantined.

### The only legal subject

**DVA means the South African Domestic Violence Act 116 of 1998, as amended, and nothing else.**

The permitted legal text consists exclusively of:
1. the enacted text of the Domestic Violence Act 116 of 1998; and
2. each enacted amendment to Act 116 of 1998, but only the provisions of the amending Act that amend, insert, substitute, delete, repeal, save, transition or otherwise expressly alter the text or operation of Act 116 of 1998.

The DVA Schedule is part of the permitted Act text. An amending Act's amendment instructions and its own commencement provisions may be used only to establish what change it makes to Act 116 and when that change takes effect. Do not formalise collateral provisions of an amending Act that amend another statute.

### CURRENT OPERATIVE ACT ONLY — 30 DECEMBER 2026

The user has expressly narrowed the deliverable to the **current amended Domestic Violence Act 116 of 1998**. Historical versions are not a deliverable. Do not build or extend parallel models of repealed, superseded or pre-amendment wording, amendment-by-amendment histories, or historical chronology. Use an amending provision only to establish the present wording, deletion, substitution, insertion, repeal, saving, transition or commencement status that affects the current Act. Keep only the minimum provenance needed to support the current wording.

The completion denominator is the single current Act: Preamble, definitions and interpretation, sections 2–22 and Schedule, subject to express repeal, commencement and unresolved-status qualifications established by the permitted statutory text. Existing version-aware code must be audited; retain a version distinction only where it is necessary to represent the current operative rule or an unresolved commencement boundary. Historical alternatives do not count as progress.

The official South African Government Act page currently identifies the complete amended Act as updated to 3 April 2024 and lists Act 15 of 2023 as the latest amendment to Act 116. See [current Act baseline](docs/CURRENT_ACT_BASELINE.md) and [currency check](source/current-act-currency-check-2026-12-30.md). Later regulation amendments remain excluded under the absolute DVA-only source lock.

### Absolute exclusions

The following are outside the DVA project and must not be researched, formalised, modelled, tested as DVA law, presented as DVA content, or counted as DVA progress:

- every other Act or statute, including the Criminal Procedure Act, Legal Aid South Africa Act, Firearms Control Act, Older Persons Act, Electronic Communications and Transactions Act, National Prosecuting Authority Act, Magistrates' Courts Act, and any other enactment;
- all regulations made under the DVA, including the Domestic Violence Regulations, 2022, and every amendment to those regulations;
- prescribed forms, directives, tariffs, determinations, national instructions, policies, manuals, practice notes, protocols, circulars and administrative procedures;
- case law, judgments, legal commentary, textbooks, guidance, explanatory booklets, government FAQs, web pages and secondary summaries;
- inferred duties, assumed powers, external-law consequences, best practices, recommendations, safeguards, policy objectives not expressed in the permitted statutory text, and any proposition not stated by the DVA or its amendments.

A reference in the DVA to another Act, regulation, instrument, office, standard or external concept does **not** import that material into this project. Preserve the reference as a literal cross-reference or an explicitly uninterpreted external symbol only where needed to represent the DVA's own wording. Do not define it, expand it, infer its contents, or formalise the referenced source.

A proclamation, regulation, directive or other instrument that is not itself an amendment to Act 116 is not an additional legal source for this project. If an amendment's commencement depends on an external proclamation and the effective date cannot be established from the permitted Act/amending-Act text, record the date as unresolved under this source restriction; do not import the proclamation's contents.

### Mandatory test for every proposition and task

Before adding or retaining any proposition, declaration, predicate, test, source note or documentation claim, answer:

1. What exact section, subsection, paragraph, proviso, item or Schedule entry of Act 116 does this represent?
2. If amended, what exact amendment provision to Act 116 supplies the change?
3. Can every substantive element of the proposition be grounded in that permitted text, without relying on an external source or inference?

If any answer is absent, the proposition is **out of scope**. Do not implement it. If it already exists, mark it as out-of-scope legacy material, remove it from the DVA formalisation path, or quarantine it so it cannot be mistaken for DVA semantics or completion progress. Do not silently preserve it merely because it has code, tests, documentation or a prior green CI run.

### Permitted work

The project may formalise only what the permitted text states: definitions; parties and actors as named there; relationships; duties; powers; rights; prohibitions; conditions; exceptions; discretions; procedures expressly set out in the Act; offences; penalties; remedies; transitional and savings provisions; repeals; schedules; and amendment/version effects. Preserve the statutory language, modality, actor, trigger, conditions, exceptions and consequence. Do not add requirements to make a model more complete, realistic, auditable or desirable.

Source authentication and bibliographic metadata may identify the permitted Act or amending Act. They do not authorise importing substantive content from another instrument. Any unresolved source ambiguity must remain explicit rather than being filled from secondary material.

### Immediate repository consequences

- Freeze all regulation, form, directive, Legal Aid, National Instruction, external-statute and case-law work. No further expansion is authorised.
- Do not count any such work as DVA formalisation progress, even where a regulation or external statute refers to the DVA.
- Audit existing Lean modules, imports, dependencies, source files, completion checklists, ledgers, README entries and CI inventory for out-of-scope material. Remove or isolate that material from the DVA completion denominator and formalisation path. Preserve history; do not falsify prior progress records.
- Replace any checklist or completion criterion that requires regulations, forms, directives or external statutes with an Act-only criterion.
- A DVA provision's express reference to an external source may be represented only as an uninterpreted reference. The referenced source's rules are not part of this project.
- The only valid completion question is whether the text of Act 116, including its amendments, has been faithfully and completely formalised.

### Mandatory repository-state preflight

Before each continuation, inspect live `main`, the current Act-only checklist, the relevant Act/amendment source, Lean declarations, consumers and regressions. Identify the exact Act provision and remaining Act-text acceptance criterion. Ignore historical "next task" instructions that direct work into excluded material. Reconcile and quarantine scope violations before selecting new implementation work.

Do not begin a task unless it has an exact Act 116 anchor or is a cross-cutting control necessary solely to verify the faithful formalisation of Act 116. Do not ask the user to repeat this scope restriction.

## 2. Act-only legal and modelling principles

- The only substantive legal sources are Act 116 of 1998 and provisions of amending Acts that amend Act 116. The DVA's Schedule is included.
- Do not use regulations, forms, directives, tariffs, determinations, National Instructions, proclamations, other statutes, case law, manuals, policies, commentary or secondary sources to establish DVA propositions.
- A reference in the DVA to an external enactment or instrument may be retained only as an uninterpreted external symbol where needed to represent the DVA's own words. Do not formalise the referenced source.
- A DVA provision that directs an office to issue a directive or make regulations may be modelled as the DVA's own duty, power, trigger or reporting rule. The contents and operation of the resulting instrument are excluded.
- Formalise only statutory actors, modalities, triggers, conditions, exceptions, discretions, procedures, offences, penalties, remedies, savings, repeals, Schedule entries and amendment effects stated in the permitted text.
- Keep allegations distinct from findings and statutory powers distinct from their exercise. Do not add evidence, authentication, auditability, procedural or policy conditions absent from the permitted text.
- If the permitted text does not establish an effective date, external definition, factual threshold or legal consequence, record it as unresolved or opaque. Do not fill the gap by inference.
- Existing external-law code and green CI do not confer DVA status. Preserve history but remove such code from the Act-only import closure and completion denominator. Split mixed modules so DVA-grounded declarations survive without external material.
- A successful Lean build establishes compilation only; acceptance also requires exact statutory traceability, positive/negative/boundary regressions and exact-head CI.

## 3. Required workflow for every task

0. **Apply the mandatory repository-state preflight.** Resolve live main, read the controlling documents, inspect the existing code/source/consumer/test evidence, and reconcile statuses before selecting any task. The preflight above is compulsory and may not be replaced by conversation context or an old next-step note.
1. **Select a checklist item.** Name its ID, exact statutory anchor, residual acceptance criterion and evidence that it remains open. Work in the prescribed execution order: Act-only import isolation; permitted-text source reconciliation; DVA provision semantics; traceability and verification. No delegated-instrument, forms or external-enactment work.
2. **Inspect before editing.** Read the relevant official source, source note, Lean module, tests, ontology concepts, decisions and related documentation. Search for every occurrence of the affected concept and every downstream theorem/projection.
3. **Establish the legal proposition.** Write down the exact actor, trigger, modality, conditions, exceptions, timing, consequence and source locator. Identify uncertainties and keep them explicit.
4. **Implement the smallest coherent increment.** Prefer substantive typed structures, predicates, state transitions and explicit interfaces over descriptive strings or Boolean shortcuts. Do not create parallel duplicate concepts where an existing ontology type can be extended.
5. **Add regressions.** For each new rule add applicable positive, negative and boundary cases, including wrong-actor, missing-condition, exception, timing and alternative-route tests. Check that theorem projections reflect the complete statutory proposition.
6. **Run local checks.** Use the pinned toolchain and repository targets (see §5). Never use `sorry`, `admit`, unproved `axiom`, or proof shortcuts such as `by trivial` / `by assumption` to make the model compile.
7. **Review the whole change.** Search for stale field names, callers, imports, duplicated definitions, incorrect actor attribution, vacuous implications, unused conditions and outdated source claims. Run `git diff --check`.
8. **Synchronise records.** Update the checklist, progress ledger, unresolved-issues register, traceability, decisions, source audit, formalisation guide, README and ontology where the change affects them. Do not update unrelated files merely to create activity.
9. **Verify CI on the exact resulting commit.** Record the commit SHA, workflow URL, conclusion and any relevant job output. A run on an earlier commit does not verify a later change.
10. **Close only the completed increment.** Record reviewer/date and evidence. If any acceptance criterion remains, retain **Partial**, **Blocked** or **Open** status and state the residual work.

## 4. Definition of done and status discipline

A checklist item is **Closed** only when all applicable conditions are met:

- primary source and exact operative version verified;
- provision-level source locator and effective interval recorded;
- substantive Lean semantics or a reasoned non-mechanisable disposition implemented;
- ontology/source-to-code links updated;
- positive, negative and boundary regressions pass;
- relevant downstream models and callers reconciled;
- exact-commit CI evidence recorded;
- reviewer and review date recorded;
- no unresolved legal interpretation is concealed.

**Partial** means substantive progress exists but one or more acceptance criteria remain. **Blocked** means required source/evidence/legal determination is unavailable and the search boundary is documented. **Open** means work has not met the substantive threshold. Do not mark a whole workstream closed because one provision, one source note, one count assertion or one build passed.

A green build proves only that the encoded program compiles and its configured checks pass. It does not prove that the source is current, the interpretation is correct, or the Act is completely formalised. Independent South African legal review is a separate release requirement and cannot be self-certified by an agent.

## 5. Build, test and CI

The pinned version is defined in `lean-toolchain`. Build and test the Act-only import closure; legacy external modules are not part of the DVA acceptance target. Use:

```sh
make setup
make build
make run
make verify
```

Equivalent direct commands are `lake update`, `lake build` and `lake exe dvaFormalisation`. `make verify` runs build and the executable inventory/smoke check. The GitHub Actions workflow is `.github/workflows/lean.yml`; it checks whitespace, rejects proof-hole shortcuts, resolves Lake and runs the build and executable.

When CI fails:
- inspect the failing job and actual compiler/test output, not merely the run conclusion;
- fix the root cause rather than suppressing the test or weakening the legal proposition;
- rerun after the final source change and wait for completion;
- record the failing/passing run links and exact SHAs in the progress ledger;
- do not claim success while a run is pending or failed.

CI scope is not a substitute for local review. The workflow's path filters and checks should be extended when a new source manifest, traceability generator or validation mechanism is introduced.

## 6. Repository change-control conventions

- Work directly on the default `main` branch for ordinary, coherent increments. Do not create unsolicited feature branches, pull requests or parallel workstreams. Use a named branch only where a task genuinely requires isolation or the user expressly directs it.
- Do not force-push, rewrite history, delete work or discard user changes.
- Keep commits small enough to audit and descriptive of the actual legal/model change. Avoid a stream of cosmetic commits; group related edits into a coherent milestone where practical.
- Do not report a task as complete before the changes and verification exist on the repository.
- Avoid play-by-play status messages. Deliver the work, then report concrete files, commit(s), tests, CI state and remaining blockers.
- Do not use a successful documentation update to imply that an outstanding legal or technical task itself has been resolved.

## 7. Documentation and milestone synchronisation

For each material increment:

- **Checklist:** update the exact task row, status, implementation location, source references, acceptance gaps and dependencies.
- **Progress ledger:** append a dated entry with scope, code/source/doc paths, commit SHA, verification command and exact CI run/result. Clearly label documentation-only work.
- **Unresolved issues:** update only when evidence changes; retain open blockers and closure evidence.
- **Traceability:** add provision → source → ontology → Lean declaration → regression mapping. Mark descriptive or partial links honestly.
- **Decisions:** record any durable interpretive or architecture choice and its rationale.
- **Source audit:** retain official locators, search scope, effective dates and uncertainty.
- **README:** keep status, milestone overview, execution order and links aligned with the checklist. Do not duplicate the full detailed register.
- **Ontology:** update concepts and relationships when the legal domain model changes.

The milestone register is the A–F workstream structure in [the checklist](docs/OUTSTANDING_WORK_CHECKLIST.md). Each ID remains independently tracked; do not collapse several items into one generic “complete” milestone. A release milestone requires F1–F9, including independent legal review, before the project may be described as complete.

## 8. Release and legal-use boundary

This repository is a developing formalisation, not legal advice, a certified consolidation, an official court tool or a substitute for a lawyer, court official or primary legal source. Do not describe it as legally complete or production-ready until the checklist's release criteria are satisfied and independent qualified review is documented. Always surface source dates, commencement uncertainty and known limitations when presenting results.


## User-directed product scope — search and answers first (23 December 2026)

The user's governing product instruction is to complete a beautiful, clear, easy-to-understand **search and answer interface** before building ancillary systems. This instruction supersedes any implication elsewhere in this file that reviewer workflows or legal-review operations are the next engineering priority.

- Prioritise the public search-and-answer journey: ordinary-language questions, section/topic/phrase search, useful answers, relevant pinpoint statutory extracts, readable full provisions and source links.
- Keep the interface uncluttered, responsive, accessible and understandable to a member of the public. Make search and answers the dominant visual hierarchy.
- Do not build or extend reviewer accounts, case allocation, review scoring, multi-reviewer reconciliation, audit-log infrastructure, notifications or sign-off workflows unless the user explicitly asks.
- Do not make legal review a prerequisite for implementing or improving search, retrieval, answer presentation or interface engineering. Keep unresolved legal questions accurately labelled in the data and concise user-facing qualifications.
- The reviewer workbench is not the product's primary landing experience. Do not promote it in the main application navigation.
- The optional local SLM is secondary. Deterministic search and grounded answer routes must remain immediately usable without model downloads or external inference.
- For each increment, test actual user tasks in Chromium: ask a natural-language question, search an exact section, inspect pinpoint extracts, open full statutory text and source links, recover from no results, and use the interface on mobile and by keyboard.
- The immediate objective is not a governance platform or a general legal chatbot. It is a polished, dependable way to find and understand the relevant provisions of the Domestic Violence Act.
