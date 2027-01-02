import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “child” definition source-unit mapping

Canonical parent: DVA:s1-def:L115:child.
The definition is a single unnumbered unit with a strict under-18 boundary.
No external child-law classification is imported.
-/

inductive DVASection1ChildSourceUnit
  | underEighteen
  deriving DecidableEq, Repr

def dvaSection1ChildSourceUnits : List DVASection1ChildSourceUnit :=
  [ .underEighteen ]

def dvaSection1ChildSourceUnitId :
    DVASection1ChildSourceUnit → String
  | .underEighteen => "DVA:s1-def:L115:child"

def dvaSection1ChildSourceUnitIds : List String :=
  dvaSection1ChildSourceUnits.map dvaSection1ChildSourceUnitId

theorem dva_s1_child_source_unit_inventory_has_one_entry :
    dvaSection1ChildSourceUnits.length = 1 := by
  decide

theorem dva_s1_child_source_unit_is_strictly_under_eighteen
    (ageInYears : Nat) :
    DVASection1Child ageInYears ↔ ageInYears < 18 := Iff.rfl

theorem dva_s1_child_source_unit_rejects_age_eighteen :
    ¬ DVASection1Child 18 :=
  dva_s1_age_eighteen_is_not_child

theorem dva_s1_child_source_unit_accepts_age_seventeen :
    DVASection1Child 17 :=
  dva_s1_age_seventeen_is_child

end DomesticViolenceAct
