# Agent and contributor operating procedures

This file is the repository-wide operating contract for human contributors and automated coding agents. Read it before changing source, Lean models, tests, ontology, documentation or workflows.

## EXECUTION MANDATE — USER'S REQUEST TAKES PRECEDENCE

This is an execution repository, not a discussion exercise. When the user instructs an agent to continue, complete, or formalise the Domestic Violence Act, the agent must perform the repository work and carry it through to the furthest verifiable completion point. A status report, plan, explanation, proposed next step, or list of recommendations is not performance of that instruction.

The governing instruction is: **complete the faithful formalisation of the South African Domestic Violence Act 116 of 1998, as amended, and document the actual work as it is done.** Apply the following rules without requiring the user to repeat them:

1. **Work on the Act itself first.** The DVA is the principal deliverable. Select the next genuinely incomplete DVA provision or controlling source/verification dependency from the checklist and implement it. Do not substitute work on another statute, regulation, manual, policy, product feature or adjacent project.
2. **Legal Aid is not the DVA.** Legal Aid Act/Regulations/Manual rules are not text of the Domestic Violence Act. Existing Regulation 35 Legal Aid modelling is an external dependency workstream only. Freeze further expansion of it unless a specific DVA provision demonstrably requires a narrowly scoped interface and the dependency is recorded. Do not count Legal Aid work as DVA formalisation progress. Do not let Legal Aid means tests, eligibility rules, appeals or administrative policy become DVA predicates.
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

## Scope lock — mandatory, not optional

### Mandatory repository-state preflight — do this before selecting work

A previous execution error arose from selecting a task from a partial status description instead of reconciling the live repository. The following preflight is mandatory for every continuation request (including “continue”, “next tasks”, and “complete the next tasks”):

1. Resolve the current main HEAD and inspect the repository tree. Do not rely on conversation summaries, remembered status, old commit references or a previous assistant's proposed next step as the current repository state.
2. Read the current README execution priority and the complete relevant entry in docs/OUTSTANDING_WORK_CHECKLIST.md, including its acceptance criteria, dependencies and implementation notes. The checklist controls status and task order.
3. Read the latest relevant entries in docs/COMPLETION_PROGRESS.md, docs/TRACEABILITY.md and docs/UNRESOLVED_ISSUES.md. Inspect the exact source notes, Lean declarations, consumers and regressions named by those records.
4. Build a small evidence-based status reconciliation: for each apparent outstanding criterion, distinguish **not implemented**, **implemented but not connected to its statutory consumer**, **connected but not verified**, **verified/closed**, and **blocked by missing source or legal evidence**. A type/declaration, a consumer model and a source-to-consumer link are different things. Do not collapse them.
5. Select the earliest incomplete checklist item in the prescribed dependency order, then the smallest genuinely outstanding acceptance criterion within it. Do not follow an old “next task” sentence until confirming it is still true against current code and tests.
6. If documentation says work is open but the current implementation and regressions show it is complete, verify the exact code and update the stale records before proceeding. If documentation says complete but code/tests do not support that status, reopen it and record the gap. Synchronise all affected status documents in the same increment.
7. Never redo completed work merely because an older summary, inventory or conversation says it is outstanding. Conversely, do not infer closure from a coverage count or declaration inventory alone. State the precise evidence and residual boundary.
8. Before committing, re-read the updated checklist and README priority to ensure they identify the next real task. Record the exact resulting HEAD and CI state.

Do not begin implementation until this preflight identifies the controlling checklist ID, exact statutory anchor (or cross-cutting control), residual acceptance criterion, and the code/source/test evidence showing that it remains outstanding.


**User-directed execution priority (20 December 2026):** the user has expressly prioritised checklist A5 (definitions and interpretive provisions) over further B8 implementation. Complete the remaining A1/A2 source-reconstruction dependencies and maintain the A3 commencement qualification before declaring A5 closed. Do not undertake character-level or token-level Act reconciliation, full-text redlining, or further transcription passes unless the user expressly reauthorises that work. A narrowly bounded A5 increment may proceed where the precise operative provision and commencement are already established from its primary amending Gazette; record that boundary and do not imply that A1/A2 are closed. Do not add further B8 work unless the user redirects the priority. This does not authorise expansion into adjacent legislation or delegated instruments.

**The deliverable is the faithful formalisation of the South African Domestic Violence Act 116 of 1998 as enacted and amended, with its operative legal effect established from authoritative sources.** The controlling objective is not to build a general domestic-violence legal knowledge base, a broad criminal-procedure model, a generic compliance platform, or an implementation of every law that happens to be mentioned by an instrument.

The gold path is, in this order:

1. Establish the complete authoritative text of the principal Act, including every amendment, inserted/deleted passage, commencement event, transitional rule and Schedule change (checklist A).
2. Formalise the Act itself provision by provision: definitions, actors, duties, powers, rights, prohibitions, conditions, exceptions, discretions, offences, remedies and consequences (checklist B).
3. Only then reconcile regulations, prescribed forms, directives and National Instructions to the extent that they implement, evidence, qualify or are expressly required to understand an Act provision (checklist C and D).
4. Model external enactments only to the minimum precise extent needed to represent a dependency created by the Act. Prefer a versioned typed interface and an explicit boundary over importing or expanding an unrelated statute (checklist E).
5. Complete traceability, adversarial verification, documentation and independent legal review (checklist F).

