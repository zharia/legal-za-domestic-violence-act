import DVAActOnly.EmergencyMonetaryRelief

namespace DomesticViolenceAct

/-!
# DVA section 7(4): order for emergency monetary relief

This model composes the DVA's section 1 definition with section 7(4). It
preserves the court's discretion to make an order, the requirement to have
regard to the financial needs and resources of both parties, and the stated
civil-judgment effect if the order is made. The maintenance-proceedings
qualification remains the opaque cross-reference already carried by the
section 1 definition; no external Act content is imported.
-/

/-- The complainant identity carried by either defined relief category. -/
def DVASection1EmergencyMonetaryReliefComplainantIdentity :
    DVASection1EmergencyMonetaryRelief → Nat
  | .compensation facts => facts.complainantIdentity
  | .maintenance facts => facts.complainantIdentity

/-- The maintenance limb names the respondent owing the duty of care. For
compensation, the section 1 definition does not add a respondent identity
field, so no extra identity condition is imposed on that limb. -/
def DVASection1EmergencyMonetaryReliefRespondentMatches
    (relief : DVASection1EmergencyMonetaryRelief)
    (respondentIdentity : Nat) : Prop :=
  match relief with
  | .compensation _ => True
  | .maintenance facts => facts.respondentIdentity = respondentIdentity

structure DVASection7EmergencyMonetaryReliefOrderFacts where
  complainantIdentity : Nat
  respondentIdentity : Nat
  relief : DVASection1EmergencyMonetaryRelief
  financialNeedsAndResourcesOfBothPartiesRegarded : Prop
  courtOrdersRespondentToPay : Prop

/-- The statutory conditions for the court to exercise the s 7(4) power.
This is a permission predicate, not a command to make an order. -/
def DVASection7EmergencyMonetaryReliefOrderPermitted
    (f : DVASection7EmergencyMonetaryReliefOrderFacts) : Prop :=
  DVASection1EmergencyMonetaryReliefQualifies f.relief ∧
  DVASection1EmergencyMonetaryReliefComplainantIdentity f.relief =
    f.complainantIdentity ∧
  DVASection1EmergencyMonetaryReliefRespondentMatches
    f.relief f.respondentIdentity ∧
  f.financialNeedsAndResourcesOfBothPartiesRegarded

/-- An order exists only when the court exercises the discretionary power. -/
def DVASection7EmergencyMonetaryReliefOrderIssued
    (f : DVASection7EmergencyMonetaryReliefOrderFacts) : Prop :=
  DVASection7EmergencyMonetaryReliefOrderPermitted f ∧
    f.courtOrdersRespondentToPay

inductive DVASection7EmergencyMonetaryReliefOrderEffect
  | civilJudgmentOfMagistratesCourt
  deriving DecidableEq, Repr

def DVASection7EmergencyMonetaryReliefOrderHasEffect
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (effect : DVASection7EmergencyMonetaryReliefOrderEffect) : Prop :=
  DVASection7EmergencyMonetaryReliefOrderIssued f ∧
    effect = .civilJudgmentOfMagistratesCourt

theorem dva_s7_4_issued_emergency_relief_order_has_civil_judgment_effect
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderIssued f) :
    DVASection7EmergencyMonetaryReliefOrderHasEffect f
      .civilJudgmentOfMagistratesCourt :=
  ⟨h, rfl⟩

theorem dva_s7_4_order_permission_requires_both_parties_financial_needs_and_resources
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderPermitted f) :
    f.financialNeedsAndResourcesOfBothPartiesRegarded :=
  h.2.2.2

private def s7CompensationFixture (complainant : Nat) :
    DVASection1EmergencyMonetaryRelief :=
  .compensation
    { complainantIdentity := complainant
      category := .lossOfEarnings
      monetaryLossSuffered := True
      lossOccurredBeforeOrAtProtectionOrderIssue := True
      lossWasResultOfDomesticViolence := True }

private def s7MaintenanceFixture (complainant respondent : Nat) :
    DVASection1EmergencyMonetaryRelief :=
  .maintenance
    { complainantIdentity := complainant
      respondentIdentity := respondent
      beneficiaryIdentity := 30
      beneficiaryKind := .child
      beneficiaryInCareOfComplainant := True
      respondentHasDutyOfCareToBeneficiary := True
      maintenanceProceedingsPendingUnderReferencedAct := True }

example : DVASection7EmergencyMonetaryReliefOrderPermitted
    { complainantIdentity := 1
      respondentIdentity := 2
      relief := s7CompensationFixture 1
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := False } := by
  simp [DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 1
      respondentIdentity := 2
      relief := s7CompensationFixture 1
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 3
      respondentIdentity := 4
      relief := s7MaintenanceFixture 3 4
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7MaintenanceFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderPermitted
    { complainantIdentity := 5
      respondentIdentity := 6
      relief := s7CompensationFixture 7
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderPermitted
    { complainantIdentity := 8
      respondentIdentity := 9
      relief := s7MaintenanceFixture 8 10
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7MaintenanceFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderPermitted
    { complainantIdentity := 11
      respondentIdentity := 12
      relief := s7CompensationFixture 11
      financialNeedsAndResourcesOfBothPartiesRegarded := False
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 1
      respondentIdentity := 2
      relief := s7CompensationFixture 1
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := False } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderHasEffect
    { complainantIdentity := 1
      respondentIdentity := 2
      relief := s7CompensationFixture 1
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True }
    .civilJudgmentOfMagistratesCourt := by
  apply dva_s7_4_issued_emergency_relief_order_has_civil_judgment_effect
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderPermitted,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

end DomesticViolenceAct
