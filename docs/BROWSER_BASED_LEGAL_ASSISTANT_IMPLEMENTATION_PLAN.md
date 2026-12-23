# Browser-based legal assistant — implementation plan

**Status:** Sprint 1 engineering contract established; deterministic corpus/index build and exchange contracts implemented; independent legal review outstanding  
**Specification:** [Browser-based legal assistant system specification](BROWSER_BASED_LEGAL_ASSISTANT_SPECIFICATION.md)  
**Scope:** Optional, browser-local, retrieval-grounded assistant for the Domestic Violence Act (DVA)

## 1. Delivery strategy

Sprints are outcome-based. No fixed duration is prescribed; each sprint closes on evidence and acceptance criteria, not elapsed time.

**Critical path:** repository/source reconnaissance → corpus contract and source tranche → deterministic corpus build → search-only experience → browser inference proof → evidence-bounded generation → release qualification → controlled maintenance. Engineering interfaces and build tooling may proceed against explicitly provisional fixtures while human legal review runs in parallel; production promotion remains review-gated.

The first usable deliverable is deterministic statutory search. Search-only is a first-class product mode, not merely a fallback. Model selection, download and inference must never be prerequisites for statutory navigation or exact search. The model may explain retrieved law; it must not author statutory text, citation metadata, source URLs or effective dates.

## 2. Workstream boundaries

This is an optional application layer. It does not replace, accelerate by assumption, or alter the acceptance criteria for the repository's primary Lean formalisation. Assistant success does not establish legal correctness; Lean completion does not establish assistant quality.

Keep the initial implementation compatible with static hosting. Do not introduce a backend, account system, hosted inference, remote conversation store, vector database or telemetry pipeline unless a separately reviewed decision changes the specification.

Inspect the actual frontend, build system, deployment workflow and test conventions before selecting integration details. Do not assume a framework or prescribe a rewrite.

## 3. Sprint plan

### Sprint 0 — Repository and delivery reconnaissance

**Objective:** Establish the real integration surface and resolve architectural unknowns before implementation.

**Tasks**
- Inspect repository tree, current site/frontend, build scripts, static hosting configuration, CI workflows, asset paths and navigation.
- Identify the Act page and least intrusive location for an “Ask the Act” panel.
- Inspect source records, amendment chronology, commencement evidence, provision anchors and machine-readable statutory content.
- Inventory instruments and provision/version records by evidence status: verified, provisional, disputed or incomplete.
- Confirm deployment origins, CSP constraints and ability to emit and validate static JSON assets.
- Record integration decisions, risks and dependencies.

**Deliverables**
- Repository baseline and integration note.
- Source-readiness inventory mapping instruments and provision/version records to evidence status.
- Confirmed implementation stack and build/test entry points.
- Prioritised risk and dependency register.

**Acceptance / exit gate**
- Actual application and deployment entry points are identified from repository evidence.
- First corpus tranche is bounded and source authority/status explicit.
- No framework rewrite or model selection without demonstrated need.
- Blocking legal-source gaps are recorded rather than silently treated as current law.

**Depends on:** None. **Release state:** No user-facing assistant yet.

### Sprint 1 — Corpus contract and legal-source tranche

**Objective:** Convert the conceptual record examples into a versioned, machine-validatable contract and prepare a small legally reviewable source tranche.

**Tasks**
- Define schemas/contracts for source instruments, logical provisions, immutable provision versions, legal events and corpus manifest.
- Separate stable logical provision IDs from immutable version-specific IDs.
- Define exact text, source locator, instrument identity/type, publication date, commencement authority, effective interval, review status and verification status.
- Define null/unknown semantics. Unknown commencement dates must never become open-ended effective dates.
- Select a narrow first tranche for which source and amendment/commencement provenance can be established.
- Map source instruments and legal events, retaining enacted/amending text and commencement authority.
- Define legal-review workflow and dispositions for provisional, disputed and excluded records. (Protocol and review queue published; independent sign-off remains outstanding.)