### Scope decision rules

- **The principal Act is the controlling legal subject.** An instrument, website feature, external statute, policy, operational process or attractive technical improvement is not a substitute for completing the Act.
- **No scope drift.** Do not start, expand or prioritise an adjacent workstream merely because it is mentioned in an existing file, is technically interesting, or appears useful. In particular, do not expand the Firearms Control Act, Criminal Procedure Act or another external enactment beyond a narrowly necessary, source-verified interface to a specific DVA provision or instrument paragraph.
- **Ancillary work must be dependency-led.** Before touching an external or delegated instrument, identify the exact DVA provision it implements or depends upon, the precise unresolved acceptance criterion, and why the task cannot be completed without that work. If that link cannot be stated, do not do the work.
- **Do not let the current codebase dictate the legal scope.** Existing modules, inventories, declarations and prior commits are implementation artefacts, not authority to broaden the deliverable. Audit them against the Act and remove, narrow or quarantine irrelevant overreach when appropriate; do not perpetuate it merely because it exists.
- **The next task is selected from the controlling checklist, not invented ad hoc.** Work the earliest incomplete item in the prescribed dependency order: A before B, B before C/D, C/D before E, and F as cross-cutting verification/documentation. Within a group, honour explicit dependencies and blockers. Do not skip ahead to a convenient or interesting task.
- **No silent reprioritisation.** If the next item is blocked, document the exact missing evidence and move only to the next checklist item whose dependencies are genuinely independent. Do not replace the blocked item with unrelated work.
- **User scope instructions prevail.** A user instruction that narrows or corrects scope must be applied immediately to the current task and recorded where durable. Do not require the user to repeat an established scope boundary. Only the user may authorise a material expansion beyond the gold path.
- **Every task must state its DVA anchor.** Before implementation, record the DVA section/subsection/paragraph (or explain that the task is a cross-cutting A/F control), checklist ID, acceptance criterion and source. If no such anchor or cross-cutting control exists, the task is out of scope.
- **A task is not complete because adjacent work is complete.** Do not report progress in an external statute or delegated instrument as progress on the Act's own operative semantics unless the exact dependency is demonstrated.

When uncertain, stop before editing and resolve the scope against the checklist and this section. Do not ask the user to adjudicate scope that these rules already settle.

## 2. Core legal and modelling principles

- Work from primary legal sources: Acts as assented/published, Government Gazettes, commencement proclamations, regulations, official directives, prescribed forms and authoritative parliamentary records. Prefer official government and Parliament repositories.
- Record the exact instrument, provision, subsection/paragraph, Gazette number/date/page or official URL, publication date, commencement/effective date and version. Distinguish assent, publication, commencement, tabling, issuance and operational implementation.
- Treat “not located” as bounded negative search evidence only. Record where and when the search was made. Never infer non-existence, non-commencement or legal effect solely from a missing search result.
- Never invent the contents, approval, tabling, commencement or compliance status of an unavailable directive, report, form or proclamation. Preserve it as a blocker or explicit unknown.
- Preserve the distinction between the principal Act, amending Acts, regulations, departmental directives, prosecutorial directives, SAPS National Instructions, court rules and external enactments. One instrument's compliance does not satisfy another instrument's duty.
- Preserve statutory modality: duty (`must`), discretion/permission (`may`), prohibition (`must not`), entitlement, immunity, exception, condition, deeming rule and offence are not interchangeable.
- Keep allegations distinct from findings; interim thresholds distinct from final-hearing thresholds; issue distinct from service/effectiveness; protection-order proceedings distinct from criminal proceedings; and statutory power distinct from proof that the power was exercised.
- Open-textured standards (reasonable suspicion/belief, best interests, good cause, material interest, likelihood, necessity and just-and-equitable conclusions) must be attributed to the actor empowered by the relevant provision. Keep the decision itself distinct from evidence provenance or record quality. Do not turn an audit preference into an additional statutory element.
- Do not encode a judicial, professional or factual conclusion as if Lean had discovered the underlying fact. Proposition-valued inputs are assumptions supplied to the model unless separately justified.
- Keep statutory interpretation, formal abstraction and implementation choices explicit and separately reviewable. Do not invent numeric thresholds or closed factor lists where the law does not prescribe them.
- External Acts remain versioned dependencies until their relevant provisions and effective intervals are verified. A register entry is not a formalised interface.

## 3. Required workflow for every task

0. **Apply the mandatory repository-state preflight.** Resolve live main, read the controlling documents, inspect the existing code/source/consumer/test evidence, and reconcile statuses before selecting any task. The preflight above is compulsory and may not be replaced by conversation context or an old next-step note.
1. **Select a checklist item.** Name its ID, exact statutory anchor, residual acceptance criterion and evidence that it remains open. Work in the prescribed execution order: primary sources/currency (A), operative semantics (B), delegated instruments (C), forms/data flows (D), external enactments (E), verification/release governance (F).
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

The pinned version is defined in `lean-toolchain`. Use:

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
