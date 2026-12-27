import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): integrated electronic repository

The definition identifies the repository by its DVA purpose (domestic
violence protection orders) and by establishment in terms of DVA section
6A. The section 6A establishment condition is retained as a DVA-internal
cross-reference input pending its own Act-only formalisation in statutory
order. No technical repository specification, directive, regulation or
external instrument is imported.
-/

structure DVASection1IntegratedElectronicRepositoryFacts where
  repositoryIdentity : Nat
  establishedInTermsOfDVASection6A : Prop
  establishedForDomesticViolenceProtectionOrders : Prop

def DVASection1IntegratedElectronicRepositoryQualifies
    (f : DVASection1IntegratedElectronicRepositoryFacts) : Prop :=
  f.establishedInTermsOfDVASection6A ∧
    f.establishedForDomesticViolenceProtectionOrders

theorem dva_s1_integrated_repository_requires_DVA_s6A_establishment
    (f : DVASection1IntegratedElectronicRepositoryFacts)
    (h : DVASection1IntegratedElectronicRepositoryQualifies f) :
    f.establishedInTermsOfDVASection6A :=
  h.1

theorem dva_s1_integrated_repository_requires_DVA_protection_order_purpose
    (f : DVASection1IntegratedElectronicRepositoryFacts)
    (h : DVASection1IntegratedElectronicRepositoryQualifies f) :
    f.establishedForDomesticViolenceProtectionOrders :=
  h.2

example : DVASection1IntegratedElectronicRepositoryQualifies
    { repositoryIdentity := 1
      establishedInTermsOfDVASection6A := True
      establishedForDomesticViolenceProtectionOrders := True } := by
  simp [DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1IntegratedElectronicRepositoryQualifies
    { repositoryIdentity := 2
      establishedInTermsOfDVASection6A := False
      establishedForDomesticViolenceProtectionOrders := True } := by
  simp [DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1IntegratedElectronicRepositoryQualifies
    { repositoryIdentity := 3
      establishedInTermsOfDVASection6A := True
      establishedForDomesticViolenceProtectionOrders := False } := by
  simp [DVASection1IntegratedElectronicRepositoryQualifies]

end DomesticViolenceAct