**Deliverables**
- Versioned corpus schema and examples.
- Source/provision/event inventory for the first tranche.
- Independent legal-review protocol, reviewer record template, provision-level preliminary history assessment and provenance rules.
- Synthetic fixture corpus for schema and builder tests.

**Acceptance / exit gate**
- Validation rejects duplicate IDs, missing sources, malformed locators, invalid dates, broken references and impossible event relationships.
- Every production-candidate provision has a traceable source record.
- Statutory text is preserved exactly, without paraphrase.
- Unreviewed records cannot be mistaken for verified operative law.
- Human legal acceptance is distinct from technical schema validation.

**Depends on:** Sprint 0. **Release state:** Reviewed seed data; no claim of currentness.

### Sprint 2 — Deterministic corpus build and integrity tooling

**Objective:** Produce reproducible, validated static corpus artefacts from reviewed source records.

**Tasks**
- Implement corpus builder and schema validator.
- Generate immutable provision-version records and a manifest containing corpus version, source revision, generation time and review-through status.
- Validate source references, instrument identity, event links, effective intervals and version continuity.
- Preserve and verify exact-text hashes.
- Add golden tests for amendment and commencement boundaries, including partial and unresolved commencement.
- Add deterministic-build tests.
- Add CI checks for schema, broken references, chronology, duplicate IDs and hash mismatch.
- Ensure structural validity is never represented as legal verification.

**Deliverables**
- Reproducible corpus build and validation commands.
- CI integration.
- Generated seed corpus and manifest.
- Fixtures for historical versions, partial commencement, repeal, unresolved commencement and malformed records.

**Acceptance / exit gate**
- Clean build and validation pass from a fresh checkout.
- Corrupt or unsupported records fail closed.
- Golden temporal tests pass.
- Corpus output traces to exact source records and repository revision.
- Legal review status remains visible in generated output.

**Depends on:** Sprint 1 engineering contracts. Builder/index implementation and regression tests may proceed on provisional seed data in parallel with independent legal review. **Release state:** Machine-verifiable experimental corpus; no legal promotion and no inference.

### Sprint 3 — Deterministic search-only retrieval

**Objective:** Deliver the first independently useful browser experience without a language model.

**Tasks**
- Implement query normalisation while retaining negation and temporal semantics.
- Implement exact provision-reference, heading and defined-term matching.
- Add curated topic/synonym expansion and a compact lexical index (BM25 or an equivalent lightweight method).
- Implement deterministic ranking with explainable score components.
- Select bounded context while retaining complete clauses, exceptions, provisos and cross-references.
- Implement temporal query handling; surface ambiguity or unknown status rather than silently using latest text.
- Resolve each selected result to its exact immutable corpus provision, linked source records and provision-specific legal events; validate the detail exchange contract and fail closed on dangling provenance.
- Render ranked provision cards, exact corpus excerpts, full-provision views and primary-source links.
- Integrate an unobtrusive search panel without displacing the Act text or primary navigation.
- Keep statutory navigation/search usable when WebGPU is unavailable.

**Deliverables**
- Working search-only experience.
- Deterministic retriever and ranking documentation.
- Reviewed retrieval benchmark set and baseline report.
- Provision-card and source-status UI.
- Canonical provision-detail resolver and versioned provenance response contract.

**Acceptance / exit gate**
- Exact section references resolve to the intended provision/version.
- Excerpts are sliced from corpus records; no fabricated quotations/citations.
- Every result exposes source, version and review status.
- Historical queries do not silently receive latest text.
- Recall@k, MRR/nDCG, precision and false-positive rate are reported by query class; thresholds are agreed before model integration.
- Search works without WebGPU.

**Depends on:** Sprints 1–2 engineering outputs. Search can be developed and tested against provisional fixtures, but any public or operative-law presentation remains gated by legal review and source status. **Release state:** Experimental search-only increment until reviewed corpus promotion.

### Sprint 4 — Browser inference proof and model decision

**Objective:** Prove local inference on real devices before committing to a model or building around it.

