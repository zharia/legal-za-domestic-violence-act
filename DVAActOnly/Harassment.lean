import DVAActOnly.DomesticViolenceForms
import DVAActOnly.Relationships
import DVAActOnly.ElectronicCommunication

namespace DomesticViolenceAct

/-!
# DVA section 1: harassment

This module formalises only the DVA definition of harassment as substituted
by Act 14 of 2021, section 2. The definition's nine paragraphs are represented
as ten operative mechanisms because paragraph (a) has two alternatives.

The DVA's own "communication" definition is represented separately from
"electronic communication". Any qualification that the DVA expressly derives
from another enactment remains an opaque proposition; no external enactment
is imported.
-/

/-!
## Historical s 1(1) harassment definition

This separate model preserves the original Act 116/1998 gateway and its
three illustrative limbs. It is not the substituted 2021 definition below:
the original requires a pattern of conduct inducing fear of harm to the
complainant, and does not add the later unreasonableness, related-person,
electronic-service or disclosure gateways.
-/

inductive DVASection1OriginalHarassmentRelevantPlace
  | residence
  | workplace
  | placeOfBusiness
  | placeOfStudy
  | placeWhereComplainantHappensToBe
  deriving DecidableEq, Repr

inductive DVASection1OriginalHarassmentObject
  | letter
  | telegram
  | package
  | facsimile
  | electronicMail
  | otherObject
  deriving DecidableEq, Repr

inductive DVASection1OriginalHarassmentIllustration
  | repeatedlyWatching (subject : Nat)
      (place : DVASection1OriginalHarassmentRelevantPlace)
      (repeatedly : Prop)
  | loiteringNearPlace (subject : Nat)
      (place : DVASection1OriginalHarassmentRelevantPlace)
  | repeatedTelephoneCalls (subject : Nat)
      (repeatedly : Prop)
      (inducedByAnotherPerson : Prop)
      (conversationEnsued : Prop)
  | repeatedSendingDeliveringOrCausingDelivery (subject : Nat)
      (objectKind : DVASection1OriginalHarassmentObject)
      (repeatedly : Prop)

def DVASection1OriginalHarassmentIllustrationQualifies
    (complainant : Nat)
    (illustration : DVASection1OriginalHarassmentIllustration) : Prop :=
  match illustration with
  | .repeatedlyWatching subject _ repeated =>
      subject = complainant ∧ repeated
  | .loiteringNearPlace subject _ =>
      subject = complainant
  | .repeatedTelephoneCalls subject repeated _ _ =>
      subject = complainant ∧ repeated
  | .repeatedSendingDeliveringOrCausingDelivery subject _ repeated =>
      subject = complainant ∧ repeated

def dvaSection1OriginalHarassmentRelevantPlaces :
    List DVASection1OriginalHarassmentRelevantPlace :=
  [ .residence, .workplace, .placeOfBusiness, .placeOfStudy
  , .placeWhereComplainantHappensToBe ]

def dvaSection1OriginalHarassmentObjects :
    List DVASection1OriginalHarassmentObject :=
  [ .letter, .telegram, .package, .facsimile, .electronicMail, .otherObject ]

theorem dva_s1_original_harassment_has_five_relevant_places :
    dvaSection1OriginalHarassmentRelevantPlaces.length = 5 := by
  decide

theorem dva_s1_original_harassment_has_six_object_classes :
    dvaSection1OriginalHarassmentObjects.length = 6 := by
  decide

structure DVASection1OriginalHarassmentFacts where
  complainantIdentity : Nat
  patternOfConduct : Prop
  inducesFearOfHarmToComplainant : Prop
  illustrativeEvidence : Option DVASection1OriginalHarassmentIllustration := none

def DVASection1OriginalHarassmentQualifies
    (f : DVASection1OriginalHarassmentFacts) : Prop :=
  f.patternOfConduct ∧ f.inducesFearOfHarmToComplainant

def DVASection1OriginalHarassmentIllustrationConsistent
    (f : DVASection1OriginalHarassmentFacts) : Prop :=
  match f.illustrativeEvidence with
  | none => True
  | some illustration =>
      DVASection1OriginalHarassmentIllustrationQualifies
        f.complainantIdentity illustration

