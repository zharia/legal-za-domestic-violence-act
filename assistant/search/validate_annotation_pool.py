#!/usr/bin/env python3
"""Structural guard for the draft legal-query annotation pool; does not score relevance."""
import json
from collections import Counter
from pathlib import Path
data = json.loads(Path(__file__).with_name("legal-query-annotation-pool.json").read_text(encoding="utf-8"))
cases = data["cases"]
assert data["dataset_status"] == "draft_queries_pending_independent_legal_annotation"
assert data["annotation_policy"]["gold_labels_present"] is False
assert data["annotation_policy"]["expected_relevant_provision_ids"] is None
assert len(cases) >= 20
ids = [case["id"] for case in cases]
assert len(ids) == len(set(ids)), "duplicate case IDs"
assert all(case["query"].strip() for case in cases)
assert all(case["review_status"] == "pending" for case in cases)
assert all("expected_top" not in case and "expected_relevant_provision_ids" not in case for case in cases)
counts = Counter(case["stratum"] for case in cases)
required = {"paraphrase", "multilingual_paraphrase", "ambiguous_reference", "adversarial_negative", "temporal"}
assert required <= counts.keys(), f"missing strata: {required - counts.keys()}"
languages = {case["language"] for case in cases}
assert {"en", "af", "zu"} <= languages
print(json.dumps({"dataset_version":data["dataset_version"],"case_count":len(cases),"strata":dict(sorted(counts.items())),"languages":sorted(languages),"gold_labels_present":False,"result":"structural validation passed; relevance remains unadjudicated"},indent=2))
