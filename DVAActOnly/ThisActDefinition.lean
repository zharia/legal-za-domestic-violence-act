import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): final "this Act" definition

The DVA definition says that "this Act" includes "the regulations". Under the
binding project boundary, this module records only that literal DVA
cross-reference as an opaque external symbol. It does not import, define,
enumerate, interpret or formalise any regulation.
-/

inductive DVASection1ThisActExternalReference
  | regulations
  deriving DecidableEq, Repr

def dvaSection1ThisActIncludedReferences :
    List DVASection1ThisActExternalReference :=
  [.regulations]

theorem dva_s1_this_act_has_one_literal_external_reference :
    dvaSection1ThisActIncludedReferences.length = 1 := by decide

theorem dva_s1_this_act_reference_is_regulations :
    dvaSection1ThisActIncludedReferences = [.regulations] := rfl

/-- The reference is intentionally opaque: no proposition about the contents,
validity, interpretation or operation of regulations is supplied here. -/
opaque DVASection1RegulationsContent : Prop

theorem dva_s1_this_act_does_not_define_regulations_content :
    DVASection1RegulationsContent → DVASection1RegulationsContent :=
  id

end DomesticViolenceAct
