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
  f.appointedOrDesignated →
    (f.fitAndProper ∧ f.relevantExpertiseConsidered ∧
      f.experienceConsidered ∧ f.conscientiousnessConsidered ∧
      f.integrityConsidered)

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

/-- Section 6A(4): statutory repository implementation requirements are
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

end DomesticViolenceAct