def DVASection1OriginalHarassmentEvidenceWellFormed
    (f : DVASection1OriginalHarassmentFacts) : Prop :=
  DVASection1OriginalHarassmentQualifies f ∧
    DVASection1OriginalHarassmentIllustrationConsistent f

theorem dva_s1_original_harassment_requires_pattern_and_fear
    (f : DVASection1OriginalHarassmentFacts)
    (h : DVASection1OriginalHarassmentQualifies f) :
    f.patternOfConduct ∧ f.inducesFearOfHarmToComplainant := by
  exact h

inductive DVASection1HarassmentMechanism
  | followingWatchingStalkingPursuingAccosting
  | loiteringNearRelevantPlace
  | repeatedElectronicServiceContact
  | repeatedSendingOrDeliveryOrPlacement
  | unauthorisedAccessToCommunication
  | nonConsensualMonitoringOrTracking
  | unauthorisedEntryIntoExclusiveArea
  | unreasonableInterferenceWithProperty
  | abusiveCommunicationToComplainant
  | abusiveCommunicationMadeAvailableToAnother
  deriving DecidableEq, Repr

inductive DVASection1HarassmentParagraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  | paragraphE
  | paragraphF
  | paragraphG
  | paragraphH
  | paragraphI
  deriving DecidableEq, Repr

def DVASection1HarassmentMechanismParagraph :
    DVASection1HarassmentMechanism → DVASection1HarassmentParagraph
  | .followingWatchingStalkingPursuingAccosting => .paragraphA
  | .loiteringNearRelevantPlace => .paragraphA
  | .repeatedElectronicServiceContact => .paragraphB
  | .repeatedSendingOrDeliveryOrPlacement => .paragraphC
  | .unauthorisedAccessToCommunication => .paragraphD
  | .nonConsensualMonitoringOrTracking => .paragraphE
  | .unauthorisedEntryIntoExclusiveArea => .paragraphF
  | .unreasonableInterferenceWithProperty => .paragraphG
  | .abusiveCommunicationToComplainant => .paragraphH
  | .abusiveCommunicationMadeAvailableToAnother => .paragraphI

def dvaSection1HarassmentParagraphs : List DVASection1HarassmentParagraph :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD, .paragraphE
  , .paragraphF, .paragraphG, .paragraphH, .paragraphI ]

def dvaSection1HarassmentMechanisms : List DVASection1HarassmentMechanism :=
  [ .followingWatchingStalkingPursuingAccosting
  , .loiteringNearRelevantPlace
  , .repeatedElectronicServiceContact
  , .repeatedSendingOrDeliveryOrPlacement
  , .unauthorisedAccessToCommunication
  , .nonConsensualMonitoringOrTracking
  , .unauthorisedEntryIntoExclusiveArea
  , .unreasonableInterferenceWithProperty
  , .abusiveCommunicationToComplainant
  , .abusiveCommunicationMadeAvailableToAnother ]

theorem dva_s1_harassment_has_nine_statutory_paragraphs :
    dvaSection1HarassmentParagraphs.length = 9 := by decide

theorem dva_s1_harassment_has_ten_operational_mechanisms :
    dvaSection1HarassmentMechanisms.length = 10 := by decide

inductive DVASection1HarassmentTarget
  | complainant
  | relatedPerson
  deriving DecidableEq, Repr

inductive DVASection1HarassmentRelevantPlace
  | residence
  | workplace
  | placeOfBusiness
  | placeOfStudy
  | placeWherePersonHappensToBe
  deriving DecidableEq, Repr

def dvaSection1HarassmentRelevantPlaces :
    List DVASection1HarassmentRelevantPlace :=
  [ .residence, .workplace, .placeOfBusiness, .placeOfStudy
  , .placeWherePersonHappensToBe ]

theorem dva_s1_harassment_has_five_relevant_place_classes :
    dvaSection1HarassmentRelevantPlaces.length = 5 := by decide

/-! The DVA defines "communication" as anything used to impart information or
ideas, includes the listed media, and expressly excludes an electronic
communication. The electronic-communication classification is a separate
DVA-defined term whose external statutory component is kept opaque. -/

