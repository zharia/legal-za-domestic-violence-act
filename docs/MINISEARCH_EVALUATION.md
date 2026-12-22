# MiniSearch retrieval experiment

**Status:** experimental evaluation only. MiniSearch is not the production search engine and is not loaded by the published browser assistant.

## Question

Can MiniSearch improve retrieval for partial terms, prefixes and common misspellings without weakening exact statutory-reference lookup, temporal filtering, source provenance or deterministic behaviour?

## Current baseline

The browser and Python engines retain the existing field-weighted BM25-style implementation. It has distinct heading, provision-path and body-text weights, explicit statutory-reference recognition, exact-reference ranking, temporal filtering and explainable results. The browser client also validates that the index is an exact projection of the corpus. These behaviours are the control group, not disposable implementation details.

## Experimental design

- Pin MiniSearch to **7.2.0** (MIT; zero runtime dependencies).
- Build an ephemeral in-memory projection from the canonical corpus. Do not alter the corpus or its existing search-index contract.
- Index heading, provision path and provision text as separate fields with boosts of 3.0, 2.5 and 1.0.
- Use the same Unicode letter/number token family and lowercase normalisation as the browser search client.
- Compare exact lexical, prefix-only, fuzzy-only and combined prefix-plus-fuzzy configurations.
- Keep exact statutory-reference recognition and temporal filtering outside MiniSearch. Exact references receive a strong ranking boost only when the provision path itself matches the parsed section identifier.
- Report Recall@1, Recall@5, MRR, false-positive rate, class-level pass rate, index build time, serialised index size and per-query latency.

The exploratory fixture adds statutory-reference variants, partial terms and deliberate spelling errors to the current benchmark's known provision targets. It is still a small, hand-labelled regression fixture; it is not a statistically representative relevance dataset.

## Decision gates

MiniSearch must not replace the existing engine merely because it returns plausible results. Any promotion requires:

1. No regression in exact statutory-reference cases or temporal constraints.
2. Improved recall for partial/fuzzy queries on a materially larger, independently reviewed query set.
3. No unacceptable increase in irrelevant results.
4. Acceptable browser index size, initialisation time and query latency on representative devices.
5. An explicit decision on the Python/browser exchange contract. A MiniSearch-only JavaScript path must not be misrepresented as cross-runtime parity.

If MiniSearch improves partial/fuzzy retrieval but changes ranking behaviour elsewhere, retain it as a candidate-generation stage and fuse its candidates with the existing exact resolver and baseline ranking. The SLM remains downstream and bounded by the candidate pool; MiniSearch is lexical and does not provide semantic retrieval.

## Operational boundary

The experiment runs only in Assistant corpus CI and emits a JSON report into the workflow log. It does not modify the Pages build, browser UI, corpus, production index, Python engine or search-response contract. A passing experiment run establishes only that the experiment is executable and its small fixture behaves as recorded; it does not establish legal correctness, corpus currentness or production search quality.

## References

- [MiniSearch project](https://github.com/lucaong/minisearch)
- [MiniSearch 7.2.0 package](https://www.npmjs.com/package/minisearch)

## Initial CI result — 22 December 2026

Assistant corpus run [51142433417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51142433417) completed successfully on the experiment implementation. MiniSearch 7.2.0 was evaluated against the 37-unit corpus and eight exploratory cases (seven positive, one unrelated-domain negative).

| Configuration | Recall@1 | Recall@5 | MRR | False-positive rate | Index build (ms) | Serialised index |
|---|---:|---:|---:|---:|---:|---:|
| Exact | 0.5714 | 0.5714 | 0.5714 | 0.0000 | 30.6998 | 77,832 bytes |
| Prefix only | 0.7143 | 0.7143 | 0.7143 | 0.0000 | 17.8863 | 77,832 bytes |
| Fuzzy only | 0.8571 | 0.8571 | 0.8571 | 0.0000 | 13.0052 | 77,832 bytes |
| Prefix + fuzzy | 1.0000 | 1.0000 | 1.0000 | 0.0000 | 12.4665 | 77,832 bytes |

The fixture deliberately distinguishes the features: the exact configuration misses partial and misspelled terms; prefix-only recovers the partial query; fuzzy-only recovers the two typo queries; and the combined configuration recovers all seven positive cases. All configurations reject the single unrelated-domain negative and preserve the four exact statutory-reference targets.

**Interpretation:** this is positive evidence that MiniSearch's prefix/fuzzy facilities can fill a lexical-retrieval gap in the present browser assistant. It is not evidence that MiniSearch ranks broad legal questions better than the current BM25F implementation. The benchmark contains only one positive target for each of the relevant query shapes, the corpus has just 37 units, and the measurements are from one hosted CI run. Query latency and build-time figures are indicative only, not device benchmarks. Recall@5 equals Recall@1 here because each relevant target was either ranked first or not retrieved.

**Decision:** retain MiniSearch as an isolated experimental candidate-generation backend. Do not replace the current browser/Python BM25F engine or alter the deployed UI. The next useful comparison is a substantially expanded, independently labelled legal-query set run through the current engine, MiniSearch and a hybrid candidate-fusion strategy. That comparison must include ranking quality, false positives, exact-reference regression, temporal behaviour, and representative browser-device cost before any integration decision.

