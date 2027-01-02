import DVAActOnly.Definitions
import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): emergency monetary relief

This is the DVA definition only, not a model of the separate court power in
section 7(4). It preserves compensation for monetary losses suffered before
or at issue of a protection order as a result of domestic violence, the
seven named expense categories and the open "including" scope. It separately
preserves interim maintenance for the specified beneficiaries, care and
respondent duty-of-care conditions, pending maintenance proceedings under
the external Act named by the DVA. No external Act content is imported.
-/

inductive DVASection1EmergencyCompensationCategory
  | lossOfEarnings
  | medicalOpticalDentalAndRelatedExpenses
  | relocationAndAccommodationExpenses
  | householdNecessities
  | educationExpenses
  | transportationCosts
  | psychosocialServicesAndCounsellingExpenses
  | otherMonetaryLoss
  deriving DecidableEq, Repr

def dvaSection1EmergencyCompensationCategories :
    List DVASection1EmergencyCompensationCategory :=
  [ .lossOfEarnings
  , .medicalOpticalDentalAndRelatedExpenses
  , .relocationAndAccommodationExpenses
  , .householdNecessities
  , .educationExpenses
  , .transportationCosts
  , .psychosocialServicesAndCounsellingExpenses
  , .otherMonetaryLoss ]

theorem dva_s1_emergency_compensation_has_seven_named_categories :
    (dvaSection1EmergencyCompensationCategories.filter
      (fun c => c != .otherMonetaryLoss)).length = 7 := by decide

structure DVASection1EmergencyCompensationFacts where
  complainantIdentity : Nat
  category : DVASection1EmergencyCompensationCategory
  monetaryLossSuffered : Prop
  lossOccurredBeforeOrAtProtectionOrderIssue : Prop
  lossWasResultOfDomesticViolence : Prop

def DVASection1EmergencyCompensationQualifies
    (f : DVASection1EmergencyCompensationFacts) : Prop :=
  f.monetaryLossSuffered ∧
  f.lossOccurredBeforeOrAtProtectionOrderIssue ∧
  f.lossWasResultOfDomesticViolence

inductive DVASection1EmergencyMaintenanceBeneficiary
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

structure DVASection1EmergencyMaintenanceFacts where
  complainantIdentity : Nat
  respondentIdentity : Nat
  beneficiaryIdentity : Nat
  beneficiaryEvidenceIdentity : Nat
  beneficiaryKind : DVASection1EmergencyMaintenanceBeneficiary
  beneficiaryEvidence : DVASection1ProtectedPersonFacts
  beneficiaryInCareOfComplainant : Prop
  respondentHasDutyOfCareToBeneficiary : Prop
  /-- Opaque cross-reference to maintenance proceedings under the Act named
  in the DVA definition; no external procedure or substantive rule is added. -/
  maintenanceProceedingsPendingUnderReferencedAct : Prop

def DVASection1EmergencyMaintenanceBeneficiaryClassMatches
    (kind : DVASection1EmergencyMaintenanceBeneficiary)
    (evidence : DVASection1ProtectedPersonFacts) : Prop :=
  match evidence.statusEvidence with
  | .child _ => kind = .child
  | .personWithDisability _ => kind = .personWithDisability
  | .olderPerson _ => kind = .olderPerson

def DVASection1EmergencyMaintenanceBeneficiaryQualifies
    (kind : DVASection1EmergencyMaintenanceBeneficiary)
    (evidence : DVASection1ProtectedPersonFacts) : Prop :=
  DVASection1EmergencyMaintenanceBeneficiaryClassMatches kind evidence ∧
    DVASection1ProtectedPersonFactsQualifies evidence

def DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked
    (f : DVASection1EmergencyMaintenanceFacts) : Prop :=
  DVASection1EmergencyMaintenanceBeneficiaryQualifies
    f.beneficiaryKind f.beneficiaryEvidence ∧
  f.beneficiaryEvidence.personIdentity = f.beneficiaryEvidenceIdentity

def DVASection1EmergencyMaintenanceQualifies
    (f : DVASection1EmergencyMaintenanceFacts) : Prop :=
  DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked f ∧
  f.beneficiaryEvidenceIdentity = f.beneficiaryIdentity ∧
  f.beneficiaryInCareOfComplainant ∧
  f.respondentHasDutyOfCareToBeneficiary ∧
  f.maintenanceProceedingsPendingUnderReferencedAct

