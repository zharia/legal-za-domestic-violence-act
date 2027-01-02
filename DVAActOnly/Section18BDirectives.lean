import DVAActOnly.DirectorGeneral
import DVAActOnly.Definitions
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 18B: statutory requirements for departmental directives

This module formalises only the requirements stated in DVA section 18B.
It does not import or model the text, content or procedures of any directive,
regulation, form, departmental policy or other external instrument.
-/

/-- The five Directors-General named in section 18B(1). -/
inductive DVASection18BResponsibleDirectorGeneral
  | health
  | socialDevelopment
  | basicEducation
  | higherEducationAndTraining
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def dvaSection18BResponsibleDirectorGenerals :
    List DVASection18BResponsibleDirectorGeneral :=
  [ .health
  , .socialDevelopment
  , .basicEducation
  , .higherEducationAndTraining
  , .communicationsAndDigitalTechnologies ]

/-- The Cabinet portfolios whose responsible members are to be consulted
under section 18B(1)(a). Science and innovation is a separate portfolio
from higher education and training in the statutory list. -/
inductive DVASection18BCabinetPortfolio
  | health
  | socialDevelopment
  | basicEducation
  | higherEducation
  | scienceAndInnovation
  | police
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def dvaSection18BCabinetPortfolios :
    List DVASection18BCabinetPortfolio :=
  [ .health
  , .socialDevelopment
  , .basicEducation
  , .higherEducation
  , .scienceAndInnovation
  , .police
  , .communicationsAndDigitalTechnologies ]

/-- The three offices expressly named for consultation under
section 18B(1)(b). -/
inductive DVASection18BConsultationOffice
  | directorGeneral (office : DVASection1DirectorGeneralOffice)
  | nationalDirectorOfPublicProsecutions
  | nationalCommissionerOfSAPS
  deriving DecidableEq, Repr

def dvaSection18BConsultationOffices :
    List DVASection18BConsultationOffice :=
  [ .directorGeneral dvaSection1DirectorGeneralOffice
  , .nationalDirectorOfPublicProsecutions
  , .nationalCommissionerOfSAPS ]

/-- The eight minimum subject matters that section 18B(2) expressly
requires the directives to provide for. These are statutory requirements
about the required scope of directives; no directive text or procedure is
modelled. -/
inductive DVASection18BRequiredDirectiveTopic
  | servicesForChildDisabledOrOlderComplainant
  | functionaryTreatmentToProtectChildDisabledOrOlderComplainant
  | servicesForAdultComplainant
  | sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren
  | publicEducationAndCommunicationInitiative
  | designationOfAccreditedShelters
  | standardsAndMinimumConditionsForAccreditedShelterServices
  | riskAssessmentMannerForFurtherServices
  deriving DecidableEq, Repr

def dvaSection18BRequiredDirectiveTopics :
    List DVASection18BRequiredDirectiveTopic :=
  [ .servicesForChildDisabledOrOlderComplainant
  , .functionaryTreatmentToProtectChildDisabledOrOlderComplainant
  , .servicesForAdultComplainant
  , .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren
  , .publicEducationAndCommunicationInitiative
  , .designationOfAccreditedShelters
  , .standardsAndMinimumConditionsForAccreditedShelterServices
  , .riskAssessmentMannerForFurtherServices ]

/-- The three s 18B(2) minimum topics which expressly encompass children. -/
def dvaSection18BChildRelatedTopics :
    List DVASection18BRequiredDirectiveTopic :=
  [ .servicesForChildDisabledOrOlderComplainant
  , .functionaryTreatmentToProtectChildDisabledOrOlderComplainant
  , .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren ]

structure DVASection18BDirectiveContentFacts where
  requiredTopicProvided : DVASection18BRequiredDirectiveTopic → Prop

/-- Section 18B(2) says the directives must provide for each of the eight
listed matters, without limiting their wider scope. -/
def DVASection18BSubsection2Compliant
    (f : DVASection18BDirectiveContentFacts) : Prop :=
  ∀ topic, f.requiredTopicProvided topic

