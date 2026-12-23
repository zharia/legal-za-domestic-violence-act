import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
REPO_ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "corpus"))
sys.path.insert(0, str(ROOT / "search"))

from build_corpus import build_artifacts
from search_engine import search, tokenize
from jsonschema import Draft202012Validator, FormatChecker

CORPUS = json.loads((ROOT / "corpus" / "seed" / "dva-full-act-comparison.json").read_text(encoding="utf-8"))
SCHEMA = json.loads((ROOT / "corpus" / "schema" / "corpus.schema.json").read_text(encoding="utf-8"))
BENCHMARK = json.loads((ROOT / "search" / "benchmark.json").read_text(encoding="utf-8"))
ARTIFACTS = build_artifacts(CORPUS, SCHEMA, "search-test")
BUILT_CORPUS = json.loads(ARTIFACTS["corpus.json"])
INDEX = json.loads(ARTIFACTS["search-index.json"])


class SearchEngineTests(unittest.TestCase):
    def test_fixed_benchmark_top_result(self):
        for case in BENCHMARK["cases"]:
            with self.subTest(case=case["id"]):
                response = search(BUILT_CORPUS, INDEX, {
                    "contract_version": "1.0.0",
                    "request_id": case["id"],
                    "query": case["query"],
                    "limit": 5,
                })
                if case.get("expected_empty", False):
                    self.assertNotIn("DVA-116-1998-s2A-v2023-04-14", [item["provision_id"] for item in response["results"]])
                else:
                    self.assertTrue(response["results"])
                    self.assertEqual(response["results"][0]["provision_id"], case["expected_top"])

    def test_reference_lookup_is_deterministic_and_explainable(self):
        request = {"contract_version": "1.0.0", "request_id": "ref", "query": "section 2A"}
        first = search(BUILT_CORPUS, INDEX, request)
        second = search(BUILT_CORPUS, INDEX, request)
        self.assertEqual(first, second)
        self.assertEqual(first["results"][0]["provision_id"], "DVA-116-1998-s2A-v2023-04-14")
        self.assertIn("exact-section-reference (+100.00)", first["results"][0]["explanation"])

    def test_incidental_numbers_are_not_misread_as_section_references(self):
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "incidental-number",
            "query": "within 2 days",
        })
        self.assertTrue(response["results"])
        self.assertTrue(all(
            "exact-section-reference (+100.00)" not in item["explanation"]
            for item in response["results"]
        ))

    def test_explicit_reference_forms_resolve_inserted_sections(self):
        for query in ("section 2A", "s 2A", "§ 2A", "2A", "section 2A(1)"):
            with self.subTest(query=query):
                response = search(BUILT_CORPUS, INDEX, {
                    "contract_version": "1.0.0", "request_id": "ref-form", "query": query,
                })
                self.assertEqual(response["results"][0]["provision_id"], "DVA-116-1998-s2A-v2023-04-14")

    def test_section_and_subsection_references_resolve_to_the_exact_version(self):
        cases = [
            ("section 2", "DVA-116-1998-s2-a-v1999-12-15"),
            ("section 2(a)", "DVA-116-1998-s2-a-v1999-12-15"),
            ("section 2(b)", "DVA-116-1998-s2-b-v1999-12-15"),
            ("section 2(c)", "DVA-116-1998-s2-c-v2023-04-14"),
            ("section 8", "DVA-116-1998-s8-1-v2023-04-14"),
            ("section 8(2)", "DVA-116-1998-s8-2-v1999-12-15"),
            ("section 8(4)", "DVA-116-1998-s8-4-5-v2023-04-14"),
            ("section 8(5)", "DVA-116-1998-s8-4-5-v2023-04-14"),
            ("section 10(3)", "DVA-116-1998-s10-3-v1999-12-15"),
            ("section 11", "DVA-116-1998-s11-1-v1999-12-15"),
            ("section 11(2)", "DVA-116-1998-s11-2-v2023-04-14"),
            ("section 17(1)(d)", "DVA-116-1998-s17-1d-v2024-04-03"),
        ]
        for query, expected in cases:
            with self.subTest(query=query):
                response = search(BUILT_CORPUS, INDEX, {
                    "contract_version": "1.0.0", "request_id": "exact-version", "query": query,
                })
                self.assertEqual(response["results"][0]["provision_id"], expected)
                self.assertIn("exact-section-reference (+100.00)", response["results"][0]["explanation"])

    def test_bm25_explanations_are_field_weighted_and_deterministic(self):
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "bm25", "query": "private residence",
        })
        self.assertEqual(response["results"][0]["provision_id"], "DVA-116-1998-s3A-v2023-04-14")
        self.assertTrue(any(item.startswith("bm25:") for item in response["results"][0]["explanation"]))

    def test_historical_query_before_commencement_excludes_provision(self):
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "historic",
            "query": "section 2A", "as_of": "2020-01-01",
        })
        self.assertNotIn("DVA-116-1998-s2A-v2023-04-14", [item["provision_id"] for item in response["results"]])

    def test_historical_query_with_unknown_end_warns_without_certifying(self):
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "historic",
            "query": "section 2A", "as_of": "2024-01-01",
        })
        self.assertEqual(response["results"][0]["provision_id"], "DVA-116-1998-s2A-v2023-04-14")
        self.assertTrue(any("Effective-to boundary is not established" in item for item in response["warnings"]))
        self.assertTrue(any("not certified" in item for item in response["warnings"]))

    def test_provisional_legal_status_is_carried_to_every_hit(self):
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "status", "query": "report",
        })
        self.assertTrue(response["results"])
        self.assertTrue(all(item["legal_review_status"] == "not_independently_reviewed" for item in response["results"]))
        self.assertTrue(any("Independent legal review is outstanding" in item for item in response["warnings"]))


    def test_search_response_conforms_to_exchange_schema(self):
        schema_path = ROOT / "contracts" / "search-response.schema.json"
        schema = json.loads(schema_path.read_text(encoding="utf-8"))
        Draft202012Validator.check_schema(schema)
        response = search(BUILT_CORPUS, INDEX, {
            "contract_version": "1.0.0", "request_id": "schema", "query": "section 3A",
        })
        errors = list(Draft202012Validator(schema, format_checker=FormatChecker()).iter_errors(response))
        self.assertEqual(errors, [])


    def test_mismatched_corpus_index_fails_closed(self):
        stale = json.loads(json.dumps(INDEX))
        stale["corpus_version"] = "99.0.0"
        with self.assertRaisesRegex(ValueError, "versions do not match"):
            search(BUILT_CORPUS, stale, {
                "contract_version": "1.0.0", "request_id": "stale", "query": "section 2A",
            })

    def test_tampered_index_text_hash_fails_closed(self):
        tampered = json.loads(json.dumps(INDEX))
        tampered["documents"][0]["text_sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "text hash"):
            search(BUILT_CORPUS, tampered, {
                "contract_version": "1.0.0", "request_id": "tampered", "query": "section 2A",
            })


    def test_dangling_index_posting_fails_closed(self):
        broken = json.loads(json.dumps(INDEX))
        broken["postings"]["fabricated"] = [{
            "document_id": "not-a-provision", "field": "text", "frequency": 1,
        }]
        with self.assertRaisesRegex(ValueError, "posting references missing provision"):
            search(BUILT_CORPUS, broken, {
                "contract_version": "1.0.0", "request_id": "dangling", "query": "section 2A",
            })

    def test_incomplete_duplicate_and_inflated_postings_fail_closed(self):
        request = {
            "contract_version": "1.0.0", "request_id": "bad-postings", "query": "section 2A",
        }
        duplicate = json.loads(json.dumps(INDEX))
        token = next(iter(duplicate["postings"]))
        duplicate["postings"][token].append(dict(duplicate["postings"][token][0]))
        with self.assertRaisesRegex(ValueError, "postings do not match"):
            search(BUILT_CORPUS, duplicate, request)

        inflated = json.loads(json.dumps(INDEX))
        token = next(iter(inflated["postings"]))
        inflated["postings"][token][0]["frequency"] += 1
        with self.assertRaisesRegex(ValueError, "postings do not match"):
            search(BUILT_CORPUS, inflated, request)

        omitted = json.loads(json.dumps(INDEX))
        del omitted["postings"][next(iter(omitted["postings"]))]
        with self.assertRaisesRegex(ValueError, "postings do not match"):
            search(BUILT_CORPUS, omitted, request)

    def test_fabricated_posting_token_fails_closed(self):
        fabricated = json.loads(json.dumps(INDEX))
        fabricated["postings"]["fabricated-token"] = [{
            "document_id": BUILT_CORPUS["provisions"][0]["id"],
            "field": "text",
            "frequency": 1,
        }]
        with self.assertRaisesRegex(ValueError, "postings do not match"):
            search(BUILT_CORPUS, fabricated, {
                "contract_version": "1.0.0", "request_id": "fabricated", "query": "section 2A",
            })

    def test_unicode_lowercase_normalisation_matches_browser_contract(self):
        # Unicode lowercase preserves ß; full case-folding would expand it to "ss".
        self.assertEqual(tokenize("Straße STRASSE"), ["straße", "strasse"])

    def test_historical_date_requires_canonical_iso_calendar_form(self):
        for invalid in ("20240101", "2024-1-01", "2024-02-30"):
            with self.subTest(value=invalid):
                with self.assertRaisesRegex(ValueError, "as_of"):
                    search(BUILT_CORPUS, INDEX, {
                        "contract_version": "1.0.0", "request_id": "bad-date",
                        "query": "section 2A", "as_of": invalid,
                    })

    def test_request_limits_and_date_type_are_checked(self):
        with self.assertRaisesRegex(ValueError, "request_id"):
            search(BUILT_CORPUS, INDEX, {"contract_version": "1.0.0", "query": "section 2A"})
        with self.assertRaisesRegex(ValueError, "limit"):
            search(BUILT_CORPUS, INDEX, {
                "contract_version": "1.0.0", "request_id": "limit", "query": "section 2A", "limit": 0,
            })
        with self.assertRaisesRegex(ValueError, "as_of"):
            search(BUILT_CORPUS, INDEX, {
                "contract_version": "1.0.0", "request_id": "date", "query": "section 2A", "as_of": 2024,
            })

    def test_bad_contract_and_limit_fail_closed(self):
        with self.assertRaises(ValueError):
            search(BUILT_CORPUS, INDEX, {"contract_version": "9.0.0", "query": "section 2A"})
        with self.assertRaises(ValueError):
            search(BUILT_CORPUS, INDEX, {"contract_version": "1.0.0", "query": "section 2A", "limit": 0})


if __name__ == "__main__":
    unittest.main()
