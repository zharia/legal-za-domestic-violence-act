import DomesticViolence.Sanctions

namespace DomesticViolenceAct

/-- R.3281 (GG 48419, 14 April 2023): section 5B(9) compensation events. -/
inductive ECSPTariffEvent
  | informationToCourt
  | informationToRespondent
  | removeOrDisableAccess
  deriving DecidableEq, Repr

def ecspTariffEvents : List ECSPTariffEvent :=
  [.informationToCourt, .informationToRespondent, .removeOrDisableAccess]

def ecspTariffRand (_event : ECSPTariffEvent) : Nat := 150

def ecspTariffIncludesVAT : Bool := true

def ecspTariffEffectiveFrom : String := "14 April 2023"

theorem each_r3281_tariff_is_150_rand (event : ECSPTariffEvent) :
    ecspTariffRand event = 150 := rfl

/-- R.3283 (GG 48419, 14 April 2023): amount determined under s 9(3)(i). -/
def weaponForfeitureValueThresholdRand : Nat := 200
def weaponThresholdEffectiveFrom : String := "14 April 2023"

theorem r3283_weapon_value_threshold_is_200_rand :
    weaponForfeitureValueThresholdRand = 200 := rfl

/-- The low-value limb is a comparison against the gazetted R200 threshold.
It is not itself a forfeiture order: the statute says the court may order
forfeiture where one of the listed proviso grounds is met. -/
def BelowR3283WeaponThreshold (valueRand : Nat) : Prop :=
  valueRand < weaponForfeitureValueThresholdRand

theorem value_equal_to_threshold_is_not_below :
    ¬ BelowR3283WeaponThreshold weaponForfeitureValueThresholdRand := by
  simp [BelowR3283WeaponThreshold]

/-- R.3282 duty clusters; details are separately modelled below. -/
inductive Section18ADirective
  | currentCopiesAndWorkingKnowledge
  | annualTraining
  | formsEquipmentAndAccess
  | interpreterAndIntermediary
  | afterHoursRosterAndAvailability
  | prescribedInformationNotice
  | applicationCompletionAssistance
  | readBackAcknowledgementAndCommissioning
  | confidentiality
  | serviceTimeframesAndDelayEscalation
  | nonComplianceAsMisconduct
  deriving DecidableEq, Repr

def section18ADirectives : List Section18ADirective :=
  [ .currentCopiesAndWorkingKnowledge
  , .annualTraining
  , .formsEquipmentAndAccess
  , .interpreterAndIntermediary
  , .afterHoursRosterAndAvailability
  , .prescribedInformationNotice
  , .applicationCompletionAssistance
  , .readBackAcknowledgementAndCommissioning
  , .confidentiality
  , .serviceTimeframesAndDelayEscalation
  , .nonComplianceAsMisconduct ]

theorem section18a_directive_clusters_count :
    section18ADirectives.length = 11 := by decide

structure CourtAdministrationTraining where
  updatedMaterialsAvailable : Prop
  workingKnowledgeEnsured : Prop
  annualTrainingAttended : Prop

def CourtAdministrationTraining.Compliant
    (t : CourtAdministrationTraining) : Prop :=
  t.updatedMaterialsAvailable ∧ t.workingKnowledgeEnsured ∧
  t.annualTrainingAttended

structure CourtManagerResources where
  formsAndNoticesAccessible : Prop
  copiesAvailableToApplicants : Prop
  onlineVirtualAfterHoursEquipmentProvided : Prop
  equipmentInWorkingOrder : Prop
  interpreterArrangedWhenNeeded : Prop
  intermediaryArrangedWhenNeeded : Prop

def CourtManagerResources.Compliant (r : CourtManagerResources) : Prop :=
  r.formsAndNoticesAccessible ∧ r.copiesAvailableToApplicants ∧
  r.onlineVirtualAfterHoursEquipmentProvided ∧ r.equipmentInWorkingOrder ∧
  r.interpreterArrangedWhenNeeded ∧ r.intermediaryArrangedWhenNeeded

structure AfterHoursRosterCompliance where
  monthlyRosterCompiled : Prop
  rosterSentToLocalStationCommanders : Prop
  rosterDisplayedAtCourt : Prop
  rosterPublishedOnDepartmentWebsite : Prop
  staffContactDetailsAndShiftsListed : Prop
  emergencyEscalationContactsListed : Prop
  onlinePortalInformationListed : Prop
  designatedStaffAvailable : Prop
  equipmentProvidedToOnDutyClerk : Prop
  urgentApplicationEscalatedToDesignatedMagistrate : Prop

