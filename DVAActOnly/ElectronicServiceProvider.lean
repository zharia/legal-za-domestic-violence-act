import DVAActOnly.ElectronicService

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communications service provider

The DVA covers an entity OR a person licensed OR exempted from licensing
under Chapter 3 of the external Act to provide an electronic communications
service. The Chapter 3 status remains opaque. The service being provided is
linked to the DVA's own section 1 service definition; no external licensing
criteria or external Act content is imported.
-/

inductive DVASection1ElectronicServiceProviderKind
  | entity
  | person
  deriving DecidableEq, Repr

inductive DVASection1ElectronicServiceProviderAuthorisationRoute
  | licensed
  | exempted
  deriving DecidableEq, Repr

structure DVASection1ElectronicCommunicationsServiceProviderFacts where
  providerIdentity : Nat
  providerKind : DVASection1ElectronicServiceProviderKind
  authorisationRoute : DVASection1ElectronicServiceProviderAuthorisationRoute
  /-- Opaque Chapter 3 qualification for the licensed route. -/
  licensedUnderChapter3ToProvideService : Prop
  /-- Opaque Chapter 3 qualification for the exemption route. -/
  exemptedFromChapter3LicensingToProvideService : Prop
  serviceFacts : DVASection1ElectronicCommunicationsServiceFacts

def DVASection1ElectronicCommunicationsServiceProviderQualifies
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts) : Prop :=
  (match f.authorisationRoute with
    | .licensed => f.licensedUnderChapter3ToProvideService
    | .exempted => f.exemptedFromChapter3LicensingToProvideService) ∧
  DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts

theorem dva_s1_electronic_service_provider_licensed_route_requires_chapter3_status
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (hRoute : f.authorisationRoute = .licensed)
    (h : DVASection1ElectronicCommunicationsServiceProviderQualifies f) :
    f.licensedUnderChapter3ToProvideService := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies,hRoute] at h
  exact h.1

theorem dva_s1_electronic_service_provider_exempted_route_requires_chapter3_status
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (hRoute : f.authorisationRoute = .exempted)
    (h : DVASection1ElectronicCommunicationsServiceProviderQualifies f) :
    f.exemptedFromChapter3LicensingToProvideService := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies,hRoute] at h
  exact h.1

theorem dva_s1_electronic_service_provider_requires_DVA_service
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (h : DVASection1ElectronicCommunicationsServiceProviderQualifies f) :
    DVASection1ElectronicCommunicationsServiceQualifies f.serviceFacts :=
  h.2

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 1
      providerKind := .person
      authorisationRoute := .licensed
      licensedUnderChapter3ToProvideService := True
      exemptedFromChapter3LicensingToProvideService := False
      serviceFacts := { serviceIdentity := 10
      whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 2
      providerKind := .entity
      authorisationRoute := .exempted
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := True
      serviceFacts := { serviceIdentity := 11
      whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 3
      providerKind := .person
      authorisationRoute := .licensed
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := False
      serviceFacts := { serviceIdentity := 12
      whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 4
      providerKind := .entity
      authorisationRoute := .exempted
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := True
      serviceFacts := { serviceIdentity := 13
        whollyConsistsOfConveyance := False
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

end DomesticViolenceAct
