import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# Section 1 “complainant” definition source-unit mapping

Canonical parent: DVA:s1-def:L142:complainant.
The definition is one unnumbered source unit. The DVA-only model preserves
the direct complainant route and the child-in-care extension as distinct
interpretations without inventing enacted paragraph children.
-/

inductive DVASection1ComplainantSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

inductive DVASection1ComplainantRouteKind
  | directComplainant
  | childInCareOfComplainant
  deriving DecidableEq, Repr

def dvaSection1ComplainantSourceUnits :
    List DVASection1ComplainantSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ComplainantRouteKinds :
    List DVASection1ComplainantRouteKind :=
  [ .directComplainant, .childInCareOfComplainant ]

def dvaSection1ComplainantRouteKindsForSourceUnit :
    DVASection1ComplainantSourceUnit → List DVASection1ComplainantRouteKind
  | .unnumberedDefinition => [ .directComplainant, .childInCareOfComplainant ]

def dvaSection1ComplainantSourceUnitId :
    DVASection1ComplainantSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L142:complainant"

def dvaSection1ComplainantSourceUnitIds : List String :=
  dvaSection1ComplainantSourceUnits.map dvaSection1ComplainantSourceUnitId

theorem dva_s1_complainant_source_unit_inventory_has_one_entry :
    dvaSection1ComplainantSourceUnits.length = 1 := by
  decide

theorem dva_s1_complainant_definition_has_two_model_routes :
    dvaSection1ComplainantRouteKinds.length = 2 := by
  decide

theorem dva_s1_complainant_source_unit_is_exact_two_route_image :
    dvaSection1ComplainantRouteKinds =
      dvaSection1ComplainantSourceUnits.flatMap
        dvaSection1ComplainantRouteKindsForSourceUnit := by
  rfl

theorem dva_s1_complainant_child_in_care_route_does_not_add_child_relationship_or_violence
    (facts : DVASection1ChildInCareOfComplainantFacts)
    (qualifies : DVASection1ComplainantQualifies (.childInCare facts)) :
    DVASection1Child facts.childAgeInYears ∧
      DVASection1DirectComplainantQualifies facts.primaryComplainantFacts ∧
      facts.childInCareOfPrimaryComplainant :=
  ⟨qualifies.1, qualifies.2.1, qualifies.2.2⟩

end DomesticViolenceAct
