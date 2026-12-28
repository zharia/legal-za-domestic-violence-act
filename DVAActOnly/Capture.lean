import DVAActOnly.IntegratedElectronicRepository

namespace DomesticViolenceAct

/-!
# DVA section 1(1): capture

The DVA defines capture as storing documents in the manner AND format
provided for in directives contemplated in DVA s 6A(3)(i), in the integrated
electronic repository. The repository qualification reuses the DVA's own
section 1 repository definition. The directive-specified manner and format
remain opaque: no directive or delegated instrument is imported or
formalised.
-/

structure DVASection1CaptureFacts where
  documentIdentity : Nat
  repositoryFacts : DVASection1IntegratedElectronicRepositoryFacts
  storedRepositoryIdentity : Nat
  documentStoredInRepository : Prop
  mannerProvidedForInDVASection6A3iDirective : Prop
  formatProvidedForInDVASection6A3iDirective : Prop

def DVASection1CaptureQualifies
    (f : DVASection1CaptureFacts) : Prop :=
  DVASection1IntegratedElectronicRepositoryQualifies f.repositoryFacts ∧
  f.storedRepositoryIdentity = f.repositoryFacts.repositoryIdentity ∧
  f.documentStoredInRepository ∧
  f.mannerProvidedForInDVASection6A3iDirective ∧
  f.formatProvidedForInDVASection6A3iDirective

theorem dva_s1_capture_requires_qualifying_DVA_repository
    (f : DVASection1CaptureFacts)
    (h : DVASection1CaptureQualifies f) :
    DVASection1IntegratedElectronicRepositoryQualifies f.repositoryFacts :=
  h.1

theorem dva_s1_capture_binds_stored_document_to_same_repository
    (f : DVASection1CaptureFacts)
    (h : DVASection1CaptureQualifies f) :
    f.storedRepositoryIdentity = f.repositoryFacts.repositoryIdentity :=
  h.2.1

theorem dva_s1_capture_requires_storage_of_document
    (f : DVASection1CaptureFacts)
    (h : DVASection1CaptureQualifies f) :
    f.documentStoredInRepository :=
  h.2.2.1

theorem dva_s1_capture_requires_directive_manner_and_format
    (f : DVASection1CaptureFacts)
    (h : DVASection1CaptureQualifies f) :
    f.mannerProvidedForInDVASection6A3iDirective ∧
    f.formatProvidedForInDVASection6A3iDirective :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

example : DVASection1CaptureQualifies
    { documentIdentity := 1
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } := by
  simp [DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureQualifies
    { documentIdentity := 2
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := False
      formatProvidedForInDVASection6A3iDirective := True } := by
  simp [DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureQualifies
    { documentIdentity := 3
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := False }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } := by
  simp [DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]


example : ¬ DVASection1CaptureQualifies
    { documentIdentity := 4
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 11
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } := by
  simp [DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

end DomesticViolenceAct