inductive DVASection1CommunicationMedium
  | letter
  | text
  | photo
  | videoRecording
  | audioRecording
  | otherMeansOfImpartingInformationOrIdeas
  deriving DecidableEq, Repr

def dvaSection1CommunicationIllustrations :
    List DVASection1CommunicationMedium :=
  [ .letter, .text, .photo, .videoRecording, .audioRecording ]

theorem dva_s1_communication_has_five_express_illustrations :
    dvaSection1CommunicationIllustrations.length = 5 := by decide

inductive DVASection1HarassmentCommunicationClass
  | communication
      (medium : DVASection1CommunicationMedium)
      (usedToImpartInformationOrIdeas : Prop)
  | electronicCommunication
      (facts : DVASection1ElectronicCommunicationFacts)

def DVASection1HarassmentCommunicationQualifies :
    DVASection1HarassmentCommunicationClass → Prop
  | .communication _ usedToImpart => usedToImpart
  | .electronicCommunication facts => DVASection1ElectronicCommunicationQualifies facts

inductive DVASection1HarassmentCommunicationEvent
  | repeatedSendingOrDeliveryOfCommunication
  | communicationLeftForDiscovery
  | unauthorisedAccessToCommunication
  | unauthorisedAccessToElectronicCommunication
  | electronicDisclosureToComplainant
  | communicationReceivedByComplainant
  | electronicDisclosureToAnotherPerson
  | communicationMadeAvailableToAnotherPerson
  deriving DecidableEq, Repr

structure DVASection1HarassmentCommunicationEvidence where
  identity : Nat
  communicationClass : DVASection1HarassmentCommunicationClass
  event : DVASection1HarassmentCommunicationEvent

def DVASection1HarassmentCommunicationEvidence.QualifiesFor
    (e : DVASection1HarassmentCommunicationEvidence)
    (expected : DVASection1HarassmentCommunicationEvent) : Prop :=
  e.event = expected ∧
    match expected, e.communicationClass with
    | .repeatedSendingOrDeliveryOfCommunication,
        .communication _ qualifies => qualifies
    | .communicationLeftForDiscovery, .communication _ qualifies => qualifies
    | .unauthorisedAccessToCommunication, .communication _ qualifies => qualifies
    | .unauthorisedAccessToElectronicCommunication,
        .electronicCommunication facts =>
          e.identity = facts.communicationIdentity ∧
            DVASection1ElectronicCommunicationQualifies facts
    | .electronicDisclosureToComplainant,
        .electronicCommunication facts =>
          e.identity = facts.communicationIdentity ∧
            DVASection1ElectronicCommunicationQualifies facts
    | .communicationReceivedByComplainant, .communication _ qualifies => qualifies
    | .electronicDisclosureToAnotherPerson,
        .electronicCommunication facts =>
          e.identity = facts.communicationIdentity ∧
            DVASection1ElectronicCommunicationQualifies facts
    | .communicationMadeAvailableToAnotherPerson, .communication _ qualifies =>
        qualifies
    | _, _ => False

inductive DVASection1HarassmentDisclosureEffect
  | abusiveDegradingOffensiveOrHumiliating
  | violatesOrOffendsSexualIntegrityOrDignity
  | inspiresBeliefOfHarmOrPropertyDamage
  | containsInformationOfPrivateNature
  deriving DecidableEq, Repr

inductive DVASection1HarassmentParagraphABeliefScope
  | bothFollowingAndLoitering
  | loiteringOnly
  deriving DecidableEq, Repr

