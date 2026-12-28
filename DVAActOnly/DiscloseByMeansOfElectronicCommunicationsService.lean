import DVAActOnly.ElectronicService

namespace DomesticViolenceAct

/-!
# DVA section 1(1): "disclose by means of an electronic communications service"

The definition has three alternatives:
1. send an electronic communication to its intended recipient OR any other
   person;
2. store it on an electronic communications network where it can be viewed,
   copied OR downloaded; or
3. send OR otherwise make available to a person a link to an electronic
   communication stored on a network where it can be viewed, copied OR
   downloaded.

Every route is disclosure by means of a qualifying DVA electronic
communications service. Storage/link routes are tied to the same DVA-defined
network instance used by that service. No external Act content is imported.
-/

inductive DVASection1DisclosureRouteKind
  | sendToPerson
  | storeOnNetwork
  | sendOrMakeAvailableLink
  deriving DecidableEq, Repr

def dvaSection1DisclosureRouteKinds : List DVASection1DisclosureRouteKind :=
  [.sendToPerson,.storeOnNetwork,.sendOrMakeAvailableLink]

theorem dva_s1_disclosure_has_three_statutory_routes :
    dvaSection1DisclosureRouteKinds.length = 3 := by decide

inductive DVASection1DisclosureRecipientKind
  | intendedRecipient
  | anyOtherPerson
  deriving DecidableEq, Repr

inductive DVASection1DisclosureLinkAction
  | sent
  | otherwiseMadeAvailable
  deriving DecidableEq, Repr

inductive DVASection1DisclosureRoute
  | sentToPerson
      (recipientIdentity : Nat)
      (recipientKind : DVASection1DisclosureRecipientKind)
  | storedOnNetwork
      (networkIdentity : Nat)
      (canBeViewed : Prop)
      (canBeCopied : Prop)
      (canBeDownloaded : Prop)
  | linkToStoredCommunication
      (recipientIdentity : Nat)
      (linkIdentity : Nat)
      (action : DVASection1DisclosureLinkAction)
      (storedCommunicationIdentity : Nat)
      (storedNetworkIdentity : Nat)
      (canBeViewed : Prop)
      (canBeCopied : Prop)
      (canBeDownloaded : Prop)

structure DVASection1DisclosureFacts where
  communicationIdentity : Nat
  serviceFacts : DVASection1ElectronicCommunicationsServiceFacts
  route : DVASection1DisclosureRoute

def DVASection1DisclosureCapability
    (canBeViewed canBeCopied canBeDownloaded : Prop) : Prop :=
  canBeViewed ∨ canBeCopied ∨ canBeDownloaded

def DVASection1DisclosureQualifies
    (f : DVASection1DisclosureFacts) : Prop :=
  DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts ∧
  match f.route with
  | .sentToPerson _ _ => True
  | .storedOnNetwork networkIdentity canBeViewed canBeCopied canBeDownloaded =>
      networkIdentity = f.serviceFacts.serviceNetworkIdentity ∧
      DVASection1DisclosureCapability canBeViewed canBeCopied canBeDownloaded
  | .linkToStoredCommunication _ _ _ storedCommunicationIdentity
      storedNetworkIdentity canBeViewed canBeCopied canBeDownloaded =>
      storedCommunicationIdentity = f.communicationIdentity ∧
      storedNetworkIdentity = f.serviceFacts.serviceNetworkIdentity ∧
      DVASection1DisclosureCapability canBeViewed canBeCopied canBeDownloaded

theorem dva_s1_disclosure_requires_qualifying_DVA_service
    (f : DVASection1DisclosureFacts)
    (h : DVASection1DisclosureQualifies f) :
    DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts :=
  h.1

theorem dva_s1_disclosure_send_route_needs_no_storage_capability
    (recipientIdentity : Nat)
    (recipientKind : DVASection1DisclosureRecipientKind)
    (serviceFacts : DVASection1ElectronicCommunicationsServiceFacts)
    (hService : DVASection1ElectronicCommunicationsServiceQualifies serviceFacts) :
    DVASection1DisclosureQualifies
      { communicationIdentity := 1
        serviceFacts := serviceFacts
        route := .sentToPerson recipientIdentity recipientKind } := by
  exact ⟨hService, True.intro⟩

theorem dva_s1_disclosure_storage_requires_same_network_and_access_capability
    (f : DVASection1DisclosureFacts)
    (h : DVASection1DisclosureQualifies f)
    (hRoute : ∃ networkIdentity canBeViewed canBeCopied canBeDownloaded,
      f.route = .storedOnNetwork networkIdentity canBeViewed canBeCopied canBeDownloaded) :
    ∃ canBeViewed canBeCopied canBeDownloaded,
      DVASection1DisclosureCapability canBeViewed canBeCopied canBeDownloaded := by
  cases f with
  | mk communicationIdentity serviceFacts route =>
      rcases hRoute with ⟨networkIdentity, canBeViewed, canBeCopied,
        canBeDownloaded, hRoute⟩
      change route = .storedOnNetwork networkIdentity canBeViewed canBeCopied canBeDownloaded at hRoute
      subst route
      simp [DVASection1DisclosureQualifies] at h
      exact ⟨canBeViewed, canBeCopied, canBeDownloaded, h.2.2⟩

