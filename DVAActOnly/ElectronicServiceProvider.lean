import DVAActOnly.DomesticViolenceForms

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
  serviceIdentity : Nat
  /-- The service is required to satisfy the DVA's own s 1 definition. -/
  serviceQualifiesUnderDVA : Prop

def DVASection1ElectronicCommunicationsServiceProviderQualifies
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts) : Prop :=
  (match f.authorisationRoute with
    | .licensed => f.licensedUnderChapter3ToProvideService
    | .exempted => f.exemptedFromChapter3LicensingToProvideService) ∧
  f.serviceQualifiesUnderDVA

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
    f.serviceQualifiesUnderDVA :=
  h.2

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 1
      providerKind := .person
      authorisationRoute := .licensed
      licensedUnderChapter3ToProvideService := True
      exemptedFromChapter3LicensingToProvideService := False
      serviceIdentity := 10
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 2
      providerKind := .entity
      authorisationRoute := .exempted
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := True
      serviceIdentity := 11
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 3
      providerKind := .person
      authorisationRoute := .licensed
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := False
      serviceIdentity := 12
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 4
      providerKind := .entity
      authorisationRoute := .exempted
      licensedUnderChapter3ToProvideService := False
      exemptedFromChapter3LicensingToProvideService := True
      serviceIdentity := 13
      serviceQualifiesUnderDVA := False } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

end DomesticViolenceAct