/-- Preserve the unresolved syntactic scope of the trailing paragraph (a)
relative clause. The default is the common-scope reading; the alternative
nearest-antecedent reading remains available for independent legal review. -/
structure DVASection1HarassmentFacts where
  mechanism : DVASection1HarassmentMechanism
  complainantIdentity : Nat
  targetIdentity : Nat
  target : DVASection1HarassmentTarget
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence := none
  relevantPlace : Option DVASection1HarassmentRelevantPlace := none

  paragraphAConductIsUnreasonable : Prop := False
  paragraphABeliefOfHarmOrPropertyDamage : Prop := False

  repeatedElectronicServiceContactOccurred : Prop := False
  contactByDVAElectronicCommunicationsService : Prop := False
  conversationEnsued : Prop := False
  informationWasConveyed : Prop := False

  repeatedSendingOrDeliveryOfPackagesOrOtherObjects : Prop := False
  leavingPackagesOrOtherObjectsForDiscovery : Prop := False
  repeatedSendingOrDeliveryOfCommunication : Prop := False
  leavingCommunicationForDiscovery : Prop := False

  communicationEvidence : Option DVASection1HarassmentCommunicationEvidence := none
  communicationEventIdentity : Option Nat := none

  monitoringOrTrackingOfMovementsActivitiesOrAssociations : Prop := False
  complainantConsentedToMonitoringOrTracking : Prop := False

  entryIntoExclusivePartOfJointResidence : Prop := False
  entryIntoOtherPropertyOfComplainant : Prop := False
  entryWithoutComplainantPermission : Prop := False

  interferenceWithPropertyOccurred : Prop := False
  propertyExclusivelyUsedByOrInPossessionOfComplainant : Prop := False
  propertyInterferenceIsUnreasonable : Prop := False

  communicationDisclosedToOrReceivedByComplainant : Prop := False
  communicationMadeAvailableToAnotherPersonConcerningComplainant : Prop := False
  disclosureEffect : Option DVASection1HarassmentDisclosureEffect := none

def DVASection1HarassmentTargetLinked
    (f : DVASection1HarassmentFacts) : Prop :=
  match f.target with
  | .complainant =>
      f.targetIdentity = f.complainantIdentity ∧
        f.relatedPersonEvidence = none
  | .relatedPerson =>
      ∃ evidence,
        f.relatedPersonEvidence = some evidence ∧
        evidence.complainantIdentity = f.complainantIdentity ∧
        evidence.relatedPersonIdentity = f.targetIdentity ∧
        DVASection1RelatedPersonEstablished evidence

def DVASection1HarassmentComplainantTargeted
    (f : DVASection1HarassmentFacts) : Prop :=
  f.target = .complainant ∧
    f.targetIdentity = f.complainantIdentity ∧
    f.relatedPersonEvidence = none

def DVASection1HarassmentCommunicationEvidenceLinked
    (f : DVASection1HarassmentFacts)
    (expected : DVASection1HarassmentCommunicationEvent) : Prop :=
  ∃ evidence,
    f.communicationEvidence = some evidence ∧
    f.communicationEventIdentity = some evidence.identity ∧
    evidence.QualifiesFor expected

private def harassmentElectronicCommunicationFixture (identity : Nat) :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := identity
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := identity
        serviceFacts :=
          { serviceIdentity := identity + 1000
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson (identity + 3000) .intendedRecipient } }

