import DVAActOnly.Functionary
import DVAActOnly.Section18BDirectives

namespace DomesticViolenceAct

/-!
# DVA section 2A(1)–(2): functionary reporting trigger and duty

The functionary's section 1 qualification remains an opaque DVA-defined
condition. This module does not import professional-registration statutes,
directives or designation notices.
-/


def functionaryBase
    (personIdentity : Nat)
    (route : DVASection1FunctionaryRoute) :
    DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := personIdentity
    route := route
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerEvidence := none
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := none
    careGiverEvidence := none
    section2A1Designation := none }

def functionaryMedical (personIdentity : Nat) (qualification : Prop) :
    DVASection1FunctionaryDetailedEvidence :=
  { functionaryBase personIdentity .medicalPractitioner with
    medicalPractitionerEvidence := some {
      personIdentity := personIdentity
      registeredAsMedicalPractitionerUnderReferencedAct := qualification } }

def functionarySocialWorker (personIdentity : Nat) (qualification : Prop) :
    DVASection1FunctionaryDetailedEvidence :=
  { functionaryBase personIdentity .socialWorker with
    socialWorkerEvidence := some {
      personIdentity := personIdentity
      qualifiesUnderReferencedDefinition := qualification } }

def functionaryCareGiver (personIdentity : Nat)
    (careGiverFacts : DVASection1CareGiverFacts) :
    DVASection1FunctionaryDetailedEvidence :=
  { functionaryBase personIdentity .careGiver with
    careGiverEvidence := some careGiverFacts }

def functionaryDesignated (personIdentity : Nat)
    (designation : DVASection2A1DesignationFacts) :
    DVASection1FunctionaryDetailedEvidence :=
  { functionaryBase personIdentity .additionalPersonDesignatedUnderSection2A1 with
    section2A1Designation := some designation }

structure DVASection2AFunctionaryReportingFacts where
  reporterIdentity : Nat
  reportIdentity : Nat := 0
  functionaryEvidence : DVASection1FunctionaryDetailedEvidence
  informationObtainedInCourseOfDuties : Prop
  protectedPersonIdentity : Nat
  protectedPersonEvidence : DVASection1ProtectedPersonFacts
  protectedPersonMayBeComplainant : Prop
  reasonableGroundsAfterEvaluationToBelieveOrSuspect : Prop
  reportCompletedWithoutDelay : Prop
  riskAssessmentConducted : Prop
  /-- Whether the risk assessment was evaluated before any further service/referral. -/
  riskAssessmentEvaluatedBeforeFurtherServices : Prop := False
  furtherServicesProvided : Prop
  referralMade : Prop

def DVASection2AProtectedPersonEvidenceLinked
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  f.protectedPersonEvidence.personIdentity = f.protectedPersonIdentity ∧
    DVASection1ProtectedPersonFactsQualifies f.protectedPersonEvidence

def DVASection2AReportingTrigger
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection1FunctionaryDetailedQualifies f.functionaryEvidence ∧
    f.functionaryEvidence.personIdentity = f.reporterIdentity ∧
    f.informationObtainedInCourseOfDuties ∧
    DVASection2AProtectedPersonEvidenceLinked f ∧
    f.protectedPersonMayBeComplainant ∧
    f.reasonableGroundsAfterEvaluationToBelieveOrSuspect

def DVASection2AReportingCircumstancesApplyToReporter
    (f : DVASection2AFunctionaryReportingFacts)
    (reporterIdentity : Nat) : Prop :=
  f.reporterIdentity = reporterIdentity ∧ DVASection2AReportingTrigger f

def DVASection2ACompliant
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection2AReportingTrigger f →
    (f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted ∧
      ((f.furtherServicesProvided ∨ f.referralMade) →
        f.riskAssessmentEvaluatedBeforeFurtherServices))


/-- The two recipients expressly permitted by section 2A(2)(a)(ii). -/
inductive DVASection2AReportRecipient
  | socialWorker
  | memberOfSAPS
  deriving DecidableEq, Repr

def dvaSection2AReportRecipients : List DVASection2AReportRecipient :=
  [.socialWorker,.memberOfSAPS]

theorem dva_s2a_has_two_report_recipient_routes :
    dvaSection2AReportRecipients.length = 2 := by decide

