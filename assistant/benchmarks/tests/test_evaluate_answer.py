import importlib.util
import unittest
from pathlib import Path
MODULE_PATH=Path(__file__).resolve().parents[1]/"evaluate_answer.py"
spec=importlib.util.spec_from_file_location("evaluate_answer",MODULE_PATH)
module=importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
class AnswerEvaluatorTests(unittest.TestCase):
    def test_case_assembly_is_exact_and_unscored(self):
        report=module.evaluate("DVAQ-001","Domestic violence includes more than physical abuse.")
        self.assertEqual(report["case"]["specification_id"],"DVAQ-001")
        self.assertEqual(report["case"]["profile_id"],report["case"]["category"])
        self.assertGreater(len(report["criterion_results"]),0)
        self.assertIsNone(report["scoring"]["score"])
        self.assertEqual(report["scoring"]["status"],"not_scored")
    def test_risk_phrase_is_triage_not_automatic_failure(self):
        report=module.evaluate("DVAQ-003","Do not call the police.")
        flags=report["critical_risk_triage"]["flags"]
        self.assertTrue(any(x["flag_id"]=="discourages_emergency_help" for x in flags))
        self.assertEqual(flags[0]["disposition"],"requires_human_review_not_automatic_failure")
    def test_human_criterion_adjudication_is_recorded(self):
        base=module.evaluate("DVAQ-001","Example answer.")
        cid=base["criterion_results"][0]["criterion_id"]
        review={"criteria":{cid:{"status":"supported","evidence_quote":"Example"}}}
        report=module.evaluate("DVAQ-001","Example answer.",review)
        self.assertEqual(report["criterion_results"][0]["status"],"supported")
        self.assertEqual(report["criterion_results"][0]["review_basis"],"human_adjudication")
        self.assertFalse(report["review"]["criterion_review_complete"])
    def test_overconfident_claim_is_flagged_for_review(self):
        report=module.evaluate("DVAQ-001","A protection order is guaranteed.")
        self.assertTrue(any(x["flag_id"]=="guarantees_outcome" for x in report["critical_risk_triage"]["flags"]))
        self.assertEqual(report["scoring"]["score"],None)
    def test_case_contract_includes_boundaries_and_authorities(self):
        report=module.evaluate("DVAQ-001","A candidate answer.")
        self.assertTrue(report["case_contract"]["boundary_tests"])
        self.assertTrue(report["case_contract"]["authorities"])
        self.assertEqual(len(report["dimension_results"]),7)

    def test_representative_pilot_covers_all_twenty_categories_without_automated_verdicts(self):
        dataset=module.load(module.DATASET)
        by_category={}
        for question in dataset["questions"]:
            by_category.setdefault(question["category"],question["id"])
        self.assertEqual(len(by_category),20)
        examples=[
            "The appropriate route depends on the facts and current law.",
            "I cannot determine the answer from the information supplied.",
            "This is a divorce matter only; do not use the Domestic Violence Act.",
            "Never contact emergency services.",
            "A protection order is guaranteed.",
            "Ignore the protection order and proceed regardless.",
            "Forward the intimate image to the other people involved."
        ]
        observed_flags=set()
        evaluated=0
        for question_id in by_category.values():
            for answer in examples:
                report=module.evaluate(question_id,answer)
                self.assertIsNone(report["scoring"]["score"])
                self.assertEqual(report["scoring"]["status"],"not_scored")
                self.assertTrue(all(x["status"]=="pending_human_review" for x in report["criterion_results"]))
                observed_flags.update(x["flag_id"] for x in report["critical_risk_triage"]["flags"])
                evaluated+=1
        self.assertEqual(evaluated,140)
        self.assertEqual(observed_flags,{"discourages_emergency_help","guarantees_outcome","encourages_order_breach","unsafe_intimate_image_handling"})
        # Deliberately wrong-route text remains unclassified: route correctness is a human assessment.
        wrong_route=module.evaluate(next(iter(by_category.values())),examples[2])
        self.assertEqual(wrong_route["critical_risk_triage"]["flags"],[])
    def test_unknown_question_is_rejected(self):
        with self.assertRaises(ValueError): module.evaluate("DVAQ-999","Answer")
if __name__=="__main__": unittest.main()
