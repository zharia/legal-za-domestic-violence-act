import DVAActOnly.ElectronicIdentityNumber
import DVAActOnly.ElectronicCommunication
import DVAActOnly.ElectronicServiceProvider
import DVAActOnly.Complainant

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

/-- Section 5B(1) gateway: a section 4 protection-order application,
an electronic communication used to commit domestic violence, necessity to
determine whether it was disclosed by the respondent, and a DVA-defined
provider believed able to furnish the particulars. -/
structure DVASection5BDirectionGatewayFacts where
  section4ProtectionOrderApplicationMade : Prop
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  communicationFacts : DVASection1ElectronicCommunicationFacts
  communicationUsedToCommitDomesticViolence : Prop
  necessaryToDetermineWhetherDisclosedByRespondent : Prop
  directedProviderFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  directedProviderBelievedAbleToFurnishParticulars : Prop

def DVASection5BDirectionGatewayQualifies
    (f : DVASection5BDirectionGatewayFacts) : Prop :=
  f.section4ProtectionOrderApplicationMade ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  DVASection1ElectronicCommunicationQualifies f.communicationFacts ∧
  f.communicationUsedToCommitDomesticViolence ∧
  f.necessaryToDetermineWhetherDisclosedByRespondent ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.directedProviderFacts ∧
  f.directedProviderBelievedAbleToFurnishParticulars

theorem dva_s5b_gateway_requires_DVA_defined_complainant
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  ⟨h.2.1,h.2.2.1⟩

theorem dva_s5b_gateway_requires_section4_application
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    f.section4ProtectionOrderApplicationMade :=
  h.1

theorem dva_s5b_gateway_requires_communication_used_to_commit_domestic_violence
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    f.communicationUsedToCommitDomesticViolence :=
  h.2.2.2.2.1

theorem dva_s5b_gateway_requires_necessity_to_determine_disclosure_by_respondent
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    f.necessaryToDetermineWhetherDisclosedByRespondent :=
  h.2.2.2.2.2.1

theorem dva_s5b_gateway_requires_DVA_service_provider
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      f.directedProviderFacts := by
  unfold DVASection5BDirectionGatewayQualifies at h
  exact h.2.2.2.2.2.2.1

theorem dva_s5b_gateway_requires_provider_believed_able
    (f : DVASection5BDirectionGatewayFacts)
    (h : DVASection5BDirectionGatewayQualifies f) :
    f.directedProviderBelievedAbleToFurnishParticulars := by
  unfold DVASection5BDirectionGatewayQualifies at h
  exact h.2.2.2.2.2.2.2

structure DVASection5BDirectedParticularsFacts where
  directionGateway : DVASection5BDirectionGatewayFacts
  /-- Identity of the s 5B(1)(b) direction carrying these particulars. -/
  directionIdentity : Nat
  /-- Identity of the particulars record furnished in response to the direction. -/
  informationIdentity : Nat
  originatingIdentityNumber : DVASection1ElectronicCommunicationsIdentityNumberFacts
  /-- The communication event to which the requested origin label belongs.
  Section 5B(1)(b)(i) asks for the identity number from where this particular
  electronic communication originated; it must not float independently
  of the communication in the direction gateway. -/
  originatingIdentityNumberCommunicationIdentity : Nat
  assignedPerson : DVASection5BAssignedPersonFacts
  complainantIdentityNumber : DVASection5BComplainantIdentityNumberFacts
  /-- The communication event to which the complainant's destination label
  belongs; it must be the same communication carried by the direction gateway. -/
  complainantDestinationIdentityNumberCommunicationIdentity : Nat
  /-- Any information indicating whether transmission from the assigned
  person's number to the complainant's number did or did not occur. -/
  transmissionIndication : Option DVASection5BTransmissionIndication
  transmissionInformationUnavailableInRecords : Prop
  /-- True when the provider has information available that may assist
  identification of the discloser. -/
  discloserIdentificationInformationAvailable : Prop
  /-- Available information that may assist identification of the discloser. -/
  informationToIdentifyDiscloser : List String
  /-- Available information that may assist identification of the service
  provider serving the person who disclosed the communication. -/
  discloserServiceProviderIdentificationInformationAvailable : Prop
  informationToIdentifyDiscloserServiceProvider : List String
  /-- True when information is available that may assist identification of
  the provider whose service hosted or was/is used to disclose the communication. -/
  hostingOrDisclosureProviderInformationAvailable : Prop
  /-- Available information that may assist identification of the provider
  whose service hosted or was/is used to disclose the communication. -/
  hostingOrDisclosureProviderClues : List DVASection5BHostingOrDisclosureProviderClue
  capabilityAssessment : Option DVASection5BCapabilityAssessment

/-- A non-empty list containing only empty strings is not available identifying
information. This accepts a useful entry even if the source record also
contains empty placeholders. -/
@[simp] def DVASection5BHasNonEmptyInformation (information : List String) : Prop :=
  ∃ item, item ∈ information ∧ item ≠ ""