def DVASection1HarassmentQualifiesUnder
    (beliefScope : DVASection1HarassmentParagraphABeliefScope)
    (f : DVASection1HarassmentFacts) : Prop :=
  match f.mechanism with
  | .followingWatchingStalkingPursuingAccosting =>
      DVASection1HarassmentTargetLinked f ∧
      f.paragraphAConductIsUnreasonable ∧
      (beliefScope = .loiteringOnly ∨
        f.paragraphABeliefOfHarmOrPropertyDamage)
  | .loiteringNearRelevantPlace =>
      DVASection1HarassmentTargetLinked f ∧
      f.relevantPlace.isSome ∧
      f.paragraphAConductIsUnreasonable ∧
      f.paragraphABeliefOfHarmOrPropertyDamage
  | .repeatedElectronicServiceContact =>
      DVASection1HarassmentComplainantTargeted f ∧
      f.repeatedElectronicServiceContactOccurred ∧
      f.contactByDVAElectronicCommunicationsService
  | .repeatedSendingOrDeliveryOrPlacement =>
      DVASection1HarassmentComplainantTargeted f ∧
      (f.repeatedSendingOrDeliveryOfPackagesOrOtherObjects ∨
        f.leavingPackagesOrOtherObjectsForDiscovery ∨
        (f.repeatedSendingOrDeliveryOfCommunication ∧
          DVASection1HarassmentCommunicationEvidenceLinked f
            .repeatedSendingOrDeliveryOfCommunication) ∨
        (f.leavingCommunicationForDiscovery ∧
          DVASection1HarassmentCommunicationEvidenceLinked f
            .communicationLeftForDiscovery))
  | .unauthorisedAccessToCommunication =>
      DVASection1HarassmentComplainantTargeted f ∧
      (DVASection1HarassmentCommunicationEvidenceLinked f
          .unauthorisedAccessToCommunication ∨
        DVASection1HarassmentCommunicationEvidenceLinked f
          .unauthorisedAccessToElectronicCommunication)
  | .nonConsensualMonitoringOrTracking =>
      DVASection1HarassmentComplainantTargeted f ∧
      f.monitoringOrTrackingOfMovementsActivitiesOrAssociations ∧
      ¬ f.complainantConsentedToMonitoringOrTracking
  | .unauthorisedEntryIntoExclusiveArea =>
      DVASection1HarassmentComplainantTargeted f ∧
      (f.entryIntoExclusivePartOfJointResidence ∨
        f.entryIntoOtherPropertyOfComplainant) ∧
      f.entryWithoutComplainantPermission
  | .unreasonableInterferenceWithProperty =>
      DVASection1HarassmentComplainantTargeted f ∧
      f.interferenceWithPropertyOccurred ∧
      f.propertyExclusivelyUsedByOrInPossessionOfComplainant ∧
      f.propertyInterferenceIsUnreasonable
  | .abusiveCommunicationToComplainant =>
      DVASection1HarassmentComplainantTargeted f ∧
      f.communicationDisclosedToOrReceivedByComplainant ∧
      (DVASection1HarassmentCommunicationEvidenceLinked f
          .electronicDisclosureToComplainant ∨
        DVASection1HarassmentCommunicationEvidenceLinked f
          .communicationReceivedByComplainant) ∧
      (f.disclosureEffect =
          some .abusiveDegradingOffensiveOrHumiliating ∨
        f.disclosureEffect =
          some .violatesOrOffendsSexualIntegrityOrDignity ∨
        f.disclosureEffect =
          some .inspiresBeliefOfHarmOrPropertyDamage)
  | .abusiveCommunicationMadeAvailableToAnother =>
      DVASection1HarassmentComplainantTargeted f ∧
      f.communicationMadeAvailableToAnotherPersonConcerningComplainant ∧
      (DVASection1HarassmentCommunicationEvidenceLinked f
          .electronicDisclosureToAnotherPerson ∨
        DVASection1HarassmentCommunicationEvidenceLinked f
          .communicationMadeAvailableToAnotherPerson) ∧
      f.disclosureEffect.isSome

def DVASection1HarassmentQualifies
    (f : DVASection1HarassmentFacts) : Prop :=
  DVASection1HarassmentQualifiesUnder
    .bothFollowingAndLoitering f

def DVASection1HarassmentFacts.form
    (_f : DVASection1HarassmentFacts) : DVASection1DomesticViolenceForm :=
  .harassment

theorem dva_s1_harassment_requires_unreasonable_paragraph_a_conduct
    (scope : DVASection1HarassmentParagraphABeliefScope)
    (f : DVASection1HarassmentFacts)
    (h : DVASection1HarassmentQualifiesUnder scope f)
    (hRoute : f.mechanism =
      .followingWatchingStalkingPursuingAccosting ∨
      f.mechanism = .loiteringNearRelevantPlace) :
    f.paragraphAConductIsUnreasonable := by
  rcases hRoute with hFollowing | hLoitering
  · simp [DVASection1HarassmentQualifiesUnder, hFollowing] at h
    exact h.2.1
  · simp [DVASection1HarassmentQualifiesUnder, hLoitering] at h
    exact h.2.2.1

theorem dva_s1_harassment_tracking_requires_absence_of_consent
    (f : DVASection1HarassmentFacts)
    (h : DVASection1HarassmentQualifies f) :
    f.mechanism = .nonConsensualMonitoringOrTracking →
      ¬ f.complainantConsentedToMonitoringOrTracking := by
  intro hRoute
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,hRoute] at h
  exact h.2.2

