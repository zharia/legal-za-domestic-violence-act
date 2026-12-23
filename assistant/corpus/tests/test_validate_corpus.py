import copy
import json
import re
import unittest
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from validate_corpus import validate_data


ROOT = Path(__file__).resolve().parents[1]
REPO_ROOT = Path(__file__).resolve().parents[3]
SCHEMA = json.loads((ROOT / "schema" / "corpus.schema.json").read_text(encoding="utf-8"))
CORPUS = json.loads((ROOT / "seed" / "dva-full-act-comparison.json").read_text(encoding="utf-8"))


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

    def test_section_2a_text_matches_gazette_collation(self):
        source = (REPO_ROOT / "source" / "sections-2a-2b-exact-gazette-collation.md").read_text(encoding="utf-8")
        normalized = source.replace("**", "")
        provision = next(item for item in CORPUS["provisions"] if item["logical_id"].endswith("s2A"))
        self.assertIn(provision["text"], normalized)

    def test_section_2b_text_matches_gazette_collation(self):
        source = (REPO_ROOT / "source" / "sections-2a-2b-exact-gazette-collation.md").read_text(encoding="utf-8")
        normalized = source.replace("**", "")
        provision = next(item for item in CORPUS["provisions"] if item["logical_id"].endswith("s2B"))
        self.assertIn(provision["text"], normalized)

    def test_section_3a_text_matches_gazette_collation(self):
        source = (REPO_ROOT / "source" / "section-3a-exact-gazette-collation.md").read_text(encoding="utf-8")
        normalized = re.sub(r"(?m)^> ?", "", source).replace("**", "")
        provision = next(item for item in CORPUS["provisions"] if item["logical_id"].endswith("s3A"))
        self.assertIn(provision["text"], normalized)

    def test_uncommenced_provision_can_have_unknown_start_date(self):
        corpus = copy.deepcopy(CORPUS)
        provision = corpus["provisions"][0]
        provision["legal_operation"]["effective_from"] = None
        provision["legal_operation"]["effective_from_status"] = "unknown"
        provision["temporal_status"]["effective_from"] = None
        provision["temporal_status"]["effective_from_status"] = "unknown"
        corpus["legal_events"] = [
            event for event in corpus["legal_events"]
            if event["provision_id"] != provision["id"]
        ]
        self.assertEqual(validate_data(SCHEMA, corpus), [])

    def test_secondary_consolidation_cannot_supply_legal_commencement(self):
        corpus = copy.deepcopy(CORPUS)
        provision = next(
            item for item in corpus["provisions"]
            if item["legal_operation"]["operation"] == "consolidated_comparison"
        )
        provision["legal_operation"]["effective_from"] = "2024-04-03"
        provision["legal_operation"]["effective_from_status"] = "known"
        provision["temporal_status"]["effective_from"] = "2024-04-03"
        provision["temporal_status"]["effective_from_status"] = "known"
        self.assertTrue(any(
            "secondary consolidated comparison cannot establish" in error
            for error in validate_data(SCHEMA, corpus)
        ))

    def test_publication_commencement_is_supported(self):
        corpus = copy.deepcopy(CORPUS)
        provision = next(
            item for item in corpus["provisions"]
            if item["logical_id"].endswith("s19A")
        )
        corpus["legal_events"] = [
            event for event in corpus["legal_events"]
            if event["provision_id"] != provision["id"]
        ]
        provision["legal_operation"] = {
            "operation": "insert",
            "authority_source_id": "DVA-AA-14-2021-S26",
            "effective_from": "2022-01-28",
            "effective_from_status": "known",
        }
        provision["source_ids"] = ["DVA-AA-14-2021-S26"]
        provision["temporal_status"]["effective_from"] = "2022-01-28"
        provision["temporal_status"]["effective_from_status"] = "known"
        corpus["legal_events"].append({
            "id": "DVA-EVENT-S19A-PUBLICATION-2022-01-28",
            "provision_id": provision["id"],
            "event_type": "publication_commencement",
            "effective_on": "2022-01-28",
            "authority_source_id": "DVA-AA-14-2021-S26",
            "enacted_source_id": "DVA-AA-14-2021-S26",
            "description": "Act 14 of 2021 section 28(2) brought section 19A into force on publication.",
        })
        self.assertEqual(validate_data(SCHEMA, corpus), [])

    def test_publication_commencement_must_match_publication_date(self):
        corpus = copy.deepcopy(CORPUS)
        provision = next(
            item for item in corpus["provisions"]
            if item["logical_id"].endswith("s19A")
        )
        corpus["legal_events"] = [
            event for event in corpus["legal_events"]
            if event["provision_id"] != provision["id"]
        ]
        provision["legal_operation"] = {
            "operation": "insert",
            "authority_source_id": "DVA-AA-14-2021-S26",
            "effective_from": "2022-01-29",
            "effective_from_status": "known",
        }
        provision["source_ids"] = ["DVA-AA-14-2021-S26"]
        provision["temporal_status"]["effective_from"] = "2022-01-29"
        provision["temporal_status"]["effective_from_status"] = "known"
        corpus["legal_events"].append({
            "id": "DVA-EVENT-S19A-PUBLICATION-INVALID",
            "provision_id": provision["id"],
            "event_type": "publication_commencement",
            "effective_on": "2022-01-29",
            "authority_source_id": "DVA-AA-14-2021-S26",
            "enacted_source_id": "DVA-AA-14-2021-S26",
            "description": "Invalid date must be rejected.",
        })
        self.assertTrue(any(
            "publication commencement date must match" in error
            for error in validate_data(SCHEMA, corpus)
        ))

    def test_commencement_event_must_match_effective_date(self):
        corpus = copy.deepcopy(CORPUS)
        corpus["legal_events"][0]["effective_on"] = "2024-01-01"
        self.assertTrue(any("commencement event date differs" in error for error in validate_data(SCHEMA, corpus)))

    def test_commencement_authority_must_be_a_proclamation(self):
        corpus = copy.deepcopy(CORPUS)
        proclamation = next(source for source in corpus["sources"] if source["id"] == "DVA-PROC-R117-2023")
        proclamation["instrument_type"] = "amending_act"
        self.assertTrue(any("commencement authority must be a commencement proclamation" in error for error in validate_data(SCHEMA, corpus)))


    def test_section_6a_is_enacted_but_has_no_commencement_event(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"].endswith("s6A")
        )
        self.assertEqual(provision["legal_operation"]["operation"], "insert")
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S12")
        self.assertIsNone(provision["temporal_status"]["effective_from"])
        self.assertEqual(provision["temporal_status"]["effective_from_status"], "unknown")
        self.assertFalse(any(
            event["provision_id"] == provision["id"]
            and event["event_type"] in ("commencement", "publication_commencement")
            for event in CORPUS["legal_events"]
        ))
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_4a_has_primary_insertion_and_proclamation_commencement(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"].endswith("s4A")
        )
        self.assertEqual(provision["id"], "DVA-116-1998-s4A-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S8")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == provision["id"]
        )
        self.assertEqual(event["event_type"], "commencement")
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        source = next(
            item for item in CORPUS["sources"]
            if item["id"] == "DVA-AA-14-2021-S8"
        )
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_sections_5a_to_5c_have_primary_insertions_and_commencement_events(self):
        for suffix in ("5A", "5B", "5C"):
            with self.subTest(section=suffix):
                provision = next(
                    item for item in CORPUS["provisions"]
                    if item["logical_id"].endswith("s" + suffix)
                )
                self.assertEqual(
                    provision["id"],
                    "DVA-116-1998-s" + suffix + "-v2023-04-14",
                )
                self.assertEqual(
                    provision["legal_operation"]["authority_source_id"],
                    "DVA-AA-14-2021-S10",
                )
                self.assertEqual(
                    provision["temporal_status"]["effective_from"],
                    "2023-04-14",
                )
                event = next(
                    event for event in CORPUS["legal_events"]
                    if event["provision_id"] == provision["id"]
                )
                self.assertEqual(event["event_type"], "commencement")
                self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        source = next(
            item for item in CORPUS["sources"]
            if item["id"] == "DVA-AA-14-2021-S10"
        )
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_sections_18a_and_18b_have_insertion_and_commencement_links(self):
        for suffix in ("18A", "18B"):
            with self.subTest(section=suffix):
                provision = next(
                    item for item in CORPUS["provisions"]
                    if item["logical_id"].endswith("s" + suffix)
                )
                self.assertEqual(
                    provision["id"],
                    "DVA-116-1998-s" + suffix + "-v2023-04-14",
                )
                self.assertEqual(
                    provision["legal_operation"]["authority_source_id"],
                    "DVA-AA-14-2021-S24",
                )
                self.assertEqual(
                    provision["temporal_status"]["effective_from"],
                    "2023-04-14",
                )
                event = next(
                    event for event in CORPUS["legal_events"]
                    if event["provision_id"] == provision["id"]
                )
                self.assertEqual(event["event_type"], "commencement")
                self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
                self.assertTrue(any("bounded text-layer collation" in note
                                    for note in provision["limitations"]))
                self.assertTrue(any("does not claim fresh page-image inspection" in note
                                    for note in provision["limitations"]))
                self.assertEqual(
                    provision["repository_evidence_path"],
                    "source/sections-18a-18b-exact-gazette-collation.md",
                )
                if suffix == "18B":
                    self.assertIn("South African Police Service", provision["text"])
                    self.assertNotIn("South African Police Services", provision["text"])
        source = next(
            item for item in CORPUS["sources"]
            if item["id"] == "DVA-AA-14-2021-S24"
        )
        self.assertEqual(source["source_review_status"], "source_text_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_15_has_primary_substitution_and_commencement(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"] == "DVA-116-1998-s15"
        )
        self.assertEqual(provision["id"], "DVA-116-1998-s15-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(
            provision["legal_operation"]["authority_source_id"],
            "DVA-AA-14-2021-S20",
        )
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == provision["id"]
        )
        self.assertEqual(event["event_type"], "commencement")
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S20")
        self.assertEqual(
            provision["repository_evidence_path"],
            "source/section-15-exact-gazette-collation.md",
        )
        self.assertTrue(any("bounded Gazette text collation" in note
                            for note in provision["limitations"]))
        self.assertTrue(any("does not claim fresh page-image inspection" in note
                            for note in provision["limitations"]))
        self.assertNotIn("[S 15 substituted", provision["text"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_16_has_primary_substitution_and_commencement(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"] == "DVA-116-1998-s16"
        )
        self.assertEqual(provision["id"], "DVA-116-1998-s16-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(
            provision["legal_operation"]["authority_source_id"],
            "DVA-AA-14-2021-S21",
        )
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == provision["id"]
        )
        self.assertEqual(event["event_type"], "commencement")
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S21")
        self.assertIn("Act 32 of 1944", provision["text"])
        self.assertIn("Act No. 10 of 2013", provision["text"])
        self.assertEqual(
            provision["repository_evidence_path"],
            "source/section-16-exact-gazette-collation.md",
        )
        self.assertTrue(any("Department of Justice consolidated PDF" in note
                            for note in provision["limitations"]))
        self.assertTrue(any("does not claim fresh page-image inspection" in note
                            for note in provision["limitations"]))
        self.assertNotIn("[S 16 substituted", provision["text"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_17_base_and_2024_paragraph_overlay_are_separate_versions(self):
        base = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"] == "DVA-116-1998-s17"
        )
        overlay = next(
            item for item in CORPUS["provisions"]
            if item["logical_id"] == "DVA-116-1998-s17-1d"
        )
        self.assertEqual(base["id"], "DVA-116-1998-s17-v2023-04-14")
        self.assertEqual(base["temporal_status"]["effective_from"], "2023-04-14")
        self.assertEqual(base["temporal_status"]["effective_to"], "2024-04-03")
        self.assertIn("in an affidavit referred to in section 8(4)(a)", base["text"])
        self.assertNotIn("declaration relating to any application", base["text"])
        base_event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == base["id"]
        )
        self.assertEqual(base_event["event_type"], "commencement")
        self.assertEqual(base_event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(overlay["id"], "DVA-116-1998-s17-1d-v2024-04-03")
        self.assertEqual(overlay["provision_kind"], "paragraph")
        self.assertEqual(overlay["temporal_status"]["effective_from"], "2024-04-03")
        self.assertIn("or in a declaration relating to any application contemplated in this Act", overlay["text"])
        overlay_event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == overlay["id"]
        )
        self.assertEqual(overlay_event["event_type"], "publication_commencement")
        self.assertEqual(overlay_event["authority_source_id"], "DVA-JMA-15-2023-S19")
        self.assertEqual(overlay_event["enacted_source_id"], "DVA-JMA-15-2023-S19")
        source = next(
            item for item in CORPUS["sources"]
            if item["id"] == "DVA-JMA-15-2023-S19"
        )
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_10_partial_substitution_and_retained_subsection_are_separate(self):
        substituted = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s10-1-2-v2023-04-14"
        )
        retained = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s10-3-v1999-12-15"
        )
        self.assertEqual(substituted["provision_kind"], "subsection")
        self.assertEqual(substituted["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S16")
        self.assertEqual(substituted["temporal_status"]["effective_from"], "2023-04-14")
        self.assertIn("opposed.\n\n(2)", substituted["text"])
        self.assertNotIn("(3)", substituted["text"])
        sub_event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == substituted["id"]
        )
        self.assertEqual(sub_event["event_type"], "commencement")
        self.assertEqual(sub_event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(retained["provision_kind"], "subsection")
        self.assertEqual(retained["legal_operation"]["operation"], "original_enactment")
        self.assertEqual(retained["temporal_status"]["effective_from"], "1999-12-15")
        self.assertIn("The clerk of the court must forward a notice", retained["text"])
        ret_event = next(
            event for event in CORPUS["legal_events"]
            if event["provision_id"] == retained["id"]
        )
        self.assertEqual(ret_event["authority_source_id"], "DVA-PROC-97")
        source = next(
            item for item in CORPUS["sources"]
            if item["id"] == "DVA-116-1998-S10-3"
        )
        self.assertEqual(source["source_review_status"], "source_text_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_sections_12_and_13_split_amended_and_retained_subsections(self):
        cases = [
            ("DVA-116-1998-s12-1-2-v2023-04-14", "DVA-AA-14-2021-S18", "2023-04-14"),
            ("DVA-116-1998-s13-1-v2023-04-14", "DVA-AA-14-2021-S19", "2023-04-14"),
            ("DVA-116-1998-s12-3-v1999-12-15", "DVA-116-1998-S12-3", "1999-12-15"),
            ("DVA-116-1998-s13-2-v1999-12-15", "DVA-116-1998-S13-2", "1999-12-15"),
        ]
        for provision_id, authority_id, effective_from in cases:
            with self.subTest(provision=provision_id):
                provision = next(item for item in CORPUS["provisions"] if item["id"] == provision_id)
                self.assertEqual(provision["temporal_status"]["effective_from"], effective_from)
                self.assertEqual(provision["legal_operation"]["authority_source_id"], authority_id)
                event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision_id)
                self.assertEqual(event["effective_on"], effective_from)
        s12 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s12-1-2-v2023-04-14")
        self.assertNotIn("(3)", s12["text"])
        self.assertIn("has jurisdiction to grant a protection order", s12["text"])
        s12_retained = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s12-3-v1999-12-15")
        self.assertIn("enforceable throughout the Republic", s12_retained["text"])
        s13 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s13-1-v2023-04-14")
        self.assertIn("must be effected immediately", s13["text"])
        self.assertNotIn("[forthwith]", s13["text"])
        self.assertNotIn("(2)", s13["text"])
        s13_retained = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s13-2-v1999-12-15")
        self.assertRegex(s13_retained["text"], r"financial assistance by the\s+State")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_11_retained_attendance_and_substituted_publication_rule_are_separate(self):
        retained = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s11-1-v1999-12-15"
        )
        substituted = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s11-2-v2023-04-14"
        )
        self.assertEqual(retained["legal_operation"]["operation"], "original_enactment")
        self.assertEqual(retained["temporal_status"]["effective_from"], "1999-12-15")
        self.assertIn("No person may be present", retained["text"])
        self.assertEqual(substituted["legal_operation"]["operation"], "substitute")
        self.assertEqual(substituted["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S17")
        self.assertEqual(substituted["temporal_status"]["effective_from"], "2023-04-14")
        self.assertIn("identity of any party to the proceedings", substituted["text"])
        self.assertNotIn("No person may be present", substituted["text"])
        retained_event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == retained["id"])
        substituted_event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == substituted["id"])
        self.assertEqual(retained_event["authority_source_id"], "DVA-PROC-97")
        self.assertEqual(substituted_event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_14_retained_original_provision_has_commencement_link(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s14-v1999-12-15"
        )
        self.assertEqual(provision["legal_operation"]["operation"], "original_enactment")
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-116-1998-S14")
        self.assertEqual(provision["temporal_status"]["effective_from"], "1999-12-15")
        self.assertEqual(
            provision["text"],
            "Any party to proceedings in terms of this Act may be represented by a legal representative.",
        )
        event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-97")
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-116-1998-S14")
        self.assertEqual(source["source_review_status"], "source_text_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_9_whole_section_substitution_is_primary_source_linked(self):
        provision = next(
            item for item in CORPUS["provisions"]
            if item["id"] == "DVA-116-1998-s9-v2023-04-14"
        )
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S15")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        self.assertRegex(provision["text"], r"any\s+person in the domestic relationship or a related person")
        self.assertIn("or any other person", provision["text"])
        self.assertNotIn("[S 9 substituted", provision["text"])
        event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S15")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


    def test_section_5_whole_section_substitution_replaces_2003_intermediate_text(self):
        provision = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s5-v2023-04-14")
        self.assertEqual(provision["provision_path"], ["5. Consideration of application and issuing of interim protection order"])
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S9")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(item for item in CORPUS["legal_events"] if item["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S9")
        self.assertIn("designated social worker", provision["text"])
        self.assertIn("prima facie evidence", provision["text"])
        self.assertIn("immediately necessary", provision["text"])
        self.assertIn("may not be less than 10 days", provision["text"])
        self.assertIn("24 hours' written notice", provision["text"])
        self.assertRegex(provision["text"], r"integrated\s+electronic repository")
        self.assertIn("remains in force until it is set aside", provision["text"])
        self.assertNotIn("[S 5 amended", provision["text"])
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S9")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertIn("printed pages 28 and 30", provision["source_locator"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_4_whole_section_substitution_has_primary_source_and_current_routes(self):
        provision = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s4-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(provision["provision_path"], ["4. Application for protection order"])
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S7")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(item for item in CORPUS["legal_events"] if item["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S7")
        self.assertIn("on an ex parte basis", provision["text"])
        self.assertIn("electronically, by submitting the application", provision["text"])
        self.assertIn("best interests of that child", provision["text"])
        self.assertIn("reasonable belief exists", provision["text"])
        self.assertRegex(provision["text"], r"integrated\s+electronic\s+repository")
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S7")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertIn("printed pages 22–24", provision["source_locator"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_3_whole_section_substitution_has_distinct_arrest_standards(self):
        provision = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s3-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(provision["provision_path"], ["3. Arrest by peace officer without warrant and assistance to complainant"])
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S5")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(item for item in CORPUS["legal_events"] if item["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S5")
        self.assertIn("may without a warrant", provision["text"])
        self.assertIn("must, without a warrant", provision["text"])
        self.assertIn("whom they on reasonable grounds believe", provision["text"])
        self.assertRegex(provision["text"], r"who is not a member of the South African\s+Police Service")
        self.assertNotIn("[S 3 substituted", provision["text"])
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S5")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_2_retained_paragraphs_and_substituted_paragraph_c_are_separate(self):
        cases = [
            ("DVA-116-1998-s2-a-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S2-A"),
            ("DVA-116-1998-s2-b-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S2-B"),
            ("DVA-116-1998-s2-c-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S3"),
        ]
        for provision_id, operation, effective_from, authority_id in cases:
            with self.subTest(provision=provision_id):
                provision = next(item for item in CORPUS["provisions"] if item["id"] == provision_id)
                self.assertEqual(provision["legal_operation"]["operation"], operation)
                self.assertEqual(provision["legal_operation"]["authority_source_id"], authority_id)
                self.assertEqual(provision["temporal_status"]["effective_from"], effective_from)
                event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision_id)
                self.assertEqual(event["effective_on"], effective_from)
        s2a = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s2-a-v1999-12-15")
        self.assertIn("suitable shelter", s2a["text"])
        s2b = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s2-b-v1999-12-15")
        self.assertIn("official language of the complainant’s choice", s2b["text"])
        s2c = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s2-c-v2023-04-14")
        self.assertIn("remedies at their disposal", s2c["text"])
        self.assertNotIn("his or her", s2c["text"])
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S3")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_6_whole_section_substitution_has_primary_source_and_commencement(self):
        provision = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s6-v2023-04-14")
        self.assertEqual(provision["legal_operation"]["operation"], "substitute")
        self.assertEqual(provision["provision_path"], ["6. Issuing of final protection order"])
        self.assertEqual(provision["legal_operation"]["authority_source_id"], "DVA-AA-14-2021-S11")
        self.assertEqual(provision["temporal_status"]["effective_from"], "2023-04-14")
        event = next(item for item in CORPUS["legal_events"] if item["provision_id"] == provision["id"])
        self.assertEqual(event["authority_source_id"], "DVA-PROC-R117-2023")
        self.assertEqual(event["enacted_source_id"], "DVA-AA-14-2021-S11")
        self.assertIn("must extend the interim protection order", provision["text"])
        self.assertIn("may, after due consideration", provision["text"])
        self.assertIn("is not entitled to cross-examine directly", provision["text"])
        self.assertIn("must put any question", provision["text"])
        self.assertNotIn("Duplication of numbering", provision["text"])
        source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S11")
        self.assertEqual(source["source_review_status"], "source_image_checked")
        self.assertIn("printed pages 40 and 42", provision["source_locator"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_7_amended_and_retained_subsections_have_distinct_versions(self):
        cases = [
            ("DVA-116-1998-s7-1-2-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S13"),
            ("DVA-116-1998-s7-3-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S7-3"),
            ("DVA-116-1998-s7-4-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S7-4"),
            ("DVA-116-1998-s7-4a-v2023-04-14", "insert", "2023-04-14", "DVA-AA-14-2021-S13"),
            ("DVA-116-1998-s7-5-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S13"),
            ("DVA-116-1998-s7-6-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S7-6"),
            ("DVA-116-1998-s7-7-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S13"),
        ]
        for provision_id, operation, effective_from, authority_id in cases:
            with self.subTest(provision=provision_id):
                provision = next(item for item in CORPUS["provisions"] if item["id"] == provision_id)
                self.assertEqual(provision["legal_operation"]["operation"], operation)
                self.assertEqual(provision["legal_operation"]["authority_source_id"], authority_id)
                self.assertEqual(provision["temporal_status"]["effective_from"], effective_from)
                event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision_id)
                self.assertEqual(event["effective_on"], effective_from)
        s71 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-1-2-v2023-04-14")
        self.assertIn("disclosing any electronic communication", s71["text"])
        self.assertRegex(s71["text"], r"criminal prosecution against the\s+respondent")
        s73 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-3-v1999-12-15")
        self.assertIn("rent or mortgage payments", s73["text"])
        s74 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-4-v1999-12-15")
        self.assertIn("civil judgment of a magistrate", s74["text"])
        s74a = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-4a-v2023-04-14")
        self.assertIn("probably a person contemplated", s74a["text"])
        s75 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-5-v2023-04-14")
        self.assertIn("related person", s75["text"])
        self.assertIn("shall not be disclosed", s75["text"])
        s76 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-6-v1999-12-15")
        self.assertIn("best interests of any child", s76["text"])
        s77 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s7-7-v2023-04-14")
        self.assertIn("the court must order", s77["text"])
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])

    def test_section_8_amended_and_retained_subsections_have_distinct_versions(self):
        cases = [
            ("DVA-116-1998-s8-1-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S14"),
            ("DVA-116-1998-s8-2-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S8-2"),
            ("DVA-116-1998-s8-3-v1999-12-15", "original_enactment", "1999-12-15", "DVA-116-1998-S8-3"),
            ("DVA-116-1998-s8-4-5-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S14"),
            ("DVA-116-1998-s8-6-v2023-04-14", "substitute", "2023-04-14", "DVA-AA-14-2021-S14"),
        ]
        for provision_id, operation, effective_from, authority_id in cases:
            with self.subTest(provision=provision_id):
                provision = next(item for item in CORPUS["provisions"] if item["id"] == provision_id)
                self.assertEqual(provision["legal_operation"]["operation"], operation)
                self.assertEqual(provision["legal_operation"]["authority_source_id"], authority_id)
                self.assertEqual(provision["temporal_status"]["effective_from"], effective_from)
                event = next(event for event in CORPUS["legal_events"] if event["provision_id"] == provision_id)
                self.assertEqual(event["effective_on"], effective_from)
        s8_1 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s8-1-v2023-04-14")
        self.assertIn("suspending the execution of such warrant", s8_1["text"])
        s8_2 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s8-2-v1999-12-15")
        self.assertRegex(s8_2["text"], r"remains in force unless the protection order is set\s+aside")
        s8_3 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s8-3-v1999-12-15")
        self.assertIn("her or his protection", s8_3["text"])
        s8_45 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s8-4-5-v2023-04-14")
        self.assertRegex(s8_45["text"], r"must immediately\s+arrest the respondent")
        self.assertNotIn("imminent harm", s8_45["text"])
        self.assertIn("related person.", s8_45["text"])
        s8_6 = next(item for item in CORPUS["provisions"] if item["id"] == "DVA-116-1998-s8-6-v2023-04-14")
        self.assertRegex(s8_6["text"], r"lay\s+a charge")
        self.assertNotIn("lay a criminal charge", s8_6["text"])
        act_source = next(item for item in CORPUS["sources"] if item["id"] == "DVA-AA-14-2021-S14")
        self.assertEqual(act_source["source_review_status"], "source_image_checked")
        self.assertEqual(validate_data(SCHEMA, CORPUS), [])


if __name__ == "__main__":
    unittest.main()
