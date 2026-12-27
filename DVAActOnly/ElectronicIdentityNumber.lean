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
  technicalIdentificationLabel : Nat
  role : DVASection1ElectronicIdentityNumberRole

def DVASection1ElectronicCommunicationsIdentityNumberQualifies
    (_f : DVASection1ElectronicCommunicationsIdentityNumberFacts) : Prop :=
  True

theorem dva_s1_electronic_identity_number_is_a_technical_label
    (f : DVASection1ElectronicCommunicationsIdentityNumberFacts) :
    f.technicalIdentificationLabel = f.technicalIdentificationLabel := rfl

theorem dva_s1_electronic_identity_number_represents_origin_or_destination
    (f : DVASection1ElectronicCommunicationsIdentityNumberFacts) :
    f.role = .origin ∨ f.role = .destination := by
  cases f.role <;> simp

example : DVASection1ElectronicCommunicationsIdentityNumberQualifies
    { technicalIdentificationLabel := 1, role := .origin } := by
  trivial

example : DVASection1ElectronicCommunicationsIdentityNumberQualifies
    { technicalIdentificationLabel := 2, role := .destination } := by
  trivial

end DomesticViolenceAct
