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
  reporterIsAdult : Prop
  protectedPersonClass : DVASection2BProtectedClass
  protectedPersonQualifiesUnderDVA : Prop
  knowsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  believesPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence : Prop
  reportMadeAsSoonAsPossible : Prop

def DVASection2BReportingTrigger
    (f : DVASection2BFailureFacts) : Prop :=
  f.knowsPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.believesPersonIsOrHasBeenSubjectedToDomesticViolence ∨
    f.reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence

def DVASection2BFailureOffence
    (f : DVASection2BFailureFacts) : Prop :=
  f.section2AFunctionaryCircumstancesDoNotApply ∧
    f.reporterIsAdult ∧
    f.protectedPersonQualifiesUnderDVA ∧
    DVASection2BReportingTrigger f ∧
    ¬ f.reportMadeAsSoonAsPossible

theorem dva_s2b_failure_offence_requires_residual_adult_route
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    f.section2AFunctionaryCircumstancesDoNotApply ∧ f.reporterIsAdult :=
  ⟨h.1,h.2.1⟩

theorem dva_s2b_failure_offence_requires_protected_person
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    f.protectedPersonQualifiesUnderDVA := h.2.2.1

theorem dva_s2b_failure_offence_requires_epistemic_trigger_and_omission
    (f : DVASection2BFailureFacts)
    (h : DVASection2BFailureOffence f) :
    DVASection2BReportingTrigger f ∧ ¬ f.reportMadeAsSoonAsPossible :=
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
    (hReported : f.reportMadeAsSoonAsPossible) :
    ¬ DVASection2BFailureOffence f := by
  intro h
  exact h.2.2.2.2 hReported

end DomesticViolenceAct