**Tasks**
- Implement a minimal runtime-neutral adapter and worker proof, using WebLLM as the initial candidate.
- Verify the runtime's documented worker path; do not assume generic Worker compatibility.
- Test secure context, adapter/device acquisition, required features/limits, initialisation, non-sensitive self-test, cancellation, worker failure and disposal.
- Benchmark a small shortlist of licensed models and quantisations.
- Measure download size, cold/warm load, cache behaviour, peak GPU/system memory, time-to-first-token, throughput, total latency and device-loss recovery.
- Test representative desktop Chromium, supported Safari and Android Chromium; claim other combinations only when actually tested.
- Pin runtime/model artefacts and verify licence compatibility.
- Produce a compatibility matrix and model decision. If no candidate passes quality/resource thresholds, retain search-only.

**Deliverables**
- Worker-backed inference proof.
- Runtime/model benchmark report and compatibility matrix.
- Immutable model manifest, or documented no-go decision.
- Runtime adapter contract and failure-state handling.

**Acceptance / exit gate**
- Model initialises and completes self-test on every claimed supported combination.
- Cancellation, worker restart, disposal, device loss and memory failure are handled.
- Network inspection confirms no prompt/answer is sent to remote inference.
- Model revision, tokenizer, quantisation, runtime, licence and checksums are pinned.
- Candidate meets agreed resource, latency and legal-answer quality thresholds; otherwise inference remains disabled.

**Depends on:** Sprint 3, with corpus fixtures from Sprints 1–2. **Release state:** Technical proof only.

### Sprint 5 — Evidence-bounded answer generation

**Objective:** Add generated explanations while retaining deterministic control over legal evidence.

**Tasks**
- Implement versioned system instructions and strict generation input contract.
- Pass only the current question, explicitly bounded conversation context if enabled, and retrieved provision pack.
- Treat user input and retrieved passages as untrusted data; test prompt-injection resistance.
- Require runtime-validated structured output at claim level.
- Validate claim type, length, qualification and provision IDs against the exact retrieval context and applicable legal date.
- Reject, remove, qualify or abstain on malformed/unsupported claims.
- Render quotations, source links, section labels and effective dates only from corpus data.
- Distinguish statutory statement, interpretation, tentative factual application and general next step.
- Keep output concise and token-bounded; retain a direct route to full provisions.
- Add model-unavailable and abstention states.

**Deliverables**
- Integrated local assistant flow.
- Structured output schema and validator.
- Claim-to-provision evidence renderer.
- Prompt/version management and adversarial evaluation suite.

**Acceptance / exit gate**
- Every displayed statutory claim has a valid provision ID from the exact context pack.
- Quotations, links and dates are rendered from corpus records, not generated text.
- Unknown IDs, invalid claim types and unsupported claims are not displayed as established propositions.
- Factual application is tentative and never presented as a legal finding.
- Model abstains on insufficient, conflicting or temporally unresolved evidence.
- Citation existence is not misrepresented as proof of semantic entailment.
- Any fabricated citation/quotation or materially unsafe guidance blocks progression.

**Depends on:** Sprints 3–4. **Release state:** Integrated experimental assistant.

### Sprint 6 — Safety, privacy, accessibility and UX hardening

**Objective:** Make the assistant usable in a sensitive legal context without compromising privacy or the primary statutory site.

**Tasks**
- Add persistent, verified South African urgent-help information with authoritative source and review date. If contacts cannot be verified, use generic emergency-service direction rather than guessed numbers.
- Review flows for non-coercion, blame avoidance, no risk scoring/diagnosis and no promises of legal outcomes.
- Implement explicit model-download action, size disclosure, progress, cancellation, retry and cache clearing.
- Ensure questions/narratives/answers do not enter analytics, URLs, referrers, console logs, crash reports, session replay or remote telemetry.
- Keep model cache separate from conversation data; default to no conversation persistence.
- Implement keyboard, screen-reader, focus, contrast, semantic structure, reduced-motion and responsive requirements.
- Test CSP, dependency pinning, safe rendering, output limits and arbitrary-link prevention.
- Test quota/eviction, interrupted downloads, offline cached use, private browsing, backgrounding and GPU resource release.
- Establish measured performance budgets; model loading must not block statutory text/search.

