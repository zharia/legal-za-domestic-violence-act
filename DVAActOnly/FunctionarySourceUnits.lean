import DVAActOnly.Functionary

namespace DomesticViolenceAct

/-!
# Section 1 “functionary” definition source-unit mapping

Canonical parent: DVA:s1-def:L354:functionary.
Paragraph (a) contains six direct occupational/care routes; paragraph (b)
contains the distinct s 2A(1) designation route. No designation route is
collapsed into the direct routes.
-/

inductive DVASection1FunctionarySourceUnit
  | paragraphA
  | paragraphB
  deriving DecidableEq, Repr

def dvaSection1FunctionarySourceUnits :
    List DVASection1FunctionarySourceUnit :=
  [ .paragraphA, .paragraphB ]

def dvaSection1FunctionaryRoutesForSourceUnit :
    DVASection1FunctionarySourceUnit →
      List DVASection1FunctionaryRoute
  | .paragraphA =>
      [ .medicalPractitioner, .healthCarePersonnel, .socialWorker
      , .publicHealthEstablishmentOfficial, .educator, .careGiver ]
  | .paragraphB => [ .additionalPersonDesignatedUnderSection2A1 ]

def dvaSection1FunctionarySourceUnitId :
    DVASection1FunctionarySourceUnit → String
  | .paragraphA => "DVA:s-1:L356:a"
  | .paragraphB => "DVA:s-1:L359:b"

def dvaSection1FunctionarySourceUnitIds : List String :=
  dvaSection1FunctionarySourceUnits.map dvaSection1FunctionarySourceUnitId

theorem dva_s1_functionary_source_unit_inventory_has_two_entries :
    dvaSection1FunctionarySourceUnits.length = 2 := by
  decide

theorem dva_s1_functionary_source_units_are_exact_route_image :
    dvaSection1FunctionaryRoutes =
      dvaSection1FunctionarySourceUnits.flatMap
        dvaSection1FunctionaryRoutesForSourceUnit := by
  rfl

theorem dva_s1_functionary_paragraph_a_has_six_routes :
    (dvaSection1FunctionaryRoutesForSourceUnit .paragraphA).length = 6 := by
  decide

theorem dva_s1_functionary_paragraph_b_has_one_route :
    (dvaSection1FunctionaryRoutesForSourceUnit .paragraphB).length = 1 := by
  decide

end DomesticViolenceAct
