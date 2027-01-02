import DVAActOnly.Reporting

namespace DomesticViolenceAct

/-!
# DVA sections 2A(3) and 2B(3): reporting immunity and identity confidentiality

The module composes the protection provisions with the same report and
reporter identities as the DVA reporting records. It imports no external
immunity, confidentiality or professional rules.
-/

structure DVAReportingProtectionFacts where
  reportIdentity : Nat
  reporterIdentity : Nat
  reportMade : Prop
  reportMadeInTermsOfDVA : Prop
  reportMadeInTermsOfSection2A2A : Prop
  reportMadeInTermsOfSection2B1 : Prop
  reportMadeInGoodFaith : Prop
  identityDisclosureRequiredByInterestsOfJustice : Prop
  identityKeptConfidential : Prop

def DVAReportingGoodFaithImmunity
    (f : DVAReportingProtectionFacts) : Prop :=
  f.reportMade ∧ f.reportMadeInTermsOfDVA ∧ f.reportMadeInGoodFaith

def DVAReportingIdentityConfidentialityCompliant
    (f : DVAReportingProtectionFacts) : Prop :=
  f.reportMade ∧ f.reportMadeInTermsOfDVA ∧
    (f.identityDisclosureRequiredByInterestsOfJustice ∨
      f.identityKeptConfidential)


inductive DVAReportingLiabilityKind
  | civil
  | criminal
  | disciplinary
  deriving DecidableEq, Repr

def dvaReportingLiabilityKinds : List DVAReportingLiabilityKind :=
  [.civil,.criminal,.disciplinary]

/-- Statutory immunity is limited to civil, criminal or disciplinary
liability imposed on the basis of the qualifying report. The basis condition
is explicit rather than inferred from the liability category. -/
def DVAReportingLiabilityProtected
    (facts : DVAReportingProtectionFacts)
    (_liability : DVAReportingLiabilityKind)
    (actionBasedOnReport : Prop) : Prop :=
  actionBasedOnReport ∧ DVAReportingGoodFaithImmunity facts

theorem dva_reporting_liability_protection_requires_action_based_on_report
    (facts : DVAReportingProtectionFacts)
    (liability : DVAReportingLiabilityKind)
    (actionBasedOnReport : Prop)
    (h : DVAReportingLiabilityProtected facts liability actionBasedOnReport) :
    actionBasedOnReport :=
  h.1

theorem dva_reporting_immunity_covers_three_liability_kinds :
    dvaReportingLiabilityKinds.length = 3 := by decide

structure DVASection2BReportProcedureLink where
  reportFacts : DVASection2BFailureFacts
  procedureFacts : DVASection2BReportProcedureFacts

def DVASection2BReportProcedureLinked
    (link : DVASection2BReportProcedureLink) : Prop :=
  link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
    DVASection2BProtectedPersonEvidenceLinked link.reportFacts

theorem dva_s2b_procedure_link_requires_same_report_and_reporter
    (link : DVASection2BReportProcedureLink)
    (h : DVASection2BReportProcedureLinked link) :
    link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity :=
  ⟨h.1,h.2.1⟩

theorem dva_s2b_procedure_link_requires_protected_person_identity
    (link : DVASection2BReportProcedureLink)
    (h : DVASection2BReportProcedureLinked link) :
    DVASection2BProtectedPersonEvidenceLinked link.reportFacts :=
  h.2.2

/-- Section 2A(3): protection is linked to the same functionary report and
the same reporter who satisfied the section 2A(2) reporting trigger. -/
structure DVASection2AReportingProtectionLink where
  reportFacts : DVASection2AFunctionaryReportingFacts
  protectionFacts : DVAReportingProtectionFacts

def DVASection2AReportingProtectionLinked
    (link : DVASection2AReportingProtectionLink) : Prop :=
  link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity ∧
    DVASection2AReportingTrigger link.reportFacts

def DVASection2AReportingImmunity
    (link : DVASection2AReportingProtectionLink) : Prop :=
  DVASection2AReportingProtectionLinked link ∧
    link.protectionFacts.reportMadeInTermsOfSection2A2A ∧
    DVAReportingGoodFaithImmunity link.protectionFacts

def DVASection2AReportingIdentityConfidentiality
    (link : DVASection2AReportingProtectionLink) : Prop :=
  DVASection2AReportingProtectionLinked link ∧
    DVAReportingIdentityConfidentialityCompliant link.protectionFacts

