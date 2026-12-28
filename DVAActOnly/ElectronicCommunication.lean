import DVAActOnly.DiscloseByMeansOfElectronicCommunicationsService

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communication

This module preserves the open-ended "in any form" / "includes without
limitation" language, the enumerated representations, the picture
descriptors, combinations/parts, and the statutory disclosure requirement.
The disclosure event is typed by the separate DVA definition of "disclose by
means of an electronic communications service"; its three routes and the
service/network identity joins are not opaque booleans.
-/

inductive DVASection1PictureNature
  | real
  | simulated
  | manipulated
  deriving DecidableEq, Repr

inductive DVASection1ElectronicRepresentationKind
  | voice
  | sound
  | data
  | text
  | video
  | animation
  | visualImage
  | movingImage
  | picture (nature : DVASection1PictureNature)
  | combinationOrPart
  | otherElectronicRepresentation
  deriving DecidableEq, Repr

def dvaSection1ElectronicRepresentationExamples :
    List DVASection1ElectronicRepresentationKind :=
  [ .voice, .sound, .data, .text, .video, .animation
  , .visualImage, .movingImage
  , .picture .real, .picture .simulated, .picture .manipulated
  , .combinationOrPart, .otherElectronicRepresentation ]

theorem dva_s1_electronic_communication_has_thirteen_explicit_or_open_forms :
    dvaSection1ElectronicRepresentationExamples.length = 13 := by decide

structure DVASection1ElectronicCommunicationFacts where
  communicationIdentity : Nat
  representationKind : DVASection1ElectronicRepresentationKind
  /-- DVA wording: electronic representations of information in any form. -/
  representsInformation : Prop
  disclosureFacts : DVASection1DisclosureFacts

def DVASection1ElectronicCommunicationQualifies
    (f : DVASection1ElectronicCommunicationFacts) : Prop :=
  f.representsInformation ∧
  DVASection1DisclosureQualifies f.disclosureFacts ∧
  f.disclosureFacts.communicationIdentity = f.communicationIdentity

theorem dva_s1_electronic_communication_requires_information_representation
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.representsInformation :=
  h.1

theorem dva_s1_electronic_communication_requires_qualifying_DVA_disclosure
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    DVASection1DisclosureQualifies f.disclosureFacts :=
  h.2.1

theorem dva_s1_electronic_communication_requires_same_disclosed_communication
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.disclosureFacts.communicationIdentity = f.communicationIdentity :=
  h.2.2

private def electronicServiceFixture (identity : Nat) :
    DVASection1ElectronicCommunicationsServiceFacts :=
  { serviceIdentity := identity
    whollyConsistsOfConveyance := True
    mainlyConsistsOfConveyance := False
    conveyanceByAnyMeans := True
    conveysElectronicCommunication := True
    overElectronicCommunicationNetwork := True
    isBroadcastingServiceUnderReferencedDefinition := False }

private def electronicNetworkFixture (identity : Nat) :
    DVASection1ElectronicCommunicationsNetworkFacts :=
  { networkIdentity := identity, route := .computerSystem }

private def electronicCommunicationFixture
    (communicationIdentity serviceIdentity : Nat)
    (represents : Prop) (route : DVASection1DisclosureRoute) :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := communicationIdentity
    representationKind := .voice
    representsInformation := represents
    disclosureFacts :=
      { communicationIdentity := communicationIdentity
        serviceFacts := electronicServiceFixture serviceIdentity
        route := route } }

example : DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 1 100 True
      (.sentToPerson 200 .intendedRecipient)) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 2 101 True
        (.sentToPerson 201 .anyOtherPerson)) with
      representationKind := .picture .simulated } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 3 102 True
        (.storedOnNetwork (electronicNetworkFixture 202) True False False)) with
      representationKind := .combinationOrPart } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 4 103 True
      (.linkToStoredCommunication 203 303 .otherwiseMadeAvailable 4 (electronicNetworkFixture 203) False True False)) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 5 104 False
      (.sentToPerson 204 .intendedRecipient)) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 6 105 True
      (.storedOnNetwork (electronicNetworkFixture 205) False False False)) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 7 106 True
        (.sentToPerson 207 .intendedRecipient)) with
      disclosureFacts := DVASection1DisclosureFacts.mk 99
        (electronicServiceFixture 106)
        (.sentToPerson 207 .intendedRecipient) } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicServiceFixture,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    electronicNetworkFixture,DVASection1ElectronicCommunicationsNetworkQualifies]

end DomesticViolenceAct
