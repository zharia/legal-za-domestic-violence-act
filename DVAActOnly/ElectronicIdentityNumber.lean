import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communications identity number

The DVA defines this as a technical identification label representing the
origin OR destination of electronic communication. The label is not
restricted by the enacted wording to a telephone number or a natural-person
identifier. No external identity, numbering or network scheme is imported.
-/

inductive DVASection1ElectronicIdentityNumberRole
  | origin
  | destination
  deriving DecidableEq, Repr

structure DVASection1ElectronicCommunicationsIdentityNumberFacts where
  technicalIdentificationLabel : String
  role : DVASection1ElectronicIdentityNumberRole

def DVASection1ElectronicCommunicationsIdentityNumberQualifies
    (f : DVASection1ElectronicCommunicationsIdentityNumberFacts) : Prop :=
  f.technicalIdentificationLabel ≠ ""

theorem dva_s1_electronic_identity_number_requires_nonempty_technical_label
    (f : DVASection1ElectronicCommunicationsIdentityNumberFacts)
    (h : DVASection1ElectronicCommunicationsIdentityNumberQualifies f) :
    f.technicalIdentificationLabel ≠ "" := h

theorem dva_s1_electronic_identity_number_represents_origin_or_destination
    (f : DVASection1ElectronicCommunicationsIdentityNumberFacts) :
    f.role = .origin ∨ f.role = .destination := by
  cases f.role <;> simp

example : DVASection1ElectronicCommunicationsIdentityNumberQualifies
    { technicalIdentificationLabel := "origin-label", role := .origin } := by
  simp [DVASection1ElectronicCommunicationsIdentityNumberQualifies]

example : DVASection1ElectronicCommunicationsIdentityNumberQualifies
    { technicalIdentificationLabel := "destination-label", role := .destination } := by
  simp [DVASection1ElectronicCommunicationsIdentityNumberQualifies]

example : ¬ DVASection1ElectronicCommunicationsIdentityNumberQualifies
    { technicalIdentificationLabel := "", role := .origin } := by
  simp [DVASection1ElectronicCommunicationsIdentityNumberQualifies]

end DomesticViolenceAct