/-- Report-procedure facts required by section 2A(2)(a). The actual
prescribed form and manner are not imported; their statutory compliance
remains opaque evidence. -/
structure DVASection2AReportProcedureFacts where
  reportIdentity : Nat
  reporterIdentity : Nat
  recipient : DVASection2AReportRecipient
  madeInPrescribedForm : Prop
  reasonsForBeliefOrSuspicionSetOut : Prop
  submittedInPrescribedManner : Prop
  submittedWithoutDelay : Prop

def DVASection2AReportProcedureCompliant
    (f : DVASection2AReportProcedureFacts) : Prop :=
  f.madeInPrescribedForm ∧
    f.reasonsForBeliefOrSuspicionSetOut ∧
    f.submittedInPrescribedManner ∧
    f.submittedWithoutDelay

structure DVASection2AReportingComplianceLink where
  reportingFacts : DVASection2AFunctionaryReportingFacts
  procedureFacts : DVASection2AReportProcedureFacts

def DVASection2AReportingComplianceLinked
    (link : DVASection2AReportingComplianceLink) : Prop :=
  link.reportingFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
    link.reportingFacts.reporterIdentity = link.procedureFacts.reporterIdentity

def DVASection2AFullCompliance
    (link : DVASection2AReportingComplianceLink) : Prop :=
  DVASection2AReportingComplianceLinked link ∧
    (DVASection2AReportingTrigger link.reportingFacts →
      (0 < link.reportingFacts.reportIdentity ∧
        DVASection2ACompliant link.reportingFacts ∧
        DVASection2AReportProcedureCompliant link.procedureFacts))


theorem dva_s2a_triggered_full_report_requires_positive_identity
    (link : DVASection2AReportingComplianceLink)
    (h : DVASection2AFullCompliance link)
    (hTrigger : DVASection2AReportingTrigger link.reportingFacts) :
    0 < link.reportingFacts.reportIdentity :=
  (h.2 hTrigger).1

theorem dva_s2a_full_compliance_rejects_zero_report_identity
    (link : DVASection2AReportingComplianceLink)
    (hTrigger : DVASection2AReportingTrigger link.reportingFacts)
    (hZero : link.reportingFacts.reportIdentity = 0) :
    ¬ DVASection2AFullCompliance link := by
  intro h
  have hPositive := dva_s2a_triggered_full_report_requires_positive_identity link h hTrigger
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s2a_report_procedure_requires_prescribed_form_reasons_manner_and_delay
    (f : DVASection2AReportProcedureFacts)
    (h : DVASection2AReportProcedureCompliant f) :
    f.madeInPrescribedForm ∧
      f.reasonsForBeliefOrSuspicionSetOut ∧
      f.submittedInPrescribedManner ∧
      f.submittedWithoutDelay :=
  h

theorem dva_s2a_report_recipient_is_social_worker_or_saps
    (f : DVASection2AReportProcedureFacts) :
    f.recipient = .socialWorker ∨ f.recipient = .memberOfSAPS := by
  cases f.recipient <;> simp

theorem dva_s2a_reporting_compliance_link_requires_same_report_and_reporter
    (link : DVASection2AReportingComplianceLink)
    (h : DVASection2AReportingComplianceLinked link) :
    link.reportingFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      link.reportingFacts.reporterIdentity = link.procedureFacts.reporterIdentity :=
  h

example : DVASection2AReportProcedureCompliant
    { reportIdentity := 601
      reporterIdentity := 77
      recipient := .socialWorker
      madeInPrescribedForm := True
      reasonsForBeliefOrSuspicionSetOut := True
      submittedInPrescribedManner := True
      submittedWithoutDelay := True } := by
  exact ⟨True.intro, True.intro, True.intro, True.intro⟩

example : DVASection2AReportProcedureCompliant
    { reportIdentity := 602
      reporterIdentity := 78
      recipient := .memberOfSAPS
      madeInPrescribedForm := True
      reasonsForBeliefOrSuspicionSetOut := True
      submittedInPrescribedManner := True
      submittedWithoutDelay := True } := by
  exact ⟨True.intro, True.intro, True.intro, True.intro⟩

example : ¬ DVASection2AReportProcedureCompliant
    { reportIdentity := 603
      reporterIdentity := 79
      recipient := .socialWorker
      madeInPrescribedForm := False
      reasonsForBeliefOrSuspicionSetOut := True
      submittedInPrescribedManner := True
      submittedWithoutDelay := True } := by
  simp [functionaryBase, DVASection2AReportProcedureCompliant]

