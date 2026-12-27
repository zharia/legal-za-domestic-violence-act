import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communication

This module formalises only the DVA's own definition. It preserves the
open-ended "in any form" / "includes without limitation" language, the
enumerated representations, the picture descriptors, combinations/parts,
and disclosure by means of a DVA electronic communications service. The
service is a DVA-internal dependency and is identity-bound for later
connection to the separate DVA service definition. No Electronic
Communications Act content is imported.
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
  /-- DVA wording: disclosed by means of an electronic communications service.
  This is an internal DVA dependency, not an imported external-service test. -/
  disclosedByMeansOfDVAElectronicCommunicationsService : Prop
  serviceIdentity : Nat

def DVASection1ElectronicCommunicationQualifies
    (f : DVASection1ElectronicCommunicationFacts) : Prop :=
  f.representsInformation ∧
    f.disclosedByMeansOfDVAElectronicCommunicationsService

theorem dva_s1_electronic_communication_requires_information_representation
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.representsInformation :=
  h.1

theorem dva_s1_electronic_communication_requires_DVA_service_disclosure
    (f : DVASection1ElectronicCommunicationFacts)
    (h : DVASection1ElectronicCommunicationQualifies f) :
    f.disclosedByMeansOfDVAElectronicCommunicationsService :=
  h.2

theorem dva_s1_electronic_communication_service_identity_is_retained
    (f : DVASection1ElectronicCommunicationFacts) :
    f.serviceIdentity = f.serviceIdentity :=
  rfl

example : DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 1
      representationKind := .voice
      representsInformation := True
      disclosedByMeansOfDVAElectronicCommunicationsService := True
      serviceIdentity := 100 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 2
      representationKind := .picture .simulated
      representsInformation := True
      disclosedByMeansOfDVAElectronicCommunicationsService := True
      serviceIdentity := 101 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 3
      representationKind := .combinationOrPart
      representsInformation := True
      disclosedByMeansOfDVAElectronicCommunicationsService := True
      serviceIdentity := 102 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

example : DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 4
      representationKind := .otherElectronicRepresentation
      representsInformation := True
      disclosedByMeansOfDVAElectronicCommunicationsService := True
      serviceIdentity := 103 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 5
      representationKind := .data
      representsInformation := False
      disclosedByMeansOfDVAElectronicCommunicationsService := True
      serviceIdentity := 104 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

example : ¬ DVASection1ElectronicCommunicationQualifies
    { communicationIdentity := 6
      representationKind := .text
      representsInformation := True
      disclosedByMeansOfDVAElectronicCommunicationsService := False
      serviceIdentity := 105 } := by
  simp [DVASection1ElectronicCommunicationQualifies]

end DomesticViolenceAct
