import DomesticViolence.Model

namespace DomesticViolenceAct

/-- Statutory age test: child means a person under eighteen. -/
def IsChild (ageInYears : Nat) : Prop := ageInYears < 18

/-- The caregiver definition requires adulthood and either stated care connection. -/
def IsCareGiver (ageInYears : Nat) (meetsDailyNeeds substantialContact : Prop) : Prop :=
  18 < ageInYears ∧ (meetsDailyNeeds ∨ substantialContact)

/-- The Act imports the definition of older person from external legislation. -/
structure OlderPersonStatus where
  qualifiesUnderOlderPersonsAct : Prop

inductive DisabilityDomain
  | physical | sensory | communication | intellectual | mental | psychological
  deriving DecidableEq, Repr

structure DisabilityStatus where
  moderatelyToSeverelyLimited : Prop
  impairmentDomain : DisabilityDomain

/-- The Act's functionary class is partly enumerated and partly directive-designated. -/
inductive FunctionaryClass
  | medicalPractitioner
  | healthCarePersonnel
  | socialWorker
  | publicHealthEstablishmentOfficial
  | educator
  | careGiver
  | additionallyDesignated
  deriving DecidableEq, Repr

inductive DomesticRelationshipRoute
  | marriedUnderLawCustomOrReligion
  | cohabitingInNatureOfMarriage
  | parentOrParentalResponsibility
  | familyConsanguinityAffinityAdoption
  | engagedDatingOrCustomaryOrIntimate
  | closeRelationshipAndSharedResidence
  deriving DecidableEq, Repr

/-- The statutory alternatives in section 1(1)(a)-(f). The route register
is explicit so that an accidental extra constructor cannot silently qualify. -/
def statutoryRelationshipRoutes : List DomesticRelationshipRoute :=
  [ .marriedUnderLawCustomOrReligion
  , .cohabitingInNatureOfMarriage
  , .parentOrParentalResponsibility
  , .familyConsanguinityAffinityAdoption
  , .engagedDatingOrCustomaryOrIntimate
  , .closeRelationshipAndSharedResidence ]

def RelationshipRouteIsStatutory (r : DomesticRelationshipRoute) : Prop :=
  r ∈ statutoryRelationshipRoutes

theorem every_registered_relationship_route_is_statutory
    (r : DomesticRelationshipRoute) (h : r ∈ statutoryRelationshipRoutes) :
    RelationshipRouteIsStatutory r := h

/-- Section 1(1): a route label alone does not prove that a particular
relationship exists. These explicit factual propositions represent the
route-specific legal facts, with the close-relationship assessment retained
as a court evaluation rather than a numeric formula. -/
structure DomesticRelationshipEvidence where
  route : DomesticRelationshipRoute
  marriedUnderLawCustomOrReligion : Prop
  cohabitedInNatureOfMarriage : Prop
  parentOrHadParentalResponsibility : Prop
  familyRelatedByConsanguinityAffinityOrAdoption : Prop
  engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship : Prop
  courtConsidersCloseRelationship : Prop
  sharedOrFormerlySharedResidence : Prop

def DomesticRelationshipEstablished
    (e : DomesticRelationshipEvidence) : Prop :=
  match e.route with
  | .marriedUnderLawCustomOrReligion =>
      e.marriedUnderLawCustomOrReligion
  | .cohabitingInNatureOfMarriage =>
      e.cohabitedInNatureOfMarriage
  | .parentOrParentalResponsibility =>
      e.parentOrHadParentalResponsibility
  | .familyConsanguinityAffinityAdoption =>
      e.familyRelatedByConsanguinityAffinityOrAdoption
  | .engagedDatingOrCustomaryOrIntimate =>
      e.engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship
  | .closeRelationshipAndSharedResidence =>
      e.courtConsidersCloseRelationship ∧ e.sharedOrFormerlySharedResidence

theorem close_relationship_route_requires_court_assessment_and_shared_residence
    (e : DomesticRelationshipEvidence)
    (h : DomesticRelationshipEstablished e)
    (hr : e.route = .closeRelationshipAndSharedResidence) :
    e.courtConsidersCloseRelationship ∧ e.sharedOrFormerlySharedResidence := by
  simp [DomesticRelationshipEstablished, hr] at h
  exact h


inductive CommunicationType
  | nonElectronicCommunication
  | electronicCommunication
  deriving DecidableEq, Repr

inductive ElectronicPayload
  | voice | sound | data | text | video | animation | stillImage
  | movingImage | simulatedOrManipulatedImage | combination
  deriving DecidableEq, Repr

inductive DisclosureAct
  | sendToIntendedRecipient
  | sendToOtherRecipient
  | storeOnAccessibleNetwork
  | provideLinkToStoredContent
  deriving DecidableEq, Repr

