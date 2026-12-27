import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: intimidation

The DVA's four statutory paragraphs are represented as eight concrete routes.
The target of violence/property damage may be the complainant or another person.
Every route requires the intent to compel the complainant to do or refrain from
doing an act that the complainant has a lawful right to do or refrain from.
The electronic-communication/fear conditions apply only to paragraph (d).
-/

inductive DVASection1IntimidationRoute
  | physicalViolence (targetIdentity : Nat) (violenceOccurs : Prop)
  | propertyDamage (propertyOwnerIdentity : Nat) (damageOccurs : Prop)
  | threatOfPhysicalViolence (targetIdentity : Nat) (threatOccurs : Prop)
  | threatOfPropertyDamage (propertyOwnerIdentity : Nat) (threatOccurs : Prop)
  | deprivationOfLiberty (targetIdentity : Nat) (deprivationOccurs : Prop)
  | threatOfLibertyDeprivation (targetIdentity : Nat) (threatOccurs : Prop)
  | electronicThreatOfPhysicalViolence
      (targetIdentity : Nat) (conveyedElectronically : Prop)
      (inducesFearInComplainant : Prop)
  | electronicThreatOfPropertyDamage
      (propertyOwnerIdentity : Nat) (conveyedElectronically : Prop)
      (inducesFearInComplainant : Prop)
  deriving Repr

inductive DVASection1IntimidationParagraph
  | actualViolenceOrPropertyDamage
  | threatOfViolenceOrPropertyDamage
  | libertyDeprivationOrThreat
  | electronicThreatInducingFear
  deriving DecidableEq, Repr

def DVASection1IntimidationRouteParagraph :
    DVASection1IntimidationRoute → DVASection1IntimidationParagraph
  | .physicalViolence _ _ => .actualViolenceOrPropertyDamage
  | .propertyDamage _ _ => .actualViolenceOrPropertyDamage
  | .threatOfPhysicalViolence _ _ => .threatOfViolenceOrPropertyDamage
  | .threatOfPropertyDamage _ _ => .threatOfViolenceOrPropertyDamage
  | .deprivationOfLiberty _ _ => .libertyDeprivationOrThreat
  | .threatOfLibertyDeprivation _ _ => .libertyDeprivationOrThreat
  | .electronicThreatOfPhysicalViolence _ _ _ => .electronicThreatInducingFear
  | .electronicThreatOfPropertyDamage _ _ _ => .electronicThreatInducingFear

def DVASection1IntimidationRouteQualifies
    (route : DVASection1IntimidationRoute) : Prop :=
  match route with
  | .physicalViolence _ violence => violence
  | .propertyDamage _ damage => damage
  | .threatOfPhysicalViolence _ threat => threat
  | .threatOfPropertyDamage _ threat => threat
  | .deprivationOfLiberty _ deprivation => deprivation
  | .threatOfLibertyDeprivation _ threat => threat
  | .electronicThreatOfPhysicalViolence _ electronic fear =>
      electronic ∧ fear
  | .electronicThreatOfPropertyDamage _ electronic fear =>
      electronic ∧ fear

structure DVASection1IntimidationFacts where
  complainantIdentity : Nat
  route : DVASection1IntimidationRoute
  intentToCompelComplainantToDoOrAbstainFromLawfulAct : Prop

def DVASection1IntimidationQualifies
    (f : DVASection1IntimidationFacts) : Prop :=
  DVASection1IntimidationRouteQualifies f.route ∧
    f.intentToCompelComplainantToDoOrAbstainFromLawfulAct

def dvaSection1IntimidationParagraphs :
    List DVASection1IntimidationParagraph :=
  [ .actualViolenceOrPropertyDamage
  , .threatOfViolenceOrPropertyDamage
  , .libertyDeprivationOrThreat
  , .electronicThreatInducingFear ]

def dvaSection1IntimidationRoutes :
    List String :=
  [ "physical violence"
  , "property damage"
  , "threat of physical violence"
  , "threat of property damage"
  , "deprivation of liberty"
  , "threat of deprivation of liberty"
  , "electronic threat of physical violence inducing fear"
  , "electronic threat of property damage inducing fear" ]

def DVASection1IntimidationFacts.form
    (_facts : DVASection1IntimidationFacts) :
    DVASection1DomesticViolenceForm :=
  .intimidation

theorem dva_s1_intimidation_has_four_statutory_paragraphs :
    dvaSection1IntimidationParagraphs.length = 4 := by decide

theorem dva_s1_intimidation_has_eight_concrete_routes :
    dvaSection1IntimidationRoutes.length = 8 := by decide

theorem dva_s1_intimidation_requires_compulsion_intent
    (f : DVASection1IntimidationFacts)
    (h : DVASection1IntimidationQualifies f) :
    f.intentToCompelComplainantToDoOrAbstainFromLawfulAct :=
  h.2

theorem dva_s1_intimidation_electronic_routes_require_communication_and_fear
    (route : DVASection1IntimidationRoute)
    (hParagraph : DVASection1IntimidationRouteParagraph route =
      .electronicThreatInducingFear)
    (h : DVASection1IntimidationRouteQualifies route) :
    match route with
    | .electronicThreatOfPhysicalViolence _ electronic fear =>
        electronic ∧ fear
    | .electronicThreatOfPropertyDamage _ electronic fear =>
        electronic ∧ fear
    | _ => False := by
  cases route <;> simp_all [DVASection1IntimidationRouteParagraph,
    DVASection1IntimidationRouteQualifies]

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .physicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := False } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .propertyDamage 3 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfPhysicalViolence 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfPropertyDamage 3 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .deprivationOfLiberty 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .threatOfLibertyDeprivation 2 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPhysicalViolence 2 True True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPhysicalViolence 2 True False
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPropertyDamage 3 True True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

example : ¬ DVASection1IntimidationQualifies
    { complainantIdentity := 1
      route := .electronicThreatOfPropertyDamage 3 False True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True } := by
  decide

end DomesticViolenceAct
