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
