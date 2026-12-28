import DVAActOnly.ElectronicIdentityNumber
import DVAActOnly.ElectronicCommunication
import DVAActOnly.ElectronicServiceProvider

namespace DomesticViolenceAct

/-!
# DVA section 5B(1)(b): particulars in the provider's affidavit

This module models only the six information classes enumerated in DVA
section 5B(1)(b)(i)-(vi). Prescribed forms and manner are not imported.
The direction is to a DVA-defined electronic communications service provider
believed able to furnish the particulars. The provider directed to respond is
not presumed to be the provider whose service hosted or disclosed the
communication; the Act distinguishes those identification questions.
-/

inductive DVASection5BTransmissionIndication
  | sentFromAssignedNumberToComplainantNumber
  | notSentFromAssignedNumberToComplainantNumber
  deriving DecidableEq, Repr

inductive DVASection5BHostOrDisclosureUse
  | usedToHostCommunication
  | currentlyUsedToDiscloseCommunication
  | previouslyUsedToDiscloseCommunication
  deriving DecidableEq, Repr

structure DVASection5BHostingOrDisclosureProviderClue where
  use : DVASection5BHostOrDisclosureUse
  information : String

structure DVASection5BAssignedPersonFacts where
  personIdentity : Nat
  name : String
  surname : String
  identityNumber : String
  address : String
  assignedTechnicalIdentityLabel : String

structure DVASection5BComplainantIdentityNumberFacts where
  complainantIdentity : Nat
  technicalIdentityNumber : DVASection1ElectronicCommunicationsIdentityNumberFacts

/-- The four yes/no capability assessments expressly listed in s 5B(1)(b)(vi):
remove the communication, remove its link, disable access to the communication,
or disable access to its link. False records an assessment that the provider is
not in a position to perform that action. -/
structure DVASection5BCapabilityAssessment where
  canRemoveCommunication : Bool
  canRemoveLink : Bool
  canDisableCommunicationAccess : Bool
  canDisableLinkAccess : Bool
  deriving DecidableEq, Repr

structure DVASection5BDirectedParticularsFacts where
  directedProviderFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  directedProviderBelievedAbleToFurnishParticulars : Prop
  communicationFacts : DVASection1ElectronicCommunicationFacts
  originatingIdentityNumber : DVASection1ElectronicCommunicationsIdentityNumberFacts
  assignedPerson : DVASection5BAssignedPersonFacts
  complainantIdentityNumber : DVASection5BComplainantIdentityNumberFacts
  /-- Any information indicating whether transmission from the assigned
  person's number to the complainant's number did or did not occur. -/
  transmissionIndication : Option DVASection5BTransmissionIndication
  /-- Available information that may assist identification of the discloser. -/
  informationToIdentifyDiscloser : List String
  /-- Available information that may assist identification of the service
  provider serving the person who disclosed the communication. -/
  informationToIdentifyDiscloser'sServiceProvider : List String
  /-- Available information that may assist identification of the provider
  whose service hosted or was/is used to disclose the communication. -/
  hostingOrDisclosureProviderClues : List DVASection5BHostingOrDisclosureProviderClue
  capabilityAssessment : DVASection5BCapabilityAssessment

def DVASection5BDirectedParticularsQualify
    (f : DVASection5BDirectedParticularsFacts) : Prop :=
  DVASection1ElectronicCommunicationsServiceProviderQualifies
    f.directedProviderFacts ∧
  f.directedProviderBelievedAbleToFurnishParticulars ∧
  DVASection1ElectronicCommunicationQualifies f.communicationFacts ∧
  f.originatingIdentityNumber.role = .origin ∧
  f.assignedPerson.assignedTechnicalIdentityLabel =
    f.originatingIdentityNumber.technicalIdentificationLabel ∧
  f.complainantIdentityNumber.technicalIdentityNumber.role = .destination

theorem dva_s5b_particulars_require_DVA_service_provider
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      f.directedProviderFacts :=
  h.1

theorem dva_s5b_particulars_require_provider_believed_able
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.directedProviderBelievedAbleToFurnishParticulars :=
  h.2.1

theorem dva_s5b_particulars_bind_origin_number_to_assigned_person
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.originatingIdentityNumber.role = .origin ∧
    f.assignedPerson.assignedTechnicalIdentityLabel =
      f.originatingIdentityNumber.technicalIdentificationLabel :=
  ⟨h.2.2.2.1,h.2.2.2.2.1⟩

theorem dva_s5b_particulars_require_complainant_destination_number
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.complainantIdentityNumber.technicalIdentityNumber.role = .destination :=
  h.2.2.2.2.2

private def s5bProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 10
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 11
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5bCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 20
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 20
        serviceFacts :=
          { serviceIdentity := 21
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 22 .intendedRecipient } }

private def s5bParticularsFixture :
    DVASection5BDirectedParticularsFacts :=
  { directedProviderFacts := s5bProviderFixture
    directedProviderBelievedAbleToFurnishParticulars := True
    communicationFacts := s5bCommunicationFixture
    originatingIdentityNumber := { technicalIdentificationLabel := "origin-77", role := .origin }
    assignedPerson :=
      { personIdentity := 30
        name := "Example"
        surname := "Person"
        identityNumber := "ID-30"
        address := "Example address"
        assignedTechnicalIdentityLabel := "origin-77" }
    complainantIdentityNumber :=
      { complainantIdentity := 40
        technicalIdentityNumber :=
          { technicalIdentificationLabel := "destination-88", role := .destination } }
    transmissionIndication := some .sentFromAssignedNumberToComplainantNumber
    informationToIdentifyDiscloser := []
    informationToIdentifyDiscloser'sServiceProvider := []
    hostingOrDisclosureProviderClues :=
      [ { use := .usedToHostCommunication, information := "host clue" }
      , { use := .previouslyUsedToDiscloseCommunication, information := "prior disclosure clue" } ]
    capabilityAssessment :=
      { canRemoveCommunication := true
        canRemoveLink := false
        canDisableCommunicationAccess := true
        canDisableLinkAccess := false } }

example : DVASection5BDirectedParticularsQualify s5bParticularsFixture := by
  simp [DVASection5BDirectedParticularsQualify,s5bParticularsFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      originatingIdentityNumber :=
        { technicalIdentificationLabel := "origin-77", role := .destination } } := by
  simp [DVASection5BDirectedParticularsQualify,s5bParticularsFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      assignedPerson := { s5bParticularsFixture.assignedPerson with
        assignedTechnicalIdentityLabel := "different-origin" } } := by
  simp [DVASection5BDirectedParticularsQualify,s5bParticularsFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      complainantIdentityNumber :=
        { complainantIdentity := 40
          technicalIdentityNumber :=
            { technicalIdentificationLabel := "destination-88", role := .origin } } } := by
  simp [DVASection5BDirectedParticularsQualify,s5bParticularsFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      transmissionIndication := none
      informationToIdentifyDiscloser := []
      informationToIdentifyDiscloser'sServiceProvider := []
      hostingOrDisclosureProviderClues := []
      capabilityAssessment :=
        { canRemoveCommunication := false
          canRemoveLink := false
          canDisableCommunicationAccess := false
          canDisableLinkAccess := false } } := by
  simp [DVASection5BDirectedParticularsQualify,s5bParticularsFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

end DomesticViolenceAct