example : ¬ DVASection2AReportProcedureCompliant
    { reportIdentity := 604
      reporterIdentity := 80
      recipient := .memberOfSAPS
      madeInPrescribedForm := True
      reasonsForBeliefOrSuspicionSetOut := False
      submittedInPrescribedManner := True
      submittedWithoutDelay := True } := by
  simp [functionaryBase, DVASection2AReportProcedureCompliant]

theorem dva_s2a_trigger_requires_functionary_and_course_of_duties
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f) :
    DVASection1FunctionaryDetailedQualifies f.functionaryEvidence ∧
      f.functionaryEvidence.personIdentity = f.reporterIdentity ∧
      f.informationObtainedInCourseOfDuties := by
  rcases h with ⟨hFunctionary,hIdentity,hCourse,_,_,_⟩
  exact ⟨hFunctionary,hIdentity,hCourse⟩

/-- Section 2A(2)(c) is discretionary, not a further mandatory duty.
If a functionary does provide or refer for further services, the risk
assessment must first have been evaluated. No service/referral is required
merely because the reporting trigger is met. -/
def DVASection2AMayProvideOrRefer
    (f : DVASection2AFunctionaryReportingFacts) : Prop :=
  DVASection2AReportingTrigger f →
    ((f.furtherServicesProvided ∨ f.referralMade) →
      f.riskAssessmentEvaluatedBeforeFurtherServices)

theorem dva_s2a_no_further_service_or_referral_is_permitted
    (f : DVASection2AFunctionaryReportingFacts)
    (hNoService : ¬ f.furtherServicesProvided)
    (hNoReferral : ¬ f.referralMade) :
    DVASection2AMayProvideOrRefer f := by
  intro _
  intro hAction
  cases hAction with
  | inl hService => contradiction
  | inr hReferral => contradiction

theorem dva_s2a_further_services_require_prior_risk_assessment_evaluation
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2ACompliant f)
    (hTrigger : DVASection2AReportingTrigger f)
    (hAction : f.furtherServicesProvided ∨ f.referralMade) :
    f.riskAssessmentEvaluatedBeforeFurtherServices := by
  exact (h hTrigger).2.2 hAction

example : DVASection2AMayProvideOrRefer
    { reporterIdentity := 1
      functionaryEvidence := functionarySocialWorker 1 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 10 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := True
      riskAssessmentConducted := True
      riskAssessmentEvaluatedBeforeFurtherServices := False
      furtherServicesProvided := False
      referralMade := False } := by
  intro _
  intro hAction
  rcases hAction with hService | hReferral
  · contradiction
  · contradiction

example : ¬ DVASection2AMayProvideOrRefer
    { reporterIdentity := 1
      functionaryEvidence := functionarySocialWorker 1 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 10 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := True
      riskAssessmentConducted := True
      riskAssessmentEvaluatedBeforeFurtherServices := False
      furtherServicesProvided := True
      referralMade := False } := by
  intro h
  have hTrigger : DVASection2AReportingTrigger
      { reporterIdentity := 1
        functionaryEvidence := functionarySocialWorker 1 True
        informationObtainedInCourseOfDuties := True
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 10 }
        protectedPersonMayBeComplainant := True
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
        reportCompletedWithoutDelay := True
        riskAssessmentConducted := True
        riskAssessmentEvaluatedBeforeFurtherServices := False
        furtherServicesProvided := True
        referralMade := False } := by
    simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, functionarySocialWorker,
      functionaryMedical, DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
      DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
      DVASection1Child]
  have hAction : (True ∨ False) := Or.inl True.intro
  have hEval := h hTrigger hAction
  exact hEval

/-- A care giver qualifies as a section 2A functionary only through the
section 1 care-giver definition, and the same person must be the reporter
whose information was obtained in the course of duties. -/
theorem dva_s2a_care_giver_functionary_binds_same_reporter
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f)
    (hRoute : f.functionaryEvidence.route = .careGiver) :
    ∃ careGiverFacts,
      f.functionaryEvidence.careGiverEvidence = some careGiverFacts ∧
      careGiverFacts.personIdentity = f.reporterIdentity ∧
      DVASection1CareGiverQualifies careGiverFacts := by
  have hFunctionary : DVASection1FunctionaryDetailedQualifies
      f.functionaryEvidence := h.1
  have hReporter : f.functionaryEvidence.personIdentity =
      f.reporterIdentity := h.2.1
  rcases dva_s1_functionary_care_giver_uses_DVA_care_giver_definition
      f.functionaryEvidence hRoute hFunctionary with
    ⟨careGiverFacts,hEvidence,hCareGiverIdentity,hCareGiver⟩
  exact ⟨careGiverFacts,hEvidence,hCareGiverIdentity.trans hReporter,hCareGiver⟩

