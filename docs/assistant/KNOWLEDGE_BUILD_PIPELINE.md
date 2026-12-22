# Assistant knowledge-build pipeline milestone

**Status:** Phase 0 complete; Phase 1 lexical bundle and optional serialised MiniSearch experiment asset implemented, validated and deployed. Broader independent legal relevance labelling remains outstanding.  
**Scope:** The browser-local Domestic Violence Act research assistant, its corpus-derived assets, retrieval evaluation and GitHub Actions delivery.  
**Non-goal:** This milestone does not formalise statutory meaning, certify the corpus as current law, or replace legal source review.

## Objective

Move expensive, deterministic knowledge preparation out of the browser. The browser should consume a coherent, versioned bundle whose inputs, transformations, compatibility and integrity are explicit. The canonical corpus remains the sole source of provision wording and provenance; generated indexes and derived knowledge are disposable projections.

## Existing implementation verified on main (22 December 2026)

- `assistant/corpus/build_corpus.py` deterministically builds `corpus.json`, a Unicode-token inverted `search-index.json`, and `manifest.json`.
- The manifest already records schema/seed/output SHA-256 hashes, builder version, source revision, record counts, legal-review state and currentness certification.
- The browser validates corpus/index compatibility, exact provision text hashes, temporal/review metadata and the complete posting projection before search.
- GitHub Actions already validates corpus and search tests, runs Python/browser parity, evaluates labelled fixtures, double-builds the corpus and deploys static Pages assets.
- MiniSearch 7.2.0 is installed transiently in CI for a separate exact/prefix/fuzzy experiment. It is not a production browser dependency and its index is not deployed.
- The existing Pages build regenerates the canonical corpus/index at deployment time. The published app consumes static JSON assets.

This means the project already has the foundation for pre-generated lexical assets. The outstanding work is to make the build outputs a formally versioned knowledge bundle, improve promotion/reproducibility controls, and add further derived artefacts without confusing them with legal authority.

## Target bundle contract

A single manifest is the entry point for a release. It must identify:

- manifest schema/version and compatible consumer contract versions;
- corpus version, canonical seed hash, schema hash, corpus hash and source revision;
- each asset's immutable versioned path, media type, byte length and SHA-256;
- lexical analyser and index format versions, including ranking-engine compatibility;
- optional MiniSearch index version, package version and configuration hash;
- optional embedding model identifier/revision, dimensions, chunker version and vector format;
- optional knowledge-graph and terminology artefact versions;
- generation timestamp for observability only (never as a legal effective date);
- legal-review, source-currentness and experimental-status warnings copied from the canonical corpus.

Asset URLs should be immutable and content-addressed. The manifest is published last as the release pointer. A failed or partial build must never replace the last valid manifest. Consumers reject unknown required major versions, mismatched corpus versions, checksum failures, missing assets and incompatible analyser/index versions. A compatibility alias may be retained during migration, but the manifest is authoritative.

## Phased implementation

### Phase 1 — reproducible lexical knowledge bundle (current)

1. Treat the existing BM25F inverted index as a build artefact, not a browser-generated structure.
2. Add content-addressed immutable asset paths and manifest asset descriptors (hash, size, format, corpus version).
3. Generate and deploy a serialised MiniSearch index as an optional experimental asset, pinned to MiniSearch 7.2.0 and isolated from the production BM25F path.
4. Include statutory-reference lookup and curated terminology/synonym artefacts only when they have explicit source/review metadata. Do not infer legal synonyms from model output.
5. Add schema, compatibility, checksum, deterministic-build, missing/corrupt-asset and corpus/index-pair tests.
6. Publish build outputs as a GitHub Actions artifact between validation and Pages deployment; publish immutable static assets with the Pages artifact. Keep Actions cache for dependencies/model downloads/intermediate acceleration only, never as production storage.
7. Record retrieval metrics for each engine/configuration against the same labelled fixture. Keep MiniSearch non-production until a broader independently labelled evaluation justifies promotion.

**Acceptance:** two clean builds yield identical content hashes for identical inputs; all manifest paths resolve; checksums and schema validate; corpus/index compatibility is enforced; the existing BM25F results and Python/browser parity remain unchanged; MiniSearch remains opt-in/experimental.

