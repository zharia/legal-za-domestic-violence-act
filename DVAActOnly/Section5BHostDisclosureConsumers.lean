import DVAActOnly.Section5BRemovalOrderLink

namespace DomesticViolenceAct

/-!
# DVA section 5B host/disclosure consumers

This module closes two distinct DVA-internal consumer links:

* s 5B(1)(b)(v): the provider affidavit's available information that may assist
  the court to identify the provider whose service hosted or was/is used to
  disclose the same communication; and
* s 5B(3)(b)(ii)(cc): the served provider's cancellation ground that its own
  service was not used to host OR was not used to disclose that communication.

The candidate provider in s 5B(1)(b)(v) is not forced to be the provider served
with the direction. For s 5B(3)(b)(ii)(cc), by contrast, host/disclosure use
must be assessed against the served applicant provider's own service. The
negative-use branches are provider affidavit assertions, not a judicial
finding that the assertion is true. No external ECA test is imported.
-/

/-- A typed version of one s 5B(1)(b)(v) clue. It carries the same
communication, the candidate provider/service, and (for hosting) the DVA
s 5B(12) facts. -/
structure DVASection5BTypedHostingOrDisclosureProviderClue where
  use : DVASection5BHostOrDisclosureUse
  information : String
  communicationIdentity : Nat
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  hostFacts : Option DVASection5BHostFacts

def DVASection5BTypedHostingOrDisclosureProviderClueQualifies
    (communicationFacts : DVASection1ElectronicCommunicationFacts)
    (clue : DVASection5BTypedHostingOrDisclosureProviderClue) : Prop :=
  clue.information ≠ "" ∧
  clue.communicationIdentity = communicationFacts.communicationIdentity ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies clue.providerFacts ∧
  match clue.use with
  | .usedToHostCommunication =>
      ∃ hostFacts, clue.hostFacts = some hostFacts ∧
        DVASection5BHostQualifies
          communicationFacts.communicationIdentity
          clue.providerFacts.providerIdentity
          clue.providerFacts.serviceFacts.serviceIdentity
          hostFacts
  | .currentlyUsedToDiscloseCommunication =>
      clue.hostFacts = none ∧
        clue.providerFacts.serviceFacts.serviceIdentity =
          communicationFacts.disclosureFacts.serviceFacts.serviceIdentity
  | .previouslyUsedToDiscloseCommunication =>
      clue.hostFacts = none ∧
        clue.providerFacts.serviceFacts.serviceIdentity =
          communicationFacts.disclosureFacts.serviceFacts.serviceIdentity

structure DVASection5BHostDisclosureParticularsLinkFacts where
  directionGateway : DVASection5BDirectionGatewayFacts
  textualClues : List DVASection5BHostingOrDisclosureProviderClue
  typedClues : List DVASection5BTypedHostingOrDisclosureProviderClue

def DVASection5BHostDisclosureParticularsLinked
    (f : DVASection5BHostDisclosureParticularsLinkFacts) : Prop :=
  DVASection5BDirectionGatewayQualifies f.directionGateway ∧
  f.textualClues.map (fun clue => clue.information) =
    f.typedClues.map (fun clue => clue.information) ∧
  f.textualClues.map (fun clue => clue.use) =
    f.typedClues.map (fun clue => clue.use) ∧
  ∀ clue, clue ∈ f.typedClues →
    DVASection5BTypedHostingOrDisclosureProviderClueQualifies
      f.directionGateway.communicationFacts clue

theorem dva_s5b1b5_host_disclosure_clues_bind_same_communication
    (f : DVASection5BHostDisclosureParticularsLinkFacts)
    (h : DVASection5BHostDisclosureParticularsLinked f)
    (clue : DVASection5BTypedHostingOrDisclosureProviderClue)
    (hClue : clue ∈ f.typedClues) :
    clue.communicationIdentity =
      f.directionGateway.communicationFacts.communicationIdentity :=
  (h.2.2.2 clue hClue).2.1

