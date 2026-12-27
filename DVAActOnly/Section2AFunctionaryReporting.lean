import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 2A(1)–(2): functionary reporting trigger and duty

The functionary's section 1 qualification remains an opaque DVA-defined
condition. This module does not import professional-registration statutes,
directives or designation notices.
-/

structure DVASection2AFunctionaryReportingFacts where
  reporterIdentity : Nat
  reportIdentity : Nat := 0
  functionaryEvidence : DVASection1FunctionaryEvidence
  informationObtainedInCourseOfDuties : Prop
  protectedPersonEvidence : DVASection1ProtectedPersonEvidence
  protectedPersonMayBeComplainant : Prop
  reasonableGroundsAfterEvaluationToBelieveOrSuspect : Prop
  reportCompletedWithoutDelay : Prop
  riskAssessmentConducted : Prop
  furtherServicesProvided : Prop
  referralMade : Prop

def DVASection2AReportingTrigger
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection1FunctionaryQualifies f.functionaryEvidence ∧
    f.informationObtainedInCourseOfDuties ∧
    DVASection1ProtectedPersonQualifies f.protectedPersonEvidence ∧
    f.protectedPersonMayBeComplainant ∧
    f.reasonableGroundsAfterEvaluationToBelieveOrSuspect

def DVASection2AReportingCircumstancesApplyToReporter
    (f : DVASection2AFunctionaryReportingFacts)
    (reporterIdentity : Nat) : Prop :=
  f.reporterIdentity = reporterIdentity ∧ DVASection2AReportingTrigger f

def DVASection2ACompliant
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection2AReportingTrigger f →
    (f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted)

def DVASection2AMayProvideOrRefer
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection2AReportingTrigger f →
    (f.furtherServicesProvided ∨ f.referralMade)

theorem dva_s2a_trigger_requires_functionary_and_course_of_duties
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f) :
    DVASection1FunctionaryQualifies f.functionaryEvidence ∧
      f.informationObtainedInCourseOfDuties :=
  ⟨h.1,h.2.1⟩

theorem dva_s2a_trigger_requires_evaluated_reasonable_grounds
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f) :
    DVASection1ProtectedPersonQualifies f.protectedPersonEvidence ∧
      f.protectedPersonMayBeComplainant ∧
      f.reasonableGroundsAfterEvaluationToBelieveOrSuspect :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

theorem dva_s2a_compliance_requires_report_and_risk_assessment
    (f : DVASection2AFunctionaryReportingFacts)
    (hTrigger : DVASection2AReportingTrigger f)
    (hCompliant : DVASection2ACompliant f) :
    f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted :=
  hCompliant hTrigger

theorem dva_s2a_services_or_referral_are_not_mandatory_compliance_elements
    (f : DVASection2AFunctionaryReportingFacts)
    (hTrigger : DVASection2AReportingTrigger f)
    (hCompliant : DVASection2ACompliant f) :
    f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted :=
  hCompliant hTrigger


example : DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := .additionalPersonDesignatedUnderSection2A1 {
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .child 12
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection2A1DesignationValid DVASection1ProtectedPersonQualifies DVASection1Child
  decide

example : DVASection2ACompliant
    { reporterIdentity := 77
      functionaryEvidence := .medicalPractitioner True
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .personWithDisability {
        impairment := .physical
        severity := .moderate
        limitationOfFunctionOrDailyActivities := True }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := True
      riskAssessmentConducted := True
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2ACompliant DVASection2AReportingTrigger
    DVASection1FunctionaryQualifies DVASection1ProtectedPersonQualifies
    DVASection1DisabilityQualifies
  decide

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := .socialWorker True
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .olderPerson True
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection1ProtectedPersonQualifies
  decide



example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := .medicalPractitioner True
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .child 18
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection1ProtectedPersonQualifies DVASection1Child
  decide


example : DVASection2AReportingTrigger
    { reporterIdentity := 78
      functionaryEvidence := .additionalPersonDesignatedUnderSection2A1 {
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .child 12
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection2A1DesignationValid DVASection1ProtectedPersonQualifies
    DVASection1Child
  decide

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 79
      functionaryEvidence := .additionalPersonDesignatedUnderSection2A1 {
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        designationPublishedByNoticeInGazette := False }
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .child 12
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection2A1DesignationValid DVASection1ProtectedPersonQualifies
    DVASection1Child
  decide

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 80
      functionaryEvidence := .additionalPersonDesignatedUnderSection2A1 {
        ministerDesignatesPersonOrCategory := False
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonEvidence := .child 12
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  unfold DVASection2AReportingTrigger DVASection1FunctionaryQualifies
    DVASection2A1DesignationValid DVASection1ProtectedPersonQualifies
    DVASection1Child
  decide

end DomesticViolenceAct