inductive NetworkKind
  | electronicCommunicationsNetwork
  | computerSystem
  deriving DecidableEq, Repr

inductive ServiceKind
  | electronicCommunicationsService
  | broadcastingService
  deriving DecidableEq, Repr

def WithinElectronicCommunicationsService (k : ServiceKind) : Prop :=
  k = ServiceKind.electronicCommunicationsService

inductive ResidenceKind
  | building | house | room | shed | hut | tent | mobileHome | caravan | boat | otherPlace
  deriving DecidableEq, Repr

structure Residence where
  id : Nat
  kind : ResidenceKind
  usedAsNaturalPersonResidence : Prop

structure ResidenceRelation where
  complainant : Person
  respondent : Person
  shared : Prop
  complainantExclusivePart : Prop

inductive PropertyInterest
  | ownership
  | possession
  | control
  | vestedInterest
  deriving DecidableEq, Repr

structure PropertyRelation where
  complainant : Person
  propertyId : Nat
  interest : PropertyInterest

inductive WeaponClass
  | airgun
  | ammunition
  | imitationFirearm
  | muzzleLoadingFirearm
  | firearm
  | handgun
  | otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
  deriving DecidableEq, Repr

inductive AnimalWelfareConnection
  | welfareAffectsComplainantWellbeing
  | other
  deriving DecidableEq, Repr

/-- The statutory conduct category is coupled to its fact pattern elsewhere. -/
structure ConductClassification where
  form : ViolenceForm
  harmBasis : HarmBasis
  incident : IncidentId

/-- Physical abuse includes withholding or threatening to withhold medication. -/
inductive PhysicalAbuseMechanism
  | physicalViolence
  | threatOfPhysicalViolence
  | deprivationOfLiberty
  | threatOfDeprivationOfLiberty
  | nonConsensualHarmfulSubstanceAdministration
  | attemptedAdministration
  | threatenedAdministration
  | withholdingMedication
  | threatToWithholdMedication
  deriving DecidableEq, Repr

inductive EconomicAbuseMechanism
  | deprivationOfLegallyDueOrNecessaryResources
  | unauthorisedDisposalOfHouseholdEffects
  | unauthorisedUseOfFinancialResources
  | coercionToRelinquishAssetOrIncomeControl
  | coercionToSignFinancialManagementDocument
  deriving DecidableEq, Repr

inductive HarassmentMechanism
  | followingWatchingStalkingPursuingAccosting
  | loiteringNearRelevantPlace
  | repeatedElectronicServiceContact
  | repeatedDeliveryOrPlacement
  | unauthorisedCommunicationAccess
  | nonConsensualMonitoringOrTracking
  | unauthorisedEntryIntoExclusiveArea
  | interferenceWithExclusiveProperty
  | abusiveCommunicationToComplainant
  | abusiveCommunicationMadeAvailableToAnother
  deriving DecidableEq, Repr

inductive SexualHarassmentMechanism
  | unwelcomeSexualAttention
  | unwelcomeSexualConductOrCommunication
  | promiseOfRewardForSexualCompliance
  | threatOrReprisalForRefusal
  deriving DecidableEq, Repr

inductive SpiritualAbuseMechanism
  | advocacyOfHatredConstitutingIncitement
  | preventionOfConstitutionalReligiousOrConscienceFreedom
  | manipulationOfBeliefsToJustifyAbuse
  deriving DecidableEq, Repr

inductive ControllingBehaviourMechanism
  | isolationFromSupport
  | exploitationForPersonalGain
  | deprivationOfIndependenceResistanceOrEscape
  | regulationOfEverydayBehaviour
  deriving DecidableEq, Repr

/-- Residual conduct is not an unrestricted category: its harm threshold remains. -/
structure ResidualConductFacts where
  intimidatingThreateningAbusiveDegradingOffensiveOrHumiliating : Prop
  directedAtComplainant : Prop
  harmOrReasonableBeliefOfHarm : Prop

def ResidualConductQualifies (f : ResidualConductFacts) : Prop :=
  f.intimidatingThreateningAbusiveDegradingOffensiveOrHumiliating ∧
  f.directedAtComplainant ∧ f.harmOrReasonableBeliefOfHarm

/-- Intimidation additionally contains the statutory compulsion/abstention intent. -/
structure IntimidationFacts where
  specifiedThreatOrViolenceOrLibertyDeprivation : Prop
  intentToCompelLawfulActOrAbstention : Prop

def IntimidationQualifies (f : IntimidationFacts) : Prop :=
  f.specifiedThreatOrViolenceOrLibertyDeprivation ∧
  f.intentToCompelLawfulActOrAbstention

/-- Related-person abuse must be capable in context of harming the complainant. -/
structure RelatedPersonAbuseFacts where
  specifiedThreatOrActAgainstRelatedPersonOrComplainant : Prop
  capableInCircumstancesOfHarmingComplainant : Prop

