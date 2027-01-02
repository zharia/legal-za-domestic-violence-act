import DVAActOnly.Reporting
import DVAActOnly.MemberOfSAPS

namespace DomesticViolenceAct

/-!
# DVA sections 2A(2)(a)(ii) and 2B(1),(2)(c): DVA-only recipient links

The Act distinguishes the two section 2B recipient stages:
* subsection (1) permits a social worker or the SAPS institution; and
* subsection (2)(c) requires submission to a social worker or a SAPS member.

Section 2A(2)(a)(ii) requires an individual social worker or SAPS member.
External professional registration and SAPS membership remain opaque DVA
qualification inputs. The identity of the institution is not fabricated.
-/

structure DVASection2AReportRecipientDefinitionFacts where
  reportIdentity : Nat
  recipient : DVASection2AReportRecipient
  recipientIdentity : Nat
  socialWorkerEvidence : DVASection1FunctionaryDetailedEvidence
  sapsMemberEvidence : DVASection1MemberOfSAPSFact

def DVASection2AReportRecipientQualifies
    (f : DVASection2AReportRecipientDefinitionFacts) : Prop :=
  match f.recipient with
  | .socialWorker =>
      f.socialWorkerEvidence.personIdentity = f.recipientIdentity ∧
      f.socialWorkerEvidence.route = .socialWorker ∧
      DVASection1FunctionaryDetailedQualifies f.socialWorkerEvidence
  | .memberOfSAPS =>
      f.sapsMemberEvidence.personIdentity = f.recipientIdentity ∧
      DVASection1MemberOfSAPSQualifies f.sapsMemberEvidence

structure DVASection2AReportRecipientDefinitionLink where
  reportingFacts : DVASection2AFunctionaryReportingFacts
  procedureFacts : DVASection2AReportProcedureFacts
  recipientFacts : DVASection2AReportRecipientDefinitionFacts

def DVASection2AReportRecipientDefinitionLinked
    (link : DVASection2AReportRecipientDefinitionLink) : Prop :=
  link.reportingFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
  link.reportingFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
  (DVASection2AReportingTrigger link.reportingFacts →
    (link.recipientFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      DVASection2AFullCompliance {
        reportingFacts := link.reportingFacts
        procedureFacts := link.procedureFacts } ∧
      link.recipientFacts.recipient = link.procedureFacts.recipient ∧
      DVASection2AReportRecipientQualifies link.recipientFacts))

theorem dva_s2a_report_recipient_is_DVA_defined_and_identity_bound
    (link : DVASection2AReportRecipientDefinitionLink)
    (h : DVASection2AReportRecipientDefinitionLinked link)
    (hTrigger : DVASection2AReportingTrigger link.reportingFacts) :
    link.recipientFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      DVASection2AFullCompliance {
        reportingFacts := link.reportingFacts
        procedureFacts := link.procedureFacts } ∧
      link.recipientFacts.recipient = link.procedureFacts.recipient ∧
      DVASection2AReportRecipientQualifies link.recipientFacts :=
  h.2.2 hTrigger

/-! ## Section 2B(1): initial recipient -/

inductive DVASection2BInitialRecipient
  | socialWorker
  | southAfricanPoliceService
  deriving DecidableEq, Repr

structure DVASection2BInitialRecipientFacts where
  reportIdentity : Nat
  recipient : DVASection2BInitialRecipient
  socialWorkerIdentity : Option Nat
  socialWorkerEvidence : Option DVASection1FunctionaryDetailedEvidence

/-- The SAPS branch is institutional, as enacted in s 2B(1); it does not
require an individual SAPS member identity. The social-worker branch is
bound to the DVA-defined individual. -/
def DVASection2BInitialRecipientQualifies
    (f : DVASection2BInitialRecipientFacts) : Prop :=
  match f.recipient with
  | .socialWorker =>
      ∃ identity evidence,
        f.socialWorkerIdentity = some identity ∧
        f.socialWorkerEvidence = some evidence ∧
        evidence.personIdentity = identity ∧
        evidence.route = .socialWorker ∧
        DVASection1FunctionaryDetailedQualifies evidence
  | .southAfricanPoliceService => True

/-! ## Section 2B(2)(c): prescribed-submission recipient -/