theorem dva_s1_harassment_entry_requires_no_permission
    (f : DVASection1HarassmentFacts)
    (h : DVASection1HarassmentQualifies f)
    (hRoute : f.mechanism = .unauthorisedEntryIntoExclusiveArea) :
    f.entryWithoutComplainantPermission := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,hRoute] at h
  exact h.2.2

theorem dva_s1_harassment_property_interference_is_unreasonable
    (f : DVASection1HarassmentFacts)
    (h : DVASection1HarassmentQualifies f)
    (hRoute : f.mechanism = .unreasonableInterferenceWithProperty) :
    f.propertyInterferenceIsUnreasonable := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,hRoute] at h
  exact h.2.2.2

example : ¬ DVASection1HarassmentCommunicationEvidence.QualifiesFor
    { identity := 52
      communicationClass := .electronicCommunication
        (harassmentElectronicCommunicationFixture 51)
      event := .electronicDisclosureToComplainant }
    .electronicDisclosureToComplainant := by
  simp [DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .repeatedElectronicServiceContact
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      repeatedElectronicServiceContactOccurred := True
      contactByDVAElectronicCommunicationsService := True
      conversationEnsued := False
      informationWasConveyed := False } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .repeatedElectronicServiceContact
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      repeatedElectronicServiceContactOccurred := False
      contactByDVAElectronicCommunicationsService := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : DVASection1HarassmentQualifies
    { mechanism := .followingWatchingStalkingPursuingAccosting
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      paragraphAConductIsUnreasonable := True
      paragraphABeliefOfHarmOrPropertyDamage := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentTargetLinked]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .followingWatchingStalkingPursuingAccosting
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      paragraphAConductIsUnreasonable := False
      paragraphABeliefOfHarmOrPropertyDamage := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentTargetLinked]

example : DVASection1HarassmentQualifiesUnder
    .loiteringOnly
    { mechanism := .followingWatchingStalkingPursuingAccosting
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      paragraphAConductIsUnreasonable := True
      paragraphABeliefOfHarmOrPropertyDamage := False } := by
  simp [DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentTargetLinked]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .loiteringNearRelevantPlace
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      relevantPlace := some .workplace
      paragraphAConductIsUnreasonable := True
      paragraphABeliefOfHarmOrPropertyDamage := False } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentTargetLinked]

example : DVASection1HarassmentQualifies
    { mechanism := .nonConsensualMonitoringOrTracking
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      monitoringOrTrackingOfMovementsActivitiesOrAssociations := True
      complainantConsentedToMonitoringOrTracking := False } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .nonConsensualMonitoringOrTracking
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      monitoringOrTrackingOfMovementsActivitiesOrAssociations := True
      complainantConsentedToMonitoringOrTracking := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : DVASection1HarassmentQualifies
    { mechanism := .unauthorisedEntryIntoExclusiveArea
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      entryIntoOtherPropertyOfComplainant := True
      entryWithoutComplainantPermission := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .unauthorisedEntryIntoExclusiveArea
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      entryIntoExclusivePartOfJointResidence := True
      entryWithoutComplainantPermission := False } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : DVASection1HarassmentQualifies
    { mechanism := .unreasonableInterferenceWithProperty
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      interferenceWithPropertyOccurred := True
      propertyExclusivelyUsedByOrInPossessionOfComplainant := True
      propertyInterferenceIsUnreasonable := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .unreasonableInterferenceWithProperty
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      interferenceWithPropertyOccurred := True
      propertyExclusivelyUsedByOrInPossessionOfComplainant := False
      propertyInterferenceIsUnreasonable := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : DVASection1HarassmentQualifies
    { mechanism := .unauthorisedAccessToCommunication
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationEvidence := some {
        identity := 41
        communicationClass := .communication .text True
        event := .unauthorisedAccessToCommunication }
      communicationEventIdentity := some 41 } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .unauthorisedAccessToCommunication
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationEvidence := some {
        identity := 41
        communicationClass := .communication .text True
        event := .unauthorisedAccessToCommunication }
      communicationEventIdentity := some 42 } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1HarassmentCommunicationEvidence.QualifiesFor
    { identity := 41
      communicationClass := .communication .text True
      event := .unauthorisedAccessToCommunication }
    .unauthorisedAccessToElectronicCommunication := by
  simp [DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationToComplainant
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationDisclosedToOrReceivedByComplainant := True
      communicationEvidence := some {
        identity := 51
        communicationClass := .electronicCommunication (harassmentElectronicCommunicationFixture 51)
        event := .electronicDisclosureToComplainant }
      communicationEventIdentity := some 51
      disclosureEffect := some .inspiresBeliefOfHarmOrPropertyDamage } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationMadeAvailableToAnother
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      communicationEvidence := some {
        identity := 61
        communicationClass := .communication .photo True
        event := .communicationMadeAvailableToAnotherPerson }
      communicationEventIdentity := some 61
      disclosureEffect := some .containsInformationOfPrivateNature } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationMadeAvailableToAnother
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      communicationEvidence := some {
        identity := 61
        communicationClass := .communication .photo True
        event := .communicationMadeAvailableToAnotherPerson }
      communicationEventIdentity := some 62
      disclosureEffect := some .containsInformationOfPrivateNature } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]


