namespace DomesticViolenceAct

/-!
# DVA section 2B(1) and 2B(4): adult reporting duty and failure offence

Only the statutory reporting trigger and failure-to-report offence are
formalised here. Prescribed forms, prescribed manner, designated recipient
instruments and external definitions are not imported or reconstructed.
-/

inductive DVASection2BProtectedClass
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

structure DVASection2BFailureFacts where
  section2AFunctionaryCircumstancesDoNotApply : Prop
  reporterAgeInYears : Nat
  protectedPersonClass : DVASection2BProtectedClass
  protectedPersonQualifiesUnderDVA : Prop
  knowsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  believesPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reportMadeToPermittedSection2B1Recipient : Prop
  reportMadeAsSoonAsPossible : Prop

def DVASection2BAdultReporter (f : DVASection2BFailureFacts) : Prop :=
  18 ≤ f.reporterAgeInYears

def DVASection2BReportingDutySatisfied (f : DVASection2BFailureFacts) : Prop :=
  f.reportMadeToPermittedSection2B1Recipient ∧ f.reportMadeAsSoonAsPossible

def DVASection2BReportingTrigger
    (f : DVASection2BFailureFacts) : Prop :=
  f.knowsPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.believesPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence

def DVASection2BFailureOffence
    (f : DVASection2BFailureFacts) : Prop :=
  f.section2AFunctionaryCircumstancesDoNotApply ∧
    DVASection2BAdultReporter f ∧
    f.protectedPersonQualifiesUnderDVA ∧
    DVASection2BReportingTrigger f ∧
    ¬ DVASection2BReportingDutySatisfied f

theorem dva_s2b_failure_offence_requires_residual_adult_route
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    f.section2AFunctionaryCircumstancesDoNotApply ∧ DVASection2BAdultReporter f :=
  ⟨h.1,h.2.1⟩

theorem dva_s2b_failure_offence_requires_protected_person
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    f.protectedPersonQualifiesUnderDVA := h.2.2.1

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


def dvaSection2BProtectedClasses : List DVASection2BProtectedClass :=
  [.child,.personWithDisability,.olderPerson]

theorem dva_s2b_has_three_protected_person_classes :
    dvaSection2BProtectedClasses.length = 3 := by decide

theorem dva_s2b_adult_threshold_is_inclusive
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    18 ≤ f.reporterAgeInYears := h.2.1

example : DVASection2BFailureOffence
    { section2AFunctionaryCircumstancesDoNotApply := True
      reporterAgeInYears := 18
      protectedPersonClass := .child
      protectedPersonQualifiesUnderDVA := True
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied]

example : ¬ DVASection2BFailureOffence
    { section2AFunctionaryCircumstancesDoNotApply := True
      reporterAgeInYears := 17
      protectedPersonClass := .child
      protectedPersonQualifiesUnderDVA := True
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied]

example : ¬ DVASection2BFailureOffence
    { section2AFunctionaryCircumstancesDoNotApply := True
      reporterAgeInYears := 30
      protectedPersonClass := .olderPerson
      protectedPersonQualifiesUnderDVA := True
      knowsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
      reportMadeToPermittedSection2B1Recipient := False
      reportMadeAsSoonAsPossible := False } := by
  simp [DVASection2BFailureOffence,DVASection2BAdultReporter,
    DVASection2BReportingTrigger,DVASection2BReportingDutySatisfied]


end DomesticViolenceAct