/-- The three child-related minimum topics, with the age boundary supplied
solely by the DVA's own section 1 definition of "child". This describes the
statutory child class, not the content of any directive. -/
def DVASection18BChildTopicCoverageForDVAChildClass
    (f : DVASection18BDirectiveContentFacts) (ageInYears : Nat) : Prop :=
  DVASection1Child ageInYears ∧
  f.requiredTopicProvided .servicesForChildDisabledOrOlderComplainant ∧
  f.requiredTopicProvided .functionaryTreatmentToProtectChildDisabledOrOlderComplainant ∧
  f.requiredTopicProvided .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren

/-! ## Section 18B(2)(e): peace-officer complaint-institution subject link

The public-education topic must include institutions where complaints may be
lodged against a peace officer. This bridge keeps the directive-content
proposition and the DVA-defined peace-officer subject class connected.
Institution identity and procedure remain opaque; the Criminal Procedure Act
qualification is retained as an opaque DVA section 1 input.
-/

structure DVASection18BPublicEducationPeaceOfficerComplaintFacts where
  directiveContentFacts : DVASection18BDirectiveContentFacts
  complaintInstitutionAvailableFor :
    DVASection1PeaceOfficerFacts → Prop

def DVASection18BPublicEducationPeaceOfficerComplaintCompliant
    (f : DVASection18BPublicEducationPeaceOfficerComplaintFacts) : Prop :=
  f.directiveContentFacts.requiredTopicProvided
      .publicEducationAndCommunicationInitiative ∧
    ∀ peaceOfficerFacts,
      DVASection1PeaceOfficerQualifies peaceOfficerFacts →
        f.complaintInstitutionAvailableFor peaceOfficerFacts

theorem dva_s18b_2_e_public_education_includes_DVA_peace_officer_complaint_subject
    (f : DVASection18BPublicEducationPeaceOfficerComplaintFacts)
    (h : DVASection18BPublicEducationPeaceOfficerComplaintCompliant f)
    (peaceOfficerFacts : DVASection1PeaceOfficerFacts)
    (hPeaceOfficer : DVASection1PeaceOfficerQualifies peaceOfficerFacts) :
    f.complaintInstitutionAvailableFor peaceOfficerFacts :=
  h.2 peaceOfficerFacts hPeaceOfficer

example : DVASection18BPublicEducationPeaceOfficerComplaintCompliant
    { directiveContentFacts := { requiredTopicProvided := fun _ => True }
      complaintInstitutionAvailableFor := fun _ => True } := by
  constructor
  exact True.intro
  · intro peaceOfficerFacts hPeaceOfficer
    exact True.intro

example : ¬ DVASection18BPublicEducationPeaceOfficerComplaintCompliant
    { directiveContentFacts :=
        { requiredTopicProvided := fun topic =>
            topic ≠ .publicEducationAndCommunicationInitiative }
      complaintInstitutionAvailableFor := fun _ => True } := by
  intro h
  exact h.1 rfl

example : ¬ DVASection18BPublicEducationPeaceOfficerComplaintCompliant
    { directiveContentFacts := { requiredTopicProvided := fun _ => True }
      complaintInstitutionAvailableFor := fun _ => False } := by
  intro h
  have hQualified :
      DVASection1PeaceOfficerQualifies
        { personIdentity := 71
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } := by
    simp [DVASection1PeaceOfficerQualifies]
  have hInstitution := h.2
    { personIdentity := 71
      qualifiesAsPeaceOfficerUnderReferencedSection1 := True } hQualified
  exact hInstitution

structure DVASection18BDirectiveIssuanceFacts where
  responsibleDirectorGeneralParticipates :
    DVASection18BResponsibleDirectorGeneral → Prop
  cabinetMemberConsulted :
    DVASection18BCabinetPortfolio → Prop
  consultationOfficeConsulted :
    DVASection18BConsultationOffice → Prop
  matterReasonablyNecessaryOrExpedient : Prop
  matterToBeFollowedByFunctionariesAndOtherRelevantPersons : Prop
  concernsDealingWithIncidentsOfDomesticViolence : Prop
  directedToAchieveObjectsOfThisAct : Prop
  directivesPublishedInGazette : Prop

