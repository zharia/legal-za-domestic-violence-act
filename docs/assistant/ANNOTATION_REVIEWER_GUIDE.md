# Independent legal-query annotation — reviewer guide

**Dataset:** legal-query pool 0.1.0  
**Corpus snapshot:** 0.2.0  
**Status:** reviewer instructions; no completed annotations are included.

## Purpose and independence

This exercise establishes provision-level relevance judgements for retrieval evaluation. It is not legal advice, a statutory audit, or a validation of the Act's currentness. Reviewers assess the legal question against the cited corpus and source material, not against search-engine output.

Two reviewers must work independently. Do not share draft labels, discuss individual cases, inspect retrieval rankings, or use BM25F, MiniSearch, an embedding model or an LLM to propose relevant provisions before submitting the first pass. A third suitably qualified South African legal reviewer adjudicates disagreements after both first passes are frozen.

## Generate separate packets

From the repository root:

```bash
python assistant/search/prepare_annotation_packet.py \
  --reviewer-id reviewer-a \
  --output /secure-review/reviewer-a.json

python assistant/search/prepare_annotation_packet.py \
  --reviewer-id reviewer-b \
  --output /secure-review/reviewer-b.json
```

Use distinct controlled pseudonyms. The generator gives each reviewer a reproducible but different case order. It includes the original query, language, per-query SHA-256 and frozen-pool SHA-256. It deliberately omits the query stratum, expected results, provision targets and system rankings. Keep reviewer files outside the public repository while they contain reviewer identity or work product.

## Complete each case

- Set `annotation_status` to `complete` only after the case has been reviewed.
- Add every materially relevant provision to `relevant_provisions`; do not force a single winner.
- Each provision entry contains `provision_id`, `relevance_grade`, `rationale` and, for grades 1–3, `source_locator`.
- Grades: 0 = not relevant; 1 = contextual/background; 2 = materially relevant; 3 = directly answers.
- If no provision is relevant, leave `relevant_provisions` empty and explain why in `reviewer_rationale`.
- For temporal cases, complete `temporal_as_of` and `applicable_version`. Record commencement and effective-date reasoning in the rationale; do not infer commencement from inclusion in a later consolidation.
- Record reviewer pseudonym, qualification/role, ISO review date and language competence. For Afrikaans and isiZulu cases, set `language_review_status` to `reviewed_no_change` or `revised`, record `reviewed_query_text`, and provide its SHA-256 in `reviewed_query_text_sha256`. The original query text and hash remain unchanged. Where language competence is absent, route those cases for competent review rather than guessing.

Do not include real litigant names, personal narratives or identifiable case facts.

## Validate a completed packet

```bash
python assistant/search/prepare_annotation_packet.py --validate /secure-review/reviewer-a.json
```

Validation checks packet provenance against the frozen query pool, exact case coverage, query hashes, completion state, reviewer metadata, multilingual competence, temporal fields, grades, rationales and source locators. A structurally valid packet is not thereby legally correct.

## Merge and adjudicate

Keep the two reviewer submissions immutable. Compare them only after both have been completed and independently validated. Preserve both original judgements. Send disagreements and any uncertain or ambiguous case to the third reviewer; record the adjudicator's identity/pseudonym, qualification, date, rationale and final disposition in a separate adjudication record. Do not overwrite either first-pass packet.

Only after adjudication should the project create a versioned gold dataset. The gold release must identify the pool hash, corpus snapshot, reviewer provenance, adjudication outcomes and release version. Split development and held-out cases before any model tuning. The 24-case pool is a starter set, not a statistically representative sample; expand it after this initial adjudication cycle.

## Current blocker

No independent reviewer submissions or adjudications are represented in this repository. The packet generator and validator prepare and police the process; they do not perform legal annotation. Embedding-model selection and retrieval promotion remain blocked until the adjudicated gold set exists. BM25F remains production-authoritative and MiniSearch remains experimental.
