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
  /-- Opaque cross-reference to Chapter 3 licensing/exemption status to
  provide an electronic communications service. -/
  qualifiesUnderReferencedChapter3Route : Prop
  serviceIdentity : Nat
  /-- The service is required to satisfy the DVA's own s 1 definition. -/
  serviceQualifiesUnderDVA : Prop

def DVASection1ElectronicCommunicationsServiceProviderQualifies
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts) : Prop :=
  f.qualifiesUnderReferencedChapter3Route ∧ f.serviceQualifiesUnderDVA

theorem dva_s1_electronic_service_provider_requires_chapter3_status
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (h : DVASection1ElectronicCommunicationsServiceProviderQualifies f) :
    f.qualifiesUnderReferencedChapter3Route :=
  h.1

theorem dva_s1_electronic_service_provider_requires_DVA_service
    (f : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (h : DVASection1ElectronicCommunicationsServiceProviderQualifies f) :
    f.serviceQualifiesUnderDVA :=
  h.2

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 1
      providerKind := .person
      authorisationRoute := .licensed
      qualifiesUnderReferencedChapter3Route := True
      serviceIdentity := 10
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 2
      providerKind := .entity
      authorisationRoute := .exempted
      qualifiesUnderReferencedChapter3Route := True
      serviceIdentity := 11
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 3
      providerKind := .person
      authorisationRoute := .licensed
      qualifiesUnderReferencedChapter3Route := False
      serviceIdentity := 12
      serviceQualifiesUnderDVA := True } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

example : ¬ DVASection1ElectronicCommunicationsServiceProviderQualifies
    { providerIdentity := 4
      providerKind := .entity
      authorisationRoute := .exempted
      qualifiesUnderReferencedChapter3Route := True
      serviceIdentity := 13
      serviceQualifiesUnderDVA := False } := by
  simp [DVASection1ElectronicCommunicationsServiceProviderQualifies]

end DomesticViolenceAct