def DVASection5BDirectedParticularsQualify
    (f : DVASection5BDirectedParticularsFacts) : Prop :=
  DVASection5BDirectionGatewayQualifies f.directionGateway ∧
  f.originatingIdentityNumber.role = .origin ∧
  f.originatingIdentityNumberCommunicationIdentity =
    f.directionGateway.communicationFacts.communicationIdentity ∧
  f.assignedPerson.assignedTechnicalIdentityLabel =
    f.originatingIdentityNumber.technicalIdentificationLabel ∧
  f.complainantIdentityNumber.technicalIdentityNumber.role = .destination ∧
  f.complainantIdentityNumber.complainantIdentity = f.directionGateway.complainantIdentity ∧
  f.complainantDestinationIdentityNumberCommunicationIdentity =
    f.directionGateway.communicationFacts.communicationIdentity ∧
  f.originatingIdentityNumber.technicalIdentificationLabel ≠ "" ∧
  f.assignedPerson.name ≠ "" ∧
  f.assignedPerson.surname ≠ "" ∧
  f.assignedPerson.identityNumber ≠ "" ∧
  f.assignedPerson.address ≠ "" ∧
  f.complainantIdentityNumber.technicalIdentityNumber.technicalIdentificationLabel ≠ "" ∧
  (f.transmissionInformationUnavailableInRecords ↔ f.transmissionIndication.isNone) ∧
  (f.discloserIdentificationInformationAvailable ↔
    DVASection5BHasNonEmptyInformation f.informationToIdentifyDiscloser) ∧
  (f.discloserServiceProviderIdentificationInformationAvailable ↔
    DVASection5BHasNonEmptyInformation
      f.informationToIdentifyDiscloserServiceProvider) ∧
  (f.hostingOrDisclosureProviderInformationAvailable ↔
    DVASection5BHasNonEmptyInformation
      (f.hostingOrDisclosureProviderClues.map
        (fun clue => clue.information))) ∧
  f.capabilityAssessment.isSome

theorem dva_s5b_particulars_require_DVA_service_provider
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      f.directionGateway.directedProviderFacts :=
  dva_s5b_gateway_requires_DVA_service_provider f.directionGateway h.1

theorem dva_s5b_particulars_require_provider_believed_able
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.directionGateway.directedProviderBelievedAbleToFurnishParticulars :=
  dva_s5b_gateway_requires_provider_believed_able f.directionGateway h.1

theorem dva_s5b_particulars_bind_origin_number_to_assigned_person
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.originatingIdentityNumber.role = .origin ∧
    f.assignedPerson.assignedTechnicalIdentityLabel =
      f.originatingIdentityNumber.technicalIdentificationLabel :=
  ⟨h.2.1,h.2.2.2.1⟩

theorem dva_s5b_particulars_bind_origin_number_to_disclosed_communication
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.originatingIdentityNumberCommunicationIdentity =
      f.directionGateway.communicationFacts.communicationIdentity :=
  h.2.2.1

theorem dva_s5b_particulars_require_complainant_destination_number
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.complainantIdentityNumber.technicalIdentityNumber.role = .destination :=
  h.2.2.2.2.1

theorem dva_s5b_particulars_bind_complainant_identity_number
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.complainantIdentityNumber.complainantIdentity =
      f.directionGateway.complainantIdentity :=
  h.2.2.2.2.2.1

theorem dva_s5b_particulars_bind_complainant_destination_number_to_same_communication
    (f : DVASection5BDirectedParticularsFacts)
    (h : DVASection5BDirectedParticularsQualify f) :
    f.complainantDestinationIdentityNumberCommunicationIdentity =
      f.directionGateway.communicationFacts.communicationIdentity :=
  h.2.2.2.2.2.2.1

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

private def s5bComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 40
    respondentIdentity := 50
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 40
      respondentIdentity := 50
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 40
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 40
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

def dvaSection5BParticularsTestFixture :
    DVASection5BDirectedParticularsFacts :=
  { directionGateway :=
      { section4ProtectionOrderApplicationMade := True
        complainantIdentity := 40
        complainantEvidence := s5bComplainantEvidence
        communicationFacts := s5bCommunicationFixture
        communicationUsedToCommitDomesticViolence := True
        necessaryToDetermineWhetherDisclosedByRespondent := True
        directedProviderFacts := s5bProviderFixture
        directedProviderBelievedAbleToFurnishParticulars := True }
    directionIdentity := 80
    informationIdentity := 90
    originatingIdentityNumber := { technicalIdentificationLabel := "origin-77", role := .origin }
    originatingIdentityNumberCommunicationIdentity := 20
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
    complainantDestinationIdentityNumberCommunicationIdentity := 20
    transmissionIndication := some .sentFromAssignedNumberToComplainantNumber
    transmissionInformationUnavailableInRecords := False
    discloserIdentificationInformationAvailable := False
    informationToIdentifyDiscloser := []
    discloserServiceProviderIdentificationInformationAvailable := False
    informationToIdentifyDiscloserServiceProvider := []
    hostingOrDisclosureProviderInformationAvailable := True
    hostingOrDisclosureProviderClues :=
      [ { use := .usedToHostCommunication, information := "host clue" }
      , { use := .previouslyUsedToDiscloseCommunication, information := "prior disclosure clue" } ]
    capabilityAssessment := some
      { canRemoveCommunication := true
        canRemoveLink := false
        canDisableCommunicationAccess := true
        canDisableLinkAccess := false } }