### Phase 2 — semantic retrieval

1. Benchmark compact embedding models against a labelled South African legal-query set before choosing a model. Record model revision, licence, language coverage, runtime footprint and browser compatibility.
2. Chunk by legal structure (provision, subsection, paragraph, schedule item), not arbitrary token windows.
3. Give every chunk a stable ID, parent provision/version, exact text locator, source/provenance links, effective-date boundaries and corpus version.
4. Precompute document embeddings in CI. Query embeddings are computed locally at runtime; cache them by normalised query plus model and corpus versions.
5. Start with brute-force cosine similarity for the current corpus. Introduce ANN/HNSW only when measured corpus size and latency justify it.
6. Fuse exact statutory resolution, BM25F, MiniSearch and vector candidates using a measured rank-fusion policy; apply temporal filtering and provenance checks before SLM re-ranking.
7. Keep semantic retrieval disabled by default until Recall@k, MRR, false-positive, temporal and adversarial tests pass.

**Acceptance:** labelled retrieval improvement over lexical-only baseline without regressions in exact-reference resolution, negative-query behaviour, temporal exclusion or provenance. No embedding artefact alone is evidence of semantic capability.

### Phase 3 — derived legal knowledge

Build separately versioned, source-grounded projections:

- provision cross-reference graph (incoming/outgoing references);
- defined-term and terminology index;
- amendment instrument-to-provision lineage;
- commencement/effective-date event graph;
- related-provision associations;
- provision summaries with exact source/provision references and explicit review status.

Each edge or derived assertion must retain provenance, derivation method/version and review status. Derived summaries never replace the exact canonical provision text. No inferred relationship may silently become an operative-law assertion.

### Phase 4 — incremental builds and browser caches

- Hash each chunk/projection and key outputs by corpus hash, model revision, chunker/analyser version and pipeline version.
- Reuse unchanged embeddings only when every relevant key component matches; regenerate changed chunks and remove deleted chunks.
- Use Cache API/IndexedDB for immutable bundle assets and query embeddings/results. Key cached data by manifest/corpus/model versions and historical date where relevant.
- Cache retrieval data, not generated legal answers. Avoid stale answer reuse.
- Use immutable URLs and atomic manifest promotion; provide rollback to a previously published manifest.
- Measure browser storage, download size, cold/warm startup and cache invalidation.

For the current 37-unit corpus, full deterministic rebuilds are simpler and preferable. Incremental generation is deferred until corpus growth makes it worthwhile.

## GitHub Actions responsibilities

- **Validation:** source/corpus schema, provenance graph, temporal metadata and deterministic corpus build.
- **Lexical build:** BM25F index, optional MiniSearch index, reference map and reviewed vocabulary.
- **Semantic build (Phase 2):** pinned model/chunker, embeddings and vector metadata.
- **Knowledge graph (Phase 3):** cross-reference, definition and amendment-lineage projections.
- **Evaluation:** retrieval metrics, negative/adversarial queries, temporal boundaries, parity and asset integrity.
- **Release/deploy:** assemble immutable bundle, upload workflow artifact, verify it, then publish Pages. Use trusted push/manual/scheduled events for publication; do not promote untrusted pull-request caches or outputs.
- **Caching:** use Actions cache for dependency and model-download acceleration; use workflow artifacts for job-to-job transfer; use Pages or versioned release assets for runtime delivery. Never make an Actions cache key a runtime URL or source of truth.

Prefer a small number of coherent jobs and reusable workflows where they remove duplication. Do not create a proliferation of workflows before parallelism or independent lifecycle warrants it.

## Governance and safety invariants

- The seed corpus and source records remain canonical; generated artefacts are reproducible derivatives.
- Preserve the current experimental corpus state, unreviewed status and `currentness_certified=false`.
- Unknown effective dates remain unknown; retrieval filters must not convert uncertainty into a legal conclusion.
- Exact statutory-reference resolution is not replaced by fuzzy or semantic matching.
- All retrieval candidates resolve back to exact corpus provision versions and source records.
- No generated summary, embedding, similarity score or SLM answer can amend the corpus or establish legal effect.
- Do not store user queries, personal narratives or generated legal answers in shared build caches.
- A green workflow demonstrates engineering checks only, not legal correctness or currentness.

