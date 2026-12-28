namespace DomesticViolenceAct

/-!
# DVA section 13(2): statutory financial-assistance content requirement

This models the requirement imposed by the DVA itself on the regulations
contemplated in section 19. It does not model, interpret or import any
regulation or prescribed service-fee schedule.
-/

inductive DVASection13FinancialAssistanceRecipient
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure DVASection13FinancialAssistanceRequirementFacts where
  recipient : DVASection13FinancialAssistanceRecipient
  lacksMeansToPayFeesForAnyServiceUnderThisAct : Prop
  regulationsProvideForStateFinancialAssistance : Prop

/-- Section 13(2) requires the regulations to make provision for State
financial assistance for either statutory party where that party lacks the
means to pay fees of any service under the Act. -/
def DVASection13Subsection2RequirementSatisfied
    (f : DVASection13FinancialAssistanceRequirementFacts) : Prop :=
  f.lacksMeansToPayFeesForAnyServiceUnderThisAct →
    f.regulationsProvideForStateFinancialAssistance

theorem dva_s13_2_requires_financial_assistance_provision_when_party_lacks_means
    (f : DVASection13FinancialAssistanceRequirementFacts)
    (h : DVASection13Subsection2RequirementSatisfied f)
    (hLacksMeans : f.lacksMeansToPayFeesForAnyServiceUnderThisAct) :
    f.regulationsProvideForStateFinancialAssistance :=
  h hLacksMeans

example : DVASection13Subsection2RequirementSatisfied
    { recipient := .complainant
      lacksMeansToPayFeesForAnyServiceUnderThisAct := True
      regulationsProvideForStateFinancialAssistance := True } := by
  exact fun _ => True.intro

example : ¬ DVASection13Subsection2RequirementSatisfied
    { recipient := .respondent
      lacksMeansToPayFeesForAnyServiceUnderThisAct := True
      regulationsProvideForStateFinancialAssistance := False } := by
  intro h
  exact h True.intro

example : DVASection13Subsection2RequirementSatisfied
    { recipient := .respondent
      lacksMeansToPayFeesForAnyServiceUnderThisAct := False
      regulationsProvideForStateFinancialAssistance := False } := by
  exact fun h => False.elim h

end DomesticViolenceAct
