import DVAActOnly.ElectronicService

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communication

This module formalises only the DVA's own definition. It preserves the
open-ended "in any form" / "includes without limitation" language, the
enumerated representations, the picture descriptors, combinations/parts,
and disclosure by means of a DVA electronic communications service. The
service is a DVA-internal dependency. No Electronic Communications Act
content is imported.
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

/-- Typed evidence that a particular communication was disclosed by means of
a particular service. These tokens join the statutory relation; they do not
assert that the DVA's separate "identity number" definition is a person ID. -/
structure DVASection1ElectronicCommunicationDisclosureFacts where
  communicationIdentity : Nat
  serviceIdentity : Nat
  disclosedByMeansOfService : Prop

structure DVASection1ElectronicCommunicationFacts where
  communicationIdentity : Nat
  representationKind : DVASection1ElectronicRepresentationKind
  /-- DVA wording: electronic representations of information in any form. -/
  representsInformation : Prop
  serviceFacts : DVASection1ElectronicCommunicationsServiceFacts
  disclosureFacts : DVASection1ElectronicCommunicationDisclosureFacts

def DVASection1ElectronicCommunicationQualifies
    (f : DVASection1ElectronicCommunicationFacts) : Prop :=
  f.representsInformation ∧
  DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts ∧
  f.disclosureFacts.communicationIdentity = f.communicationIdentity ∧
  f.disclosureFacts.serviceIdentity = f.serviceFacts.serviceIdentity ∧
  f.disclosureFacts.disclosedByMeansOfService

theorem dva_s1_electronic_communication_requires_information_representation
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.representsInformation :=
  h.1

theorem dva_s1_electronic_communication_requires_DVA_service_disclosure
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts :=
  h.2.1

theorem dva_s1_electronic_communication_requires_same_communication_and_service
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.disclosureFacts.communicationIdentity = f.communicationIdentity ∧
    f.disclosureFacts.serviceIdentity = f.serviceFacts.serviceIdentity :=
  ⟨h.2.2.1, h.2.2.2.1⟩

private def electronicServiceFixture (identity : Nat) :
    DVASection1ElectronicCommunicationsServiceFacts :=
  { serviceIdentity := identity
    whollyConsistsOfConveyance := True
    mainlyConsistsOfConveyance := False
    conveyanceByAnyMeans := True
    conveysElectronicCommunication := True
    overElectronicCommunicationNetwork := True
    isBroadcastingServiceUnderReferencedDefinition := False }

private def electronicDisclosureFixture
    (communicationIdentity serviceIdentity : Nat) (disclosure : Prop) :
    DVASection1ElectronicCommunicationDisclosureFacts :=
  { communicationIdentity := communicationIdentity
    serviceIdentity := serviceIdentity
    disclosedByMeansOfService := disclosure }

private def electronicCommunicationFixture
    (communicationIdentity serviceIdentity : Nat)
    (represents disclosure : Prop) :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := communicationIdentity
    representationKind := .voice
    representsInformation := represents
    serviceFacts := electronicServiceFixture serviceIdentity
    disclosureFacts :=
      electronicDisclosureFixture communicationIdentity serviceIdentity disclosure }

example : DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 1 100 True True) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 2 101 True True) with
      representationKind := .picture .simulated } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 3 102 True True) with
      representationKind := .combinationOrPart } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 4 103 True True) with
      representationKind := .otherElectronicRepresentation } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 5 104 False True) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    (electronicCommunicationFixture 6 105 True False) := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 7 106 True True) with
      disclosureFacts := electronicDisclosureFixture 99 106 True } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    { (electronicCommunicationFixture 8 107 True True) with
      disclosureFacts := electronicDisclosureFixture 8 999 True } := by
  simp [DVASection1ElectronicCommunicationQualifies,
    electronicCommunicationFixture,electronicDisclosureFixture,electronicServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies]

end DomesticViolenceAct
