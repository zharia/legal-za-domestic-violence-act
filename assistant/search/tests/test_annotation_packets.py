import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from prepare_annotation_packet import build_packet, sha256_text, validate_packet


class AnnotationPacketTests(unittest.TestCase):
    def test_packets_are_reproducible_and_reviewer_order_is_distinct(self):
        a = build_packet("reviewer-a")
        self.assertEqual(a, build_packet("reviewer-a"))
        b = build_packet("reviewer-b")
        self.assertEqual({c["case_id"] for c in a["cases"]}, {c["case_id"] for c in b["cases"]})
        self.assertNotEqual([c["case_id"] for c in a["cases"]], [c["case_id"] for c in b["cases"]])

    def test_packet_contains_no_labels_or_rankings(self):
        packet = build_packet("reviewer-a")
        self.assertEqual(len(packet["cases"]), 24)
        for case in packet["cases"]:
            self.assertEqual(case["annotation_status"], "pending")
            self.assertEqual(case["relevant_provisions"], [])
            self.assertNotIn("expected_top", case)
            self.assertNotIn("ranking", case)
            self.assertEqual(len(case["query_text_sha256"]), 64)
            self.assertTrue(case["case_id"].startswith("case-"))
            self.assertFalse(any(word in case["case_id"] for word in ("paraphrase", "ambiguous", "negative", "temporal")))

    def test_completed_packet_requires_reviewer_provenance_and_rationales(self):
        packet = build_packet("reviewer-a")
        packet["reviewer"].update({
            "qualification_or_role": "South African legal reviewer",
            "review_date": "2026-12-22",
            "language_competence": ["en", "af", "zu"]
        })
        for case in packet["cases"]:
            case["annotation_status"] = "complete"
            case["reviewer_rationale"] = "No additional provision identified."
            case["temporal_as_of"] = "2026-12-22"
            case["applicable_version"] = "reviewer-assessed test value"
            if case["language"] in {"af", "zu"}:
                case["reviewed_query_text"] = case["query_text"]
                case["reviewed_query_text_sha256"] = sha256_text(case["reviewed_query_text"])
                case["language_review_status"] = "reviewed_no_change"
        self.assertEqual(validate_packet(packet), [])

        packet["cases"][0]["relevant_provisions"] = [{
            "provision_id": "DVA:s1",
            "relevance_grade": 3,
            "rationale": "Illustrative test annotation.",
            "source_locator": "section 1"
        }]
        self.assertEqual(validate_packet(packet), [])

    def test_validator_rejects_missing_rationale_and_invalid_grade(self):
        packet = build_packet("reviewer-a")
        packet["reviewer"].update({
            "qualification_or_role": "Reviewer",
            "review_date": "2026-12-22",
            "language_competence": ["en", "af", "zu"]
        })
        for case in packet["cases"]:
            case["annotation_status"] = "complete"
            case["reviewer_rationale"] = "No additional provision identified."
            case["temporal_as_of"] = "2026-12-22"
            case["applicable_version"] = "reviewer-assessed test value"
            if case["language"] in {"af", "zu"}:
                case["reviewed_query_text"] = case["query_text"]
                case["reviewed_query_text_sha256"] = sha256_text(case["reviewed_query_text"])
                case["language_review_status"] = "reviewed_no_change"
        packet["cases"][0]["relevant_provisions"] = [{
            "provision_id": "DVA:s1",
            "relevance_grade": 9,
            "rationale": "",
            "source_locator": ""
        }]
        errors = validate_packet(packet)
        self.assertTrue(any("relevance_grade" in e for e in errors))
        self.assertTrue(any("rationale" in e for e in errors))


if __name__ == "__main__":
    unittest.main()
