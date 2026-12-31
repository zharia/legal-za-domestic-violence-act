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
  removalOrderIdentity : Nat
  protectionOrderIdentity : Nat
  /-- Complainant identity attached to the protection order for cost-category linkage. -/
  protectionOrderComplainantIdentity : Nat
  protectionOrderCourtFacts : DVASection1CourtFacts
  removalOrderCourtIdentity : Nat
  removalOrderProtectionOrderIdentity : Nat
  orderRequiresImmediateRemovalOrDisablement : Prop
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
  (match f.providerUse with
    | .usedToDisclose =>
        f.providerFacts.serviceFacts.serviceIdentity =
          f.communicationFacts.disclosureFacts.serviceFacts.serviceIdentity
    | .usedToHost hostFacts =>
        DVASection5BHostQualifies
          f.communicationFacts.communicationIdentity
          f.providerFacts.providerIdentity
          f.providerFacts.serviceFacts.serviceIdentity
          hostFacts) ∧
  0 < f.removalOrderIdentity ∧
  0 < f.protectionOrderIdentity ∧
  f.removalOrderProtectionOrderIdentity = f.protectionOrderIdentity ∧
  f.orderRequiresImmediateRemovalOrDisablement ∧
  DVASection1CourtQualifies f.protectionOrderCourtFacts ∧
  f.removalOrderCourtIdentity = f.protectionOrderCourtFacts.courtIdentity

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
  rcases h with ⟨_,_,_,_,_,_,_,hUse,_,_,_,_,_,_⟩
  have hHost : DVASection5BHostQualifies
      f.communicationFacts.communicationIdentity
      f.providerFacts.providerIdentity
      f.providerFacts.serviceFacts.serviceIdentity
      hostFacts := by
    simpa [hRoute] using hUse
  exact ⟨hHost.2.1,hHost.2.2.1⟩


theorem dva_s5b6_order_target_requires_same_protection_order_identity
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    f.removalOrderProtectionOrderIdentity = f.protectionOrderIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hSame,_,_,_⟩
  exact hSame

theorem dva_s5b6_order_target_requires_immediate_removal_or_disablement
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    f.orderRequiresImmediateRemovalOrDisablement := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hImmediate,_,_⟩
  exact hImmediate

theorem dva_s5b6_order_target_rejects_different_protection_order
    (f : DVASection5BRemovalOrderTargetFacts)
    (hWrong : f.removalOrderProtectionOrderIdentity ≠ f.protectionOrderIdentity) :
    ¬ DVASection5BRemovalOrderTargetQualifies f := by
  intro h
  exact hWrong
    (dva_s5b6_order_target_requires_same_protection_order_identity f h)

theorem dva_s5b6_order_target_rejects_non_immediate_action
    (f : DVASection5BRemovalOrderTargetFacts)
    (hNoImmediate : ¬ f.orderRequiresImmediateRemovalOrDisablement) :
    ¬ DVASection5BRemovalOrderTargetQualifies f := by
  intro h
  exact hNoImmediate
    (dva_s5b6_order_target_requires_immediate_removal_or_disablement f h)


theorem dva_s5b6_order_target_requires_qualified_protection_order_court
    (f : DVASection5BRemovalOrderTargetFacts)
    (h : DVASection5BRemovalOrderTargetQualifies f) :
    DVASection1CourtQualifies f.protectionOrderCourtFacts ∧
      f.removalOrderCourtIdentity = f.protectionOrderCourtFacts.courtIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,_,hCourt,hSameCourt⟩
  exact ⟨hCourt,hSameCourt⟩

theorem dva_s5b6_order_target_rejects_different_issuing_court
    (f : DVASection5BRemovalOrderTargetFacts)
    (hMismatch :
      f.removalOrderCourtIdentity ≠ f.protectionOrderCourtFacts.courtIdentity) :
    ¬ DVASection5BRemovalOrderTargetQualifies f := by
  intro h
  exact hMismatch
    (dva_s5b6_order_target_requires_qualified_protection_order_court f h).2