example : DVASection1HarassmentQualifies
    { mechanism := .loiteringNearRelevantPlace
      complainantIdentity := 1
      targetIdentity := 2
      target := .relatedPerson
      relatedPersonEvidence := some {
        complainantIdentity := 1
        relatedPersonIdentity := 2
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      relevantPlace := some .residence
      paragraphAConductIsUnreasonable := True
      paragraphABeliefOfHarmOrPropertyDamage := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentTargetLinked,
    DVASection1RelatedPersonEstablished]

example : DVASection1HarassmentQualifies
    { mechanism := .repeatedSendingOrDeliveryOrPlacement
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      repeatedSendingOrDeliveryOfPackagesOrOtherObjects := True } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]

example : DVASection1HarassmentQualifies
    { mechanism := .repeatedSendingOrDeliveryOrPlacement
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      repeatedSendingOrDeliveryOfCommunication := True
      communicationEvidence := some {
        identity := 71
        communicationClass := .communication .letter True
        event := .repeatedSendingOrDeliveryOfCommunication }
      communicationEventIdentity := some 71 } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .unauthorisedAccessToCommunication
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationEvidence := some {
        identity := 81
        communicationClass := .electronicCommunication (harassmentElectronicCommunicationFixture 81)
        event := .unauthorisedAccessToElectronicCommunication }
      communicationEventIdentity := some 81 } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationToComplainant
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationDisclosedToOrReceivedByComplainant := True
      communicationEvidence := some {
        identity := 91
        communicationClass := .communication .audioRecording True
        event := .communicationReceivedByComplainant }
      communicationEventIdentity := some 91
      disclosureEffect := some .violatesOrOffendsSexualIntegrityOrDignity } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationMadeAvailableToAnother
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      communicationEvidence := some {
        identity := 101
        communicationClass := .electronicCommunication (harassmentElectronicCommunicationFixture 101)
        event := .electronicDisclosureToAnotherPerson }
      communicationEventIdentity := some 101
      disclosureEffect := some .abusiveDegradingOffensiveOrHumiliating } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]



/-! Cross-layer regressions for the section 1 disclosure alternatives.
These examples exercise the storage and link routes through the electronic-
communication definition and into the two harassment communication branches,
rather than testing the disclosure type in isolation. -/

