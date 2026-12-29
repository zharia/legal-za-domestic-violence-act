import DVAActOnly.Section5BProviderDuties

namespace DomesticViolenceAct

/-!
# DVA section 5B(6)(a): typed removal/disabling order target

The DVA requires the order to be directed to the provider whose service is
used to host OR disclose the electronic communication used to commit domestic
violence. The host route is defined by DVA s 5B(12) itself. External network
and Chapter 3 provider qualifications remain opaque through the existing DVA
section 1 interfaces; no external enactment is imported.
-/

structure DVASection5BHostFacts where
  communicationIdentity : Nat
  hostingProviderIdentity : Nat
  hostingServiceIdentity : Nat
  networkFacts : DVASection1ElectronicCommunicationsNetworkFacts
  canBeViewed : Prop
  canBeCopied : Prop
  canBeDownloaded : Prop
  /-- Factual relation that this network is used to provide this provider's
  DVA electronic communications service. -/
  networkUsedToProvideProviderService : Prop

def DVASection5BHostQualifies
    (communicationIdentity providerIdentity providerServiceIdentity : Nat)
    (f : DVASection5BHostFacts) : Prop :=
  f.communicationIdentity = communicationIdentity ∧
  f.hostingProviderIdentity = providerIdentity ∧
  f.hostingServiceIdentity = providerServiceIdentity ∧
  DVASection1ElectronicCommunicationsNetworkQualifies f.networkFacts ∧
  DVASection1DisclosureCapability
    f.canBeViewed f.canBeCopied f.canBeDownloaded ∧
  f.networkUsedToProvideProviderService

inductive DVASection5BProviderCommunicationUse
  | usedToDisclose
  | usedToHost (facts : DVASection5BHostFacts)

structure DVASection5BRemovalOrderTargetFacts where
  protectionOrderIssued : Prop
  removalOrDisablingOrderIssued : Prop
  removalOrderIssuedAtSameTimeAsProtectionOrder : Prop
  orderedProviderIdentity : Nat
  orderedCommunicationIdentity : Nat
  communicationFacts : DVASection1ElectronicCommunicationFacts
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  providerUse : DVASection5BProviderCommunicationUse

def DVASection5BRemovalOrderTargetQualifies
    (f : DVASection5BRemovalOrderTargetFacts) : Prop :=
  f.protectionOrderIssued ∧
  f.removalOrDisablingOrderIssued ∧
  f.removalOrderIssuedAtSameTimeAsProtectionOrder ∧
  f.orderedProviderIdentity = f.providerFacts.providerIdentity ∧
  f.orderedCommunicationIdentity = f.communicationFacts.communicationIdentity ∧
  DVASection1ElectronicCommunicationQualifies f.communicationFacts ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  match f.providerUse with
  | .usedToDisclose =>
      f.providerFacts.serviceFacts.serviceIdentity =
        f.communicationFacts.disclosureFacts.serviceFacts.serviceIdentity
  | .usedToHost hostFacts =>
      DVASection5BHostQualifies
        f.communicationFacts.communicationIdentity
        f.providerFacts.providerIdentity
        f.providerFacts.serviceFacts.serviceIdentity
        hostFacts

theorem dva_s5b6_order_target_requires_same_provider_identity
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    f.orderedProviderIdentity = f.providerFacts.providerIdentity :=
  h.2.2.2.1

theorem dva_s5b6_order_target_requires_same_communication_identity
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    f.orderedCommunicationIdentity = f.communicationFacts.communicationIdentity :=
  h.2.2.2.2.1

theorem dva_s5b6_order_target_requires_typed_communication
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    DVASection1ElectronicCommunicationQualifies f.communicationFacts :=
  h.2.2.2.2.2.1

theorem dva_s5b6_order_target_requires_DVA_provider
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts :=
  h.2.2.2.2.2.2.1

theorem dva_s5b6_host_route_binds_same_provider_and_service
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f)
    (hostFacts : DVASection5BHostFacts)
    (hRoute : f.providerUse = .usedToHost hostFacts) :
    hostFacts.hostingProviderIdentity = f.providerFacts.providerIdentity ∧
      hostFacts.hostingServiceIdentity =
        f.providerFacts.serviceFacts.serviceIdentity := by
  have hHost : DVASection5BHostQualifies
      f.communicationFacts.communicationIdentity
      f.providerFacts.providerIdentity
      f.providerFacts.serviceFacts.serviceIdentity
      hostFacts := by
    simpa [DVASection5BRemovalOrderTargetQualifies,hRoute] using h
  exact ⟨hHost.2.1,hHost.2.2.1⟩

private def s5b6CommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 600
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 600
        serviceFacts :=
          { serviceIdentity := 601
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 700 .intendedRecipient } }

private def s5b6DisclosureProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 800
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 601
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5b6HostProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 801
    providerKind := .person
    authorisationRoute := .exempted
    licensedUnderChapter3ToProvideService := False
    exemptedFromChapter3LicensingToProvideService := True
    serviceFacts :=
      { serviceIdentity := 602
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5b6HostFixture : DVASection5BHostFacts :=
  { communicationIdentity := 600
    hostingProviderIdentity := 801
    hostingServiceIdentity := 602
    networkFacts := { networkIdentity := 603, route := .computerSystem }
    canBeViewed := True
    canBeCopied := False
    canBeDownloaded := False
    networkUsedToProvideProviderService := True }

example : DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost s5b6HostFixture } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    s5b6CommunicationFixture,s5b6HostProviderFixture,s5b6HostFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 999
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 999
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := False
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts :=
        { s5b6DisclosureProviderFixture with
          serviceFacts :=
            { s5b6DisclosureProviderFixture.serviceFacts with serviceIdentity := 999 } }
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with hostingProviderIdentity := 999 } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    s5b6CommunicationFixture,s5b6HostProviderFixture,s5b6HostFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with hostingServiceIdentity := 999 } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    s5b6CommunicationFixture,s5b6HostProviderFixture,s5b6HostFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with canBeViewed := False } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    s5b6CommunicationFixture,s5b6HostProviderFixture,s5b6HostFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]

end DomesticViolenceAct
