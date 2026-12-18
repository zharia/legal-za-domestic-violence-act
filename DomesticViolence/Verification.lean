import DomesticViolence

namespace DomesticViolenceAct

/-- Regression: all sixteen statutory violence forms are represented. -/
example : violenceForms.length = 16 := violenceForms_count

/-- Regression: the order-term vocabulary remains enumerated and finite. -/
example : orderTerms.length = 15 := orderTerms_count

/-- Regression: inserted section 6A is mapped to the repository domain. -/
example : domainForInsertedLabel "6A" = some .integratedRepository := by decide

/-- Regression: the source's section 6A commencement caveat is preserved. -/
example : SourceSection6AStatus = .awaitingProclamation := rfl

/-- Regression: order effectiveness requires both issuance and respondent service. -/
example (o : ProtectionOrder) (h : o.effective) :
    o.issued ∧ o.respondentServed := order_effect_requires_issue_and_service o h

/-- Regression: an appeal is not itself a stay of execution. -/
example (a : AppealState) (hAppeal : a.appealNoted)
    (hNoStayOrder : ¬ a.executionSuspendedBySeparateCourtOrder) :
    ¬ AppealAloneSuspendsExecution a :=
  no_automatic_appeal_stay a hAppeal hNoStayOrder

/-- Whole-Act inventory: every principal and inserted component plus Schedule. -/
example : allActComponents.length = 34 := all_act_components_count

/-- Every component has a subsection register, including unnumbered provisions. -/
example : subsectionCoverage.length = 34 := by decide

/-- The statutory rule catalogue is substantive, not an empty section index. -/
example : wholeActRules.length > 80 := whole_act_rule_catalogue_nonempty

/-- The four Schedule amendments are represented independently. -/
example : scheduleAmendments.length = 4 := schedule_amendments_count

/-- The source's external-law dependencies are enumerated. -/
example : externalStatuteDependencies.length > 20 := external_dependencies_nonempty

/-- Section 3A safeguards are conjunctive. -/
example (e : EvidenceEntryAssessment) (h : EvidenceEntryCompliant e) :
    e.reportedPhysicalViolenceOffence ∧ e.reasonableSuspicionInformationHolderInside ∧
    e.audibleDemandMade ∧ e.purposeAnnounced ∧ e.forceReasonablyNecessary := h

/-- Section 2A functionary and section 2B adult reports have separate triggers. -/
example (r : FunctionaryReportAssessment) (h : FunctionaryReportCompliant r) :
    r.obtainedInCourseOfDuties ∧ r.evaluatedInformation ∧
    r.reasonableGroundsBeliefOrSuspicion ∧ r.reportWithoutDelay ∧
    r.prescribedFormAndSubmission := h

/-- Jurisdiction uses any one of the three statutory connecting factors. -/
example (j : JurisdictionAssessment) (h : CourtHasSection12Jurisdiction j) :
    j.complainantConnection ∨ j.respondentConnection ∨ j.causeOfActionConnection := h

end DomesticViolenceAct