def DVASection18BSubsection1Compliant
    (f : DVASection18BDirectiveIssuanceFacts) : Prop :=
  (∀ dg, f.responsibleDirectorGeneralParticipates dg) ∧
  (∀ portfolio, f.cabinetMemberConsulted portfolio) ∧
  (∀ office, f.consultationOfficeConsulted office) ∧
  f.matterReasonablyNecessaryOrExpedient ∧
  f.matterToBeFollowedByFunctionariesAndOtherRelevantPersons ∧
  f.concernsDealingWithIncidentsOfDomesticViolence ∧
  f.directedToAchieveObjectsOfThisAct ∧
  f.directivesPublishedInGazette

/-- Facts for the subsection 18B(3) requirement that the directives
ensure adequate disciplinary steps against a functionary or person who fails
to comply with any directive. The actor identity is explicit so the steps
cannot be attributed to a different person. -/
structure DVASection18BDirectiveFailureFacts where
  personIdentity : Nat
  failedToComplyWithAnyDirective : Prop
  disciplinaryStepsAgainstPersonIdentity : Nat
  adequateDisciplinaryStepsTaken : Prop

def DVASection18BSubsection3Compliant
    (f : DVASection18BDirectiveFailureFacts) : Prop :=
  f.failedToComplyWithAnyDirective →
    f.disciplinaryStepsAgainstPersonIdentity = f.personIdentity ∧
      f.adequateDisciplinaryStepsTaken

theorem dva_s18b_subsection3_requires_adequate_steps_against_same_person
    (f : DVASection18BDirectiveFailureFacts)
    (h : DVASection18BSubsection3Compliant f)
    (hFailure : f.failedToComplyWithAnyDirective) :
    f.disciplinaryStepsAgainstPersonIdentity = f.personIdentity ∧
      f.adequateDisciplinaryStepsTaken :=
  h hFailure

structure DVASection18BParliamentSubmissionFacts where
  directivesHaveTakenEffect : Prop
  submittedToParliamentBeforeTakingEffect : Prop

def DVASection18BSubsection4Compliant
    (f : DVASection18BParliamentSubmissionFacts) : Prop :=
  f.directivesHaveTakenEffect →
    f.submittedToParliamentBeforeTakingEffect

theorem dva_s18b_has_five_responsible_director_general_classes :
    dvaSection18BResponsibleDirectorGenerals.length = 5 := by decide

theorem dva_s18b_has_seven_cabinet_consultation_portfolios :
    dvaSection18BCabinetPortfolios.length = 7 := by decide

theorem dva_s18b_has_three_other_consultation_offices :
    dvaSection18BConsultationOffices.length = 3 := by decide

theorem dva_s18b_has_eight_required_minimum_topics :
    dvaSection18BRequiredDirectiveTopics.length = 8 := by decide

theorem dva_s18b_has_three_child_related_minimum_topics :
    dvaSection18BChildRelatedTopics.length = 3 := by decide

theorem dva_s18b_subsection2_requires_every_minimum_topic
    (f : DVASection18BDirectiveContentFacts)
    (h : DVASection18BSubsection2Compliant f)
    (topic : DVASection18BRequiredDirectiveTopic) :
    f.requiredTopicProvided topic :=
  h topic

theorem dva_s18b_subsection2_child_topics_use_DVA_child_definition
    (f : DVASection18BDirectiveContentFacts)
    (h : DVASection18BSubsection2Compliant f)
    (ageInYears : Nat)
    (hChild : DVASection1Child ageInYears) :
    DVASection18BChildTopicCoverageForDVAChildClass f ageInYears :=
  ⟨hChild,
   h .servicesForChildDisabledOrOlderComplainant,
   h .functionaryTreatmentToProtectChildDisabledOrOlderComplainant,
   h .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren⟩

theorem dva_s18b_director_general_consultation_uses_DVA_defined_office :
    dvaSection18BConsultationOffices.head? =
      some (.directorGeneral dvaSection1DirectorGeneralOffice) := by
  rfl

theorem dva_s18b_issuance_requires_gazette_publication
    (f : DVASection18BDirectiveIssuanceFacts)
    (h : DVASection18BSubsection1Compliant f) :
    f.directivesPublishedInGazette :=
  h.2.2.2.2.2.2.2

