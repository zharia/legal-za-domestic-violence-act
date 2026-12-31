import DVAActOnly.DirectorGeneral
import DVAActOnly.IntegratedElectronicRepository

namespace DomesticViolenceAct

/-!
# DVA section 6A: integrated electronic repository

This module formalises only the duties imposed by section 6A of Act 116,
inserted by section 12 of the Domestic Violence Amendment Act 14 of 2021.

The section's commencement is represented as an opaque status input. This
module does not model proclamations or other commencement instruments.
When section 6A is operative, it preserves the Director-General's repository
duty, administrator appointment and duties, and the duty to issue directives
after consultation with the administrator and Information Regulator.

The actual directives, their subject-matter specifications, technical
contents, procedures and external legal sources are not formalised.
-/

/-- Whether the statutory duties in section 6A are operative. The value is
an input: no proclamation or other external commencement instrument is
modelled here. -/
inductive DVASection6ACommencementStatus
  | notOperative
  | operative
  deriving DecidableEq, Repr

/-- Section 6A(1): the DVA-defined Director-General must develop, establish
and maintain the repository for domestic violence protection orders. -/
structure DVASection6ARepositoryDutyFacts where
  directorGeneralOffice : DVASection1DirectorGeneralOffice
  repositoryIdentity : Nat
  developed : Prop
  established : Prop
  maintained : Prop

def DVASection6ARepositoryDutySatisfied
    (f : DVASection6ARepositoryDutyFacts) : Prop :=
  f.directorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
  f.developed ∧ f.established ∧ f.maintained

/-- The section 1 repository definition and the s 6A(1) duty refer to
the same repository. Its DVA-defined purpose and s 6A establishment
qualification are preserved; the establishment facts are logically aligned. -/
def DVASection6ARepositoryDefinitionLinkQualifies
    (definitionFacts : DVASection1IntegratedElectronicRepositoryFacts)
    (dutyFacts : DVASection6ARepositoryDutyFacts) : Prop :=
  DVASection1IntegratedElectronicRepositoryQualifies definitionFacts ∧
  definitionFacts.repositoryIdentity = dutyFacts.repositoryIdentity ∧
  (definitionFacts.establishedInTermsOfDVASection6A ↔ dutyFacts.established)

theorem dva_s6a_repository_definition_link_requires_same_repository
    (definitionFacts : DVASection1IntegratedElectronicRepositoryFacts)
    (dutyFacts : DVASection6ARepositoryDutyFacts)
    (h : DVASection6ARepositoryDefinitionLinkQualifies definitionFacts dutyFacts) :
    definitionFacts.repositoryIdentity = dutyFacts.repositoryIdentity :=
  h.2.1

theorem dva_s6a1_repository_requires_development_establishment_and_maintenance
    (f : DVASection6ARepositoryDutyFacts)
    (h : DVASection6ARepositoryDutySatisfied f) :
    f.developed ∧ f.established ∧ f.maintained :=
  ⟨h.2.1, h.2.2.1, h.2.2.2⟩

/-- Section 6A(2)(a): appointment and designation are alternative statutory
routes. -/
inductive DVASection6AAdministratorAppointmentMode
  | appointed
  | designated
  deriving DecidableEq, Repr

structure DVASection6AAdministratorAppointmentFacts where
  directorGeneralOffice : DVASection1DirectorGeneralOffice
  administratorIdentity : Nat
  appointmentMode : DVASection6AAdministratorAppointmentMode
  appointedOrDesignatedByDirectorGeneral : Prop
  fitAndProper : Prop
  relevantExpertiseConsidered : Prop
  experienceConsidered : Prop
  conscientiousnessConsidered : Prop
  integrityConsidered : Prop

def DVASection6AAdministratorAppointmentCompliant
    (f : DVASection6AAdministratorAppointmentFacts) : Prop :=
  f.directorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
  f.appointedOrDesignatedByDirectorGeneral ∧
  f.fitAndProper ∧
  f.relevantExpertiseConsidered ∧
  f.experienceConsidered ∧
  f.conscientiousnessConsidered ∧
  f.integrityConsidered

theorem dva_s6a2a_requires_actual_appointment_or_designation
    (f : DVASection6AAdministratorAppointmentFacts)
    (h : DVASection6AAdministratorAppointmentCompliant f) :
    f.appointedOrDesignatedByDirectorGeneral :=
  h.2.1

