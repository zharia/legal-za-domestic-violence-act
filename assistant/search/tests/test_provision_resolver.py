import copy
import json
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "search"))
from provision_resolver import resolve_provision
from jsonschema import Draft202012Validator, FormatChecker

CORPUS = json.loads((ROOT / "corpus" / "seed" / "dva-full-act-comparison.json").read_text(encoding="utf-8"))


class ProvisionResolverTests(unittest.TestCase):
    def test_resolves_exact_text_sources_and_legal_events(self):
        detail = resolve_provision(CORPUS, "DVA-116-1998-s2A-v2023-04-14")
        provision = detail["provision"]
        self.assertEqual(provision["text"], next(p for p in CORPUS["provisions"] if p["id"] == provision["id"])["text"])
        self.assertEqual({s["id"] for s in detail["sources"]}, set(provision["source_ids"]))
        self.assertTrue(all(event["provision_id"] == provision["id"] for event in detail["legal_events"]))
        self.assertEqual(detail["sources"][0]["official_url"].split(":")[0], "https")

    def test_provision_detail_conforms_to_standalone_exchange_schema(self):
        detail = resolve_provision(CORPUS, "DVA-116-1998-s2A-v2023-04-14")
        schema = json.loads((ROOT / "contracts" / "provision-detail.schema.json").read_text(encoding="utf-8"))
        Draft202012Validator.check_schema(schema)
        validator = Draft202012Validator(schema, format_checker=FormatChecker())
        self.assertEqual(list(validator.iter_errors(detail)), [])
        invalid = copy.deepcopy(detail)
        invalid["sources"] = []
        self.assertTrue(list(validator.iter_errors(invalid)))

    def test_unknown_provision_fails_explicitly(self):
        with self.assertRaisesRegex(KeyError, "unknown provision_id"):
            resolve_provision(CORPUS, "not-a-provision")

    def test_dangling_source_reference_fails_closed(self):
        broken = copy.deepcopy(CORPUS)
        broken["provisions"][0]["source_ids"] = ["missing-source"]
        with self.assertRaisesRegex(ValueError, "missing provenance source"):
            resolve_provision(broken, broken["provisions"][0]["id"])

    def test_dangling_legal_event_reference_fails_closed(self):
        broken = copy.deepcopy(CORPUS)
        broken["legal_events"][0]["authority_source_id"] = "missing-source"
        with self.assertRaisesRegex(ValueError, "dangling provision or source"):
            resolve_provision(broken, broken["provisions"][0]["id"])

    def test_duplicate_source_ids_fail_closed(self):
        broken = copy.deepcopy(CORPUS)
        broken["sources"].append(copy.deepcopy(broken["sources"][0]))
        with self.assertRaisesRegex(ValueError, "duplicate source IDs"):
            resolve_provision(broken, broken["provisions"][0]["id"])


if __name__ == "__main__":
    unittest.main()