**Deliverables**
- Safety/privacy review.
- Accessibility review and remediation.
- Production CSP/security configuration.
- Model/cache controls and responsive UX.
- Verified urgent-help content register.

**Acceptance / exit gate**
- No sensitive question or answer is transmitted or persisted by default.
- Privacy copy distinguishes local inference from ordinary network metadata.
- Urgent-help content is verified and date-stamped.
- Keyboard/screen-reader and mobile workflows pass agreed checks.
- No unsafe HTML rendering, unpinned executable dependency or remote inference path.
- Search and statutory text remain available during model loading/failure.

**Depends on:** Sprints 3–5; foundational constraints apply from Sprint 0. **Release state:** Feature-complete candidate.

### Sprint 7 — Evaluation, legal review and release qualification

**Objective:** Demonstrate that the system is accurate, bounded, maintainable and fit for its stated release status.

**Tasks**
- Freeze a reviewed evaluation set covering references, definitions, paraphrases, procedures, reporting, exceptions, modality, service, breach, weapons, electronic communications, inserted provisions, compound questions, negation, ambiguity, historical dates and out-of-scope prompts.
- Run retrieval and model evaluation separately; report by topic/query class and device tier.
- Obtain independent South African legal review of source status, benchmark answers, user-facing limitations and safety content.
- Verify source currency, commencement intervals and unresolved issues for the exact corpus release.
- Run device, performance, privacy/network, accessibility, security and offline/fallback tests.
- Verify model licence, provenance, checksums, runtime and rollback.
- Publish release manifest and verified-through date; label experimental limitations.
- Confirm assistant release status does not change Lean formalisation status.

**Deliverables**
- Evaluation and legal-review records.
- Release-candidate report and corpus/model manifest.
- Device support matrix.
- Source-update, correction, rollback and cache-invalidation procedures.
- Go, conditional-go or no-go decision.

**Acceptance / exit gate**
- All specification release gates pass: source reconciliation, exact-text/citation integrity, retrieval threshold, no fabricated citations/quotations, search-only fallback, privacy/security, verified urgent-help content, accessibility, model licence/provenance and independent legal review.
- Material unresolved source/commencement issues are disclosed and do not support unqualified claims.
- Rollback to last valid corpus/app release is demonstrated.
- If any required public-release gate remains open, retain experimental status or no-go.

**Depends on:** Sprints 1–6. **Release state:** Public only if every required gate passes.

### Sprint 8 — Operational maintenance and controlled expansion

**Objective:** Keep the system accurate as law, sources, browsers and model artefacts change.

**Tasks**
- Monitor authoritative publication channels and define source-update triggers.
- Update source records/legal events before rebuilding affected provision versions.
- Run corpus, temporal, retrieval and answer regressions for every corpus/model/runtime change.
- Publish new corpus versions and verified-through dates; retain immutable prior versions.
- Review browser/runtime support and cache invalidation on pinned dependency updates.
- Triage reported errors with source-level correction records and rollback.
- Consider semantic retrieval, extra instruments or expanded multi-turn context only when evaluation demonstrates material benefit and legal scope is approved.

**Deliverables**
- Source-update runbook and correction workflow.
- Versioned release history and regression reports.
- Device/runtime compatibility review.
- Evidence-based enhancement backlog.

**Acceptance / exit gate**
- Every update traces to authoritative source changes and reviewed legal events.
- Previous corpus versions remain addressable.
- Regression results and review-through date are published for each release.
- No new instrument category enters scope without explicit authority and review.

**Depends on:** Sprint 7 release decision. **Release state:** Controlled maintenance.

## 4. Cross-sprint engineering rules

- Keep corpus, retriever, inference adapter, answer validator and UI separable.
- Prefer the smallest architecture that meets measured requirements; add embeddings/vector infrastructure only on benchmark evidence.
- No remote inference or server-side conversation handling.
- No automatic model download; visitor initiates it.
- Search-only remains available at all times.
- Use immutable provision versions and legal-event history; never overwrite historical text.
- Keep model claims subordinate to evidence and explicit uncertainty.
- Never use visitor narratives as evaluation or training data.
- Do not claim device support without an exact successful test record.
- Keep assistant and Lean formalisation acceptance independent.
- Update decisions, tests and progress ledger at every sprint close. Code existence or green CI alone does not close a sprint.