theorem dva_s5b6_order_target_rejects_nonqualifying_protection_order_court
    (f : DVASection5BRemovalOrderTargetFacts)
    (hNotCourt : ¬ DVASection1CourtQualifies f.protectionOrderCourtFacts) :
    ¬ DVASection5BRemovalOrderTargetQualifies f := by
  intro h
  exact hNotCourt
    (dva_s5b6_order_target_requires_qualified_protection_order_court f h).1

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
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost s5b6HostFixture } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,DVASection5BHostQualifies,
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
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 999
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := False
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 999
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := False
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6DisclosureProviderFixture
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 800
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts :=
        { s5b6DisclosureProviderFixture with
          serviceFacts :=
            { s5b6DisclosureProviderFixture.serviceFacts with serviceIdentity := 999 } }
      providerUse := .usedToDisclose } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,
    s5b6CommunicationFixture,s5b6DisclosureProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BRemovalOrderTargetQualifies
    { protectionOrderIssued := True
      removalOrDisablingOrderIssued := True
      removalOrderIssuedAtSameTimeAsProtectionOrder := True
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with hostingProviderIdentity := 999 } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,DVASection5BHostQualifies,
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
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with hostingServiceIdentity := 999 } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,DVASection5BHostQualifies,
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
      removalOrderIdentity := 901
      protectionOrderIdentity := 900
      protectionOrderComplainantIdentity := 40
      protectionOrderCourtFacts := {
        courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      removalOrderCourtIdentity := 900
      removalOrderProtectionOrderIdentity := 900
      orderRequiresImmediateRemovalOrDisablement := True
      orderedProviderIdentity := 801
      orderedCommunicationIdentity := 600
      communicationFacts := s5b6CommunicationFixture
      providerFacts := s5b6HostProviderFixture
      providerUse := .usedToHost
        { s5b6HostFixture with canBeViewed := False } } := by
  simp [DVASection5BRemovalOrderTargetQualifies,DVASection1CourtQualifies,DVASection5BHostQualifies,
    s5b6CommunicationFixture,s5b6HostProviderFixture,s5b6HostFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    DVASection1DisclosureCapability]


/-! ## Sections 5B(6)(b)–(d) — provider challenge to removal/disabling order -/

structure DVASection5BRemovalOrderChallengeFacts where
  targetFacts : DVASection5BRemovalOrderTargetFacts
  removalOrderServedOnProvider : Prop
  servedRemovalOrderIdentity : Nat
  challengeProviderIdentity : Nat
  /-- Identity of this challenge application, distinct from the removal order. -/
  challengeApplicationIdentity : Nat
  applicationMade : Prop
  daysAfterService : Nat
  applicationInPrescribedManner : Prop
  applicationAffidavitInPrescribedForm : Prop

def DVASection5BRemovalOrderChallengeApplicationQualifies
    (f : DVASection5BRemovalOrderChallengeFacts) : Prop :=
  DVASection5BRemovalOrderTargetQualifies f.targetFacts ∧
  f.removalOrderServedOnProvider ∧
  f.servedRemovalOrderIdentity = f.targetFacts.removalOrderIdentity ∧
  f.challengeProviderIdentity = f.targetFacts.orderedProviderIdentity ∧
  f.applicationMade ∧
  f.daysAfterService ≤ 14 ∧
  f.applicationInPrescribedManner ∧
  f.applicationAffidavitInPrescribedForm

theorem dva_s5b6_challenge_binds_same_served_order_and_provider
    (f : DVASection5BRemovalOrderChallengeFacts)
    (h : DVASection5BRemovalOrderChallengeApplicationQualifies f) :
    f.servedRemovalOrderIdentity = f.targetFacts.removalOrderIdentity ∧
      f.challengeProviderIdentity = f.targetFacts.orderedProviderIdentity :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem dva_s5b6_challenge_must_be_within_fourteen_days
    (f : DVASection5BRemovalOrderChallengeFacts)
    (h : DVASection5BRemovalOrderChallengeApplicationQualifies f) :
    f.daysAfterService ≤ 14 :=
  h.2.2.2.2.2.1

