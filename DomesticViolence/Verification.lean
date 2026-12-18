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

end DomesticViolenceAct
