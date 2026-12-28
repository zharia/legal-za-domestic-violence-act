import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): peace officer

The DVA defines "peace officer" by reference to section 1 of the Criminal
Procedure Act, 1977. The external definition is deliberately opaque here.
This module records the DVA's cross-reference and the identity of the person
whose status is asserted; it does not import, reproduce or formalise the
Criminal Procedure Act or any other external source.
-/

structure DVASection1PeaceOfficerFacts where
  personIdentity : Nat
  qualifiesAsPeaceOfficerUnderReferencedSection1 : Prop

def DVASection1PeaceOfficerQualifies
    (f : DVASection1PeaceOfficerFacts) : Prop :=
  f.qualifiesAsPeaceOfficerUnderReferencedSection1

theorem dva_s1_peace_officer_preserves_external_qualification
    (f : DVASection1PeaceOfficerFacts)
    (h : DVASection1PeaceOfficerQualifies f) :
    f.qualifiesAsPeaceOfficerUnderReferencedSection1 :=
  h

theorem dva_s1_peace_officer_does_not_add_DVA_qualification
    (f : DVASection1PeaceOfficerFacts) :
    DVASection1PeaceOfficerQualifies f =
      f.qualifiesAsPeaceOfficerUnderReferencedSection1 :=
  rfl

example : DVASection1PeaceOfficerQualifies
    { personIdentity := 1
      qualifiesAsPeaceOfficerUnderReferencedSection1 := True } := by
  simp [DVASection1PeaceOfficerQualifies]

example : ¬ DVASection1PeaceOfficerQualifies
    { personIdentity := 2
      qualifiesAsPeaceOfficerUnderReferencedSection1 := False } := by
  simp [DVASection1PeaceOfficerQualifies]

end DomesticViolenceAct
