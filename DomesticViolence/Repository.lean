import DomesticViolence.ElectronicCommunications

namespace DomesticViolenceAct

/-- Section 6A commencement is separate from commencement of the rest of
the 2021 Amendment Act. -/
inductive Section6ACommencementStatus
  | awaitingPresidentialProclamation
  | commenced
  deriving DecidableEq, Repr

def currentSection6ACommencementStatus : Section6ACommencementStatus :=
  .awaitingPresidentialProclamation

/-- Section 6A(1): Director-General must develop, establish and maintain
the integrated electronic repository once the section commences. -/
structure Section6ARepositoryDutyFacts where
  developed : Prop
  established : Prop
  maintained : Prop

def Section6ARepositoryDutySatisfied (f : Section6ARepositoryDutyFacts) : Prop :=
  f.developed ∧ f.established ∧ f.maintained

/-- Section 6A(2)(a): administrator appointment/designation requires
fitness and propriety assessed with regard to all four statutory criteria. -/
structure Section6AAdministratorAppointmentFacts where
  appointedOrDesignated : Prop
  fitAndProper : Prop
  relevantExpertiseConsidered : Prop
  experienceConsidered : Prop
  conscientiousnessConsidered : Prop
  integrityConsidered : Prop

def Section6AAdministratorAppointmentCompliant
    (f : Section6AAdministratorAppointmentFacts) : Prop :=
  f.appointedOrDesignated ∧
    f.fitAndProper ∧ f.relevantExpertiseConsidered ∧
    f.experienceConsidered ∧ f.conscientiousnessConsidered ∧
    f.integrityConsidered

/-- Section 6A(2)(b): the administrator's four statutory duties and
accountability relationship. -/
structure Section6AAdministratorDutyFacts where
  administrativeDutiesPerformed : Prop
  repositoryManaged : Prop
  administrativeControlExercised : Prop
  complianceWithSection6A_3DirectivesEnsured : Prop
  accountableToDirectorGeneral : Prop

def Section6AAdministratorDutiesCompliant
    (f : Section6AAdministratorDutyFacts) : Prop :=
  f.administrativeDutiesPerformed ∧ f.repositoryManaged ∧
    f.administrativeControlExercised ∧
    f.complianceWithSection6A_3DirectivesEnsured ∧
    f.accountableToDirectorGeneral

/-- The ten mandatory directive subject areas in section 6A(3). -/
inductive Section6ADirectiveSubject
  | functionalRequirements
  | technicalSpecifications
  | authorisedPartyInterface
  | authorisedAccessCategories
  | informationSecurityStandards
  | repositoryOperation
  | informationProcessing
  | secureRetentionAndSubsequentProduction
  | documentAndRecordCapture
  | otherNecessaryOrExpedientMatters
  deriving DecidableEq, Repr

def section6ARequiredDirectiveSubjects : List Section6ADirectiveSubject :=
  [ .functionalRequirements, .technicalSpecifications,
    .authorisedPartyInterface, .authorisedAccessCategories,
    .informationSecurityStandards, .repositoryOperation,
    .informationProcessing, .secureRetentionAndSubsequentProduction,
    .documentAndRecordCapture, .otherNecessaryOrExpedientMatters ]

theorem section6a_directive_subject_count :
    section6ARequiredDirectiveSubjects.length = 10 := by decide

structure Section6ADirectiveIssuanceFacts where
  directorGeneralConsultedAdministrator : Prop
  directorGeneralConsultedInformationRegulator : Prop
  directivesIssued : Prop
  subjectsIncluded : List Section6ADirectiveSubject

def Section6ADirectiveCoverageComplete
    (f : Section6ADirectiveIssuanceFacts) : Prop :=
  ∀ subject, subject ∈ section6ARequiredDirectiveSubjects →
    subject ∈ f.subjectsIncluded

def Section6ADirectivesCompliant
    (f : Section6ADirectiveIssuanceFacts) : Prop :=
  f.directorGeneralConsultedAdministrator ∧
    f.directorGeneralConsultedInformationRegulator ∧
    f.directivesIssued ∧ Section6ADirectiveCoverageComplete f

/-- Statutory repository implementation requirements are
activated only by a proclamation commencing section 6A. -/
structure Section6AImplementationFacts where
  repositoryDuty : Section6ARepositoryDutyFacts
  administratorAppointment : Section6AAdministratorAppointmentFacts
  administratorDuties : Section6AAdministratorDutyFacts
  directiveIssuance : Section6ADirectiveIssuanceFacts