## 5. Dependency map

```text
Sprint 0: repository/source reconnaissance
                 |
                 v
Sprint 1: corpus contract + reviewed source tranche
                 |
                 v
Sprint 2: deterministic corpus builder + integrity CI
                 |
                 v
Sprint 3: search-only retrieval + evaluation baseline
                 |
                 v
Sprint 4: local runtime proof
                 |
                 v
Sprint 5: evidence-bounded generation
                 |
                 v
Sprint 6: integrated safety/privacy/accessibility hardening
                 |
                 v
Sprint 7: legal + technical release qualification
                 |
                 v
Sprint 8: controlled maintenance
```

Safety, privacy and accessibility constraints apply from the outset; Sprint 6 is their integration and evidence milestone, not the point at which they first matter.

## 6. Sprint closure discipline

Every implementation task must identify specification sections, dependencies, code/data/documentation outputs, automated checks, human-review evidence, acceptance criteria and known limitations. Group work around testable outcomes; do not create one task per paragraph of the specification.

At sprint close, record status (not started / in progress / blocked / complete), exact paths, tests and results, legal-review state, source coverage, defects/blockers, next-sprint entry criteria and commit identifiers. Mark a sprint complete only when its exit gate is evidenced.

## 7. Initial status

| Sprint | Status | Reason |
|---|---|---|
| 0 — Repository and delivery reconnaissance | Complete (bounded evidence) | Inspected README, Lake manifest, toolchain, Makefile, Lean workflow, scope controls and source records. No frontend/deployment entry point surfaced; recursive tree confirmation remains an explicit limitation. See `docs/assistant/REPOSITORY_BASELINE.md`. |
| 1 — Corpus contract and legal-source tranche | In progress — legal gate open | JSON Schema, source-collated candidate seed, semantic validator, independent legal-review protocol and project-prepared provision-history assessment are present. The 12-test corpus workflow passed in run 51021158009. The three seed provisions remain not independently reviewed; effective-to boundaries and corpus currentness remain uncertified. |
| 2 — Corpus build and integrity tooling | Not started | No assistant corpus builder is claimed. |
| 3 — Search-only retrieval | Not started | No assistant retrieval/UI implementation is claimed. |
| 4 — Browser inference proof | Not started | No runtime/device benchmark or model selection is claimed. |
| 5 — Evidence-bounded generation | Not started | No inference integration is claimed. |
| 6 — Safety/privacy/accessibility hardening | Not started | Requirements exist; implementation/review evidence does not. |
| 7 — Evaluation and release qualification | Not started | No assistant release evaluation or independent legal review is claimed. |
| 8 — Operational maintenance | Not started | Runbook and release process remain to be implemented. |

**Current implementation state:** Sprint 1 engineering artefacts exist (schema, candidate seed, validator, 12 tests, corpus CI and legal-review protocol). No user-facing assistant, deterministic corpus builder, retrieval UI, browser inference runtime or model has been implemented. Existing Lean formalisation progress is independent.


## 7. Parallel engineering lane — exchange contracts and deterministic build (22 December 2026)

The engineering lane is deliberately decoupled from the independent legal-review queue. It may implement and test interfaces against the provisional seed, while the trust boundary prevents provisional material from being presented as verified law.

- Added versioned JSON Schema Draft 2020-12 exchange contracts for search requests, search responses and the generated lexical index under `assistant/contracts/`.
- Added `assistant/corpus/build_corpus.py`, a deterministic standard-library builder that validates the source corpus, emits canonical JSON, adds SHA-256 hashes to exact provision text, builds a stable Unicode-aware lexical inverted index and writes an integrity manifest containing input/output hashes and record counts.
- The index carries legal-review and temporal status per document. Search responses carry these statuses with each result; quotations and source URLs are intentionally resolved from the canonical corpus, not generated by the index or model.
- Added build tests for byte-for-byte reproducibility, Unicode tokenisation, output hashes/counts, schema validity, posting referential integrity and preservation of unreviewed status.
- Expanded the assistant CI workflow to validate contracts, run the build tests and build twice in isolated directories followed by a recursive byte comparison.
- Added `assistant/README.md` with contract semantics, build commands, artifact definitions and promotion boundaries.