## Current outstanding work

- [x] Add content-addressed immutable asset paths and manifest descriptors.
- [x] Make the browser loader resolve assets through the manifest and verify declared hashes.
- [x] Generate an optional serialised MiniSearch index in the build pipeline and publish it as experimental only.
- [x] Add bundle/manifest schema and corruption/compatibility tests.
- [x] Preserve the existing Pages artifact hand-off between the validated build job and the separate deployment job; no redundant generic artifact layer is required.
- [x] Expand the targeted retrieval fixture to cover statutory references, heading retrieval, fuzzy/prefix queries, negative domains and temporal exclusions. Independent legal relevance labelling remains outstanding.
- [ ] Benchmark embedding models and chunking only after Phase 1 acceptance.
- [ ] Add provenance-bearing cross-reference/definition/amendment graph artefacts after Phase 2 design is settled.
- [ ] Add content-addressed incremental reuse and browser IndexedDB caching only when justified by measurements.

## Current milestone decision

Proceed with Phase 1. Do not begin embeddings, vector databases, broad knowledge graphs or incremental caching merely to complete a checklist. The immediate engineering value lies in a manifest-governed, immutable, verifiable lexical bundle and a CI pipeline that can reproduce and publish it atomically.


## Phase 1 implementation log — 22 December 2026

Implemented and deployed the lexical bundle foundation:

- Corpus builder now emits immutable copies at `releases/<corpus-sha256>/corpus.json` and `search-index.json`, while retaining compatibility-path copies.
- Manifest 1.1.0 declares immutable paths, media types, SHA-256 checksums, byte lengths, corpus versions, index format and analyser compatibility, plus release ID.
- Added `assistant/contracts/knowledge-manifest.schema.json` and schema tests, including invalid-hash rejection.
- Browser loader now fetches the manifest first, validates supported versions and safe relative paths, fetches the immutable same-origin assets, verifies byte lengths and checksums, checks corpus-version agreement, then performs the existing strict corpus/index structural validation.
- Added browser tests for manifest-first resolution and checksum tampering; site tests verify the immutable files are present in the deployable Pages tree.
- BM25F remains the live production retriever. MiniSearch remains CI-only and is not yet included as a runtime asset.

Exact-head Assistant corpus validation passed in [run 51147372665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51147372665), including corpus integrity/build tests (20), search/resolver regressions (24), browser tests, SLM contract tests, MiniSearch evaluation, Python/JavaScript response parity, benchmark evaluation and deterministic double-build. Exact-head Pages validation and deployment passed in [run 51147372663](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51147372663). The published Pages artifact includes the manifest-addressed immutable corpus/index assets. These are engineering checks only; they do not upgrade legal review, source authority or currentness status.


## Phase 1 MiniSearch asset and evaluation increment — 22 December 2026

Implemented:

- Added `assistant/search/build_minisearch_asset.mjs`, pinned to MiniSearch 7.2.0. It builds a deterministic serialised index from the exact corpus build, with explicit fields, boosts, Unicode tokenisation, prefix/fuzzy configuration, corpus version, provision count and non-production status.
- Extended manifest to 1.2.0 and its schema with an optional `experimental_minisearch` asset descriptor. The descriptor includes immutable content-addressed path, byte length, SHA-256, corpus version, engine/version, experimental status and configuration hash.
- Pages CI installs the pinned package, builds the serialised asset twice and byte-compares the results, then packages it under the same immutable corpus release directory. It verifies the deployed bytes against the manifest. The browser loader accepts manifest 1.2.0 but deliberately does not load or invoke the experimental MiniSearch index.
- Added site-build tests for asset packaging, descriptor integrity and rejection of corpus-incompatible indexes.
- Expanded the MiniSearch fixture from 10 to 25 cases, adding provision-heading retrieval across the Act, multiple negative domains and existing exact-reference/fuzzy/prefix/temporal classes.

