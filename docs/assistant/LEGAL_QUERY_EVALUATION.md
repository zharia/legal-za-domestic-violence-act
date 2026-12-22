# South African legal-query relevance evaluation

**Status:** annotation protocol established; query pool is draft-only and not yet independently adjudicated.  
**Scope:** retrieval evaluation for the Domestic Violence Act research assistant.  
**Production boundary:** BM25F remains authoritative. MiniSearch and all future embedding/hybrid systems remain experimental until they pass the same frozen evaluation.

## Why this exists

The current 25-case MiniSearch fixture is useful for regression engineering, but it is small, targeted and hand-labelled by the implementation process. It cannot establish general legal relevance. This protocol separates query generation from legal adjudication so retrieval systems cannot validate their own labels.

## Dataset artefacts

- assistant/search/legal-query-annotation-pool.json: 24 candidate prompts across English, Afrikaans and isiZulu, including paraphrases, ambiguous references, temporal questions and adversarial negatives.
- assistant/search/validate_annotation_pool.py: structural validation of the unadjudicated source pool only.
- assistant/search/prepare_annotation_packet.py: creates reviewer-specific, deterministically ordered blind packets and validates completed submissions against the frozen pool, including query hashes, reviewer provenance, language competence, original and reviewed multilingual wording hashes, temporal fields and provision-level rationales.
- assistant/search/tests/test_annotation_packets.py: regression tests for reproducibility, ranking/label exclusion and submission validation.
- docs/assistant/ANNOTATION_REVIEWER_GUIDE.md: reviewer instructions, secure handling and adjudication procedure.
- Existing benchmark.json and minisearch-benchmark.json remain engineering regression fixtures; do not conflate them with the independently adjudicated set.

All current pool cases have review_status=pending. The pool contains no expected provision IDs and is excluded from retrieval scoring.

## Annotation procedure

1. **Freeze the query set.** Record dataset version, corpus version, corpus source revision and query text hash before reviewers inspect system rankings.
2. **Blind first pass.** Two reviewers independently identify all materially relevant provision IDs, not merely the single best result. Reviewers must not see BM25F, MiniSearch, SLM or embedding rankings.
3. **Record relevance grades.** Use 0 = not relevant, 1 = contextual/background relevance, 2 = materially relevant, 3 = directly answers the query. Record a short rationale and source/provision locator for every grade above 0.
4. **Resolve disagreement.** A third suitably qualified South African legal reviewer adjudicates disagreements. Preserve both initial labels and the adjudicated outcome.
5. **Review multilingual wording.** Afrikaans and isiZulu queries require competent language review. Correct awkward wording without changing the intended legal question; preserve original and revised text plus reviewer provenance.
6. **Temporal adjudication.** For date-qualified queries, reviewers must identify the applicable version and commencement status as at the requested date. A section's existence in a later consolidation is not proof it was in force on the query date.
7. **Freeze a gold release.** Only adjudicated cases enter a versioned gold dataset. Changes require a version increment and documented reason.

## Required case annotation fields

Each adjudicated case must carry case_id, dataset_version, query_text_sha256; reviewer_id or controlled reviewer pseudonym, qualification/role and review date; language_review_status where applicable; zero or more relevant_provisions, each with provision ID, relevance grade and rationale; temporal_as_of and applicable_version for temporal cases; adjudication_status, disagreement notes and adjudicator provenance.

Do not store personal data about real litigants or identifiable case facts in query examples.

## Evaluation design

Report results separately by stratum and language. Minimum metrics:
- Recall@1, Recall@5 and Recall@10 against grade 2–3 provisions;
- nDCG@5 and nDCG@10 using graded relevance;
- MRR for cases with a single primary answer provision;
- false-positive rate and empty-result precision on adjudicated negatives;
- exact statutory-reference accuracy;
- temporal correctness (both inclusion and exclusion);
- coverage and abstention rate.

Use document-level relevance judgements; do not score only a single expected top hit where several provisions materially answer a question. Report confidence intervals where sample size supports them. Keep query-level outcomes available for inspection.

## Leakage and comparison controls

- Freeze the gold set before tuning BM25F, MiniSearch, embeddings or fusion weights.
- Keep a development set and a held-out test set; do not tune on the held-out set.
- Compare all systems against the same corpus snapshot, candidate limit and temporal filter.
- Measure candidate recall before re-ranking. A downstream SLM cannot recover a relevant provision absent from its candidate pool.
- Record embedding model, revision, dimensions, quantisation, chunking, distance metric and runtime.
- Do not let a semantic model override exact statutory-reference resolution or temporal validity.
- Preserve the production BM25F path while experiments run.

## Promotion gates

No system is promoted on the present draft pool. Promotion requires independent adjudication, no exact-reference or temporal regression, improved held-out nDCG/recall, acceptable negative-query behaviour, reproducible builds and acceptable browser memory/download/latency costs.

## Current inventory

The draft pool has 24 cases: 4 English paraphrases, 8 multilingual paraphrases (4 Afrikaans and 4 isiZulu), 4 ambiguous-reference queries, 4 adversarial negatives and 4 temporal queries. The multilingual wording is explicitly pending competent review. These counts describe candidate prompts, not validated legal relevance.

## Next work

Obtain independent first-pass annotations, adjudicate disagreements, freeze gold v1.0.0, then evaluate compact embedding models against BM25F and MiniSearch on the same held-out set. Do not select models by optimising against the current unadjudicated prompts.
