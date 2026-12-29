> **OUT OF SCOPE — INDEPENDENT/HISTORICAL PRODUCT (29 December 2026):** This optional browser-local assistant corpus and its exchange contracts are not part of the DVA-only Lean formalisation or its completion denominator. Its index is not a legal source. Any source/event/corpus content outside Act 116 and permitted DVA amending-Act provisions is excluded under `docs/DVA_SCOPE_MANDATE.md` and must not ground active DVA propositions. No further assistant, search, corpus, schema or UI expansion is authorised as DVA formalisation.

# Assistant corpus and exchange contracts

This directory contains the machine interfaces for the optional browser-local DVA assistant. It is independent of the Lean formalisation and does not certify the legal status of its inputs.

## Contract map

| Contract | Purpose |
|---|---|
| ../corpus/schema/corpus.schema.json | Canonical authoring/seed corpus: sources, immutable provision versions and legal events. |
| search-index.schema.json | Generated lexical index exchanged between the corpus builder and browser retriever. |
| search-request.schema.json | Versioned request contract for deterministic search. |
| search-response.schema.json | Versioned search response; legal review and temporal status travel with every hit. |
| provision-detail.schema.json | Exact corpus provision plus its linked source records and legal events. |
| knowledge-manifest.schema.json | Versioned manifest for immutable corpus/index assets, hashes, sizes and compatibility metadata. |

All contracts use JSON Schema Draft 2020-12. contract_version and index_format_version are independent compatibility boundaries. A consumer must reject an unsupported major contract version and must not silently ignore unknown required semantics.

### Search request

- query: UTF-8 natural-language or exact-reference query; 1–2,000 characters.
- as_of: optional ISO date for historical applicability. It is not permission to guess a missing effective boundary.
- limit: optional result cap, default 10, maximum 50.
- request_id: caller-generated opaque correlation value. Do not place personal narratives or other sensitive content in it.

### Search response

- request_id is echoed unchanged.
- corpus_version identifies the corpus used.
- Each hit contains a stable provision-version ID, logical provision ID, non-negative deterministic score, matched fields, legal-review status and temporal status.
- Warnings carry temporal ambiguity, incomplete corpus status or other limitations. A result's presence is not a declaration that it is operative law.
- The response deliberately does not carry generated quotations or source URLs. The application resolves exact text and source links from the validated corpus record, preventing the index or model from becoming a source of statutory wording.

For a selected hit, `createSearchClient(...).resolveProvision(provision_id)` returns the exact provision record, only its linked canonical source records, and its provision-specific legal events. The Python reference resolver is `assistant/search/provision_resolver.py`. Both runtimes fail closed on dangling instrument/source/authority/event references and duplicate source, provision or event IDs. The resolver does not manufacture page numbers, excerpts, citations or URLs: it returns only fields already present in the corpus. Validate the returned object against `assistant/contracts/provision-detail.schema.json`. The exact `provision.text` is the corpus text; any display excerpt must be sliced from that value, not generated.

## Deterministic build

From the repository root, with Python 3.12 and the pinned requirements installed:

    python -m pip install -r assistant/corpus/requirements.txt
    python assistant/corpus/validate_corpus.py
    python assistant/corpus/build_corpus.py --output assistant/corpus/build
    python -m unittest discover -s assistant/corpus/tests -v

The builder emits three primary files plus two immutable copies under `releases/<corpus-sha256>/`:

- corpus.json: canonical JSON corpus with SHA-256 for every provision text.
- search-index.json: deterministic Unicode-aware, lowercased lexical inverted index. Terms are sorted; postings are sorted by provision ID and field.
- manifest.json: input schema/seed hashes, output hashes, builder version, source revision, record counts and versioned asset descriptors.
- releases/<corpus-sha256>/corpus.json and search-index.json: immutable, content-addressed copies referenced by the manifest.
- releases/<corpus-sha256>/corpus.json and search-index.json: immutable, content-addressed copies referenced by the manifest.

The builder has no network dependency, clock dependency, random IDs or environment-dependent ordering. The shared analyser uses Unicode lowercase normalisation (not full Unicode case-folding) so the Python builder, Python search engine and browser JavaScript client use the same defined operation. Historical request dates must use the exact YYYY-MM-DD calendar-date form in both runtimes. It does not mutate the seed. Repeating a build with identical inputs and --source-revision yields byte-identical artifacts. The source revision is supplied explicitly for release builds; working-tree is a local-development label, not a commit claim.