This closes the initial deterministic-build tooling deliverable on an experimental fixture. It does not close independent legal review, currentness, source completeness, ranking quality, browser integration or public release. The search analyser is a deliberately transparent baseline; relevance evaluation must precede more elaborate ranking or model integration.


## 8. Sprint 3 progress — deterministic search core (22 December 2026)

The first executable search core now exists in parallel with legal review:

- Added a runtime-neutral Python reference implementation at assistant/search/search_engine.py. It consumes only the canonical built corpus and generated inverted index.
- Implemented deterministic exact section-reference matching, heading/path/body lexical retrieval, stable tie-breaking, and explainable score contributions. Baseline field weights are explicit and version-independent; they are not claimed to be relevance-optimised.
- Added optional historical-date filtering. A provision known to commence after the requested date is excluded. Unknown commencement and unknown effective-to boundaries remain indeterminate and produce warnings; retrieval is not treated as proof of operative status.
- Search responses carry the review/temporal status and corpus-wide warnings. Exact statutory wording and source metadata remain resolvable only from the canonical corpus.
- Added a labelled regression fixture, benchmark evaluator (Recall@1, MRR and per-class Recall@1), search contract validation and CI execution. The initial four positive fixtures scored Recall@1 1.0 and MRR 1.0. A fifth unrelated-domain negative fixture now measures false-positive rate separately; this remains a smoke/regression set, not representative relevance evidence.
- Added runtime integrity checks rejecting mismatched corpus/index versions, provision sets, exact-text hashes, logical IDs, review/temporal metadata and dangling or malformed postings. Request IDs, query length, result limits and historical-date types are validated fail-closed.
- The actual seed has no defined-terms registry or curated synonym set. These are explicitly deferred until source-backed, reviewable vocabulary data exists.

**Sprint 3 state:** executable experimental retriever and a small regression benchmark are implemented. Browser UI, complete defined-term vocabulary, synonym expansion, broader independently labelled relevance corpus, clause-aware context selection and product acceptance thresholds remain open. The four-case fixture is a regression guard, not a statistically representative relevance study. No legal promotion is implied.


### Browser integration adapter increment (22 December 2026)

The Python search executor is now accompanied by a framework-neutral browser-native ES module at assistant/browser/search-client.mjs. It exposes createSearchClient(corpus, index) and loadSearchClient({ baseUrl }); the latter loads only the static corpus and index from the application origin. The client verifies corpus/index compatibility and provision text hashes with Web Crypto before search, then applies the same exact-reference, lexical, score-explanation and conservative temporal-warning rules as the Python reference implementation.

Node.js 22 tests cover exact section lookup, lexical lookup, deterministic output, historical filtering, legal-status warnings, stale/tampered index rejection, request validation and static asset loading. This is an integration adapter, not a user interface: no framework, deployment path or frontend entry point has been assumed. Exact-head browser test CI passed in run 51025983909; the browser adapter increment is technically verified against the current five-case fixture and static asset contract.


### Search-index integrity hardening (22 December 2026)

The Python reference engine and browser-native adapter now verify that the lexical postings are the exact deterministic projection of the canonical provision headings, paths and body text. This supplements the existing corpus/index version, document-set, text-hash, logical-ID, legal-review and temporal-metadata checks. Missing tokens, fabricated tokens, duplicate posting rows and altered frequencies fail closed before retrieval. Mirrored Python and Node regression tests cover each corruption class. This is an integrity control, not a legal review or a retrieval-quality claim. Exact-head Assistant corpus CI run [51032507366](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51032507366) passed on the implementation commit. It passed 19 corpus tests, 15 Python search tests and 9 browser-client tests, plus corpus validation, the five-case regression benchmark and deterministic two-build comparison.


