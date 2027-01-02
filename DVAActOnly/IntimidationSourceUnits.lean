import DVAActOnly.Intimidation

namespace DomesticViolenceAct

/-!
# Section 1 “intimidation” source-unit mapping

Canonical parent: DVA:s1-def:L426:intimidation.
Four paragraph units map to eight concrete routes. The common intent to
compel the complainant to do or abstain from a lawful act remains a shared
predicate across all eight routes.
-/

inductive DVASection1IntimidationSourceUnit
  | paragraphA | paragraphB | paragraphC | paragraphD
  deriving DecidableEq, Repr

def dvaSection1IntimidationSourceUnits :
    List DVASection1IntimidationSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD ]

inductive DVASection1IntimidationRouteKind
  | physicalViolence
  | propertyDamage
  | threatOfPhysicalViolence
  | threatOfPropertyDamage
  | deprivationOfLiberty
  | threatOfLibertyDeprivation
  | electronicThreatOfPhysicalViolence
  | electronicThreatOfPropertyDamage
  deriving DecidableEq, Repr

def dvaSection1IntimidationRouteKinds : List DVASection1IntimidationRouteKind :=
  [ .physicalViolence, .propertyDamage, .threatOfPhysicalViolence
  , .threatOfPropertyDamage, .deprivationOfLiberty, .threatOfLibertyDeprivation
  , .electronicThreatOfPhysicalViolence, .electronicThreatOfPropertyDamage ]

def dvaSection1IntimidationParagraphForSourceUnit :
    DVASection1IntimidationSourceUnit → DVASection1IntimidationParagraph
  | .paragraphA => .actualViolenceOrPropertyDamage
  | .paragraphB => .threatOfViolenceOrPropertyDamage
  | .paragraphC => .libertyDeprivationOrThreat
  | .paragraphD => .electronicThreatInducingFear

def dvaSection1IntimidationRouteKindsForSourceUnit :
    DVASection1IntimidationSourceUnit → List DVASection1IntimidationRouteKind
  | .paragraphA => [ .physicalViolence, .propertyDamage ]
  | .paragraphB => [ .threatOfPhysicalViolence, .threatOfPropertyDamage ]
  | .paragraphC => [ .deprivationOfLiberty, .threatOfLibertyDeprivation ]
  | .paragraphD =>
      [ .electronicThreatOfPhysicalViolence, .electronicThreatOfPropertyDamage ]

def dvaSection1IntimidationRouteKindForRoute :
    DVASection1IntimidationRoute → DVASection1IntimidationRouteKind
  | .physicalViolence _ _ => .physicalViolence
  | .propertyDamage _ _ => .propertyDamage
  | .threatOfPhysicalViolence _ _ => .threatOfPhysicalViolence
  | .threatOfPropertyDamage _ _ => .threatOfPropertyDamage
  | .deprivationOfLiberty _ _ => .deprivationOfLiberty
  | .threatOfLibertyDeprivation _ _ => .threatOfLibertyDeprivation
  | .electronicThreatOfPhysicalViolence _ _ _ _ => .electronicThreatOfPhysicalViolence
  | .electronicThreatOfPropertyDamage _ _ _ _ => .electronicThreatOfPropertyDamage

def dvaSection1IntimidationSourceUnitId :
    DVASection1IntimidationSourceUnit → String
  | .paragraphA => "DVA:s-1:L428:a"
  | .paragraphB => "DVA:s-1:L430:b"
  | .paragraphC => "DVA:s-1:L433:c"
  | .paragraphD => "DVA:s-1:L435:d"

def dvaSection1IntimidationSourceUnitIds : List String :=
  dvaSection1IntimidationSourceUnits.map dvaSection1IntimidationSourceUnitId

theorem dva_s1_intimidation_source_unit_inventory_has_four_entries :
    dvaSection1IntimidationSourceUnits.length = 4 := by
  decide

theorem dva_s1_intimidation_source_units_are_exact_paragraph_image :
    dvaSection1IntimidationParagraphs =
      dvaSection1IntimidationSourceUnits.map
        dvaSection1IntimidationParagraphForSourceUnit := by
  rfl

theorem dva_s1_intimidation_source_units_are_exact_eight_route_image :
    dvaSection1IntimidationRouteKinds =
      dvaSection1IntimidationSourceUnits.flatMap
        dvaSection1IntimidationRouteKindsForSourceUnit := by
  rfl

theorem dva_s1_intimidation_route_inventory_has_eight_entries :
    dvaSection1IntimidationRouteKinds.length = 8 := by
  decide

theorem dva_s1_intimidation_electronic_threat_modes_remain_two :
    dvaSection1IntimidationElectronicThreatModes.length = 2 := by
  decide

theorem dva_s1_intimidation_compelled_choices_remain_two :
    dvaSection1IntimidationCompelledChoices.length = 2 := by
  decide

end DomesticViolenceAct