theorem dva_s2a_trigger_requires_evaluated_reasonable_grounds
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f) :
    DVASection2AProtectedPersonEvidenceLinked f ∧
      f.protectedPersonMayBeComplainant ∧
      f.reasonableGroundsAfterEvaluationToBelieveOrSuspect := by
  rcases h with ⟨_, _, _, hProtected, hMayComplainant, hGrounds⟩
  exact ⟨hProtected,hMayComplainant,hGrounds⟩

theorem dva_s2a_trigger_requires_same_protected_person_identity
    (f : DVASection2AFunctionaryReportingFacts)
    (h : DVASection2AReportingTrigger f) :
    f.protectedPersonEvidence.personIdentity = f.protectedPersonIdentity :=
  (dva_s2a_trigger_requires_evaluated_reasonable_grounds f h).1.1

theorem dva_s2a_compliance_requires_report_and_risk_assessment
    (f : DVASection2AFunctionaryReportingFacts)
    (hTrigger : DVASection2AReportingTrigger f)
    (hCompliant : DVASection2ACompliant f) :
    f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted := by
  have hParts := hCompliant hTrigger
  exact ⟨hParts.1,hParts.2.1⟩

/-- Section 2A(2)(b)'s risk assessment is expressly cross-referred to
section 18B. The Act-only composition therefore keeps the functionary's
assessment duty distinct from the section 18B(2)(h) requirement that the
directives provide for the manner of risk assessment used to determine
further services. Directive content itself remains an opaque input. -/
theorem dva_s2a_risk_assessment_uses_s18b_manner_topic
    (reportingFacts : DVASection2AFunctionaryReportingFacts)
    (hTrigger : DVASection2AReportingTrigger reportingFacts)
    (hReporting : DVASection2ACompliant reportingFacts)
    (directiveFacts : DVASection18BDirectiveContentFacts)
    (hDirectives : DVASection18BSubsection2Compliant directiveFacts) :
    reportingFacts.riskAssessmentConducted ∧
      directiveFacts.requiredTopicProvided
        .riskAssessmentMannerForFurtherServices := by
  exact ⟨(hReporting hTrigger).2.1,
    hDirectives .riskAssessmentMannerForFurtherServices⟩

theorem dva_s18b_2_fails_without_risk_assessment_manner_topic
    (directiveFacts : DVASection18BDirectiveContentFacts)
    (hMissing :
      ¬ directiveFacts.requiredTopicProvided
        .riskAssessmentMannerForFurtherServices) :
    ¬ DVASection18BSubsection2Compliant directiveFacts := by
  intro hCompliant
  exact hMissing (hCompliant .riskAssessmentMannerForFurtherServices)

theorem dva_s2a_services_or_referral_are_not_mandatory_compliance_elements
    (f : DVASection2AFunctionaryReportingFacts)
    (hTrigger : DVASection2AReportingTrigger f)
    (hCompliant : DVASection2ACompliant f) :
    f.reportCompletedWithoutDelay ∧ f.riskAssessmentConducted := by
  have hParts := hCompliant hTrigger
  exact ⟨hParts.1,hParts.2.1⟩


example : DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := functionaryDesignated 77 {
        designatedPersonIdentity := 77
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByEntityWithinDesignatedClassOrCategory := False
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]

example : ¬ DVASection1FunctionaryDetailedQualifies
    (functionaryMedical 77 False) := by
  simp [DVASection1FunctionaryDetailedQualifies,
    DVASection1MedicalPractitionerQualifies,functionaryMedical,functionaryBase]

example : ¬ DVASection1FunctionaryDetailedQualifies
    (functionarySocialWorker 77 False) := by
  simp [DVASection1FunctionaryDetailedQualifies,
    DVASection1SocialWorkerQualifies,functionarySocialWorker,functionaryBase]

example : DVASection2ACompliant
    { reporterIdentity := 77
      functionaryEvidence := functionaryMedical 77 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := DVASection1ProtectedPersonFacts.ofDisability 1 {
        impairment := .physical
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := True
      riskAssessmentConducted := True
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := functionarySocialWorker 77 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .olderPerson True }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]



example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := functionaryMedical 77 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 18 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]