def AfterHoursRosterCompliance.Compliant
    (r : AfterHoursRosterCompliance) : Prop :=
  r.monthlyRosterCompiled ∧ r.rosterSentToLocalStationCommanders ∧
  r.rosterDisplayedAtCourt ∧ r.rosterPublishedOnDepartmentWebsite ∧
  r.staffContactDetailsAndShiftsListed ∧ r.emergencyEscalationContactsListed ∧
  r.onlinePortalInformationListed ∧ r.designatedStaffAvailable ∧
  r.equipmentProvidedToOnDutyClerk ∧
  r.urgentApplicationEscalatedToDesignatedMagistrate

structure ClerkFormAssistance where
  applicantUnableToCompleteForm : Prop
  clerkCompletesForm : Prop
  formReadBackToApplicant : Prop
  applicantAcknowledgesCorrectness : Prop
  applicationCommissioned : Prop

def ClerkFormAssistance.Compliant
    (a : ClerkFormAssistance) : Prop :=
  a.applicantUnableToCompleteForm →
    (a.clerkCompletesForm ∧ a.formReadBackToApplicant ∧
      a.applicantAcknowledgesCorrectness ∧ a.applicationCommissioned)

structure ClerkConfidentiality where
  allProceedingDocumentsAndEvidenceKeptConfidential : Prop

def ClerkConfidentiality.Compliant (c : ClerkConfidentiality) : Prop :=
  c.allProceedingDocumentsAndEvidenceKeptConfidential

structure ClerkServiceDiscipline where
  statutoryTimeframesObserved : Prop
  noSpecifiedTimeframeMeansWithoutDelay : Prop
  foreseeableUncontrollableDelayReferredForDirections : Prop
  serviceByAuthorisedMethod : Prop

def ClerkServiceDiscipline.Compliant
    (s : ClerkServiceDiscipline) : Prop :=
  s.statutoryTimeframesObserved ∧ s.noSpecifiedTimeframeMeansWithoutDelay ∧
  s.foreseeableUncontrollableDelayReferredForDirections ∧
  s.serviceByAuthorisedMethod

/-- R.3364 publishes the revised SAPS National Instruction 7/1999. This
metadata deliberately does not pretend that all 57 pages have been encoded. -/
structure NationalInstructionRevision where
  notice : String
  gazette : String
  noticeDate : String
  version : String
  effectiveDate : String
  pageCount : Nat
  numberedTopics : Nat
  deriving Repr

def revisedNationalInstruction7 : NationalInstructionRevision :=
  ⟨"R.3364","48517","4 May 2023","V04.00","24 April 2023",57,21⟩

/-- Selected operational duties in the revised National Instruction. This
remains an operational instruction interface, not an amendment to the Act. -/
structure SAPSIncidentResponse where
  sceneSafetyAssessed : Prop
  complainantLocatedAndSafetyChecked : Prop
  reasonableAssistanceRendered : Prop
  form1ProvidedAndExplainedWhereReasonablyPossible : Prop
  shelterAssistanceOrArrangementsMade : Prop
  medicalTreatmentAssistanceOrArrangementsMade : Prop
  availableEvidenceInvestigated : Prop

def SAPSIncidentResponse.Compliant (r : SAPSIncidentResponse) : Prop :=
  r.sceneSafetyAssessed ∧ r.complainantLocatedAndSafetyChecked ∧
  r.reasonableAssistanceRendered ∧
  r.form1ProvidedAndExplainedWhereReasonablyPossible ∧
  r.shelterAssistanceOrArrangementsMade ∧
  r.medicalTreatmentAssistanceOrArrangementsMade ∧
  r.availableEvidenceInvestigated

theorem compliant_saps_response_preserves_each_required_step
    (r : SAPSIncidentResponse) (h : r.Compliant) :
    r.sceneSafetyAssessed ∧ r.complainantLocatedAndSafetyChecked ∧
    r.reasonableAssistanceRendered ∧
    r.form1ProvidedAndExplainedWhereReasonablyPossible ∧
    r.shelterAssistanceOrArrangementsMade ∧
    r.medicalTreatmentAssistanceOrArrangementsMade ∧
    r.availableEvidenceInvestigated := h

end DomesticViolenceAct
