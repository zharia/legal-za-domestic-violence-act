import DVAActOnly.EmergencyMonetaryRelief
import DVAActOnly.Court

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
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  relief : Option DVASection1EmergencyMonetaryRelief
  financialNeedsComplainantIdentity : Nat
  financialNeedsRespondentIdentity : Nat
  financialNeedsAndResourcesOfBothPartiesRegarded : Prop
  courtOrdersRespondentToPay : Prop

/-- The statutory conditions for the court to exercise the s 7(4) power.
This does not require the court to exercise its discretion. -/
def DVASection7EmergencyMonetaryReliefOrderMayBeMade
    (f : DVASection7EmergencyMonetaryReliefOrderFacts) : Prop :=
  f.courtFacts.courtIdentity = f.courtIdentity ∧
    DVASection1CourtQualifies f.courtFacts ∧
    ∃ relief, f.relief = some relief ∧
    DVASection1EmergencyMonetaryReliefQualifies relief ∧
    DVASection1EmergencyMonetaryReliefComplainantIdentity relief =
      f.complainantIdentity ∧
    DVASection1EmergencyMonetaryReliefRespondentMatches
      relief f.respondentIdentity ∧
    f.financialNeedsComplainantIdentity = f.complainantIdentity ∧
    f.financialNeedsRespondentIdentity = f.respondentIdentity ∧
    f.financialNeedsAndResourcesOfBothPartiesRegarded

theorem dva_s7_4_order_requires_DVA_qualified_court
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderMayBeMade f) :
    f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts := by
  exact ⟨h.1, h.2.1⟩

/-- The court's discretionary choice is represented separately from the
conditions under which an order may be made. -/
def DVASection7EmergencyMonetaryReliefOrderIssued
    (f : DVASection7EmergencyMonetaryReliefOrderFacts) : Prop :=
  DVASection7EmergencyMonetaryReliefOrderMayBeMade f ∧
    f.courtOrdersRespondentToPay

/-- Where no order is made and no relief category is supplied, the model does
not demand evidence for a relief item that the court did not order. -/
def DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence
    (f : DVASection7EmergencyMonetaryReliefOrderFacts) : Prop :=
  f.relief = none ∧ ¬ f.courtOrdersRespondentToPay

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

theorem dva_s7_4_maintenance_order_binds_same_beneficiary_evidence
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderMayBeMade f)
    (maintenanceFacts : DVASection1EmergencyMaintenanceFacts)
    (hMaintenance : f.relief = some (.maintenance maintenanceFacts)) :
    maintenanceFacts.beneficiaryEvidenceIdentity =
      maintenanceFacts.beneficiaryIdentity := by
  rcases h with ⟨_, _, relief, hRelief, hQualifies, _, _, _, _, _⟩
  have hSame : relief = .maintenance maintenanceFacts :=
    Option.some.inj (hRelief.symm.trans hMaintenance)
  subst relief
  exact dva_s1_emergency_maintenance_binds_same_beneficiary_and_evidence
    maintenanceFacts (by
      simpa [DVASection1EmergencyMonetaryReliefQualifies] using hQualifies)

theorem dva_s7_4_financial_needs_are_bound_to_same_parties
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderMayBeMade f) :
    f.financialNeedsComplainantIdentity = f.complainantIdentity ∧
      f.financialNeedsRespondentIdentity = f.respondentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, hComplainant, hRespondent, _⟩
  exact ⟨hComplainant,hRespondent⟩

theorem dva_s7_4_order_power_requires_both_parties_financial_needs_and_resources
    (f : DVASection7EmergencyMonetaryReliefOrderFacts)
    (h : DVASection7EmergencyMonetaryReliefOrderMayBeMade f) :
    f.financialNeedsAndResourcesOfBothPartiesRegarded := by
  rcases h with ⟨_, _, relief, _, _, _, _, _, _, hNeeds⟩
  exact hNeeds

private def s7DistrictCourtFacts (identity : Nat) : DVASection1CourtFacts :=
  { courtIdentity := identity
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7FamilyCourtFacts (identity : Nat) : DVASection1CourtFacts :=
  { courtIdentity := identity
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := True
    magistratesCourtForDistrictContemplatedUnderReferencedAct := False }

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
      beneficiaryEvidenceIdentity := 30
      beneficiaryKind := .child
      beneficiaryEvidence := .child 17
      beneficiaryInCareOfComplainant := True
      respondentHasDutyOfCareToBeneficiary := True
      maintenanceProceedingsPendingUnderReferencedAct := True }

example : DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 1
      respondentIdentity := 2
      courtIdentity := 900
      courtFacts := s7DistrictCourtFacts 900
      relief := some (s7CompensationFixture 1)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 1
      financialNeedsRespondentIdentity := 2
      courtOrdersRespondentToPay := False } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 1
      respondentIdentity := 2
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 1)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 1
      financialNeedsRespondentIdentity := 2
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 3
      respondentIdentity := 4
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7MaintenanceFixture 3 4)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 3
      financialNeedsRespondentIdentity := 4
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7MaintenanceFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
    DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 5
      respondentIdentity := 6
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 7)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 5
      financialNeedsRespondentIdentity := 6
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 8
      respondentIdentity := 9
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7MaintenanceFixture 8 10)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 8
      financialNeedsRespondentIdentity := 9
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7MaintenanceFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
    DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 11
      respondentIdentity := 12
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 11)
      financialNeedsAndResourcesOfBothPartiesRegarded := False
      financialNeedsComplainantIdentity := 11
      financialNeedsRespondentIdentity := 12
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence
    { complainantIdentity := 13
      respondentIdentity := 14
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := none
      financialNeedsAndResourcesOfBothPartiesRegarded := False
      financialNeedsComplainantIdentity := 13
      financialNeedsRespondentIdentity := 14
      courtOrdersRespondentToPay := False } := by
  simp [DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence]

example : ¬ DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 15
      respondentIdentity := 16
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := none
      financialNeedsAndResourcesOfBothPartiesRegarded := False
      financialNeedsComplainantIdentity := 15
      financialNeedsRespondentIdentity := 16
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderMayBeMade]

example : ¬ DVASection7EmergencyMonetaryReliefOrderIssued
    { complainantIdentity := 1
      respondentIdentity := 2
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 1)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 1
      financialNeedsRespondentIdentity := 2
      courtOrdersRespondentToPay := False } := by
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : DVASection7EmergencyMonetaryReliefOrderHasEffect
    { complainantIdentity := 1
      respondentIdentity := 2
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 1)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 1
      financialNeedsRespondentIdentity := 2
      courtOrdersRespondentToPay := True }
    .civilJudgmentOfMagistratesCourt := by
  apply dva_s7_4_issued_emergency_relief_order_has_civil_judgment_effect
  simp [DVASection7EmergencyMonetaryReliefOrderIssued,
    DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 3
      respondentIdentity := 4
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (.maintenance
        { complainantIdentity := 3
          respondentIdentity := 4
          beneficiaryIdentity := 30
          beneficiaryEvidenceIdentity := 31
          beneficiaryKind := .child
          beneficiaryEvidence := .child 17
          beneficiaryInCareOfComplainant := True
          respondentHasDutyOfCareToBeneficiary := True
          maintenanceProceedingsPendingUnderReferencedAct := True })
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 3
      financialNeedsRespondentIdentity := 4
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7MaintenanceFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
    DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 41
      respondentIdentity := 42
      courtIdentity := 900
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 41)
      financialNeedsComplainantIdentity := 99
      financialNeedsRespondentIdentity := 42
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 71
      respondentIdentity := 72
      courtIdentity := 901
      courtFacts := { courtIdentity := 900
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      relief := some (s7CompensationFixture 71)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 71
      financialNeedsRespondentIdentity := 72
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches]

example : ¬ DVASection7EmergencyMonetaryReliefOrderMayBeMade
    { complainantIdentity := 71
      respondentIdentity := 72
      courtIdentity := 900
      courtFacts := s7FamilyCourtFacts 900
      relief := some (s7CompensationFixture 71)
      financialNeedsAndResourcesOfBothPartiesRegarded := True
      financialNeedsComplainantIdentity := 71
      financialNeedsRespondentIdentity := 72
      courtOrdersRespondentToPay := True } := by
  simp [DVASection7EmergencyMonetaryReliefOrderMayBeMade,
    s7CompensationFixture,DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies,
    DVASection1EmergencyMonetaryReliefComplainantIdentity,
    DVASection1EmergencyMonetaryReliefRespondentMatches,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

end DomesticViolenceAct
