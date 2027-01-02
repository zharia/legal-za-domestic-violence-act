import DVAActOnly.Definitions
import DVAActOnly.Section2AFunctionaryReporting

namespace DomesticViolenceAct

/-!
# DVA section 2B(1) and 2B(4): adult reporting duty and failure offence

Only the statutory reporting trigger and failure-to-report offence are
formalised here. Prescribed forms, prescribed manner, designated recipient
instruments and external definitions are not imported or reconstructed.
-/

structure DVASection2BFailureFacts where
  reporterIdentity : Nat
  reportIdentity : Nat := 0
  section2AFacts : DVASection2AFunctionaryReportingFacts
  reporterAgeInYears : Nat
  protectedPersonIdentity : Nat
  protectedPersonEvidence : DVASection1ProtectedPersonFacts
  knowsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  believesPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reportMadeToPermittedSection2B1Recipient : Prop
  reportMadeAsSoonAsPossible : Prop

def DVASection2BAdultReporter (f : DVASection2BFailureFacts) : Prop :=
  18 ≤ f.reporterAgeInYears

def DVASection2BReportingDutySatisfied (f : DVASection2BFailureFacts) : Prop :=
  f.reportMadeToPermittedSection2B1Recipient ∧ f.reportMadeAsSoonAsPossible

def DVASection2BProtectedPersonEvidenceLinked
    (f : DVASection2BFailureFacts) : Prop :=
  f.protectedPersonEvidence.personIdentity = f.protectedPersonIdentity ∧
    DVASection1ProtectedPersonFactsQualifies f.protectedPersonEvidence

def DVASection2BReportingTrigger
    (f : DVASection2BFailureFacts) : Prop :=
  f.knowsPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.believesPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence

def DVASection2BFailureOffence
    (f : DVASection2BFailureFacts) : Prop :=
  ¬ DVASection2AReportingCircumstancesApplyToReporter f.section2AFacts f.reporterIdentity ∧
    DVASection2BAdultReporter f ∧
    DVASection2BProtectedPersonEvidenceLinked f ∧
    DVASection2BReportingTrigger f ∧
    ¬ DVASection2BReportingDutySatisfied f

theorem dva_s2b_failure_offence_requires_residual_adult_route
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    ¬ DVASection2AReportingCircumstancesApplyToReporter f.section2AFacts f.reporterIdentity ∧ DVASection2BAdultReporter f :=
  ⟨h.1,h.2.1⟩

theorem dva_s2b_failure_offence_requires_protected_person
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    DVASection2BProtectedPersonEvidenceLinked f := h.2.2.1

theorem dva_s2b_failure_offence_requires_same_protected_person_identity
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    f.protectedPersonEvidence.personIdentity = f.protectedPersonIdentity :=
  (dva_s2b_failure_offence_requires_protected_person f h).1

theorem dva_s2b_failure_offence_requires_epistemic_trigger_and_duty_failure
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    DVASection2BReportingTrigger f ∧ ¬ DVASection2BReportingDutySatisfied f :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

theorem dva_s2b_no_epistemic_trigger_no_offence
    (f : DVASection2BFailureFacts)
    (hNoKnow : ¬ f.knowsPersonIsOrHasBeenSubjectedToDomesticViolence)
    (hNoBelieve : ¬ f.believesPersonIsOrHasBeenSubjectedToDomesticViolence)
    (hNoSuspect : ¬ f.reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence) :
    ¬ DVASection2BFailureOffence f := by
  intro h
  rcases h.2.2.2.1 with hKnow | hOther
  · exact hNoKnow hKnow
  · rcases hOther with hBelieve | hSuspect
    · exact hNoBelieve hBelieve
    · exact hNoSuspect hSuspect

theorem dva_s2b_completed_report_no_failure_offence
    (f : DVASection2BFailureFacts)
    (hRecipient : f.reportMadeToPermittedSection2B1Recipient)
    (hTimely : f.reportMadeAsSoonAsPossible) :
    ¬ DVASection2BFailureOffence f := by
  intro h
  exact h.2.2.2.2 ⟨hRecipient,hTimely⟩



/-- Section 2B(2): the report must use the prescribed form and manner and
set out the reasons for making the report. The prescribed schema itself is
not imported into this Act-only model. -/
structure DVASection2BReportProcedureFacts where
  reportIdentity : Nat
  reporterIdentity : Nat
  reportMade : Prop
  madeInPrescribedForm : Prop
  madeInPrescribedManner : Prop
  reasonsForReportSetOut : Prop