theorem dva_s5b1b5_host_clue_binds_candidate_provider_and_service
    (f : DVASection5BHostDisclosureParticularsLinkFacts)
    (h : DVASection5BHostDisclosureParticularsLinked f)
    (clue : DVASection5BTypedHostingOrDisclosureProviderClue)
    (hostFacts : DVASection5BHostFacts)
    (hClue : clue ∈ f.typedClues)
    (hUse : clue.use = .usedToHostCommunication) :
    hostFacts.hostingProviderIdentity = clue.providerFacts.providerIdentity ∧
      hostFacts.hostingServiceIdentity =
        clue.providerFacts.serviceFacts.serviceIdentity := by
  have hTyped :=
    h.2.2.2 clue hClue
  simp [DVASection5BTypedHostingOrDisclosureProviderClueQualifies,hUse] at hTyped
  rcases hTyped.2.2.2 with ⟨host, hSome, hHost⟩
  have hHost' : hostFacts = host := by
    simpa [hSome] using hSome.symm
  subst hostFacts
  exact ⟨hHost.2.1,hHost.2.2.1⟩

/-- Typed s 5B(3)(b)(ii)(cc) evidence for the served provider's own service.
An absent host/disclosure record is paired with the corresponding provider
affidavit assertion of non-use. A present record must satisfy the DVA's host
definition or the DVA electronic-communication/disclosure route. -/
structure DVASection5BProviderServiceUseStatusFacts where
  directionGateway : DVASection5BDirectionGatewayFacts
  applicationFacts : DVASection5BProviderApplicationFacts
  affidavitIdentity : Nat
  affidavitProviderIdentity : Nat
  affidavitCommunicationIdentity : Nat
  hostFacts : Option DVASection5BHostFacts
  disclosureFacts : Option DVASection1ElectronicCommunicationFacts
  providerAssertsServiceNotUsedToHost : Prop
  providerAssertsServiceNotUsedToDisclose : Prop

def DVASection5BProviderServiceUseStatusLinked
    (f : DVASection5BProviderServiceUseStatusFacts) : Prop :=
  DVASection5BProviderApplicationQualifies f.applicationFacts ∧
  f.applicationFacts.applicationKind = .cancellation ∧
  DVASection5BDirectionGatewayQualifies f.directionGateway ∧
  f.applicationFacts.providerFacts.providerIdentity =
    f.directionGateway.directedProviderFacts.providerIdentity ∧
  0 < f.affidavitIdentity ∧
  f.affidavitProviderIdentity =
    f.applicationFacts.providerFacts.providerIdentity ∧
  f.affidavitCommunicationIdentity =
    f.directionGateway.communicationFacts.communicationIdentity ∧
  (f.hostFacts.isSome = true ↔
    f.applicationFacts.serviceUsedToHostCommunication) ∧
  (f.disclosureFacts.isSome = true ↔
    f.applicationFacts.serviceUsedToDiscloseCommunication) ∧
  (match f.hostFacts with
    | some hostFacts =>
        ¬ f.providerAssertsServiceNotUsedToHost ∧
          DVASection5BHostQualifies
            f.directionGateway.communicationFacts.communicationIdentity
            f.applicationFacts.providerFacts.providerIdentity
            f.applicationFacts.providerFacts.serviceFacts.serviceIdentity
            hostFacts
    | none => f.providerAssertsServiceNotUsedToHost) ∧
  (match f.disclosureFacts with
    | some communicationFacts =>
        ¬ f.providerAssertsServiceNotUsedToDisclose ∧
          DVASection1ElectronicCommunicationQualifies communicationFacts ∧
          communicationFacts.communicationIdentity =
            f.directionGateway.communicationFacts.communicationIdentity ∧
          f.applicationFacts.providerFacts.serviceFacts.serviceIdentity =
            communicationFacts.disclosureFacts.serviceFacts.serviceIdentity
    | none => f.providerAssertsServiceNotUsedToDisclose)