theorem dva_s18b_subsection4_precedes_effect
    (f : DVASection18BParliamentSubmissionFacts)
    (h : DVASection18BSubsection4Compliant f)
    (hEffective : f.directivesHaveTakenEffect) :
    f.submittedToParliamentBeforeTakingEffect :=
  h hEffective


example : DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  exact ⟨fun _ => True.intro, fun _ => True.intro,
    fun _ => True.intro, True.intro, True.intro, True.intro,
    True.intro, True.intro⟩

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun dg => dg ≠ .health
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact (h.1 .health) rfl

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun office => office ≠ .nationalCommissionerOfSAPS
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact (h.2.2.1 .nationalCommissionerOfSAPS) rfl

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := False
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact h.2.2.2.1

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := False
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact h.2.2.2.2.1

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := False
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact h.2.2.2.2.2.1

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := False
      directivesPublishedInGazette := True } := by
  intro h
  exact h.2.2.2.2.2.2.1

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun portfolio => portfolio ≠ .police
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := True } := by
  intro h
  exact (h.2.1 .police) rfl

example : ¬ DVASection18BSubsection1Compliant
    { responsibleDirectorGeneralParticipates := fun _ => True
      cabinetMemberConsulted := fun _ => True
      consultationOfficeConsulted := fun _ => True
      matterReasonablyNecessaryOrExpedient := True
      matterToBeFollowedByFunctionariesAndOtherRelevantPersons := True
      concernsDealingWithIncidentsOfDomesticViolence := True
      directedToAchieveObjectsOfThisAct := True
      directivesPublishedInGazette := False } := by
  intro h
  exact h.2.2.2.2.2.2.2

example : DVASection18BSubsection4Compliant
    { directivesHaveTakenEffect := True
      submittedToParliamentBeforeTakingEffect := True } := by
  exact fun _ => True.intro

example : DVASection18BSubsection2Compliant
    { requiredTopicProvided := fun _ => True } := by
  intro topic
  exact True.intro

example : ¬ DVASection18BSubsection2Compliant
    { requiredTopicProvided := fun topic =>
        topic ≠ .riskAssessmentMannerForFurtherServices } := by
  intro h
  exact (h .riskAssessmentMannerForFurtherServices) rfl

example : DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun _ => True } 17 := by
  exact ⟨by change 17 < 18; decide, by exact True.intro, by exact True.intro, by exact True.intro⟩

example : ¬ DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun _ => True } 18 := by
  simp [DVASection18BChildTopicCoverageForDVAChildClass,
    DVASection1Child]

example : ¬ DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun topic =>
        topic ≠ .functionaryTreatmentToProtectChildDisabledOrOlderComplainant } 17 := by
  simp [DVASection18BChildTopicCoverageForDVAChildClass,
    DVASection1Child]

example : ¬ DVASection18BSubsection4Compliant
    { directivesHaveTakenEffect := True
      submittedToParliamentBeforeTakingEffect := False } := by
  intro h
  exact h True.intro

example : DVASection18BSubsection3Compliant
    { personIdentity := 41
      failedToComplyWithAnyDirective := True
      disciplinaryStepsAgainstPersonIdentity := 41
      adequateDisciplinaryStepsTaken := True } := by
  intro _
  exact ⟨rfl, True.intro⟩

example : ¬ DVASection18BSubsection3Compliant
    { personIdentity := 41
      failedToComplyWithAnyDirective := True
      disciplinaryStepsAgainstPersonIdentity := 42
      adequateDisciplinaryStepsTaken := True } := by
  intro h
  have hSteps := h True.intro
  have hWrongPerson : (42 : Nat) = 41 := hSteps.1
  omega

example : ¬ DVASection18BSubsection3Compliant
    { personIdentity := 41
      failedToComplyWithAnyDirective := True
      disciplinaryStepsAgainstPersonIdentity := 41
      adequateDisciplinaryStepsTaken := False } := by
  intro h
  have hSteps := h True.intro
  exact hSteps.2

example : DVASection18BSubsection3Compliant
    { personIdentity := 41
      failedToComplyWithAnyDirective := False
      disciplinaryStepsAgainstPersonIdentity := 42
      adequateDisciplinaryStepsTaken := False } := by
  intro hFailure
  exact False.elim hFailure


end DomesticViolenceAct
