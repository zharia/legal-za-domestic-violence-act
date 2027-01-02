import DVAActOnly.EconomicAbuse

namespace DomesticViolenceAct

/-!
# Section 1 “economic abuse” source-unit mapping

Canonical parent: DVA:s1-def:L250:economic-abuse.
Four top-level paragraph routes are distinct. Paragraph (d) has two nested
coercion targets. The model's open-ended “includes” route remains separate
and is not misrepresented as an enacted fifth paragraph.
-/

inductive DVASection1EconomicAbuseSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

inductive DVASection1EconomicAbuseRoute
  | deprivation
  | disposal
  | useOfResources
  | coercion
  deriving DecidableEq, Repr

def dvaSection1EconomicAbuseSourceUnits :
    List DVASection1EconomicAbuseSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD ]

def dvaSection1EconomicAbuseRouteForSourceUnit :
    DVASection1EconomicAbuseSourceUnit → DVASection1EconomicAbuseRoute
  | .paragraphA => .deprivation
  | .paragraphB => .disposal
  | .paragraphC => .useOfResources
  | .paragraphD => .coercion

def dvaSection1EconomicAbuseSourceUnitForRoute :
    DVASection1EconomicAbuseRoute → DVASection1EconomicAbuseSourceUnit
  | .deprivation => .paragraphA
  | .disposal => .paragraphB
  | .useOfResources => .paragraphC
  | .coercion => .paragraphD

def dvaSection1EconomicAbuseEvidenceRoute :
    DVASection1EconomicAbuseEvidence → Option DVASection1EconomicAbuseRoute
  | .deprivation _ => some .deprivation
  | .disposal _ => some .disposal
  | .useOfResources _ => some .useOfResources
  | .coercion _ => some .coercion
  | .otherIncluded _ => none

def dvaSection1EconomicAbuseSourceUnitId :
    DVASection1EconomicAbuseSourceUnit → String
  | .paragraphA => "DVA:s-1:L252:a"
  | .paragraphB => "DVA:s-1:L257:b"
  | .paragraphC => "DVA:s-1:L260:c"
  | .paragraphD => "DVA:s-1:L262:d"

def dvaSection1EconomicAbuseSourceUnitIds : List String :=
  dvaSection1EconomicAbuseSourceUnits.map dvaSection1EconomicAbuseSourceUnitId

theorem dva_s1_economic_abuse_source_unit_route_roundtrip
    (unit : DVASection1EconomicAbuseSourceUnit) :
    dvaSection1EconomicAbuseSourceUnitForRoute
      (dvaSection1EconomicAbuseRouteForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_economic_abuse_route_source_unit_roundtrip
    (route : DVASection1EconomicAbuseRoute) :
    dvaSection1EconomicAbuseRouteForSourceUnit
      (dvaSection1EconomicAbuseSourceUnitForRoute route) = route := by
  cases route <;> rfl

theorem dva_s1_economic_abuse_source_unit_inventory_has_four_entries :
    dvaSection1EconomicAbuseSourceUnits.length = 4 := by
  decide

theorem dva_s1_economic_abuse_source_units_are_exact_route_image :
    [DVASection1EconomicAbuseRoute.deprivation,
     DVASection1EconomicAbuseRoute.disposal,
     DVASection1EconomicAbuseRoute.useOfResources,
     DVASection1EconomicAbuseRoute.coercion] =
      dvaSection1EconomicAbuseSourceUnits.map
        dvaSection1EconomicAbuseRouteForSourceUnit := by
  rfl

theorem dva_s1_economic_abuse_other_included_is_not_a_paragraph_route
    (facts : DVASection1EconomicOtherIncludedFacts) :
    dvaSection1EconomicAbuseEvidenceRoute (.otherIncluded facts) = none := rfl

inductive DVASection1EconomicCoercionSourceUnit
  | relinquishAssetsOrIncome
  | signFinancialManagementDocument
  deriving DecidableEq, Repr

def dvaSection1EconomicCoercionSourceUnits :
    List DVASection1EconomicCoercionSourceUnit :=
  [ .relinquishAssetsOrIncome, .signFinancialManagementDocument ]

def dvaSection1EconomicCoercionTargetForSourceUnit :
    DVASection1EconomicCoercionSourceUnit → DVASection1EconomicCoercionTarget
  | .relinquishAssetsOrIncome => .relinquishControlOverAssetsOrIncome
  | .signFinancialManagementDocument =>
      .signLegalDocumentEnablingAnotherPersonToManageFinances

def dvaSection1EconomicCoercionSourceUnitId :
    DVASection1EconomicCoercionSourceUnit → String
  | .relinquishAssetsOrIncome => "DVA:s-1:L264:i"
  | .signFinancialManagementDocument => "DVA:s-1:L266:ii"

def dvaSection1EconomicCoercionSourceUnitIds : List String :=
  dvaSection1EconomicCoercionSourceUnits.map
    dvaSection1EconomicCoercionSourceUnitId

theorem dva_s1_economic_coercion_source_unit_inventory_has_two_entries :
    dvaSection1EconomicCoercionSourceUnits.length = 2 := by
  decide

theorem dva_s1_economic_coercion_source_units_are_exact_target_image :
    dvaSection1EconomicCoercionTargets =
      dvaSection1EconomicCoercionSourceUnits.map
        dvaSection1EconomicCoercionTargetForSourceUnit := by
  rfl

end DomesticViolenceAct
