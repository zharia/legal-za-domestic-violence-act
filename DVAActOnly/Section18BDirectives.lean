import DVAActOnly.DirectorGeneral
import DVAActOnly.Definitions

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

/-- The eight minimum subject matters required by section 18B(2).
The DVA says "without limiting the scope", so this is a minimum-topic
inventory, not a closed list of all matters that directives may address. -/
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


/-- The three subsection 18B(2) minimum topics that expressly include
children: services to a child complainant; protective treatment of a child
complainant; and scene assistance to affected children. This is a subset of
the eight minimum topics, not a closed scope for the directives. -/
def dvaSection18BChildRelatedTopics :
    List DVASection18BRequiredDirectiveTopic :=
  [ .servicesForChildDisabledOrOlderComplainant
  , .functionaryTreatmentToProtectChildDisabledOrOlderComplainant
  , .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren ]

/-- Coverage of the child class in the three express subsection 18B(2)
minimum-topic categories. The age condition is exactly the DVA's section 1
definition of "child"; no external child-law test is introduced. -/
def DVASection18BChildTopicCoverageForDVAChildClass
    (f : DVASection18BDirectiveContentFacts) (ageInYears : Nat) : Prop :=
  DVASection1Child ageInYears ∧
  f.requiredTopicProvided .servicesForChildDisabledOrOlderComplainant ∧
  f.requiredTopicProvided .functionaryTreatmentToProtectChildDisabledOrOlderComplainant ∧
  f.requiredTopicProvided .sceneAssistanceBySAPSOrPeaceOfficerToComplainantAndAffectedChildren

/-- The two classes against whom section 18B(3) requires the directives
to ensure adequate disciplinary steps for non-compliance. -/
inductive DVASection18BNonComplierClass
  | functionary
  | otherPerson
  deriving DecidableEq, Repr

def dvaSection18BNonComplierClasses : List DVASection18BNonComplierClass :=
  [.functionary,.otherPerson]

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

structure DVASection18BDirectiveContentFacts where
  requiredTopicProvided : DVASection18BRequiredDirectiveTopic → Prop

def DVASection18BSubsection2Compliant
    (f : DVASection18BDirectiveContentFacts) : Prop :=
  ∀ topic, f.requiredTopicProvided topic

structure DVASection18BDisciplinaryCoverageFacts where
  failsToComplyWithAnyDirective :
    DVASection18BNonComplierClass → Prop
  adequateDisciplinaryStepsTaken :
    DVASection18BNonComplierClass → Prop

def DVASection18BSubsection3Compliant
    (f : DVASection18BDisciplinaryCoverageFacts) : Prop :=
  ∀ actorClass,
    f.failsToComplyWithAnyDirective actorClass →
      f.adequateDisciplinaryStepsTaken actorClass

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

theorem dva_s18b_director_general_consultation_uses_DVA_defined_office :
    dvaSection18BConsultationOffices.head? =
      some (.directorGeneral dvaSection1DirectorGeneralOffice) := by
  rfl

theorem dva_s18b_has_eight_required_minimum_topics :
    dvaSection18BRequiredDirectiveTopics.length = 8 := by decide

theorem dva_s18b_has_three_child_related_minimum_topics :
    dvaSection18BChildRelatedTopics.length = 3 := by decide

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

theorem dva_s18b_has_two_noncomplier_classes :
    dvaSection18BNonComplierClasses.length = 2 := by decide

theorem dva_s18b_issuance_requires_gazette_publication
    (f : DVASection18BDirectiveIssuanceFacts)
    (h : DVASection18BSubsection1Compliant f) :
    f.directivesPublishedInGazette :=
  h.2.2.2.2.2.2.2

theorem dva_s18b_subsection2_requires_every_minimum_topic
    (f : DVASection18BDirectiveContentFacts)
    (h : DVASection18BSubsection2Compliant f)
    (topic : DVASection18BRequiredDirectiveTopic) :
    f.requiredTopicProvided topic :=
  h topic

theorem dva_s18b_subsection3_requires_steps_for_both_actor_classes
    (f : DVASection18BDisciplinaryCoverageFacts)
    (h : DVASection18BSubsection3Compliant f) :
    (f.failsToComplyWithAnyDirective .functionary →
      f.adequateDisciplinaryStepsTaken .functionary) ∧
    (f.failsToComplyWithAnyDirective .otherPerson →
      f.adequateDisciplinaryStepsTaken .otherPerson) :=
  ⟨h .functionary, h .otherPerson⟩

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

example : DVASection18BSubsection2Compliant
    { requiredTopicProvided := fun _ => True } := by
  exact fun _ => True.intro

example : ¬ DVASection18BSubsection2Compliant
    { requiredTopicProvided := fun topic =>
        topic ≠ .riskAssessmentMannerForFurtherServices } := by
  intro h
  exact (h .riskAssessmentMannerForFurtherServices) rfl


example : DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun _ => True } 17 := by
  exact ⟨by decide, by trivial, by trivial, by trivial⟩

example : ¬ DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun _ => True } 18 := by
  simp [DVASection18BChildTopicCoverageForDVAChildClass,
    DVASection1Child]

example : ¬ DVASection18BChildTopicCoverageForDVAChildClass
    { requiredTopicProvided := fun topic =>
        topic ≠ .functionaryTreatmentToProtectChildDisabledOrOlderComplainant } 17 := by
  simp [DVASection18BChildTopicCoverageForDVAChildClass,
    DVASection1Child]

example : DVASection18BSubsection4Compliant
    { directivesHaveTakenEffect := True
      submittedToParliamentBeforeTakingEffect := True } := by
  exact fun _ => True.intro

example : ¬ DVASection18BSubsection4Compliant
    { directivesHaveTakenEffect := True
      submittedToParliamentBeforeTakingEffect := False } := by
  intro h
  exact h True.intro


example : DVASection18BSubsection3Compliant
    { failsToComplyWithAnyDirective := fun _ => False
      adequateDisciplinaryStepsTaken := fun _ => False } := by
  intro actorClass hFailure
  exact False.elim (hFailure)

example : DVASection18BSubsection3Compliant
    { failsToComplyWithAnyDirective := fun _ => True
      adequateDisciplinaryStepsTaken := fun _ => True } := by
  intro _ _
  exact True.intro

example : ¬ DVASection18BSubsection3Compliant
    { failsToComplyWithAnyDirective := fun _ => True
      adequateDisciplinaryStepsTaken := fun _ => False } := by
  intro h
  exact (h .functionary True.intro)

end DomesticViolenceAct