The index is a retrieval data structure, not a legal source. It retains each provision's review and temporal status. This first analyser is intentionally simple and inspectable; ranking policy, stop words, synonyms, stemming and BM25 are not yet part of this contract and must be benchmarked before adoption.

## Trust and promotion boundary

The current seed is an experimental, source-collated tranche. The build process may generate experimental artefacts from it so that engineering can progress, but it must preserve not_independently_reviewed, unknown effective-to boundaries and currentness_certified=false. No builder flag can promote a record. Legal promotion requires a separate provision-level review decision and evidence update.

## CI guarantees

The assistant corpus workflow validates the seed, runs integrity/build tests, builds twice in isolated output directories and byte-compares the artifacts. CI therefore checks reproducibility for the pinned Python/dependency environment. It does not certify legal correctness, source completeness, retrieval relevance, browser compatibility or currentness.


## Deterministic search engine (experimental)

The first search-only engine is in assistant/search/search_engine.py. It consumes the canonical built corpus and generated lexical index; it does not query the language model.

Build and query from the repository root:

    python assistant/corpus/build_corpus.py --output assistant/corpus/build
    printf '%s
' '{"contract_version":"1.0.0","request_id":"local-1","query":"section 2A","limit":5}' | python assistant/search/search_engine.py

The request and response use the versioned JSON contracts above. Results include matched fields and explicit score-contribution explanations. Before searching, the engine rejects mismatched corpus/index versions, provision sets, text hashes, logical IDs, review/temporal metadata and dangling postings. It also reconstructs the complete token-frequency projection from the canonical heading, provision path and body text, rejecting omitted, duplicate, inflated or fabricated postings. The baseline ranking is intentionally transparent: heading term frequency is weighted 4, provision-path frequency 3, body-text frequency 1, and an exact section-reference match adds 100. An exact full-heading phrase adds 20. Ties are resolved by stable provision-version ID. These are baseline weights, not empirically optimised relevance parameters.

The checked-in benchmark at assistant/search/benchmark.json contains a small labelled regression set for exact section references and a lexical query. Run it with:

    python -m unittest discover -s assistant/search/tests -v
    python assistant/search/evaluate_benchmark.py

The evaluator reports positive-case Recall@1, MRR, per-query-class Recall@1 and negative-query false-positive rate. CI currently requires Recall@1 of 1.0 and a false-positive rate of 0.0 on the checked-in fixture. The fixture now includes an unrelated-domain negative query. It is intentionally small and must not be represented as a statistically meaningful relevance evaluation. Expand it with independently labelled query classes and adversarial negatives before setting product-quality thresholds.

Historical as_of filtering excludes versions whose known commencement is after the requested date. When a candidate's effective-to boundary is unknown, the result remains a retrieval candidate but carries a prominent warning: its presence does not establish that it was operative on that date. Unknown commencement is likewise surfaced as indeterminate, never silently treated as an open interval. Corpus-wide experimental, legal-review and currentness warnings are carried in every response.

The seed contains no defined-terms registry or curated synonym set. The current engine therefore does not claim defined-term or synonym search. Those features require a separately sourced and versioned vocabulary artefact, with provenance and review status, rather than inferred legal definitions.


## Browser-native search client

assistant/browser/search-client.mjs is the framework-neutral browser implementation of the same versioned search contract. It runs locally over the static corpus and index; the query is never sent to a server. Its loader fetches only corpus.json and search-index.json from the application origin. It verifies the corpus/index version, provision set, exact text hashes and legal/temporal metadata with Web Crypto before enabling search. The module has no framework or model-runtime dependency.

A host application can import createSearchClient(corpus, index) when it has already loaded and validated the JSON assets, or loadSearchClient({ baseUrl }) to fetch the two static assets from its own origin. The returned client exposes an asynchronous search(request) method matching search-response.schema.json. The Python implementation is the reference/test harness; the browser implementation is checked against the same fixed expected-result fixtures.