theorem dva_s6a2a_requires_fit_and_proper_administrator
    (f : DVASection6AAdministratorAppointmentFacts)
    (h : DVASection6AAdministratorAppointmentCompliant f) :
    f.fitAndProper :=
  h.2.2.1

theorem dva_s6a2a_requires_due_regard_to_all_four_criteria
    (f : DVASection6AAdministratorAppointmentFacts)
    (h : DVASection6AAdministratorAppointmentCompliant f) :
    f.relevantExpertiseConsidered ∧
      f.experienceConsidered ∧
      f.conscientiousnessConsidered ∧
      f.integrityConsidered :=
  ⟨h.2.2.2.1, h.2.2.2.2.1,
    h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

/-- Section 6A(2)(b)(i)–(iv): the four duties of the appointed administrator.
The content of any directives remains an opaque statutory reference. -/
structure DVASection6AAdministratorDutyFacts where
  administratorIdentity : Nat
  administrativeDutiesPerformed : Prop
  repositoryManaged : Prop
  administrativeControlExercised : Prop
  complianceWithSection6A3DirectivesEnsured : Prop
  accountableToDirectorGeneral : Prop

def DVASection6AAdministratorDutiesCompliant
    (f : DVASection6AAdministratorDutyFacts) : Prop :=
  f.administrativeDutiesPerformed ∧
  f.repositoryManaged ∧
  f.administrativeControlExercised ∧
  f.complianceWithSection6A3DirectivesEnsured ∧
  f.accountableToDirectorGeneral

/- Section 6A(3): the Director-General must issue the statutory directives
in consultation with both the appointed administrator and the Information
Regulator. Their identities are represented without importing the external
statute that establishes the Information Regulator. -/
/-- The ten directive subjects in s 6A(3)(a)–(j). Capture and secure
retention are distinct constructors because paragraphs (i) and (h) are
separate sibling subjects in the enacted hierarchy. -/
inductive DVASection6ADirectiveSubject
  | functionalRequirements
  | technicalSpecifications
  | authorisedInterfaceSpecifications
  | authorisedAccessPersonsCategoriesOrClasses
  | informationSecurityStandards
  | repositoryOperation
  | informationProcessing
  | secureRetentionAndSubsequentProduction
  | documentCapture
  | otherNecessaryOrExpedient
  deriving DecidableEq, Repr

def DVASection6ARequiredDirectiveSubjects : List DVASection6ADirectiveSubject :=
  [ .functionalRequirements
  , .technicalSpecifications
  , .authorisedInterfaceSpecifications
  , .authorisedAccessPersonsCategoriesOrClasses
  , .informationSecurityStandards
  , .repositoryOperation
  , .informationProcessing
  , .secureRetentionAndSubsequentProduction
  , .documentCapture
  , .otherNecessaryOrExpedient
  ]

/-- Every statutory directive subject must be covered, with no duplicate
subject standing in for a missing paragraph. The inductive type contains only
the ten enacted s 6A(3) subjects. -/
def DVASection6ADirectiveCoverageComplete
    (subjects : List DVASection6ADirectiveSubject) : Prop :=
  (∀ subject, subject ∈ DVASection6ARequiredDirectiveSubjects →
    subject ∈ subjects) ∧ subjects.Nodup

structure DVASection6ADirectiveIssuanceFacts where
  directorGeneralOffice : DVASection1DirectorGeneralOffice
  administratorConsultedIdentity : Nat
  informationRegulatorIdentity : Nat
  administratorConsulted : Prop
  informationRegulatorConsulted : Prop
  directivesIssuedAsRequiredBySection6A3 : Prop
  directiveSubjects : List DVASection6ADirectiveSubject

def DVASection6ADirectivesCompliant
    (f : DVASection6ADirectiveIssuanceFacts) : Prop :=
  f.directorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
  f.administratorConsulted ∧
  f.informationRegulatorConsulted ∧
  f.directivesIssuedAsRequiredBySection6A3 ∧
  DVASection6ADirectiveCoverageComplete f.directiveSubjects

theorem dva_s6a3_directive_coverage_requires_all_ten_subjects
    (f : DVASection6ADirectiveIssuanceFacts)
    (h : DVASection6ADirectivesCompliant f) :
    ∀ subject, subject ∈ DVASection6ARequiredDirectiveSubjects →
      subject ∈ f.directiveSubjects :=
  h.2.2.2.2.1