inductive DVASection2BSubmissionRecipient
  | socialWorker
  | memberOfSAPS
  deriving DecidableEq, Repr

structure DVASection2BSubmissionRecipientFacts where
  reportIdentity : Nat
  recipient : DVASection2BSubmissionRecipient
  recipientIdentity : Nat
  socialWorkerEvidence : DVASection1FunctionaryDetailedEvidence
  sapsMemberEvidence : DVASection1MemberOfSAPSFact

def DVASection2BSubmissionRecipientQualifies
    (f : DVASection2BSubmissionRecipientFacts) : Prop :=
  match f.recipient with
  | .socialWorker =>
      f.socialWorkerEvidence.personIdentity = f.recipientIdentity ∧
      f.socialWorkerEvidence.route = .socialWorker ∧
      DVASection1FunctionaryDetailedQualifies f.socialWorkerEvidence
  | .memberOfSAPS =>
      f.sapsMemberEvidence.personIdentity = f.recipientIdentity ∧
      DVASection1MemberOfSAPSQualifies f.sapsMemberEvidence

structure DVASection2BRecipientDefinitionLinkFacts where
  reportFacts : DVASection2BFailureFacts
  procedureFacts : DVASection2BReportProcedureFacts
  initialRecipientFacts : DVASection2BInitialRecipientFacts
  submissionRecipientFacts : DVASection2BSubmissionRecipientFacts

/-- The two s 2B recipient stages remain separate and may identify different
people. When an initial report is made to a permitted recipient, that
recipient must qualify under the appropriate DVA route; when the prescribed
submission is made, its recipient must qualify under the individual DVA
social-worker/SAPS-member route. -/
def DVASection2BRecipientDefinitionLinked
    (link : DVASection2BRecipientDefinitionLinkFacts) : Prop :=
  link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
  link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity ∧
  DVASection2BProtectedPersonEvidenceLinked link.reportFacts ∧
  (link.reportFacts.reportMadeToPermittedSection2B1Recipient →
    (link.initialRecipientFacts.reportIdentity = link.reportFacts.reportIdentity ∧
      link.procedureFacts.reportMade ∧
      DVASection2BReportProcedureCompliant link.procedureFacts ∧
      DVASection2BInitialRecipientQualifies link.initialRecipientFacts)) ∧
  (link.procedureFacts.reportMade →
    (link.submissionRecipientFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      DVASection2BSubmissionRecipientQualifies link.submissionRecipientFacts))

theorem dva_s2b_initial_recipient_uses_DVA_social_worker_or_SAPS_institution
    (link : DVASection2BRecipientDefinitionLinkFacts)
    (h : DVASection2BRecipientDefinitionLinked link)
    (hInitialReport : link.reportFacts.reportMadeToPermittedSection2B1Recipient) :
    link.initialRecipientFacts.reportIdentity = link.reportFacts.reportIdentity ∧
      link.procedureFacts.reportMade ∧
      DVASection2BReportProcedureCompliant link.procedureFacts ∧
      DVASection2BInitialRecipientQualifies link.initialRecipientFacts :=
  h.2.2.2.1 hInitialReport

theorem dva_s2b_submission_recipient_uses_DVA_social_worker_or_SAPS_member
    (link : DVASection2BRecipientDefinitionLinkFacts)
    (h : DVASection2BRecipientDefinitionLinked link)
    (hSubmission : link.procedureFacts.reportMade) :
    link.submissionRecipientFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
      DVASection2BSubmissionRecipientQualifies link.submissionRecipientFacts :=
  h.2.2.2.2 hSubmission

theorem dva_s2b_recipient_stages_do_not_require_same_individual
    (link : DVASection2BRecipientDefinitionLinkFacts)
    (h : DVASection2BRecipientDefinitionLinked link) :
    link.reportFacts.reportIdentity = link.procedureFacts.reportIdentity ∧
    link.reportFacts.reporterIdentity = link.procedureFacts.reporterIdentity :=
  ⟨h.1,h.2.1⟩

theorem dva_s2b_recipient_link_requires_protected_person_identity
    (link : DVASection2BRecipientDefinitionLinkFacts)
    (h : DVASection2BRecipientDefinitionLinked link) :
    DVASection2BProtectedPersonEvidenceLinked link.reportFacts :=
  h.2.2.1