theorem dva_s5b3_cc_cancellation_ground_is_host_or_disclosure_nonuse
    (f : DVASection5BProviderServiceUseStatusFacts)
    (h : DVASection5BProviderServiceUseStatusLinked f) :
    f.hostFacts.isNone ∨ f.disclosureFacts.isNone := by
  rcases h with ⟨hApplication, _, _, _, _, _, _, _, _, _, _⟩
  have hGround :=
    dva_s5b_cancellation_application_requires_enacted_ground
      f.applicationFacts hApplication rfl
  rcases hGround with hOther | hOther | hHost | hDisclose
  · exact False.elim (hOther (by
      rcases h with ⟨_,_,_,_,_,_,_,_,_,hHostFacts,_⟩
      cases f.hostFacts <;> simp_all))
  · exact False.elim (hOther (by
      rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hDisclosureFacts⟩
      cases f.disclosureFacts <;> simp_all))
  · exact Or.inl (by
      rcases h with ⟨_,_,_,_,_,_,_,_,_,hHostFacts,_⟩
      cases f.hostFacts with
      | none => rfl
      | some hostFacts =>
          have hNonUse := hHost
          exact False.elim (hNonUse (by
            rcases hHostFacts with ⟨hNotAsserted,_⟩
            exact hNotAsserted)))
  · exact Or.inr (by
      rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hDisclosureFacts⟩
      cases f.disclosureFacts with
      | none => rfl
      | some disclosureFacts =>
          exact False.elim (hDisclose (by
            rcases hDisclosureFacts with ⟨hNotAsserted,_,_,_⟩
            exact hNotAsserted)))

private def s5bHostDisclosureComplainantEvidence :
    DVASection1ComplainantEvidence :=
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

private def s5bHostDisclosureCommunicationFacts :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 200
    representationKind := .text
    representsInformation := True
    disclosureFacts := {
      communicationIdentity := 200
      serviceFacts := {
        serviceIdentity := 201
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False }
      route := .sentToPerson 22 .intendedRecipient } }