private def harassmentElectronicCommunicationFixtureWithRoute
    (identity : Nat) (route : DVASection1DisclosureRoute) :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := identity
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := identity
        serviceFacts :=
          { serviceIdentity := identity + 1000
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := route } }

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationToComplainant
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationDisclosedToOrReceivedByComplainant := True
      communicationEvidence := some {
        identity := 111
        communicationClass := .electronicCommunication
          (harassmentElectronicCommunicationFixtureWithRoute 111
            (.storedOnNetwork
              { networkIdentity := 211, route := .computerSystem }
              False False True))
        event := .electronicDisclosureToComplainant }
      communicationEventIdentity := some 111
      disclosureEffect := some .abusiveDegradingOffensiveOrHumiliating } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixtureWithRoute,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationMadeAvailableToAnother
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      communicationEvidence := some {
        identity := 121
        communicationClass := .electronicCommunication
          (harassmentElectronicCommunicationFixtureWithRoute 121
            (.linkToStoredCommunication 2 3 .otherwiseMadeAvailable 121
              { networkIdentity := 221, route := .computerSystem }
              False True False))
        event := .electronicDisclosureToAnotherPerson }
      communicationEventIdentity := some 121
      disclosureEffect := some .containsInformationOfPrivateNature } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixtureWithRoute,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1HarassmentQualifies
    { mechanism := .abusiveCommunicationMadeAvailableToAnother
      complainantIdentity := 1
      targetIdentity := 1
      target := .complainant
      communicationMadeAvailableToAnotherPersonConcerningComplainant := True
      communicationEvidence := some {
        identity := 131
        communicationClass := .electronicCommunication
          (harassmentElectronicCommunicationFixtureWithRoute 131
            (.linkToStoredCommunication 2 3 .sent 999
              { networkIdentity := 231, route := .computerSystem }
              True False False))
        event := .electronicDisclosureToAnotherPerson }
      communicationEventIdentity := some 131
      disclosureEffect := some .containsInformationOfPrivateNature } := by
  simp [DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted,
    DVASection1HarassmentCommunicationEvidenceLinked,
    DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixtureWithRoute,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬
    (DVASection1HarassmentCommunicationEvidence.QualifiesFor
      { identity := 41
        communicationClass :=
          .electronicCommunication (harassmentElectronicCommunicationFixture 41)
        event := .repeatedSendingOrDeliveryOfCommunication }
      .repeatedSendingOrDeliveryOfCommunication) := by
  simp [DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬
    (DVASection1HarassmentCommunicationEvidence.QualifiesFor
      { identity := 41
        communicationClass := .communication .text True
        event := .unauthorisedAccessToElectronicCommunication }
      .unauthorisedAccessToElectronicCommunication) := by
  simp [DVASection1HarassmentCommunicationEvidence.QualifiesFor]

example : ¬
    (DVASection1HarassmentCommunicationEvidence.QualifiesFor
      { identity := 41
        communicationClass :=
          .electronicCommunication (harassmentElectronicCommunicationFixture 41)
        event := .communicationReceivedByComplainant }
      .communicationReceivedByComplainant) := by
  simp [DVASection1HarassmentCommunicationEvidence.QualifiesFor,
    harassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]


example : DVASection1OriginalHarassmentQualifies
    { complainantIdentity := 1
      patternOfConduct := True
      inducesFearOfHarmToComplainant := True
      illustrativeEvidence := none } := by
  simp [DVASection1OriginalHarassmentQualifies]

example : ¬ DVASection1OriginalHarassmentQualifies
    { complainantIdentity := 1
      patternOfConduct := False
      inducesFearOfHarmToComplainant := True
      illustrativeEvidence := none } := by
  simp [DVASection1OriginalHarassmentQualifies]

example : ¬ DVASection1OriginalHarassmentQualifies
    { complainantIdentity := 1
      patternOfConduct := True
      inducesFearOfHarmToComplainant := False
      illustrativeEvidence := none } := by
  simp [DVASection1OriginalHarassmentQualifies]

example : DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedlyWatching 1 .residence True) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : ¬ DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedlyWatching 1 .residence False) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : DVASection1OriginalHarassmentIllustrationQualifies 1
    (.loiteringNearPlace 1 .workplace) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedTelephoneCalls 1 True False False) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : ¬ DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedTelephoneCalls 1 False True True) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedSendingDeliveringOrCausingDelivery 1 .electronicMail True) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

example : ¬ DVASection1OriginalHarassmentIllustrationQualifies 1
    (.repeatedSendingDeliveringOrCausingDelivery 2 .package True) := by
  unfold DVASection1OriginalHarassmentIllustrationQualifies
  decide

end DomesticViolenceAct