theorem dva_s5b6_challenge_rejects_application_after_fourteen_days
    (f : DVASection5BRemovalOrderChallengeFacts)
    (hLate : 14 < f.daysAfterService) :
    ¬ DVASection5BRemovalOrderChallengeApplicationQualifies f := by
  intro h
  exact (Nat.not_lt_of_ge (dva_s5b6_challenge_must_be_within_fourteen_days f h)) hLate

structure DVASection5BRemovalOrderChallengeDecisionFacts where
  challengeFacts : DVASection5BRemovalOrderChallengeFacts
  courtFacts : DVASection1CourtFacts
  decisionCourtIdentity : Nat
  courtConsideredAsSoonAsReasonablyPossible : Prop
  additionalEvidenceRequested : Prop
  /-- Identity of the court's additional-evidence request event. -/
  additionalEvidenceRequestIdentity : Nat
  additionalEvidenceRequestInPrescribedManner : Prop
  /-- The court's request is made by affidavit in the prescribed form. -/
  additionalEvidenceRequestByAffidavitInPrescribedForm : Prop
  /-- The additional evidence supplied by the provider is by affidavit. -/
  additionalEvidenceProvidedByAffidavit : Prop
  additionalEvidenceIncludedInRecord : Prop
  courtIssuedVariationOrSetAsideOrder : Prop
  goodCauseShown : Prop
  /-- Identity of the provider outcome notice when a variation/set-aside order issues. -/
  outcomeNoticeIdentity : Nat
  providerInformedOfOutcomeInPrescribedFormAndManner : Prop

def DVASection5BRemovalOrderChallengeDecisionCompliant
    (f : DVASection5BRemovalOrderChallengeDecisionFacts) : Prop :=
  DVASection5BRemovalOrderChallengeApplicationQualifies f.challengeFacts ∧
  DVASection1CourtQualifies f.courtFacts ∧
  f.decisionCourtIdentity = f.courtFacts.courtIdentity ∧
  f.courtConsideredAsSoonAsReasonablyPossible ∧
  (f.additionalEvidenceRequested →
    f.additionalEvidenceRequestInPrescribedManner ∧
      f.additionalEvidenceRequestByAffidavitInPrescribedForm ∧
      f.additionalEvidenceProvidedByAffidavit ∧
      f.additionalEvidenceIncludedInRecord) ∧
  (f.courtIssuedVariationOrSetAsideOrder →
    f.goodCauseShown ∧
      f.providerInformedOfOutcomeInPrescribedFormAndManner)

theorem dva_s5b6_challenge_requires_prompt_consideration_by_qualified_court
    (f : DVASection5BRemovalOrderChallengeDecisionFacts)
    (h : DVASection5BRemovalOrderChallengeDecisionCompliant f) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.decisionCourtIdentity = f.courtFacts.courtIdentity ∧
      f.courtConsideredAsSoonAsReasonablyPossible :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

theorem dva_s5b6_challenge_additional_evidence_request_and_provider_affidavit_are_recorded
    (f : DVASection5BRemovalOrderChallengeDecisionFacts)
    (h : DVASection5BRemovalOrderChallengeDecisionCompliant f)
    (hRequested : f.additionalEvidenceRequested) :
    f.additionalEvidenceRequestInPrescribedManner ∧
      f.additionalEvidenceRequestByAffidavitInPrescribedForm ∧
      f.additionalEvidenceProvidedByAffidavit ∧
      f.additionalEvidenceIncludedInRecord := by
  rcases h with ⟨_, _, _, _, hEvidence, _⟩
  exact hEvidence hRequested

theorem dva_s5b6_challenge_order_requires_good_cause_and_provider_notice
    (f : DVASection5BRemovalOrderChallengeDecisionFacts)
    (h : DVASection5BRemovalOrderChallengeDecisionCompliant f)
    (hOrder : f.courtIssuedVariationOrSetAsideOrder) :
    f.goodCauseShown ∧
      f.providerInformedOfOutcomeInPrescribedFormAndManner :=
  h.2.2.2.2.2 hOrder

end DomesticViolenceAct