/-- Strong report-level composition: the section 2A(3) protection record,
the section 2A(2)(a) report procedure and the section 2A(2) functionary
facts all refer to the same report and reporter. -/
structure DVASection2AReportingProtectionProcedureLink where
  reportingFacts : DVASection2AFunctionaryReportingFacts
  procedureFacts : DVASection2AReportProcedureFacts
  protectionFacts : DVAReportingProtectionFacts

def DVASection2AReportingProtectionProcedureLinked
    (link : DVASection2AReportingProtectionProcedureLink) : Prop :=
  link.reportingFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
    link.reportingFacts.reportIdentity = link.protectionFacts.reportIdentity ∧
    link.reportingFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
    link.reportingFacts.reporterIdentity = link.protectionFacts.reporterIdentity ∧
    DVASection2AReportingTrigger link.reportingFacts ∧
    (DVASection2AReportProcedureCompliant link.procedureFacts ↔
      link.protectionFacts.reportMadeInTermsOfSection2A2A) ∧
    (link.reportingFacts.reportCompletedWithoutDelay ↔
      link.procedureFacts.submittedWithoutDelay)

def DVASection2AReportingImmunityWithProcedure
    (link : DVASection2AReportingProtectionProcedureLink) : Prop :=
  DVASection2AReportingProtectionProcedureLinked link ∧
    DVAReportingGoodFaithImmunity link.protectionFacts

def DVASection2AReportingConfidentialityWithProcedure
    (link : DVASection2AReportingProtectionProcedureLink) : Prop :=
  DVASection2AReportingProtectionProcedureLinked link ∧
    DVAReportingIdentityConfidentialityCompliant link.protectionFacts

theorem dva_s2a_protection_procedure_link_requires_same_report
    (link : DVASection2AReportingProtectionProcedureLink)
    (h : DVASection2AReportingProtectionProcedureLinked link) :
    link.reportingFacts.reportIdentity = link.protectionFacts.reportIdentity :=
  h.2.1

theorem dva_s2a_protection_procedure_link_requires_same_reporter
    (link : DVASection2AReportingProtectionProcedureLink)
    (h : DVASection2AReportingProtectionProcedureLinked link) :
    link.reportingFacts.reporterIdentity = link.protectionFacts.reporterIdentity :=
  h.2.2.2.1

example : DVASection2AReportingProtectionProcedureLinked
    { reportingFacts := {
        reporterIdentity := 77
        reportIdentity := 701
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
        reportIdentity := 701
        reporterIdentity := 77
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      protectionFacts := {
        reportIdentity := 701
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingProtectionProcedureLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVASection2AReportProcedureCompliant]

example : ¬ DVASection2AReportingProtectionProcedureLinked
    { reportingFacts := {
        reporterIdentity := 77
        reportIdentity := 701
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
        reportIdentity := 701
        reporterIdentity := 77
        recipient := .socialWorker
        madeInPrescribedForm := False
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      protectionFacts := {
        reportIdentity := 701
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingProtectionProcedureLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVASection2AReportProcedureCompliant]


/-- Section 2B(3): protection is linked to the same adult report and
reporter satisfying the section 2B(1) recipient/timing duty. -/
structure DVASection2BReportingProtectionLink where
  reportFacts : DVASection2BFailureFacts
  protectionFacts : DVAReportingProtectionFacts

def DVASection2BReportingProtectionLinked
    (link : DVASection2BReportingProtectionLink) : Prop :=
  link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity ∧
    (DVASection2BReportingDutySatisfied link.reportFacts ↔
      link.protectionFacts.reportMadeInTermsOfSection2B1)

def DVASection2BReportingImmunity
    (link : DVASection2BReportingProtectionLink) : Prop :=
  DVASection2BReportingProtectionLinked link ∧
    DVAReportingGoodFaithImmunity link.protectionFacts

def DVASection2BReportingIdentityConfidentiality
    (link : DVASection2BReportingProtectionLink) : Prop :=
  DVASection2BReportingProtectionLinked link ∧
    DVAReportingIdentityConfidentialityCompliant link.protectionFacts

theorem dva_s2a_reporting_protection_requires_same_report
    (link : DVASection2AReportingProtectionLink)
    (h : DVASection2AReportingProtectionLinked link) :
    link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity :=
  h.1

theorem dva_s2a_reporting_protection_requires_same_reporter
    (link : DVASection2AReportingProtectionLink)
    (h : DVASection2AReportingProtectionLinked link) :
    link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity :=
  h.2.1

theorem dva_s2b_reporting_protection_requires_same_report
    (link : DVASection2BReportingProtectionLink)
    (h : DVASection2BReportingProtectionLinked link) :
    link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity :=
  h.1

theorem dva_s2b_reporting_protection_requires_same_reporter
    (link : DVASection2BReportingProtectionLink)
    (h : DVASection2BReportingProtectionLinked link) :
    link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity :=
  h.2.1

theorem dva_reporting_confidentiality_has_interests_of_justice_exception
    (f : DVAReportingProtectionFacts)
    (h : DVAReportingIdentityConfidentialityCompliant f) :
    f.identityDisclosureRequiredByInterestsOfJustice ∨
      f.identityKeptConfidential :=
  h.2.2

theorem dva_reporting_immunity_requires_good_faith
    (f : DVAReportingProtectionFacts)
    (h : DVAReportingGoodFaithImmunity f) :
    f.reportMade ∧ f.reportMadeInTermsOfDVA ∧ f.reportMadeInGoodFaith :=
  h

example : DVAReportingGoodFaithImmunity
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := True
      reportMadeInGoodFaith := True
      identityDisclosureRequiredByInterestsOfJustice := False
      identityKeptConfidential := True } := by
  unfold DVAReportingGoodFaithImmunity
  decide

example : ¬ DVAReportingGoodFaithImmunity
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := True
      reportMadeInGoodFaith := False
      identityDisclosureRequiredByInterestsOfJustice := False
      identityKeptConfidential := True } := by
  unfold DVAReportingGoodFaithImmunity
  decide

example : DVAReportingIdentityConfidentialityCompliant
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := True
      reportMadeInGoodFaith := True
      identityDisclosureRequiredByInterestsOfJustice := True
      identityKeptConfidential := False } := by
  unfold DVAReportingIdentityConfidentialityCompliant
  decide

example : ¬ DVAReportingIdentityConfidentialityCompliant
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := True
      reportMadeInGoodFaith := True
      identityDisclosureRequiredByInterestsOfJustice := False
      identityKeptConfidential := False } := by
  unfold DVAReportingIdentityConfidentialityCompliant
  decide