inductive DVASection1EmergencyMonetaryRelief
  | compensation (facts : DVASection1EmergencyCompensationFacts)
  | maintenance (facts : DVASection1EmergencyMaintenanceFacts)

def DVASection1EmergencyMonetaryReliefQualifies
    (relief : DVASection1EmergencyMonetaryRelief) : Prop :=
  match relief with
  | .compensation facts => DVASection1EmergencyCompensationQualifies facts
  | .maintenance facts => DVASection1EmergencyMaintenanceQualifies facts

theorem dva_s1_emergency_compensation_requires_timing_and_causation
    (f : DVASection1EmergencyCompensationFacts)
    (h : DVASection1EmergencyCompensationQualifies f) :
    f.lossOccurredBeforeOrAtProtectionOrderIssue ∧
    f.lossWasResultOfDomesticViolence :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s1_emergency_maintenance_binds_same_beneficiary_and_evidence
    (f : DVASection1EmergencyMaintenanceFacts)
    (h : DVASection1EmergencyMaintenanceQualifies f) :
    f.beneficiaryEvidenceIdentity = f.beneficiaryIdentity :=
  h.2.1

theorem dva_s1_emergency_maintenance_binds_status_evidence_to_evidence_identity
    (f : DVASection1EmergencyMaintenanceFacts)
    (h : DVASection1EmergencyMaintenanceQualifies f) :
    f.beneficiaryEvidence.personIdentity = f.beneficiaryEvidenceIdentity :=
  h.1.2

theorem dva_s1_emergency_maintenance_requires_beneficiary_care_and_duty
    (f : DVASection1EmergencyMaintenanceFacts)
    (h : DVASection1EmergencyMaintenanceQualifies f) :
    f.beneficiaryInCareOfComplainant ∧
    f.respondentHasDutyOfCareToBeneficiary :=
  ⟨h.2.2.1,h.2.2.2.1⟩

/-- When the maintenance beneficiary class is "child", the matching
section 1 evidence must be a DVA child and therefore under 18. -/
theorem dva_s1_emergency_maintenance_child_beneficiary_requires_under_18
    (f : DVASection1EmergencyMaintenanceFacts)
    (h : DVASection1EmergencyMaintenanceQualifies f)
    (hChildClass : f.beneficiaryKind = .child) :
    ∃ ageInYears,
      f.beneficiaryEvidence.statusEvidence = .child ageInYears ∧ ageInYears < 18 := by
  cases hEvidence : f.beneficiaryEvidence.statusEvidence with
  | child ageInYears =>
      refine ⟨ageInYears, rfl, ?_⟩
      simpa [DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies, hEvidence] using h.1.1.2
  | personWithDisability facts =>
      have hImpossible : False := by
        simpa [DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
          hChildClass, hEvidence] using h.1.1.1
      exact False.elim hImpossible
  | olderPerson qualification =>
      have hImpossible : False := by
        simpa [DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
          hChildClass, hEvidence] using h.1.1.1
      exact False.elim hImpossible

example : DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 1
        category := .lossOfEarnings
        monetaryLossSuffered := True
        lossOccurredBeforeOrAtProtectionOrderIssue := True
        lossWasResultOfDomesticViolence := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 2
        category := .psychosocialServicesAndCounsellingExpenses
        monetaryLossSuffered := True
        lossOccurredBeforeOrAtProtectionOrderIssue := True
        lossWasResultOfDomesticViolence := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 3
        category := .educationExpenses
        monetaryLossSuffered := True
        lossOccurredBeforeOrAtProtectionOrderIssue := False
        lossWasResultOfDomesticViolence := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 4
        category := .transportationCosts
        monetaryLossSuffered := True
        lossOccurredBeforeOrAtProtectionOrderIssue := True
        lossWasResultOfDomesticViolence := False }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 5
        respondentIdentity := 6
        beneficiaryIdentity := 7
        beneficiaryEvidenceIdentity := 7
        beneficiaryKind := .olderPerson
        beneficiaryEvidence := { personIdentity := 7, statusEvidence := .olderPerson True }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 8
        respondentIdentity := 9
        beneficiaryIdentity := 10
        beneficiaryEvidenceIdentity := 10
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 10, statusEvidence := .child 17 }
        beneficiaryInCareOfComplainant := False
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 11
        respondentIdentity := 12
        beneficiaryIdentity := 13
        beneficiaryEvidenceIdentity := 13
        beneficiaryKind := .personWithDisability
        beneficiaryEvidence := DVASection1ProtectedPersonFacts.ofDisability 13 (DVASection1DisabilityFacts.mk .physical .moderate True True)
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := False
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]


example : DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 14
        respondentIdentity := 15
        beneficiaryIdentity := 16
        beneficiaryEvidenceIdentity := 16
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 16, statusEvidence := .child 17 }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 20
        respondentIdentity := 21
        beneficiaryIdentity := 22
        beneficiaryEvidenceIdentity := 22
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 22, statusEvidence := .child 18 }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 17
        respondentIdentity := 18
        beneficiaryIdentity := 19
        beneficiaryEvidenceIdentity := 19
        beneficiaryKind := .personWithDisability
        beneficiaryEvidence := DVASection1ProtectedPersonFacts.ofDisability 19 (DVASection1DisabilityFacts.mk .sensory .severe True True)
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 20
        respondentIdentity := 21
        beneficiaryIdentity := 22
        beneficiaryEvidenceIdentity := 22
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 22, statusEvidence := .child 18 }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 23
        respondentIdentity := 24
        beneficiaryIdentity := 25
        beneficiaryEvidenceIdentity := 25
        beneficiaryKind := .personWithDisability
        beneficiaryEvidence := DVASection1ProtectedPersonFacts.ofDisability 25 (DVASection1DisabilityFacts.mk .mental .moderate False True)
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 26
        respondentIdentity := 27
        beneficiaryIdentity := 28
        beneficiaryEvidenceIdentity := 28
        beneficiaryKind := .olderPerson
        beneficiaryEvidence := { personIdentity := 28, statusEvidence := .olderPerson False }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 29
        respondentIdentity := 30
        beneficiaryIdentity := 31
        beneficiaryEvidenceIdentity := 31
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 31, statusEvidence := .olderPerson True }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 32
        respondentIdentity := 33
        beneficiaryIdentity := 34
        beneficiaryEvidenceIdentity := 35
        beneficiaryKind := .child
        beneficiaryEvidence := { personIdentity := 35, statusEvidence := .child 17 }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]


example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 40
        respondentIdentity := 41
        beneficiaryIdentity := 42
        beneficiaryEvidenceIdentity := 42
        beneficiaryKind := .child
        beneficiaryEvidence := {
          personIdentity := 43
          statusEvidence := .child 17 }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]


theorem dva_s1_emergency_maintenance_requires_pending_proceedings
    (f : DVASection1EmergencyMaintenanceFacts)
    (h : DVASection1EmergencyMaintenanceQualifies f) :
    f.maintenanceProceedingsPendingUnderReferencedAct :=
  h.2.2.2.2

/-- The open "including" scope is represented separately from the seven
named source categories; it remains a model residual, not an eighth enacted
subparagraph. -/
example : DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 45
        category := .otherMonetaryLoss
        monetaryLossSuffered := True
        lossOccurredBeforeOrAtProtectionOrderIssue := True
        lossWasResultOfDomesticViolence := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.compensation
      { complainantIdentity := 46
        category := .otherMonetaryLoss
        monetaryLossSuffered := False
        lossOccurredBeforeOrAtProtectionOrderIssue := True
        lossWasResultOfDomesticViolence := True }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyCompensationQualifies]

example : ¬ DVASection1EmergencyMonetaryReliefQualifies
    (.maintenance
      { complainantIdentity := 47
        respondentIdentity := 48
        beneficiaryIdentity := 49
        beneficiaryEvidenceIdentity := 49
        beneficiaryKind := .olderPerson
        beneficiaryEvidence := { personIdentity := 49, statusEvidence := .olderPerson True }
        beneficiaryInCareOfComplainant := True
        respondentHasDutyOfCareToBeneficiary := True
        maintenanceProceedingsPendingUnderReferencedAct := False }) := by
  simp [DVASection1EmergencyMonetaryReliefQualifies,
    DVASection1EmergencyMaintenanceQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryQualifies,
    DVASection1EmergencyMaintenanceBeneficiaryClassMatches,
    DVASection1EmergencyMaintenanceBeneficiaryEvidenceLinked,
    DVASection1ProtectedPersonFactsQualifies,
    DVASection1ProtectedPersonQualifies]

end DomesticViolenceAct