An earlier run on the expanded 25-case fixture (before the last two query refinements) showed BM25F Recall@1 0.8095, Recall@5 0.8571 and MRR 0.8333; MiniSearch prefix+fuzzy reached 1.0000 on all three ranking measures. Both had a 0.3333 false-positive rate on the three negative cases, while temporal exclusion passed. This is a useful signal, not a promotion result: the negative fixture exposed a false positive and the evaluation set remains small and hand-labelled. The fixture was refined to make one witness query more discriminative and replace an overlapping negative query; rerun metrics are required before drawing further conclusions.

MiniSearch remains a published experimental asset, not a production retrieval engine. The exact-reference resolver, temporal handling, BM25F path and SLM contract are unchanged. No semantic embeddings, vector database, or derived legal-knowledge graph have been introduced.


### Phase 1 CI and retrieval evidence — expanded fixture

The exact-head corpus workflow passed on commit `82eeb5dad5183341ddfd357e4fd9e032fa506b7d` in [run 51149354347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149354347). The 25-case targeted fixture produced:

| Engine/configuration | Recall@1 | Recall@5 | MRR | False-positive rate | Temporal exclusion |
|---|---:|---:|---:|---:|---:|
| BM25F baseline | 0.8571 | 0.8571 | 0.8571 | 0.0000 | 1.0000 |
| MiniSearch exact | 0.8571 | 0.8571 | 0.8571 | 0.0000 | 1.0000 |
| MiniSearch prefix | 0.9048 | 0.9048 | 0.9048 | 0.0000 | 1.0000 |
| MiniSearch fuzzy | 0.9524 | 0.9524 | 0.9524 | 0.0000 | 1.0000 |
| MiniSearch prefix + fuzzy | 1.0000 | 1.0000 | 1.0000 | 0.0000 | 1.0000 |

The serialised index is 77,832 bytes for 37 provision documents. This is a small-corpus, single-CI-run measurement; latency is not treated as a general browser-performance result. The fixture remains targeted and hand-labelled, so the metrics support further investigation, not production promotion or a claim of legal relevance.

The Pages workflow on the same implementation commit successfully ran corpus/search/site tests, generated the MiniSearch asset twice with byte-identical output, verified the manifest-declared asset checksum/size/version, completed Python/browser parity and benchmark stages, built the Pages artifact, and deployed it successfully in [run 51149354426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51149354426).

The existing workflow already transfers the validated site using `actions/upload-pages-artifact` and deploys it in a separate dependent job. A second generic workflow artifact would duplicate that hand-off and is not required.


### Serialisation round-trip hardening

The MiniSearch build script now rehydrates its serialised `toJSON()` payload using `MiniSearch.loadJSON` with the same field, tokeniser, term-processing and search options, then verifies document count and a real query before emitting the asset. The exact-head corpus workflow passed this check, deterministic double-generation, the 25-case retrieval experiment and all existing assistant tests in [run 51150616463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51150616463). This closes the gap between proving that JSON output is deterministic and proving that the published index is actually reloadable and searchable.


The round-trip-hardened build was also published successfully: [Pages run 51150616578](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51150616578), built from implementation commit `07811429a70c0167c142150543eb94fc2359d459`. Both validation and the separate Pages deployment job completed successfully.


## Independent legal-query evaluation set — 22 December 2026

Established the annotation protocol in [LEGAL_QUERY_EVALUATION.md](LEGAL_QUERY_EVALUATION.md) and added a 24-case draft query pool at `assistant/search/legal-query-annotation-pool.json`. The pool spans English paraphrases, Afrikaans and isiZulu paraphrases, ambiguous statutory references, adversarial negatives and temporal questions. It intentionally contains no expected provision IDs: every case remains pending independent review, and the pool is not scored by retrieval CI. A structural validator checks case identity, language/stratum coverage and the absence of self-assigned gold labels. The corpus workflow runs this validator. This creates the reproducible annotation substrate; it does not claim independent legal review has occurred. BM25F remains production, MiniSearch remains experimental, and embedding evaluation is gated on an adjudicated, frozen development/held-out dataset.