def DVASection2BReportProcedureCompliant
    (f : DVASection2BReportProcedureFacts) : Prop :=
  f.reportMade →
    (0 < f.reportIdentity ∧
      f.madeInPrescribedForm ∧
      f.madeInPrescribedManner ∧
      f.reasonsForReportSetOut)

theorem dva_s2b_report_procedure_requires_form_manner_and_reasons
    (f : DVASection2BReportProcedureFacts)
    (h : DVASection2BReportProcedureCompliant f)
    (hReport : f.reportMade) :
    f.madeInPrescribedForm ∧
      f.madeInPrescribedManner ∧
      f.reasonsForReportSetOut := by
  rcases h hReport with ⟨_, hForm, hManner, hReasons⟩
  exact ⟨hForm, hManner, hReasons⟩

theorem dva_s2b_report_when_made_requires_positive_identity
    (f : DVASection2BReportProcedureFacts)
    (h : DVASection2BReportProcedureCompliant f)
    (hReport : f.reportMade) :
    0 < f.reportIdentity :=
  (h hReport).1

theorem dva_s2b_rejects_zero_report_identity_when_report_made
    (f : DVASection2BReportProcedureFacts)
    (hReport : f.reportMade)
    (hZero : f.reportIdentity = 0) :
    ¬ DVASection2BReportProcedureCompliant f := by
  intro h
  have hPositive :=
    dva_s2b_report_when_made_requires_positive_identity f h hReport
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive


def dvaSection2BProtectedClasses : List DVASection1ProtectedClass :=
  dvaSection1ProtectedClasses

theorem dva_s2b_has_three_protected_person_classes :
    dvaSection2BProtectedClasses.length = 3 := by decide

theorem dva_s2b_adult_threshold_is_inclusive
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    18 ≤ f.reporterAgeInYears := h.2.1

example : DVASection2BFailureOffence
    { reporterIdentity := 101
      section2AFacts := {
        reporterIdentity := 101
        functionaryEvidence := functionaryMedical 101 False
        informationObtainedInCourseOfDuties := False
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := False
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 18
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 17 }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied,DVASection2AReportingCircumstancesApplyToReporter,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2BFailureOffence
    { reporterIdentity := 101
      section2AFacts := {
        reporterIdentity := 101
        functionaryEvidence := functionaryMedical 101 False
        informationObtainedInCourseOfDuties := False
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := False
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 17
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 16 }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied,DVASection2AReportingCircumstancesApplyToReporter,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2BFailureOffence
    { reporterIdentity := 101
      section2AFacts := {
        reporterIdentity := 101
        functionaryEvidence := functionaryMedical 101 False
        informationObtainedInCourseOfDuties := False
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := False
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 30
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .olderPerson True }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied,DVASection2AReportingCircumstancesApplyToReporter,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]



example : ¬ DVASection2BFailureOffence
    { reporterIdentity := 77
      section2AFacts := {
        reporterIdentity := 77
        functionaryEvidence := functionaryMedical 77 True
        informationObtainedInCourseOfDuties := True
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := True
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 40
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied,
    DVASection2AReportingCircumstancesApplyToReporter,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection2BFailureOffence
    { reporterIdentity := 78
      section2AFacts := {
        reporterIdentity := 77
        functionaryEvidence := functionaryMedical 77 True
        informationObtainedInCourseOfDuties := True
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := True
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 40
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied,
    DVASection2AReportingCircumstancesApplyToReporter,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]



example : ¬ DVASection2BFailureOffence
    { reporterIdentity := 101
      section2AFacts := {
        reporterIdentity := 101
        functionaryEvidence := functionaryMedical 101 False
        informationObtainedInCourseOfDuties := False
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := False
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
        reportCompletedWithoutDelay := False
        riskAssessmentConducted := False
        furtherServicesProvided := False
        referralMade := False }
      reporterAgeInYears := 30
      protectedPersonIdentity := 90
      protectedPersonEvidence := {
        personIdentity := 91
        statusEvidence := .child 12 }
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [functionaryBase, DVASection2BFailureOffence,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BAdultReporter,DVASection2BReportingTrigger,
    DVASection2BReportingDutySatisfied,DVASection2AReportingCircumstancesApplyToReporter,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,
    functionaryMedical,DVASection1ProtectedPersonFactsQualifies,
    DVASection2BProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

end DomesticViolenceAct