example : ¬ DVASection2AReportingProtectionLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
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
      protectionFacts := {
        reportIdentity := 502
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingProtectionLinked,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]


example : ¬ DVASection2AReportingProtectionLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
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
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 78
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingProtectionLinked,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : ¬ DVASection2BReportingProtectionLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
        section2AFacts := {
          reporterIdentity := 99
          functionaryEvidence := functionaryMedical 99 False
          informationObtainedInCourseOfDuties := False
          protectedPersonIdentity := 1
          protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
          protectedPersonMayBeComplainant := False
          reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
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
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      protectionFacts := {
        reportIdentity := 502
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [DVASection2BReportingProtectionLinked,
    DVASection2BReportingDutySatisfied]



example : DVASection2AReportingProtectionLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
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
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingProtectionLinked,DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,
    DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : DVASection2BReportingProtectionLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
        section2AFacts := {
          reporterIdentity := 99
          functionaryEvidence := functionaryMedical 99 False
          informationObtainedInCourseOfDuties := False
          protectedPersonIdentity := 1
          protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
          protectedPersonMayBeComplainant := False
          reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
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
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := False
        reportMadeInTermsOfSection2B1 := True
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [DVASection2BReportingProtectionLinked,
    DVASection2BReportingDutySatisfied]



example : DVASection2AReportingImmunity
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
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
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := True
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingImmunity,DVASection2AReportingProtectionLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVAReportingGoodFaithImmunity]

example : ¬ DVASection2AReportingImmunity
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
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
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := False
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [functionaryBase, DVASection2AReportingImmunity,DVASection2AReportingProtectionLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,functionaryMedical,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child,
    DVAReportingGoodFaithImmunity]


example : ¬ DVAReportingLiabilityProtected
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := False
      reportMadeInGoodFaith := True
      identityDisclosureRequiredByInterestsOfJustice := False
      identityKeptConfidential := True }
    .civil False := by
  simp [DVAReportingLiabilityProtected, DVAReportingGoodFaithImmunity]

example : DVAReportingLiabilityProtected
    { reportIdentity := 501
      reporterIdentity := 77
      reportMade := True
      reportMadeInTermsOfDVA := True
      reportMadeInTermsOfSection2A2A := True
      reportMadeInTermsOfSection2B1 := False
      reportMadeInGoodFaith := True
      identityDisclosureRequiredByInterestsOfJustice := False
      identityKeptConfidential := True }
    .criminal True := by
  simp [DVAReportingLiabilityProtected, DVAReportingGoodFaithImmunity]


/-- Section 2B(3) protection is joined to the actual section 2B(2)
report-procedure record as well as the same section 2B(1) report and
reporter. A report cannot borrow the protection status of a different
report, reporter, or procedural record. -/
structure DVASection2BReportingProtectionProcedureLink where
  reportFacts : DVASection2BFailureFacts
  procedureFacts : DVASection2BReportProcedureFacts
  protectionFacts : DVAReportingProtectionFacts

def DVASection2BReportingProtectionProcedureLinked
    (link : DVASection2BReportingProtectionProcedureLink) : Prop :=
  link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
    link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity ∧
    DVASection2BReportProcedureCompliant link.procedureFacts ∧
    DVASection2BReportingProtectionLinked
      { reportFacts := link.reportFacts
        protectionFacts := link.protectionFacts } ∧
    (link.procedureFacts.reportMade ↔
      link.protectionFacts.reportMadeInTermsOfSection2B1)

theorem dva_s2b_protection_procedure_link_requires_same_report_and_reporter
    (link : DVASection2BReportingProtectionProcedureLink)
    (h : DVASection2BReportingProtectionProcedureLinked link) :
    link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
      link.reportFacts.reportIdentity = link.protectionFacts.reportIdentity ∧
      link.reportFacts.reporterIdentity = link.protectionFacts.reporterIdentity :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem dva_s2b_protection_procedure_link_requires_compliant_report_procedure
    (link : DVASection2BReportingProtectionProcedureLink)
    (h : DVASection2BReportingProtectionProcedureLinked link) :
    DVASection2BReportProcedureCompliant link.procedureFacts :=
  h.2.2.2.2.1

theorem dva_s2b_protection_procedure_link_rejects_wrong_report
    (link : DVASection2BReportingProtectionProcedureLink)
    (hWrong : link.reportFacts.reportIdentity ≠
      link.procedureFacts.reportIdentity) :
    ¬ DVASection2BReportingProtectionProcedureLinked link := by
  intro h
  exact hWrong h.1

theorem dva_s2b_protection_procedure_link_rejects_wrong_reporter
    (link : DVASection2BReportingProtectionProcedureLink)
    (hWrong : link.reportFacts.reporterIdentity ≠
      link.procedureFacts.reporterIdentity) :
    ¬ DVASection2BReportingProtectionProcedureLinked link := by
  intro h
  exact hWrong h.2.1



example : DVASection2BReportingProtectionProcedureLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 501
        section2AFacts := {
          reporterIdentity := 99
          functionaryEvidence := functionaryMedical 99 False
          informationObtainedInCourseOfDuties := False
          protectedPersonIdentity := 1
          protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
          protectedPersonMayBeComplainant := False
          reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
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
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      protectionFacts := {
        reportIdentity := 501
        reporterIdentity := 77
        reportMade := True
        reportMadeInTermsOfDVA := True
        reportMadeInTermsOfSection2A2A := False
        reportMadeInTermsOfSection2B1 := True
        reportMadeInGoodFaith := True
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := True } } := by
  simp [DVASection2BReportingProtectionProcedureLinked,
    DVASection2BReportingProtectionLinked,
    DVASection2BReportingDutySatisfied,
    DVASection2BReportProcedureCompliant]

example : DVASection2BReportingProtectionProcedureLinked
    { reportFacts := {
        reporterIdentity := 77
        reportIdentity := 0
        section2AFacts := {
          reporterIdentity := 99
          functionaryEvidence := functionaryMedical 99 False
          informationObtainedInCourseOfDuties := False
          protectedPersonIdentity := 1
          protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
          protectedPersonMayBeComplainant := False
          reasonableGroundsAfterEvaluationToBelieveOrSuspect := False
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
        reportMadeAsSoonAsPossible := False }
      procedureFacts := {
        reportIdentity := 0
        reporterIdentity := 77
        reportMade := False
        madeInPrescribedForm := False
        madeInPrescribedManner := False
        reasonsForReportSetOut := False }
      protectionFacts := {
        reportIdentity := 0
        reporterIdentity := 77
        reportMade := False
        reportMadeInTermsOfDVA := False
        reportMadeInTermsOfSection2A2A := False
        reportMadeInTermsOfSection2B1 := False
        reportMadeInGoodFaith := False
        identityDisclosureRequiredByInterestsOfJustice := False
        identityKeptConfidential := False } } := by
  simp [DVASection2BReportingProtectionProcedureLinked,
    DVASection2BReportingProtectionLinked,
    DVASection2BReportingDutySatisfied,
    DVASection2BReportProcedureCompliant]


end DomesticViolenceAct