theorem dva_s6a3_directive_coverage_rejects_duplicate_subjects
    (f : DVASection6ADirectiveIssuanceFacts)
    (h : DVASection6ADirectivesCompliant f) :
    f.directiveSubjects.Nodup :=
  h.2.2.2.2.2

structure DVASection6AImplementationFacts where
  repositoryDefinitionFacts : DVASection1IntegratedElectronicRepositoryFacts
  repositoryDuty : DVASection6ARepositoryDutyFacts
  administratorAppointment : DVASection6AAdministratorAppointmentFacts
  administratorDuties : DVASection6AAdministratorDutyFacts
  directiveIssuance : DVASection6ADirectiveIssuanceFacts

/-- Section 6A's statutory duties are activated only when the section is
operative. Once operative, the same appointed administrator must be the
person whose duties are modelled and the administrator consulted under
subsection (3). -/
def DVASection6AImplementationCompliant
    (status : DVASection6ACommencementStatus)
    (f : DVASection6AImplementationFacts) : Prop :=
  match status with
  | .notOperative => True
  | .operative =>
      DVASection6ARepositoryDefinitionLinkQualifies
        f.repositoryDefinitionFacts f.repositoryDuty ∧
      DVASection6ARepositoryDutySatisfied f.repositoryDuty ∧
      DVASection6AAdministratorAppointmentCompliant f.administratorAppointment ∧
      DVASection6AAdministratorDutiesCompliant f.administratorDuties ∧
      DVASection6ADirectivesCompliant f.directiveIssuance ∧
      f.administratorDuties.administratorIdentity =
        f.administratorAppointment.administratorIdentity ∧
      f.directiveIssuance.administratorConsultedIdentity =
        f.administratorAppointment.administratorIdentity

theorem dva_s6a_not_operative_does_not_activate_implementation_duties
    (f : DVASection6AImplementationFacts) :
    DVASection6AImplementationCompliant .notOperative f :=
  True.intro

theorem dva_s6a_operative_requires_repository_duty
    (f : DVASection6AImplementationFacts)
    (h : DVASection6AImplementationCompliant .operative f) :
    DVASection6ARepositoryDutySatisfied f.repositoryDuty :=
  h.2.1

theorem dva_s6a_operative_requires_administrator_appointment
    (f : DVASection6AImplementationFacts)
    (h : DVASection6AImplementationCompliant .operative f) :
    DVASection6AAdministratorAppointmentCompliant f.administratorAppointment :=
  h.2.2.1

theorem dva_s6a_operative_binds_administrator_duties_to_appointed_person
    (f : DVASection6AImplementationFacts)
    (h : DVASection6AImplementationCompliant .operative f) :
    f.administratorDuties.administratorIdentity =
      f.administratorAppointment.administratorIdentity := by
  rcases h with ⟨_, _, _, _, _, hAdministratorIdentity, _⟩
  exact hAdministratorIdentity

theorem dva_s6a_operative_binds_consultation_to_appointed_administrator
    (f : DVASection6AImplementationFacts)
    (h : DVASection6AImplementationCompliant .operative f) :
    f.directiveIssuance.administratorConsultedIdentity =
      f.administratorAppointment.administratorIdentity := by
  rcases h with ⟨_, _, _, _, _, _, hConsultationIdentity⟩
  exact hConsultationIdentity

theorem dva_s6a_operative_requires_consultation_and_directive_issuance
    (f : DVASection6AImplementationFacts)
    (h : DVASection6AImplementationCompliant .operative f) :
    DVASection6ADirectivesCompliant f.directiveIssuance :=
  by
    rcases h with ⟨_, _, _, _, hDirectives, _, _⟩
    exact hDirectives