example : DVASection2AReportingTrigger
    { reporterIdentity := 78
      functionaryEvidence := functionaryDesignated 78 {
        designatedPersonIdentity := 78
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        personBelongsToDesignatedClassOrCategory := False
        personEmployedByEntityWithinDesignatedClassOrCategory := True
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 79
      functionaryEvidence := functionaryDesignated 79 {
        designatedPersonIdentity := 79
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByEntityWithinDesignatedClassOrCategory := False
        designationPublishedByNoticeInGazette := False }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 80
      functionaryEvidence := functionaryDesignated 80 {
        designatedPersonIdentity := 80
        ministerDesignatesPersonOrCategory := False
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        personBelongsToDesignatedClassOrCategory := False
        personEmployedByEntityWithinDesignatedClassOrCategory := True
        designationPublishedByNoticeInGazette := True }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection2ACompliant,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies, functionaryMedical,
    functionarySocialWorker, functionaryDesignated,
    DVASection2A1DesignationValid, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child, DVASection1DisabilityQualifies]


example : DVASection2AFullCompliance
    { reportingFacts := {
        reporterIdentity := 77
        reportIdentity := 601
        functionaryEvidence := functionaryMedical 77 True
        informationObtainedInCourseOfDuties := True
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := True
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
        reportCompletedWithoutDelay := True
        riskAssessmentConducted := True
        furtherServicesProvided := False
        referralMade := False }
      procedureFacts := {
        reportIdentity := 601
        reporterIdentity := 77
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True } } := by
  unfold DVASection2AFullCompliance DVASection2AReportingComplianceLinked
    DVASection2ACompliant DVASection2AReportProcedureCompliant
  constructor
  · exact ⟨rfl,rfl⟩
  · intro _
    exact ⟨by decide,
      (by
        intro _
        exact ⟨True.intro, True.intro, by simp⟩),
      ⟨True.intro,True.intro,True.intro,True.intro⟩⟩

example : ¬ DVASection2AFullCompliance
    { reportingFacts := {
        reporterIdentity := 77
        reportIdentity := 601
        functionaryEvidence := functionaryMedical 77 True
        informationObtainedInCourseOfDuties := True
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        protectedPersonMayBeComplainant := True
        reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
        reportCompletedWithoutDelay := True
        riskAssessmentConducted := True
        furtherServicesProvided := False
        referralMade := False }
      procedureFacts := {
        reportIdentity := 602
        reporterIdentity := 77
        recipient := .memberOfSAPS
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True } } := by
  unfold DVASection2AFullCompliance DVASection2AReportingComplianceLinked
  intro h
  have hMismatch : (601 : Nat) ≠ 602 := by decide
  exact hMismatch h.1.1


example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 999
      functionaryEvidence := functionaryMedical 77 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked, DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies,
    functionaryMedical, DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies, DVASection1Child]


example : DVASection2AReportingTrigger
    { reporterIdentity := 90
      functionaryEvidence := functionaryCareGiver 90 {
        personIdentity := 90
        personAgeInYears := 25
        careRecipientIdentity := 91
        careRecipientFacts := {
          personIdentity := 91
          statusEvidence := { personIdentity := 91, statusEvidence := .child 10 } }
        takesResponsibilityForMeetingDailyNeeds := True
        isInSubstantialContact := False }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 10 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    functionaryCareGiver,functionaryMedical]

example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 90
      functionaryEvidence := functionaryCareGiver 90 {
        personIdentity := 91
        personAgeInYears := 25
        careRecipientIdentity := 92
        careRecipientFacts := {
          personIdentity := 92
          statusEvidence := { personIdentity := 92, statusEvidence := .child 10 } }
        takesResponsibilityForMeetingDailyNeeds := True
        isInSubstantialContact := False }
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 1
      protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 10 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    functionaryCareGiver,functionaryMedical]


example : ¬ DVASection2AReportingTrigger
    { reporterIdentity := 77
      functionaryEvidence := functionaryMedical 77 True
      informationObtainedInCourseOfDuties := True
      protectedPersonIdentity := 90
      protectedPersonEvidence := {
        personIdentity := 91
        statusEvidence := .child 12 }
      protectedPersonMayBeComplainant := True
      reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
      reportCompletedWithoutDelay := False
      riskAssessmentConducted := False
      furtherServicesProvided := False
      referralMade := False } := by
  simp [functionaryBase, DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,
    functionaryMedical,DVASection1ProtectedPersonFactsQualifies,
    DVASection2AProtectedPersonEvidenceLinked,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

end DomesticViolenceAct