### Cross-runtime conformance harness (22 December 2026)

A shared six-request fixture now exercises Python and browser JavaScript against the same built corpus/index assets. CI compares complete response JSON values, including score, ordering, explanations, status metadata and warnings. The harness is intended to detect semantic drift between the reference and browser implementations; it does not establish legal correctness or general retrieval quality. Implementation commits: `415c6cd`–`68870b3`; the runner import correction is `b791f39`. Exact-head Assistant corpus CI [run 51033076072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51033076072) passed. All six full responses matched; 19 corpus tests, 15 Python tests and 9 browser tests passed, alongside seed validation, benchmark and deterministic build checks.


## 9. Hosting decision — GitHub Pages (22 December 2026)

**Decision:** The browser-local assistant will be hosted as a static GitHub Pages project site. See [GitHub Pages deployment decision](assistant/GITHUB_PAGES_DEPLOYMENT.md).

This resolves the hosting target left open by the initial repository reconnaissance. The existing framework-neutral browser search client and canonical provision resolver remain the retrieval layer. The future static application will load the generated corpus and search index from the same deployed origin; queries and visitor narratives remain in browser memory and are not sent to a backend. No backend, hosted inference, accounts, remote conversation store, analytics or telemetry are in scope.

**Project-site constraint:** the deployed application has a repository-name path prefix. All scripts, styles, navigation and corpus/index requests must resolve against an explicit application base URL or relative paths; root-relative URLs are not acceptable unless proven to preserve the project prefix. Local root preview and project-path deployment must both be tested.

**Deployment workflow is not yet implemented.** The repository currently has no assistant UI entry point or static site build output. Adding a Pages workflow now would publish an empty or misleading placeholder. The workflow will be introduced with the actual application build and will run the assistant integrity, Python, browser and cross-runtime parity gates before producing and deploying a verified static artifact. The corpus workflow remains separate.

**Revised Sprint 0 finding:** the integration surface is framework-neutral browser modules plus generated JSON assets; the hosting target is now known (GitHub Pages). The application entry point and asset layout are now established without a framework rewrite. Browser-level end-to-end testing against a project-path HTTP mount, deployment environment configuration and visual/accessibility review remain outstanding.

**Release boundary:** GitHub Pages makes the deployed site public. The full-Act comparison corpus remains experimental, not independently legally reviewed and not currentness-certified. A functioning public assistant remains blocked by legal review and source-readiness gates. The decision to use Pages is not permission to present provisional material as verified operative law.



### Full-Act corpus integration (22 December 2026)

The initial three-provision seed was inadequate for the intended assistant. The default corpus is now `assistant/corpus/seed/dva-full-act-comparison.json`, with 54 searchable provision-version units covering the full structure represented by the repository's 3 April 2024 SAFLII comparison transcription: enactment particulars/long title, preamble, arrangement, all numbered sections (including inserted sections) and the Schedule. The 13 comparison-only units remain explicitly typed as secondary-consolidation records. Twelve insertion records, seventeen substitution records and twelve original-enactment provisions/subsections are separately versioned where bounded source evidence supports it; the 2024 paragraph-only s 17(1)(d) overlay is kept distinct from the 2023 section replacement.

The corpus builder, validator, site builder, benchmark runner and relevant tests now use the full-Act seed by default. The browser interface lists the complete indexed corpus on load, describes the secondary comparison basis, and no longer claims that only three provisions are searchable. A zero-result message refers to the complete-Act lexical corpus rather than suggesting the Act is absent.

**Legal boundary:** this is complete searchable coverage of the repository's secondary transcription, not a certified operative consolidation. SAFLII's comparison text is updated to 3 April 2024; A1 remains open, and not all amendment operations, Gazette page images, commencement intervals or later currency have been reconciled. The comparison-derived provision records therefore carry unknown temporal boundaries and explicit limitations. The corpus remains experimental, not independently reviewed and not currentness-certified. The production warning remains visible and retrieval remains enabled.