private def s6aFixture : DVASection6AImplementationFacts :=
  { repositoryDefinitionFacts :=
      { repositoryIdentity := 1
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
    repositoryDuty :=
      { directorGeneralOffice := dvaSection1DirectorGeneralOffice
        repositoryIdentity := 1
        developed := True
        established := True
        maintained := True }
    administratorAppointment :=
      { directorGeneralOffice := dvaSection1DirectorGeneralOffice
        administratorIdentity := 2
        appointmentMode := .appointed
        appointedOrDesignatedByDirectorGeneral := True
        fitAndProper := True
        relevantExpertiseConsidered := True
        experienceConsidered := True
        conscientiousnessConsidered := True
        integrityConsidered := True }
    administratorDuties :=
      { administratorIdentity := 2
        administrativeDutiesPerformed := True
        repositoryManaged := True
        administrativeControlExercised := True
        complianceWithSection6A3DirectivesEnsured := True
        accountableToDirectorGeneral := True }
    directiveIssuance :=
      { directorGeneralOffice := dvaSection1DirectorGeneralOffice
        administratorConsultedIdentity := 2
        informationRegulatorIdentity := 3
        administratorConsulted := True
        informationRegulatorConsulted := True
        directivesIssuedAsRequiredBySection6A3 := True
        directiveSubjects := DVASection6ARequiredDirectiveSubjects } }

example : DVASection6AImplementationCompliant .operative s6aFixture := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,
    DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects,
    DVASection6ARepositoryDefinitionLinkQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,s6aFixture]

example : DVASection6AImplementationCompliant .notOperative s6aFixture :=
  True.intro

example : DVASection6ADirectiveCoverageComplete
    DVASection6ARequiredDirectiveSubjects := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

theorem dva_s6a3_required_directive_subject_count_is_ten :
    DVASection6ARequiredDirectiveSubjects.length = 10 := rfl

example : ¬ DVASection6ADirectiveCoverageComplete
    [ .functionalRequirements
    , .technicalSpecifications
    , .authorisedInterfaceSpecifications
    , .informationSecurityStandards
    , .repositoryOperation
    , .informationProcessing
    , .secureRetentionAndSubsequentProduction
    , .documentCapture
    , .otherNecessaryOrExpedient ] := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

example : ¬ DVASection6ADirectiveCoverageComplete
    [ .functionalRequirements
    , .technicalSpecifications
    , .authorisedInterfaceSpecifications
    , .authorisedAccessPersonsCategoriesOrClasses
    , .informationSecurityStandards
    , .repositoryOperation
    , .informationProcessing
    , .secureRetentionAndSubsequentProduction
    , .documentCapture ] := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

example : ¬ DVASection6ADirectiveCoverageComplete
    [ .functionalRequirements
    , .technicalSpecifications
    , .authorisedInterfaceSpecifications
    , .authorisedAccessPersonsCategoriesOrClasses
    , .informationSecurityStandards
    , .repositoryOperation
    , .informationProcessing
    , .secureRetentionAndSubsequentProduction
    , .otherNecessaryOrExpedient ] := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

example : ¬ DVASection6ADirectiveCoverageComplete
    [ .functionalRequirements
    , .technicalSpecifications
    , .authorisedInterfaceSpecifications
    , .authorisedAccessPersonsCategoriesOrClasses
    , .informationSecurityStandards
    , .repositoryOperation
    , .informationProcessing
    , .documentCapture
    , .otherNecessaryOrExpedient ] := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

example : ¬ DVASection6ADirectiveCoverageComplete
    (DVASection6ARequiredDirectiveSubjects ++ [.documentCapture]) := by
  simp [DVASection6ADirectiveCoverageComplete,
    DVASection6ARequiredDirectiveSubjects]

example : ¬ DVASection6AImplementationCompliant .operative
    { s6aFixture with
      repositoryDuty := { s6aFixture.repositoryDuty with maintained := False } } := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,s6aFixture]

example : ¬ DVASection6AImplementationCompliant .operative
    { s6aFixture with
      administratorAppointment :=
        { s6aFixture.administratorAppointment with
          appointedOrDesignatedByDirectorGeneral := False } } := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,s6aFixture]

example : ¬ DVASection6AImplementationCompliant .operative
    { s6aFixture with
      administratorDuties :=
        { s6aFixture.administratorDuties with administratorIdentity := 99 } } := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,s6aFixture]

example : ¬ DVASection6AImplementationCompliant .operative
    { s6aFixture with
      directiveIssuance :=
        { s6aFixture.directiveIssuance with
          administratorConsultedIdentity := 99 } } := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,s6aFixture]

example : ¬ DVASection6AImplementationCompliant .operative
    { s6aFixture with
      directiveIssuance :=
        { s6aFixture.directiveIssuance with
          informationRegulatorConsulted := False } } := by
  simp [DVASection6AImplementationCompliant,
    DVASection6ARepositoryDutySatisfied,
    DVASection6AAdministratorAppointmentCompliant,
    DVASection6AAdministratorDutiesCompliant,
    DVASection6ADirectivesCompliant,s6aFixture]

end DomesticViolenceAct
