import copy
import json
import unittest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from validate_corpus import validate_data


ROOT = Path(__file__).resolve().parents[1]
SCHEMA = json.loads((ROOT / "schema" / "corpus.schema.json").read_text(encoding="utf-8"))
CORPUS = json.loads((ROOT / "seed" / "dva-inserted-provisions.json").read_text(encoding="utf-8"))


class CorpusValidationTests(unittest.TestCase):
    def test_seed_corpus_is_valid(self):
        self.assertEqual(validate_data(SCHEMA, copy.deepcopy(CORPUS)), [])

    def test_duplicate_source_id_is_rejected(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["sources"].append(copy.deepcopy(corpus["sources"][0]))
        self.assertTrue(any("duplicate source id" in error for error in validate_data(SCHEMA, corpus)))

    def test_dangling_source_reference_is_rejected(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["provisions"][0]["source_ids"].append("MISSING-SOURCE")
        self.assertTrue(any("source reference does not resolve" in error for error in validate_data(SCHEMA, corpus)))

    def test_null_end_date_must_remain_unknown(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["provisions"][0]["temporal_status"]["effective_to_status"] = "known"
        self.assertTrue(any("null effective_to must be marked not_established" in error for error in validate_data(SCHEMA, corpus)))

    def test_dangling_event_provision_is_rejected(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["legal_events"][0]["provision_id"] = "MISSING-PROVISION"
        self.assertTrue(any("provision reference does not resolve" in error for error in validate_data(SCHEMA, corpus)))

    def test_currentness_cannot_be_certified_with_unknown_end_date(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["currentness_certified"] = True
        self.assertTrue(any("currentness_certified cannot be true" in error for error in validate_data(SCHEMA, corpus)))


if __name__ == "__main__":
    unittest.main()