theorem dva_s1_disclosure_link_requires_same_communication_network_and_access_capability
    (f : DVASection1DisclosureFacts)
    (h : DVASection1DisclosureQualifies f)
    (hRoute : ∃ recipientIdentity linkIdentity action storedCommunicationIdentity
      storedNetworkIdentity canBeViewed canBeCopied canBeDownloaded,
      f.route = .linkToStoredCommunication recipientIdentity linkIdentity action
        storedCommunicationIdentity storedNetworkIdentity canBeViewed canBeCopied canBeDownloaded) :
    ∃ storedCommunicationIdentity storedNetworkIdentity canBeViewed canBeCopied canBeDownloaded,
      storedCommunicationIdentity = f.communicationIdentity ∧
      storedNetworkIdentity = f.serviceFacts.serviceNetworkIdentity ∧
      DVASection1DisclosureCapability canBeViewed canBeCopied canBeDownloaded := by
  cases f with
  | mk communicationIdentity serviceFacts route =>
      rcases hRoute with ⟨recipientIdentity, linkIdentity, action,
        storedCommunicationIdentity, storedNetworkIdentity, canBeViewed,
        canBeCopied, canBeDownloaded, hRoute⟩
      change route = .linkToStoredCommunication recipientIdentity linkIdentity action
        storedCommunicationIdentity storedNetworkIdentity canBeViewed canBeCopied canBeDownloaded at hRoute
      subst route
      simp [DVASection1DisclosureQualifies] at h
      exact ⟨storedCommunicationIdentity, storedNetworkIdentity, canBeViewed,
        canBeCopied, canBeDownloaded, h.2.1, h.2.2.1, h.2.2.2⟩

private def disclosureServiceFixture :
    DVASection1ElectronicCommunicationsServiceFacts :=
  { serviceIdentity := 10
    serviceNetworkIdentity := 20
    networkFacts := { networkIdentity := 20, route := .computerSystem }
    whollyConsistsOfConveyance := True
    mainlyConsistsOfConveyance := False
    conveyanceByAnyMeans := True
    conveysElectronicCommunication := True
    overElectronicCommunicationNetwork := True
    isBroadcastingServiceUnderReferencedDefinition := False }

example : DVASection1DisclosureQualifies
    { communicationIdentity := 1
      serviceFacts := disclosureServiceFixture
      route := .sentToPerson 100 .intendedRecipient } := by
  simp [DVASection1DisclosureQualifies,disclosureServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 2
      serviceFacts := disclosureServiceFixture
      route := .sentToPerson 101 .anyOtherPerson } := by
  simp [DVASection1DisclosureQualifies,disclosureServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 3
      serviceFacts := disclosureServiceFixture
      route := .storedOnNetwork 20 True False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 4
      serviceFacts := disclosureServiceFixture
      route := .storedOnNetwork 20 False True False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 5
      serviceFacts := disclosureServiceFixture
      route := .storedOnNetwork 20 False False True } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1DisclosureQualifies
    { communicationIdentity := 6
      serviceFacts := disclosureServiceFixture
      route := .storedOnNetwork 20 False False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1DisclosureQualifies
    { communicationIdentity := 7
      serviceFacts := disclosureServiceFixture
      route := .storedOnNetwork 99 True False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 8
      serviceFacts := disclosureServiceFixture
      route := .linkToStoredCommunication 102 201 .sent 8 20 True False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1DisclosureQualifies
    { communicationIdentity := 9
      serviceFacts := disclosureServiceFixture
      route := .linkToStoredCommunication 103 202 .otherwiseMadeAvailable 9 20 False True False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1DisclosureQualifies
    { communicationIdentity := 10
      serviceFacts := disclosureServiceFixture
      route := .linkToStoredCommunication 104 203 .sent 11 20 True False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1DisclosureQualifies
    { communicationIdentity := 11
      serviceFacts := disclosureServiceFixture
      route := .linkToStoredCommunication 105 204 .sent 11 20 False False False } := by
  simp [DVASection1DisclosureQualifies,DVASection1DisclosureCapability,
    disclosureServiceFixture,DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1DisclosureQualifies
    { communicationIdentity := 12
      serviceFacts := { disclosureServiceFixture with
        isBroadcastingServiceUnderReferencedDefinition := True }
      route := .sentToPerson 106 .intendedRecipient } := by
  simp [DVASection1DisclosureQualifies,disclosureServiceFixture,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies]

end DomesticViolenceAct
