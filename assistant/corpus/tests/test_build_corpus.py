import copy
import json
import sys
import unittest
from pathlib import Path

from jsonschema import Draft202012Validator, FormatChecker

ROOT = Path(__file__).resolve().parents[1]
REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
from build_corpus import build_artifacts, tokenize

CORPUS = json.loads((ROOT / "seed" / "dva-full-act-comparison.json").read_text(encoding="utf-8"))
CORPUS_SCHEMA = json.loads((ROOT / "schema" / "corpus.schema.json").read_text(encoding="utf-8"))
INDEX_SCHEMA = json.loads((REPO_ROOT / "assistant" / "contracts" / "search-index.schema.json").read_text(encoding="utf-8"))
MANIFEST_SCHEMA = json.loads((REPO_ROOT / "assistant" / "contracts" / "knowledge-manifest.schema.json").read_text(encoding="utf-8"))


class CorpusBuildTests(unittest.TestCase):
    def test_tokenizer_is_unicode_lowercase_aware(self):
        self.assertEqual(tokenize("ÉCONOMIQUE Abuse section-2A"), ["économique", "abuse", "section", "2a"])

    def test_build_is_byte_for_byte_deterministic(self):
        first = build_artifacts(copy.deepcopy(CORPUS), CORPUS_SCHEMA, "test-revision")
        second = build_artifacts(copy.deepcopy(CORPUS), CORPUS_SCHEMA, "test-revision")
        self.assertEqual(first, second)

    def test_build_emits_corpus_index_and_manifest(self):
        artifacts = build_artifacts(CORPUS, CORPUS_SCHEMA, "test-revision")
        self.assertEqual(set(artifacts), {"corpus.json", "search-index.json", "manifest.json", "releases/" + json.loads(artifacts["manifest.json"])["release_id"] + "/corpus.json", "releases/" + json.loads(artifacts["manifest.json"])["release_id"] + "/search-index.json"})
        built = json.loads(artifacts["corpus.json"])
        manifest = json.loads(artifacts["manifest.json"])
        self.assertTrue(all(len(item["text_sha256"]) == 64 for item in built["provisions"]))
        self.assertEqual(manifest["provision_count"], len(CORPUS["provisions"]))
        self.assertEqual(manifest["source_revision"], "test-revision")
        self.assertEqual(manifest["manifest_version"], "1.1.0")
        self.assertEqual(artifacts[manifest["assets"]["corpus"]["path"]], artifacts["corpus.json"])
        self.assertEqual(artifacts[manifest["assets"]["search_index"]["path"]], artifacts["search-index.json"])
        self.assertEqual(manifest["assets"]["corpus"]["size_bytes"], len(artifacts["corpus.json"]))
        self.assertEqual(manifest["assets"]["search_index"]["sha256"], manifest["search_index_sha256"])
        self.assertFalse(manifest["currentness_certified"])
        self.assertEqual(manifest["legal_review_status"], "not_independently_reviewed")

    def test_search_index_obeys_exchange_schema(self):
        artifacts = build_artifacts(CORPUS, CORPUS_SCHEMA)
        index = json.loads(artifacts["search-index.json"])
        errors = list(Draft202012Validator(INDEX_SCHEMA, format_checker=FormatChecker()).iter_errors(index))
        self.assertEqual(errors, [])

    def test_manifest_obeys_versioned_knowledge_bundle_contract(self):
        artifacts = build_artifacts(CORPUS, CORPUS_SCHEMA, "test-revision")
        manifest = json.loads(artifacts["manifest.json"])
        Draft202012Validator.check_schema(MANIFEST_SCHEMA)
        errors = list(Draft202012Validator(MANIFEST_SCHEMA, format_checker=FormatChecker()).iter_errors(manifest))
        self.assertEqual(errors, [])
        self.assertEqual(manifest["release_id"], manifest["corpus_sha256"])
        self.assertTrue(all(
            asset["path"].startswith(f"releases/{manifest['release_id']}/")
            for asset in manifest["assets"].values()
        ))
        invalid = copy.deepcopy(manifest)
        invalid["assets"]["corpus"]["sha256"] = "not-a-hash"
        self.assertTrue(list(Draft202012Validator(MANIFEST_SCHEMA).iter_errors(invalid)))

    def test_search_index_preserves_provisional_status(self):
        index = json.loads(build_artifacts(CORPUS, CORPUS_SCHEMA)["search-index.json"])
        self.assertTrue(all(
            document["legal_review_status"] == "not_independently_reviewed"
            for document in index["documents"]
        ))


    def test_search_exchange_examples_obey_contracts(self):
        contracts = REPO_ROOT / "assistant" / "contracts"
        request_schema = json.loads((contracts / "search-request.schema.json").read_text(encoding="utf-8"))
        response_schema = json.loads((contracts / "search-response.schema.json").read_text(encoding="utf-8"))
        Draft202012Validator.check_schema(request_schema)
        Draft202012Validator.check_schema(response_schema)
        request = {
            "contract_version": "1.0.0",
            "request_id": "test-0001",
            "query": "reporting obligations",
            "as_of": "2026-12-22",
            "limit": 5,
        }
        response = {
            "contract_version": "1.0.0",
            "request_id": "test-0001",
            "corpus_version": CORPUS["corpus_version"],
            "results": [{
                "provision_id": CORPUS["provisions"][0]["id"],
                "logical_id": CORPUS["provisions"][0]["logical_id"],
                "score": 1.0,
                "matched_fields": ["text"],
                "legal_review_status": "not_independently_reviewed",
                "temporal_status": CORPUS["provisions"][0]["temporal_status"],
                "explanation": ["text:report (+1.00)"],
            }],
            "warnings": ["Experimental corpus; legal review outstanding."],
        }
        self.assertEqual(list(Draft202012Validator(request_schema).iter_errors(request)), [])
        self.assertEqual(list(Draft202012Validator(response_schema).iter_errors(response)), [])
        invalid_response = json.loads(json.dumps(response))
        invalid_response["results"][0]["temporal_status"]["effective_to_status"] = "known"
        self.assertTrue(list(Draft202012Validator(response_schema).iter_errors(invalid_response)))

    def test_every_posting_resolves_to_a_document(self):
        index = json.loads(build_artifacts(CORPUS, CORPUS_SCHEMA)["search-index.json"])
        document_ids = {document["id"] for document in index["documents"]}
        for entries in index["postings"].values():
            for entry in entries:
                self.assertIn(entry["document_id"], document_ids)


if __name__ == "__main__":
    unittest.main()