def Section6AImplementationCompliant
    (status : Section6ACommencementStatus)
    (f : Section6AImplementationFacts) : Prop :=
  match status with
  | .awaitingPresidentialProclamation => True
  | .commenced =>
      Section6ARepositoryDutySatisfied f.repositoryDuty ∧
      Section6AAdministratorAppointmentCompliant f.administratorAppointment ∧
      Section6AAdministratorDutiesCompliant f.administratorDuties ∧
      Section6ADirectivesCompliant f.directiveIssuance

theorem section6a_not_commenced_does_not_activate_implementation_duties
    (f : Section6AImplementationFacts) :
    Section6AImplementationCompliant
      .awaitingPresidentialProclamation f := True.intro

theorem section6a_commenced_requires_repository_establishment
    (f : Section6AImplementationFacts)
    (h : Section6AImplementationCompliant .commenced f) :
    Section6ARepositoryDutySatisfied f.repositoryDuty := h.1

theorem section6a_commenced_requires_administrator_appointment
    (f : Section6AImplementationFacts)
    (h : Section6AImplementationCompliant .commenced f) :
    f.administratorAppointment.appointedOrDesignated := h.2.1.1

theorem section6a_commenced_rejects_missing_administrator_appointment
    (f : Section6AImplementationFacts)
    (hMissing : ¬ f.administratorAppointment.appointedOrDesignated) :
    ¬ Section6AImplementationCompliant .commenced f := by
  intro h
  exact hMissing h.2.1.1


/-- Evidence object required before the commencement status can be changed.
A ministerial statement, project announcement or operational pilot is not a
Presidential proclamation and cannot populate this record. -/
structure Section6AProclamationEvidence where
  proclamationNoticeNumber : String
  governmentGazetteNumber : String
  gazettePublicationDate : String
  expressSection6ACommencementDate : String
  officialGazetteSource : String
  deriving Repr

/-- A proclamation record is usable only when every required locator is
present. Non-empty strings are a minimum completeness gate; the source
audit must still establish that the values identify a genuine Presidential
proclamation expressly commencing section 6A. -/
def Section6AProclamationEvidenceComplete
    (evidence : Section6AProclamationEvidence) : Bool :=
  evidence.proclamationNoticeNumber != "" &&
  evidence.governmentGazetteNumber != "" &&
  evidence.gazettePublicationDate != "" &&
  evidence.expressSection6ACommencementDate != "" &&
  evidence.officialGazetteSource != ""

/-- A commencement status is derived from complete, specific Presidential
proclamation evidence, not merely from the presence of an evidence-shaped
record or from repository readiness/general operational statements. -/
def section6AStatusFromEvidence
    (evidence : Option Section6AProclamationEvidence) :
    Section6ACommencementStatus :=
  match evidence with
  | none => .awaitingPresidentialProclamation
  | some record =>
      if Section6AProclamationEvidenceComplete record then
        .commenced
      else
        .awaitingPresidentialProclamation

theorem section6a_no_proclamation_evidence_means_not_commenced :
    section6AStatusFromEvidence none =
      .awaitingPresidentialProclamation := rfl

theorem section6a_incomplete_proclamation_evidence_does_not_commence
    (evidence : Section6AProclamationEvidence)
    (h : Section6AProclamationEvidenceComplete evidence = false) :
    section6AStatusFromEvidence (some evidence) =
      .awaitingPresidentialProclamation := by
  simp [section6AStatusFromEvidence, h]

theorem section6a_complete_proclamation_evidence_changes_status
    (evidence : Section6AProclamationEvidence)
    (h : Section6AProclamationEvidenceComplete evidence = true) :
    section6AStatusFromEvidence (some evidence) = .commenced := by
  simp [section6AStatusFromEvidence, h]

/-- A record missing its Gazette source cannot change the legal status. -/
example :
    section6AStatusFromEvidence
      (some
        { proclamationNoticeNumber := "R.999"
          governmentGazetteNumber := "GG 99999"
          gazettePublicationDate := "1 January 2030"
          expressSection6ACommencementDate := "1 January 2030"
          officialGazetteSource := "" }) =
      .awaitingPresidentialProclamation := by
  rfl

/-- The existing current-state constant is an explicit evidence snapshot:
no section 6A proclamation was verified in the official-source audit dated
19 December 2026. It is not a claim that a future proclamation is impossible. -/
theorem current_section6a_status_matches_no_verified_proclamation :
    currentSection6ACommencementStatus =
      section6AStatusFromEvidence none := rfl

end DomesticViolenceAct