def RelatedPersonAbuseQualifies (f : RelatedPersonAbuseFacts) : Prop :=
  f.specifiedThreatOrActAgainstRelatedPersonOrComplainant ∧
  f.capableInCircumstancesOfHarmingComplainant

/-- Emotional/verbal/psychological abuse is tied to mental or psychological harm. -/
structure EmotionalAbuseFacts where
  degradingManipulatingThreateningOffensiveIntimidatingOrHumiliatingConduct : Prop
  causesMentalOrPsychologicalHarm : Prop

def EmotionalAbuseQualifies (f : EmotionalAbuseFacts) : Prop :=
  f.degradingManipulatingThreateningOffensiveIntimidatingOrHumiliatingConduct ∧
  f.causesMentalOrPsychologicalHarm

/-- Sexual abuse is defined by violation of sexual integrity, not by a criminal-offence prerequisite. -/
structure SexualAbuseFacts where
  abusesHumiliatesDegradesOrViolatesSexualIntegrity : Prop

/-- The statutory definition does not require the conduct to constitute a sexual offence. -/
def SexualAbuseQualifies (f : SexualAbuseFacts) : Prop :=
  f.abusesHumiliatesDegradesOrViolatesSexualIntegrity

structure PropertyDamageFacts where
  wilfulDamageDestructionOrThreat : Prop
  propertyBelongsToIsPossessedOrControlledByComplainantOrVestedInterest : Prop

def PropertyDamageQualifies (f : PropertyDamageFacts) : Prop :=
  f.wilfulDamageDestructionOrThreat ∧
  f.propertyBelongsToIsPossessedOrControlledByComplainantOrVestedInterest

structure CoerciveBehaviourFacts where
  compelledOrForced : Prop
  lawfulRightToDoOrAbstainFromConduct : Prop

def CoerciveBehaviourQualifies (f : CoerciveBehaviourFacts) : Prop :=
  f.compelledOrForced ∧ f.lawfulRightToDoOrAbstainFromConduct

structure ControllingBehaviourFacts where
  makesComplainantDependentOrSubservient : Prop
  mechanism : ControllingBehaviourMechanism

def ControllingBehaviourQualifies (f : ControllingBehaviourFacts) : Prop :=
  f.makesComplainantDependentOrSubservient

structure ChildExposureFacts where
  intentional : Prop
  childSeesHearsOrExperiencesEffectsOfDomesticViolence : Prop

def ChildExposureQualifies (f : ChildExposureFacts) : Prop :=
  f.intentional ∧ f.childSeesHearsOrExperiencesEffectsOfDomesticViolence

inductive UnauthorisedEntryPlace
  | separatePermanentOrTemporaryResidence
  | workplaceNotShared
  | placeOfStudyNotShared
  deriving DecidableEq, Repr

structure UnauthorisedEntryFacts where
  withoutConsent : Prop
  partiesDoNotShareRelevantResidenceWorkplaceOrStudyPlace : Prop
  place : UnauthorisedEntryPlace

def UnauthorisedEntryQualifies (f : UnauthorisedEntryFacts) : Prop :=
  f.withoutConsent ∧ f.partiesDoNotShareRelevantResidenceWorkplaceOrStudyPlace

structure ElderAbuseFacts where
  olderPersonQualifiesUnderOlderPersonsAct : Prop
  abuseAsContemplatedByOlderPersonsAct : Prop
  occursWithinDomesticRelationship : Prop

def ElderAbuseQualifies (f : ElderAbuseFacts) : Prop :=
  f.olderPersonQualifiesUnderOlderPersonsAct ∧
  f.abuseAsContemplatedByOlderPersonsAct ∧
  f.occursWithinDomesticRelationship

structure SexualHarassmentFacts where
  unwelcomeAttentionOrConductOrCommunication : Prop
  respondentKnowsOrOughtToKnowUnwelcome : Prop

def SexualHarassmentQualifies (f : SexualHarassmentFacts) : Prop :=
  f.unwelcomeAttentionOrConductOrCommunication ∧
  f.respondentKnowsOrOughtToKnowUnwelcome

theorem child_iff_under_eighteen (age : Nat) :
    IsChild age ↔ age < 18 := Iff.rfl

theorem residual_conduct_requires_harm_threshold (f : ResidualConductFacts)
    (h : ResidualConductQualifies f) : f.harmOrReasonableBeliefOfHarm := h.2.2

theorem intimidation_requires_compulsion_intent (f : IntimidationFacts)
    (h : IntimidationQualifies f) : f.intentToCompelLawfulActOrAbstention := h.2

theorem related_person_abuse_requires_complainant_harm_link
    (f : RelatedPersonAbuseFacts) (h : RelatedPersonAbuseQualifies f) :
    f.capableInCircumstancesOfHarmingComplainant := h.2

end DomesticViolenceAct