private def s2RecipientSocialWorker (identity : Nat) :
    DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := identity
    route := .socialWorker
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerEvidence := some {
      personIdentity := identity
      qualifiesUnderReferencedDefinition := True }
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := none
    careGiverEvidence := none
    section2A1Designation := none }

private def s2RecipientMember (identity : Nat) :
    DVASection1MemberOfSAPSFact :=
  { personIdentity := identity
    qualifiesAsMemberUnderReferencedDefinition := True }

private def s2RecipientSection2AFacts :
    DVASection2AFunctionaryReportingFacts :=
  { reporterIdentity := 40
    reportIdentity := 240
    functionaryEvidence := s2RecipientSocialWorker 40
    informationObtainedInCourseOfDuties := True
    protectedPersonIdentity := 1
    protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
    protectedPersonMayBeComplainant := True
    reasonableGroundsAfterEvaluationToBelieveOrSuspect := True
    reportCompletedWithoutDelay := True
    riskAssessmentConducted := True
    furtherServicesProvided := False
    referralMade := False }

example : DVASection2AReportRecipientDefinitionLinked
    { reportingFacts := s2RecipientSection2AFacts
      procedureFacts := {
        reportIdentity := 240
        reporterIdentity := 40
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      recipientFacts := {
        reportIdentity := 240
        recipient := .socialWorker
        recipientIdentity := 41
        socialWorkerEvidence := s2RecipientSocialWorker 41
        sapsMemberEvidence := s2RecipientMember 41 } } := by
  simp [DVASection2AReportRecipientDefinitionLinked,
    DVASection2AFullCompliance,DVASection2AReportProcedureCompliant,
    DVASection2AReportingComplianceLinked,DVASection2ACompliant,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection2AReportRecipientQualifies,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,s2RecipientSection2AFacts,
    s2RecipientSocialWorker,s2RecipientMember,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : ¬ DVASection2AReportRecipientDefinitionLinked
    { reportingFacts := s2RecipientSection2AFacts
      procedureFacts := {
        reportIdentity := 240
        reporterIdentity := 40
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      recipientFacts := {
        reportIdentity := 240
        recipient := .memberOfSAPS
        recipientIdentity := 41
        socialWorkerEvidence := s2RecipientSocialWorker 41
        sapsMemberEvidence := s2RecipientMember 41 } } := by
  simp [DVASection2AReportRecipientDefinitionLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection2AReportRecipientQualifies,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,s2RecipientSection2AFacts,
    s2RecipientSocialWorker,s2RecipientMember,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 51
        socialWorkerEvidence := s2RecipientSocialWorker 51
        sapsMemberEvidence := s2RecipientMember 51 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .socialWorker
        socialWorkerIdentity := some 51
        socialWorkerEvidence := some (s2RecipientSocialWorker 51) }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 52
        socialWorkerEvidence := s2RecipientSocialWorker 52
        sapsMemberEvidence := {
          personIdentity := 52
          qualifiesAsMemberUnderReferencedDefinition := False } } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .socialWorker
        recipientIdentity := 53
        socialWorkerEvidence := s2RecipientSocialWorker 53
        sapsMemberEvidence := s2RecipientMember 53 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]


example : DVASection2AReportRecipientDefinitionLinked
    { reportingFacts := s2RecipientSection2AFacts
      procedureFacts := {
        reportIdentity := 240
        reporterIdentity := 40
        recipient := .memberOfSAPS
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      recipientFacts := {
        reportIdentity := 240
        recipient := .memberOfSAPS
        recipientIdentity := 41
        socialWorkerEvidence := s2RecipientSocialWorker 41
        sapsMemberEvidence := s2RecipientMember 41 } } := by
  simp [DVASection2AReportRecipientDefinitionLinked,
    DVASection2AFullCompliance,DVASection2AReportingComplianceLinked,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection2ACompliant,
    DVASection2AReportProcedureCompliant,DVASection2AReportRecipientQualifies,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,s2RecipientSection2AFacts,
    s2RecipientSocialWorker,s2RecipientMember,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .socialWorker
        socialWorkerIdentity := some 51
        socialWorkerEvidence := some (s2RecipientSocialWorker 51) }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 52
        socialWorkerEvidence := s2RecipientSocialWorker 52
        sapsMemberEvidence := s2RecipientMember 52 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    DVASection2BReportProcedureCompliant,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]


example : ¬ DVASection2AReportRecipientDefinitionLinked
    { reportingFacts := s2RecipientSection2AFacts
      procedureFacts := {
        reportIdentity := 240
        reporterIdentity := 40
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      recipientFacts := {
        reportIdentity := 240
        recipient := .socialWorker
        recipientIdentity := 42
        socialWorkerEvidence := s2RecipientSocialWorker 41
        sapsMemberEvidence := s2RecipientMember 42 } } := by
  simp [DVASection2AReportRecipientDefinitionLinked,
    DVASection2AFullCompliance,DVASection2AReportProcedureCompliant,
    DVASection2AReportingComplianceLinked,DVASection2ACompliant,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection2AReportRecipientQualifies,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,s2RecipientSection2AFacts,
    s2RecipientSocialWorker,s2RecipientMember,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

example : ¬ DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 251
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 51
        socialWorkerEvidence := s2RecipientSocialWorker 51
        sapsMemberEvidence := s2RecipientMember 51 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := False
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 51
        socialWorkerEvidence := s2RecipientSocialWorker 51
        sapsMemberEvidence := s2RecipientMember 51 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]


example : ¬ DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 251
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 250
        recipient := .memberOfSAPS
        recipientIdentity := 51
        socialWorkerEvidence := s2RecipientSocialWorker 51
        sapsMemberEvidence := s2RecipientMember 51 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2BRecipientDefinitionLinked
    { reportFacts := {
        reporterIdentity := 50
        reportIdentity := 250
        section2AFacts := s2RecipientSection2AFacts
        reporterAgeInYears := 30
        protectedPersonIdentity := 1
        protectedPersonEvidence := { personIdentity := 1, statusEvidence := .child 12 }
        knowsPersonIsOrHasBeenSubjectedToDomesticViolence := True
        believesPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reasonablySuspectsPersonIsOrHasBeenSubjectedToDomesticViolence := False
        reportMadeToPermittedSection2B1Recipient := True
        reportMadeAsSoonAsPossible := True }
      procedureFacts := {
        reportIdentity := 250
        reporterIdentity := 50
        reportMade := True
        madeInPrescribedForm := True
        madeInPrescribedManner := True
        reasonsForReportSetOut := True }
      initialRecipientFacts := {
        reportIdentity := 250
        recipient := .southAfricanPoliceService
        socialWorkerIdentity := none
        socialWorkerEvidence := none }
      submissionRecipientFacts := {
        reportIdentity := 251
        recipient := .memberOfSAPS
        recipientIdentity := 51
        socialWorkerEvidence := s2RecipientSocialWorker 51
        sapsMemberEvidence := s2RecipientMember 51 } } := by
  simp [DVASection2BRecipientDefinitionLinked,DVASection2BProtectedPersonEvidenceLinked,
    DVASection2BReportProcedureCompliant,
    DVASection2BInitialRecipientQualifies,
    DVASection2BSubmissionRecipientQualifies,
    s2RecipientSection2AFacts,s2RecipientSocialWorker,s2RecipientMember,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection2AReportRecipientDefinitionLinked
    { reportingFacts := s2RecipientSection2AFacts
      procedureFacts := {
        reportIdentity := 240
        reporterIdentity := 40
        recipient := .socialWorker
        madeInPrescribedForm := True
        reasonsForBeliefOrSuspicionSetOut := True
        submittedInPrescribedManner := True
        submittedWithoutDelay := True }
      recipientFacts := {
        reportIdentity := 241
        recipient := .socialWorker
        recipientIdentity := 41
        socialWorkerEvidence := s2RecipientSocialWorker 41
        sapsMemberEvidence := s2RecipientMember 41 } } := by
  simp [DVASection2AReportRecipientDefinitionLinked,
    DVASection2AFullCompliance,DVASection2AReportProcedureCompliant,
    DVASection2AReportingComplianceLinked,DVASection2ACompliant,
    DVASection2AReportingTrigger,DVASection2AProtectedPersonEvidenceLinked,DVASection2AReportRecipientQualifies,
    DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,s2RecipientSection2AFacts,
    s2RecipientSocialWorker,s2RecipientMember,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

end DomesticViolenceAct