private def s5bHostDisclosureProviderFacts
    (providerIdentity serviceIdentity : Nat) :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := providerIdentity
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts := {
      serviceIdentity := serviceIdentity
      whollyConsistsOfConveyance := True
      mainlyConsistsOfConveyance := False
      conveyanceByAnyMeans := True
      conveysElectronicCommunication := True
      overElectronicCommunicationNetwork := True
      isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5bHostDisclosureGatewayFacts
    (directedProviderFacts : DVASection1ElectronicCommunicationsServiceProviderFacts) :
    DVASection5BDirectionGatewayFacts :=
  { section4ProtectionOrderApplicationMade := True
    complainantIdentity := 40
    complainantEvidence := s5bHostDisclosureComplainantEvidence
    communicationFacts := s5bHostDisclosureCommunicationFacts
    communicationUsedToCommitDomesticViolence := True
    necessaryToDetermineWhetherDisclosedByRespondent := True
    directedProviderFacts := directedProviderFacts
    directedProviderBelievedAbleToFurnishParticulars := True }

private def s5bHostDisclosureHostFacts
    (providerIdentity serviceIdentity : Nat) : DVASection5BHostFacts :=
  { communicationIdentity := 200
    hostingProviderIdentity := providerIdentity
    hostingServiceIdentity := serviceIdentity
    networkFacts := { networkIdentity := 300, route := .computerSystem }
    canBeViewed := True
    canBeCopied := False
    canBeDownloaded := False
    networkUsedToProvideProviderService := True }

private def s5bHostDisclosureProviderFixture :=
  s5bHostDisclosureProviderFacts 10 101

private def s5bHostDisclosureHostProviderFixture :=
  s5bHostDisclosureProviderFacts 40 401

private def s5bHostDisclosureDisclosureProviderFixture :=
  s5bHostDisclosureProviderFacts 30 201

private def s5bHostDisclosureGatewayFixture :=
  s5bHostDisclosureGatewayFacts s5bHostDisclosureProviderFixture

private def s5bHostClueFixture :
    DVASection5BTypedHostingOrDisclosureProviderClue :=
  { use := .usedToHostCommunication
    information := "host-provider clue"
    communicationIdentity := 200
    providerFacts := s5bHostDisclosureHostProviderFixture
    hostFacts := some (s5bHostDisclosureHostFacts 40 401) }

private def s5bDisclosureClueFixture :
    DVASection5BTypedHostingOrDisclosureProviderClue :=
  { use := .currentlyUsedToDiscloseCommunication
    information := "disclosure-provider clue"
    communicationIdentity := 200
    providerFacts := s5bHostDisclosureDisclosureProviderFixture
    hostFacts := none }

example : DVASection5BHostDisclosureParticularsLinked
    { directionGateway := s5bHostDisclosureGatewayFixture
      textualClues := [{ use := .usedToHostCommunication, information := "host-provider clue" }]
      typedClues := [s5bHostClueFixture] } := by
  simp [DVASection5BHostDisclosureParticularsLinked,
    DVASection5BTypedHostingOrDisclosureProviderClueQualifies,
    s5bHostDisclosureGatewayFixture,s5bHostDisclosureGatewayFacts,
    s5bHostDisclosureComplainantEvidence,s5bHostDisclosureCommunicationFacts,
    s5bHostDisclosureProviderFixture,s5bHostDisclosureHostProviderFixture,
    s5bHostDisclosureHostFacts,s5bHostClueFixture,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection5BHostQualifies,DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

example : DVASection5BHostDisclosureParticularsLinked
    { directionGateway := s5bHostDisclosureGatewayFixture
      textualClues := [{ use := .currentlyUsedToDiscloseCommunication, information := "disclosure-provider clue" }]
      typedClues := [s5bDisclosureClueFixture] } := by
  simp [DVASection5BHostDisclosureParticularsLinked,
    DVASection5BTypedHostingOrDisclosureProviderClueQualifies,
    s5bHostDisclosureGatewayFixture,s5bHostDisclosureGatewayFacts,
    s5bHostDisclosureComplainantEvidence,s5bHostDisclosureCommunicationFacts,
    s5bHostDisclosureProviderFixture,s5bHostDisclosureDisclosureProviderFixture,
    s5bDisclosureClueFixture,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BHostDisclosureParticularsLinked
    { directionGateway := s5bHostDisclosureGatewayFixture
      textualClues := [{ use := .usedToHostCommunication, information := "host-provider clue" }]
      typedClues := [{ s5bHostClueFixture with communicationIdentity := 999 }] } := by
  simp [DVASection5BHostDisclosureParticularsLinked,
    DVASection5BTypedHostingOrDisclosureProviderClueQualifies,
    s5bHostDisclosureGatewayFixture,s5bHostDisclosureGatewayFacts,
    s5bHostDisclosureComplainantEvidence,s5bHostDisclosureCommunicationFacts,
    s5bHostDisclosureProviderFixture,s5bHostDisclosureHostProviderFixture,
    s5bHostDisclosureHostFacts,s5bHostClueFixture,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection5BHostQualifies,DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

private def s5bCancellationProviderFixture :=
  s5bHostDisclosureProviderFacts 10 201

private def s5bCancellationGatewayFixture :=
  s5bHostDisclosureGatewayFacts s5bCancellationProviderFixture

private def s5bCancellationApplicationFacts
    (serviceUsedToHostCommunication serviceUsedToDiscloseCommunication : Prop) :
    DVASection5BProviderApplicationFacts :=
  { directionServedOnProvider := True
    directionIdentity := 700
    servedDirectionIdentity := 700
    providerFacts := s5bCancellationProviderFixture
    applicationProviderIdentity := 10
    applicationInPrescribedManner := True
    applicationAffidavitInPrescribedForm := True
    applicationKind := .cancellation
    cannotProvideInformationTimeously := False
    extensionPeriodRequestedInOrdinaryCourtDays := 0
    providesServiceToComplainant := True
    providesServiceToRespondent := True
    requestedInformationAvailableInRecords := True
    serviceUsedToHostCommunication := serviceUsedToHostCommunication
    serviceUsedToDiscloseCommunication := serviceUsedToDiscloseCommunication }

private def s5bCancellationUseFacts
    (serviceUsedToHostCommunication serviceUsedToDiscloseCommunication : Prop)
    (hostFacts : Option DVASection5BHostFacts)
    (disclosureFacts : Option DVASection1ElectronicCommunicationFacts)
    (providerAssertsServiceNotUsedToHost providerAssertsServiceNotUsedToDisclose : Prop) :
    DVASection5BProviderServiceUseStatusFacts :=
  { directionGateway := s5bCancellationGatewayFixture
    applicationFacts := s5bCancellationApplicationFacts
      serviceUsedToHostCommunication serviceUsedToDiscloseCommunication
    affidavitIdentity := 800
    affidavitProviderIdentity := 10
    affidavitCommunicationIdentity := 200
    hostFacts := hostFacts
    disclosureFacts := disclosureFacts
    providerAssertsServiceNotUsedToHost := providerAssertsServiceNotUsedToHost
    providerAssertsServiceNotUsedToDisclose := providerAssertsServiceNotUsedToDisclose }

private def s5bCancellationHostFacts :=
  s5bHostDisclosureHostFacts 10 201

example : DVASection5BProviderServiceUseStatusLinked
    (s5bCancellationUseFacts False True none
      (some s5bHostDisclosureCommunicationFacts) True False) := by
  simp [DVASection5BProviderServiceUseStatusLinked,
    s5bCancellationUseFacts,s5bCancellationGatewayFixture,
    s5bCancellationApplicationFacts,s5bCancellationProviderFixture,
    s5bHostDisclosureGatewayFacts,s5bHostDisclosureComplainantEvidence,
    s5bHostDisclosureCommunicationFacts,s5bHostDisclosureProviderFacts,
    DVASection5BProviderApplicationQualifies,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection5BProviderServiceUseStatusLinked
    (s5bCancellationUseFacts True False
      (some s5bCancellationHostFacts) none False True) := by
  simp [DVASection5BProviderServiceUseStatusLinked,
    s5bCancellationUseFacts,s5bCancellationGatewayFixture,
    s5bCancellationApplicationFacts,s5bCancellationProviderFixture,
    s5bCancellationHostFacts,s5bHostDisclosureGatewayFacts,
    s5bHostDisclosureComplainantEvidence,s5bHostDisclosureCommunicationFacts,
    s5bHostDisclosureProviderFacts,DVASection5BProviderApplicationQualifies,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection5BHostQualifies,DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

example : ¬ DVASection5BProviderServiceUseStatusLinked
    (s5bCancellationUseFacts True True
      (some s5bCancellationHostFacts)
      (some s5bHostDisclosureCommunicationFacts) False False) := by
  simp [DVASection5BProviderServiceUseStatusLinked,
    s5bCancellationUseFacts,s5bCancellationGatewayFixture,
    s5bCancellationApplicationFacts,s5bCancellationProviderFixture,
    s5bCancellationHostFacts,s5bHostDisclosureGatewayFacts,
    s5bHostDisclosureComplainantEvidence,s5bHostDisclosureCommunicationFacts,
    s5bHostDisclosureProviderFacts,DVASection5BProviderApplicationQualifies,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection5BHostQualifies,DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

/-- The cancellation ground is an affidavit assertion, not a finding that
the assertion is true; the court's decision remains a separate event. -/
example : DVASection5BProviderServiceUseStatusLinked
    (s5bCancellationUseFacts False False none none True True) := by
  simp [DVASection5BProviderServiceUseStatusLinked,
    s5bCancellationUseFacts,s5bCancellationGatewayFixture,
    s5bCancellationApplicationFacts,s5bCancellationProviderFixture,
    s5bHostDisclosureGatewayFacts,s5bHostDisclosureComplainantEvidence,
    s5bHostDisclosureCommunicationFacts,s5bHostDisclosureProviderFacts,
    DVASection5BProviderApplicationQualifies,
    DVASection5BDirectionGatewayQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,DVASection1PhysicalAbuseQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

end DomesticViolenceAct
