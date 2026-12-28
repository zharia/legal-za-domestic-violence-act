import DVAActOnly.ElectronicNetwork

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communications service

The DVA definition requires a service consisting wholly OR mainly of
conveyance, by any means, of electronic communication over an electronic
communication network, but excludes broadcasting services as defined in
the external enactment named by the DVA. The singular wording
"electronic communication network" is retained in this model's source
boundary; no external enactment content is imported.
-/

structure DVASection1ElectronicCommunicationsServiceFacts where
  serviceIdentity : Nat
  serviceNetworkIdentity : Nat
  networkFacts : DVASection1ElectronicCommunicationsNetworkFacts
  whollyConsistsOfConveyance : Prop
  mainlyConsistsOfConveyance : Prop
  conveyanceByAnyMeans : Prop
  conveysElectronicCommunication : Prop
  overElectronicCommunicationNetwork : Prop
  /-- Opaque DVA cross-reference: broadcasting service as defined by the
  external Act expressly named in the DVA definition. -/
  isBroadcastingServiceUnderReferencedDefinition : Prop

def DVASection1ElectronicCommunicationsServiceQualifies
    (f : DVASection1ElectronicCommunicationsServiceFacts) : Prop :=
  (f.whollyConsistsOfConveyance ∨ f.mainlyConsistsOfConveyance) ∧
  f.conveyanceByAnyMeans ∧
  f.conveysElectronicCommunication ∧
  f.overElectronicCommunicationNetwork ∧
  DVASection1ElectronicCommunicationsNetworkQualifies f.networkFacts ∧
  f.serviceNetworkIdentity = f.networkFacts.networkIdentity ∧
  ¬ f.isBroadcastingServiceUnderReferencedDefinition

theorem dva_s1_electronic_service_requires_wholly_or_mainly
    (f : DVASection1ElectronicCommunicationsServiceFacts)
    (h : DVASection1ElectronicCommunicationsServiceQualifies f) :
    f.whollyConsistsOfConveyance ∨ f.mainlyConsistsOfConveyance :=
  h.1

theorem dva_s1_electronic_service_requires_any_means_conveyance
    (f : DVASection1ElectronicCommunicationsServiceFacts)
    (h : DVASection1ElectronicCommunicationsServiceQualifies f) :
    f.conveyanceByAnyMeans :=
  h.2.1

theorem dva_s1_electronic_service_excludes_broadcasting
    (f : DVASection1ElectronicCommunicationsServiceFacts)
    (h : DVASection1ElectronicCommunicationsServiceQualifies f) :
    ¬ f.isBroadcastingServiceUnderReferencedDefinition :=
  by
    rcases h with ⟨_, _, _, _, _, _, hNotBroadcasting⟩
    exact hNotBroadcasting

private def whollyServiceFixture (broadcasting : Prop) :
    DVASection1ElectronicCommunicationsServiceFacts :=
  { serviceIdentity := 1
    serviceNetworkIdentity := 11
    networkFacts := { networkIdentity := 11, route := .computerSystem }
    whollyConsistsOfConveyance := True
    mainlyConsistsOfConveyance := False
    conveyanceByAnyMeans := True
    conveysElectronicCommunication := True
    overElectronicCommunicationNetwork := True
    isBroadcastingServiceUnderReferencedDefinition := broadcasting }

private def mainlyServiceFixture (broadcasting : Prop) :
    DVASection1ElectronicCommunicationsServiceFacts :=
  { serviceIdentity := 2
    serviceNetworkIdentity := 12
    networkFacts := { networkIdentity := 12, route := .computerSystem }
    whollyConsistsOfConveyance := False
    mainlyConsistsOfConveyance := True
    conveyanceByAnyMeans := True
    conveysElectronicCommunication := True
    overElectronicCommunicationNetwork := True
    isBroadcastingServiceUnderReferencedDefinition := broadcasting }

example : DVASection1ElectronicCommunicationsServiceQualifies
    (whollyServiceFixture False) := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    whollyServiceFixture]

example : DVASection1ElectronicCommunicationsServiceQualifies
    (mainlyServiceFixture False) := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,
    mainlyServiceFixture]

example : ¬ DVASection1ElectronicCommunicationsServiceQualifies
    { whollyServiceFixture False with
      whollyConsistsOfConveyance := False
      mainlyConsistsOfConveyance := False } := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    whollyServiceFixture]

example : ¬ DVASection1ElectronicCommunicationsServiceQualifies
    { whollyServiceFixture False with conveyanceByAnyMeans := False } := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    whollyServiceFixture]

example : ¬ DVASection1ElectronicCommunicationsServiceQualifies
    { whollyServiceFixture False with conveysElectronicCommunication := False } := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    whollyServiceFixture]

example : ¬ DVASection1ElectronicCommunicationsServiceQualifies
    { whollyServiceFixture False with overElectronicCommunicationNetwork := False } := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    whollyServiceFixture]

example : ¬ DVASection1ElectronicCommunicationsServiceQualifies
    (whollyServiceFixture True) := by
  simp [DVASection1ElectronicCommunicationsServiceQualifies,
    whollyServiceFixture]

end DomesticViolenceAct