Run browser tests after building the fixture corpus:

    python assistant/corpus/build_corpus.py --output /tmp/browser-corpus-build --source-revision test
    CORPUS_BUILD_DIR=/tmp/browser-corpus-build node --test assistant/browser/tests/*.test.mjs

CI pins Node.js 22 for these tests. No user interface or deployment entry point is claimed by this module; it is the browser-side retrieval adapter to be integrated after the repository's hosting surface is selected.


## Cross-runtime conformance

The shared request fixture at `assistant/search/parity-cases.json` is consumed by both the Python reference engine and the browser-native JavaScript client. CI builds one corpus/index pair, runs the same six requests through both implementations, and compares the complete JSON response values (including order, scores, explanations, review status, temporal status and warnings). The fixture covers exact-reference lookup, two lexical paths, historical exclusion, historical uncertainty and an unrelated-domain negative query. Exact-head CI run [51033076072](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51033076072) passed all six full-response comparisons. It is a runtime-consistency check, not a legal validation or relevance benchmark. Run the parity scripts from the repository root after building assets:

    CORPUS_BUILD_DIR=/tmp/corpus-build python assistant/search/run_python_parity.py > /tmp/python.json
    CORPUS_BUILD_DIR=/tmp/corpus-build node assistant/browser/tests/run-parity.mjs > /tmp/javascript.json
    python assistant/search/compare_parity.py /tmp/python.json /tmp/javascript.json


### Canonical provision detail and provenance

The resolver is intentionally separate from search ranking. Search results remain compact and stable; selecting a result resolves the immutable provision version and its provenance from the same validated corpus. Source records include their official URL, Gazette/instrument identity, source authority/review status, repository evidence path and locator where supplied. Legal events retain enacted-source and commencement/authority links. Missing links fail closed rather than yielding a partial-looking citation. The contract validates shape; it does not certify source authority, legal correctness or currentness.


## GitHub Pages hosting decision

The browser assistant is intended for GitHub Pages static hosting. Its application, canonical corpus and generated search index will be served as static assets; retrieval and provision-detail resolution execute in the visitor's browser. User queries are not sent to a backend. The repository is a project site, so the application must respect the repository-name path prefix and must not assume root hosting.

A minimal static application now lives in `assistant/site/`. It uses the existing browser search client and provision resolver, displays exact corpus text and linked source/event records, and uses only relative asset URLs so it can run under the GitHub Pages project-path prefix. Build it with `python assistant/site/build_site.py --output /tmp/pages-site --source-revision <commit>`; it emits the app plus `data/corpus.json`, `data/search-index.json` and `data/manifest.json`. The Pages workflow `.github/workflows/assistant-pages.yml` runs corpus, Python, browser and cross-runtime parity checks before uploading and deploying the static artifact. Enable GitHub Pages with **GitHub Actions** as the publishing source in repository settings before the first deployment. The detailed security/trust boundaries and acceptance criteria are in [the GitHub Pages deployment decision](../docs/assistant/GITHUB_PAGES_DEPLOYMENT.md). No frontend framework or backend is used, and this hosting implementation does not promote the experimental corpus or authorise public reliance on it.


## Current browser preview coverage

The browser research preview now indexes the complete Act structure represented in `source/domestic-violence-act-116-of-1998.md`: long-title/enactment particulars, preamble, arrangement, ss 1–22 (including inserted sections), and Schedule, as 54 searchable provision-version units. The corpus seed is `assistant/corpus/seed/dva-full-act-comparison.json`; the former three-provision seed remains as historical source-collation evidence, not the site default. 34 units originated as transcriptions from the SAFLII secondary comparison updated 3 April 2024; a growing subset now has provision-specific primary-source version and commencement records. This is complete searchable coverage of the source transcription, not an authoritative or certified consolidation. The A1 master collation remains open. The production-clearance warning is a governance warning and does not disable retrieval. The corpus remains unreviewed and currentness-uncertified; do not rely on it as operative law or legal advice.


**Current Pages deployment:** exact-head workflow [51377931497](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377931497) deployed code revision `cc0fcf9ad2270183160c818213a1b6912a31ede9` to GitHub Pages. Corpus validation passed with 54 provision-version units, 37 source records and 42 legal events; all 37 Chromium acceptance checks and 35 accessibility states passed; reviewer-workbench browser acceptance passed for 400 cases; deployment succeeded. The corpus has 41 provision-specific known effective-from dates. Section 4 now exposes its complete Act 14 of 2021 s 7 substitution, including ex parte/electronic filing, representative and child application rules, urgent consideration and clerk repository duties. Sections 2 and 3 are separately source-linked; sections 6–8 retain their whole-section/subsection histories. Section 6A remains without a commencement event. These are provenance/versioning improvements, not independent legal review or a currentness certification. Public site: https://zharia.github.io/legal-za-domestic-violence-act/ .


## Browser-local small language model (experimental)

The optional SLM adapter is in `assistant/slm/browser-slm.mjs`. It uses the Transformers.js text-generation pipeline with the ONNX-compatible `onnx-community/Qwen2.5-0.5B-Instruct` model, WebGPU execution and 4-bit quantisation. The model is loaded only after the user explicitly requests a generated research draft; model weights are downloaded from the model host and cached by the browser. The runtime module is pinned to Transformers.js 3.7.2. If WebGPU or model loading is unavailable, deterministic retrieval remains fully functional.

The SLM first re-ranks up to twenty lexical candidates using their exact provision text excerpts, but may return only the candidate IDs it was given. It then receives the question and up to four exact provision records resolved by the validated browser search client, together with their available source metadata, review status, temporal status and limitations. It is instructed to answer only from those records and return a structured answer plus provision IDs. The adapter rejects malformed output, citations to IDs not supplied as evidence, and non-insufficient answers with no citations. The interface displays the model output as an unreviewed research draft and links each accepted citation back to the exact provision record. This is a candidate-integrity and citation-integrity gate, not a proof that every generated sentence is correct. Model re-ranking is bounded by the lexical top-20 candidate pool and cannot recover a provision that deterministic retrieval failed to surface.

The SLM receives the selected historical date, when present, as an explicit temporal constraint; the interface disables local inference if the query or date has changed since the last deterministic search. The SLM does not rewrite the corpus, alter source text, determine commencement, infer effective dates, or promote legal-review/currentness status. It is not fine-tuned on South African legislation and must not be described as a legal expert. Model weights/runtime are fetched externally; question text and provision passages are processed in-browser and are not sent to a hosted inference endpoint. The first model download may be substantial. A WebGPU-capable browser is recommended for speed but is not mandatory. Tests exercise prompt construction, response validation and citation allow-listing with a mocked runtime; they do not certify model quality. A dedicated labelled answer-quality and adversarial evaluation set remains necessary before any production claim.

## Experimental MiniSearch evaluation

An isolated MiniSearch 7.2.0 experiment runs in Assistant corpus CI to assess exact, prefix and fuzzy lexical retrieval against a small exploratory fixture. It is not loaded by the published browser assistant and does not replace the canonical BM25-style engine. Method, metrics and promotion gates are documented in [`docs/MINISEARCH_EVALUATION.md`](../docs/MINISEARCH_EVALUATION.md). The experiment does not provide semantic retrieval or legal validation.


## Versioned lexical knowledge bundle

The corpus builder now emits content-addressed immutable copies of the canonical corpus and BM25F inverted index under `releases/<corpus-sha256>/`, alongside the compatibility-path copies. Manifest version 1.1.0 is the authoritative release pointer: it declares each asset path, media type, SHA-256, byte length, corpus version and (for the index) analyser/format version. Identical canonical corpus bytes therefore resolve to the same immutable release directory; a changed corpus receives a different path. The build remains deterministic for identical inputs and source-revision metadata.

The browser loader is manifest-first. It fetches the manifest, rejects unsupported manifest/asset-contract versions and malformed or traversal-like asset paths, loads the declared same-origin immutable assets, verifies byte lengths and SHA-256 checksums, checks corpus-version agreement, and only then enables the existing full corpus/index structural validation. The app may continue to read the compatibility `data/corpus.json` path for initial table-of-contents rendering; search itself uses the manifest-addressed bundle.

MiniSearch remains a CI-only experiment at this stage. Its serialised index is not yet a release asset and is not a production dependency. The next Phase 1 increment is to add the optional prebuilt MiniSearch artefact and its explicit experiment metadata, followed by broader retrieval evaluation. BM25F remains the production search engine. The new bundle still inherits the canonical corpus's experimental, unreviewed and currentness-uncertified status.


### Experimental MiniSearch bundle asset

The Pages build optionally publishes a pre-generated MiniSearch 7.2.0 index alongside the corpus and BM25F index. CI generates the asset twice and byte-compares it before packaging. Manifest 1.2.0 may declare it as `assets.experimental_minisearch`, including its immutable path, SHA-256, byte length, corpus version, engine/package version, configuration hash and explicit `experimental_non_production` status.

The browser currently ignores this optional asset and continues to use the verified BM25F index. The asset exists for controlled evaluation and future candidate-fusion work; it is not a production search dependency. Its presence must not be interpreted as semantic retrieval or legal validation. Build it with `node assistant/search/build_minisearch_asset.mjs` after installing the pinned `minisearch@7.2.0` package and generating the corpus build.

## Latest site-development progress — 23 December 2026

The current public-site development record is maintained in [the GitHub Pages legal-agent site progress note](../docs/assistant/SITE_PROGRESS_2026-12-23.md). It records the latest Pages CI review, the respondent/application/variation intent boundary, exact commits and remaining website-only tasks. The Lean formalisation stream is outside this site-development scope.


### Latest query-intent increment — 23 December 2026

The existing deterministic answer routes now recognise broader ordinary-language queries about territorial jurisdiction (section 12), available protection-order terms (sections 7/9), and breach/police response (sections 8/17). Positive/negative unit tests and browser acceptance cover the new phrasings and verify visible statutory citations. A route-precedence defect that sent workplace-jurisdiction questions to the generic application answer was corrected.

Exact-head Pages workflow [51282354746](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51282354746) passed validation and deployed the fail-closed guidance change: 20 Chromium checks, 12 accessibility states, 14 cross-runtime parity requests, retrieval Recall@1 1.0, MRR 1.0 and zero false positives. The exact respondent-breach query is covered in Chromium acceptance. See [site progress](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the regression record and remaining tasks.


### First-person no-contact breach query — 23 December 2026

The existing section 8/17 answer route now recognises first-person descriptions of prohibited contact where the question expressly identifies a no-contact condition or contact ban. Exact-head Pages run [51283909927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51283909927) passed validation and deployment, including Chromium acceptance of the positive query and both statutory citations. A follow-up unit test asserts that unwanted contact without a stated order restriction does not trigger the curated breach answer; exact-head workflow [51284561981](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51284561981) also passed validation and deployment, with 20 Chromium checks, 12 accessibility states and 14 parity requests passing. This is intent matching only; it does not decide whether an act breached an actual order. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the complete verification record.

### Keyboard-accessible provision navigation — 23 December 2026

The provision reader now receives keyboard focus when opened, closes with Escape, and restores focus to the invoking result/citation when closed. Chromium acceptance covers both Escape and the explicit Close control. Code commit: `7494bbaa2e962ed06a4786fa870d4c8f7bf02076`; browser test commit: `6cd33f011728bd944bd1fb97d33d9b0f2554dbf5`. Exact-head Pages workflow [51313159198](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51313159198) passed validation and deployment. Chromium acceptance passed all 20 checks with 12 accessibility states; see the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the full metrics. This is a navigation/accessibility refinement only; it changes neither legal content nor search ranking.
### Named provision-reader landmark — 23 December 2026

The inline statutory provision reader now exposes a named `region` landmark whose accessible name follows the displayed provision heading. Chromium acceptance checks the named landmark. This is not a modal and does not introduce a focus trap. Commits: `c479d7ffb2c3342e7de764ec46c0c959a91ea441`, `96ce366334fb30539825bebf16f991fd768840c9`, `3a28386c7d1618740c1f6c44e6646067dd5041b7`. Exact-head Pages workflow [51318218878](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51318218878) passed the complete Chromium suite and deployment, including the named-landmark assertion; the landmark is live. A later intent-boundary refinement is recorded in the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md).

### Missed court dates and protection-order return dates — 23 December 2026

The public assistant now has a dedicated ordinary-language route for missed/forgotten court dates, inability to attend, failure to appear and missed Domestic Violence Act return dates. It begins with immediate practical triage (contact the court, establish the recorded outcome and next date, obtain any order, and contact legal representation), then distinguishes the complainant/applicant and respondent outcomes under the amended section 6 where an interim protection order did or did not exist. It also covers both parties' absence. The statutory explanation is expressly limited to DVA protection-order proceedings; criminal, civil and other court processes are not conflated with it. The first exact-head workflow exposed two browser-test assumptions about repeated section-level citations: a fixed citation-button count and an ambiguous click matching three identical section 6 citations. Both assertions were corrected (the test checks for required section citations and clicks the first matching section 6 control). Exact-head Pages workflow [51318218878](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51318218878) subsequently passed: all 21 Chromium site checks, the 400-case reviewer-workbench browser acceptance, artifact upload and Pages deployment. The workflow logs explicitly confirm that the missed-court-date answer renders and distinguishes both DVA parties, and that the provision reader works. The deployed build corresponds to source commit `b792c51d2e42ffbac255b9d9028e7aabaec2f144`. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for implementation, sources, regression coverage, CI diagnosis and commits.


### Prospective and hypothetical court-attendance wording — 23 December 2026

The missed-date matcher now distinguishes a person who has already missed (or is uncertain whether they missed) a hearing from someone trying to avoid missing a future date. Prospective and explicitly negated queries fall back to ordinary search instead of receiving post-absence guidance. Hypothetical formulations such as “What happens if I did not attend court?” and “What happens if I couldn't attend court?” are recognised, including when the missed-attendance phrase follows role/context wording. Exact-head Pages workflow [51322823024](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51322823024) passed 23 legal-guidance unit tests, 21 Chromium checks, 13 accessibility states, 14 cross-runtime parity requests, retrieval Recall@1 1.0 / MRR 1.0, 400-case reviewer-workbench acceptance and Pages deployment. Deployed source commit: 1d13101a9a387f557d6508573da167f555de16e6. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the defect analysis and regression details.

### Latest route-boundary work — 23 December 2026

The section 10 variation route now distinguishes variation/setting aside of an issued final protection order from withdrawal of a pending application and hearing-date changes. Exact-head workflow [51323738957](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51323738957) passed validation and deployment, including the Chromium negative check for a hearing-postponement query.

The breach route now excludes explicit criminal bail/release-condition queries. The matcher, unit tests and browser regression are on `main` at code commit `1cc3bf67b440f71b6cafa5a719fa075201e54e85`. Exact-head workflow [51324896023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51324896023) passed validation and Pages deployment: 24 legal-guidance tests, 21 Chromium checks, 13 accessibility states, 14 cross-runtime parity requests, retrieval Recall@1 1.0 / MRR 1.0 and 400-case reviewer-workbench acceptance passed. The deployed artifact identifies the tested code revision. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the defect analysis, negative boundaries and intermediate CI diagnosis.

### Respondent-notice scope boundary — 23 December 2026

The respondent-notice route now requires identifiable DVA context across the full query. Bare employment/civil “notice to show cause” queries and unqualified respondent/return-date wording fall back to ordinary search; protection-order notice, served papers, interim-order and DVA return-date phrasings remain supported. Unit and Chromium regressions cover both sides of the boundary.

Exact-head Pages workflow [51326249316](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51326249316) passed validation and deployment. It passed 25 legal-guidance tests, 21 Chromium checks, 13 accessibility states, 16 browser-native tests, 5 browser-local SLM contract tests, 14 cross-runtime parity requests, retrieval Recall@1 1.0 / MRR 1.0 and the 400-case reviewer-workbench acceptance. The deployed artifact identifies application source revision `99694441dc5f714182a1e86aec550f2e54e31536`. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the defect analysis, positive/negative examples, intermediate CI diagnosis and deployment evidence.


### Application and harassment scope boundary

The structured application, harassment and child/third-party answers explicitly distinguish DVA procedure from the threshold question whether the Act applies to the underlying conduct and relationship. Harassment guidance does not infer DVA eligibility from labels such as neighbour or colleague and preserves the possible Protection from Harassment Act route where applicable. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md) for the implementation and exact-head verification.


### Historical-date query boundary

When a visitor selects an “as at” date, the site suppresses present-day curated answer routes because those routes do not yet have independently validated temporal models. The date-filtered deterministic provision search remains available, with corpus warnings about unknown or incomplete effective dates. This prevents a current explanation from being presented as a historical legal answer. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md).


### Search-result source classification

Search result cards display the number and recorded authority classes of linked source records (primary official and/or secondary comparison). The label is explicitly a provenance classification, not proof of legal correctness; the full provision reader retains individual source review statuses and links. Chromium acceptance covers primary-only and mixed-source examples. See the [site progress record](../docs/assistant/SITE_PROGRESS_2026-12-23.md).

## Provision-reader source evidence

The provision reader presents each linked source's **authority classification** separately from its **source review status**. It also exposes the recorded locator, Gazette/publication and review dates, repository evidence reference and source URL where available. Missing classification, review status, locator or URL is stated neutrally; unresolved declared source IDs produce an explicit incomplete-evidence warning. These fields describe recorded provenance and review activity, not legal correctness or independent legal approval.

Chromium acceptance checks the distinction between a primary-official source classification and its image-review status, as well as the exact locator and recorded source URL. This UI improvement does not certify the corpus as current or independently legally reviewed.


## Provision-level source navigation

The provision reader presents a provision-specific Gazette/instrument locator separately from the linked instrument records and makes recorded repository evidence paths directly navigable. Instrument-level evidence paths are also linked individually. Missing metadata remains explicit. These links expose existing corpus records; they do not certify source completeness, legal correctness or currentness.

## Temporal-boundary visibility

The provision reader displays effective-from and effective-to dates alongside their recorded certainty/status. An unestablished effective-to date is explicitly not treated as proof that a provision remains in force. In the current experimental corpus, 42 of 54 provision-version units have a provision-specific known effective-from date and none has an established effective-to date. This is not a currentness certification.


## Public-site temporal metadata guard

A provision's legal commencement date must come from an authoritative commencement instrument or publication-commencement clause, not from the date printed on a secondary consolidated comparison. The corpus validator rejects a dated `consolidated_comparison` operation. The remaining 34 undated searchable units are being reconciled to the bounded provision-version interval register; dates will be added only with primary-source/event links and explicit treatment of the 28 January 2022 publication commencement and the still-uncommenced s 6A. See [the temporal-boundary audit](../../docs/assistant/PUBLIC_SITE_TEMPORAL_BOUNDARY_AUDIT_2026-12-23.md).


### Publication commencement

The corpus supports `publication_commencement` events separately from proclamation-based commencement. A publication event must cite an amending Act, identify that same Act as the enacted instrument, and match its recorded publication date. This is required for Act 14 of 2021 section 28(2), under which DVA section 19A commenced on publication (28 January 2022). The current secondary-consolidation seed record remains undated until its enacted text is independently source-linked; see the site progress record.


### Section 19A provision version

DVA section 19A is represented as a versioned insertion under Act 14 of 2021 section 26, with a separate publication-commencement event on 28 January 2022 under section 28(2). Its provision-specific source record is text-checked at printed folio 62; the source collation does not claim a fresh page-image inspection. The 2024 consolidation is retained only as comparison evidence. The version's later history and continuing force remain uncertified.


### Section 6A — enacted but not commenced

The site represents DVA s 6A as inserted by Act 14 of 2021 s 12, but with `effective_from` unknown and no commencement event. Proclamation R.117/2023 expressly excluded it. The bounded official-source review did not locate a later commencement proclamation; that is not proof none exists. The provision wording remains a secondary consolidated transcription pending provision-specific Gazette collation. Do not treat repository implementation progress as commencement.


### Section 4A source-linked version

DVA s 4A is represented as an Act 14 of 2021 s 8 insertion effective 14 April 2023 under Proclamation R.117 of 2023. Its provision-specific source record links the exact Gazette collation for printed pages 24 and 26, including page-image inspection. The secondary consolidation remains comparison evidence. Later amendment history and independent legal review are not certified.


### Current temporal coverage snapshot

Of the 54 searchable provision-version units, forty-two have provision-specific known effective-from dates (ss 2(a), 2(b), 2(c), 2A, 2B, 3, 3A, 4, 4A, 5, 5A, 5B, 5C, 6, 7(1)–(2), 7(3), 7(4), 7(4A), 7(5), 7(6), 7(7), 8(1), 8(2), 8(3), 8(4)–(5), 8(6), 9, 10(1)–(2), 10(3), 11(1), 11(2), 12(1)–(2), 12(3), 13(1), 13(2), 14, 15, 16, 17, 17(1)(d), 18A, 18B and 19A). Section 6A is represented as enacted but not commenced, with no commencement event. The remaining 10 substantive/structural units and one descriptive enactment/long-title unit still require source-linked version records or finer-grained temporal treatment. See [the public-site temporal-boundary audit](../../docs/assistant/PUBLIC_SITE_TEMPORAL_BOUNDARY_AUDIT_2026-12-23.md).


### Sections 5A–5C source-linked versions

DVA ss 5A–5C are represented as separate insertions under Act 14 of 2021 s 10, each effective 14 April 2023 under Proclamation R.117 of 2023. Their provision-specific source record links the Gazette page-image collation for printed pages 32, 34, 36 and 38. The secondary consolidation remains comparison evidence, not the insertion authority.


### Sections 18A and 18B source/commencement links

DVA ss 18A and 18B are represented as Act 14 of 2021 s 24 insertions, effective 14 April 2023 under Proclamation R.117 of 2023. Their source record links the bounded text-layer collation in `source/sections-18a-18b-exact-gazette-collation.md`, which checks the inserted wording against the current transcription and records the s 18B(2)(e) correction. It relies on existing page-image coverage and does not claim fresh page-image inspection. The 2024 consolidated text remains linked as comparison evidence.


### Section 15 source and commencement version

DVA s 15 is represented as a whole-section substitution under Act 14 of 2021 s 20, effective 14 April 2023 under Proclamation R.117. Its source record links `source/section-15-exact-gazette-collation.md`, which checks the complete replacement wording against the official Gazette text and current transcription. The collation relies on existing page-image coverage and does not claim fresh page-image inspection. The 2024 consolidation remains comparison evidence, not the amendment authority.


### Section 16 source and commencement version

DVA s 16 is represented as a whole-section substitution under Act 14 of 2021 s 21, effective 14 April 2023 under Proclamation R.117. Its source record links `source/section-16-exact-gazette-collation.md`, including the enacted statutory citation details. The collation records that the Department of Justice consolidated PDF omits “(Act 32 of 1944)” from the Magistrates’ Courts Act reference; the versioned site record follows the enacted amending Act. The collation relies on existing page-image coverage and does not claim fresh page-image inspection.


### Section 17 historical version split

Section 17 is now represented as two distinct temporal units: the Act 14 of 2021 section 22 whole-section replacement effective 14 April 2023 through 2 April 2024, and the Act 15 of 2023 section 19 paragraph-only replacement of section 17(1)(d), effective on publication on 3 April 2024. The later paragraph is separately indexed and linked to its freshly image-checked Gazette collation. This prevents the 2024 declaration route from being backdated into the 2023 version.


### Section 10 subsection-level lineage

Section 10 is now split into the Act 14 of 2021 section 16 substitutions of subsections (1) and (2), effective 14 April 2023, and the original subsection (3), retained and text-checked against the original Act from 15 December 1999. The reader no longer assigns one date to the whole section. The retained subsection has its own original-Act and Proclamation 97 commencement links; the substituted subsections link Act 14 section 16 and Proclamation R.117.


### Sections 12 and 13 subsection-level lineage

Section 12 is now split between the 2023 substitution of subsections (1)–(2) and the retained original subsection (3), Republic-wide enforceability. Section 13 is split between the 2023 substitution of subsection (1) and the retained original subsection (2), the State financial-assistance regulation requirement. The retained subsections have separate original-Act and Proclamation 97 links; the substituted text has separate Act 14 and Proclamation R.117 links. Section 13's versioned operative text omits the bracketed “forthwith” deletion markup and preserves “must be effected immediately”.


### Section 11 subsection-level lineage

Section 11 is now split between retained subsection (1), the original attendance rule effective from 15 December 1999, and substituted subsection (2), the publication prohibition introduced by Act 14 of 2021 section 17 and effective 14 April 2023. The retained subsection links to the original Act and Proclamation 97; the substituted subsection links to Act 14 and Proclamation R.117. The two provisions have separate version identifiers, source locators and commencement events.


### Section 14 original version

Section 14 is now represented as a separate original-enactment version, effective from 15 December 1999 under Proclamation 97. The retained-text collation checks the complete legal-representation sentence against the original Act and records no discrepancy in the bounded five-Act amendment corpus. This is not a certification against later or unindexed amendments.


### Section 14 original version

Section 14 is represented as a separate original-enactment version, effective from 15 December 1999 under Proclamation 97. The retained-text collation checks the complete legal-representation sentence against the original Act and records no discrepancy in the bounded five-Act amendment corpus. This is not a certification against later or unindexed amendments.


### Section 9 whole-section substitution

Section 9 is now represented as the complete substitution made by Act 14 of 2021 section 15, effective 14 April 2023. The provision record links the official Gazette, the section-specific collation and the visually inspected amended page images. The corrected section 9(1)(a)–(b) wording preserves the distinct “related person” category and the coordinated alternative application route. This does not certify later amendment history or current force.


### Section 8 subsection-level version history

Section 8 is now split into five provision-version units: amended subsection (1); retained subsections (2) and (3); amended subsections (4) and (5) as one joint amendment operation; and amended subsection (6). This preserves the original 1999 warrant-duration and further-warrant rules separately from the 2023 amendments. The source audit records visual inspection of the amended Gazette pages and the corrections to subsection 4(c) and subsection 6. The enacted wording is “lay a charge”, not “lay a criminal charge”.