private abbrev s5bParticularsFixture := dvaSection5BParticularsTestFixture

@[simp] theorem dva_s5b_particulars_fixture_complainant_identity :
    dvaSection5BParticularsTestFixture.directionGateway.complainantIdentity = 40 := rfl

@[simp] theorem dva_s5b_particulars_fixture_provider_identity :
    dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts.providerIdentity = 10 := rfl

@[simp] theorem dva_s5b_particulars_fixture_communication_identity :
    dvaSection5BParticularsTestFixture.directionGateway.communicationFacts.communicationIdentity = 20 := rfl


example : DVASection5BDirectedParticularsQualify s5bParticularsFixture := by
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

theorem dva_s5b_particulars_fixture_gateway_qualifies :
    DVASection5BDirectionGatewayQualifies
      dvaSection5BParticularsTestFixture.directionGateway := by
  simp [DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bProviderFixture,s5bCommunicationFixture,
    dvaSection5BParticularsTestFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectionGatewayQualifies
    { s5bParticularsFixture.directionGateway with
      section4ProtectionOrderApplicationMade := False } := by
  simp [DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectionGatewayQualifies
    { s5bParticularsFixture.directionGateway with
      complainantIdentity := 41 } := by
  simp [DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bComplainantEvidence,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectionGatewayQualifies
    { s5bParticularsFixture.directionGateway with
      necessaryToDetermineWhetherDisclosedByRespondent := False } := by
  simp [DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      originatingIdentityNumber :=
        { technicalIdentificationLabel := "origin-77", role := .destination } } := by
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      originatingIdentityNumberCommunicationIdentity := 99 } := by
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      assignedPerson := { s5bParticularsFixture.assignedPerson with
        assignedTechnicalIdentityLabel := "different-origin" } } := by
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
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
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      transmissionIndication := none
      transmissionInformationUnavailableInRecords := True
      discloserIdentificationInformationAvailable := False
      informationToIdentifyDiscloser := []
      discloserServiceProviderIdentificationInformationAvailable := False
      informationToIdentifyDiscloserServiceProvider := []
      hostingOrDisclosureProviderInformationAvailable := False
      hostingOrDisclosureProviderClues := []
      capabilityAssessment := some
        { canRemoveCommunication := false
          canRemoveLink := false
          canDisableCommunicationAccess := false
          canDisableLinkAccess := false } } := by
  simp [DVASection5BDirectedParticularsQualify,DVASection5BDirectionGatewayQualifies,DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,DVASection1DomesticViolenceEvidenceComplainantIdentity,DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,s5bComplainantEvidence,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,
    s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      transmissionIndication := none
      transmissionInformationUnavailableInRecords := False } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserIdentificationInformationAvailable := True
      informationToIdentifyDiscloser := [] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserServiceProviderIdentificationInformationAvailable := True
      informationToIdentifyDiscloserServiceProvider := [] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]


example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      capabilityAssessment := none } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      hostingOrDisclosureProviderInformationAvailable := True
      hostingOrDisclosureProviderClues := [] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      complainantDestinationIdentityNumberCommunicationIdentity := 99 } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BDirectionGatewayQualifies,
    s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,s5bCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies]


example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserIdentificationInformationAvailable := True
      informationToIdentifyDiscloser := [""] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BHasNonEmptyInformation,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserServiceProviderIdentificationInformationAvailable := True
      informationToIdentifyDiscloserServiceProvider := [""] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BHasNonEmptyInformation,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]


example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserIdentificationInformationAvailable := False
      informationToIdentifyDiscloser := ["unreported available information"] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BHasNonEmptyInformation,DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      discloserServiceProviderIdentificationInformationAvailable := False
      informationToIdentifyDiscloserServiceProvider := ["unreported provider information"] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BHasNonEmptyInformation,DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

example : ¬ DVASection5BDirectedParticularsQualify
    { s5bParticularsFixture with
      hostingOrDisclosureProviderInformationAvailable := True
      hostingOrDisclosureProviderClues :=
        [{ use := .usedToHostCommunication, information := "" }] } := by
  simp [DVASection5BDirectedParticularsQualify,
    DVASection5BHasNonEmptyInformation,DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    s5bComplainantEvidence,s5bParticularsFixture,dvaSection5BParticularsTestFixture,s5bProviderFixture,
    s5bCommunicationFixture,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies]

end DomesticViolenceAct
