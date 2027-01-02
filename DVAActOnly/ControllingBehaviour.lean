import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: controlling behaviour

Canonical source unit: `DVA:s1-def:L146:controlling-behaviour` (Act 14 of 2021, s 2).

This module formalises the DVA definition of "controlling behaviour" inserted
by Act 14 of 2021, section 2. The opening dependence/subservience effect is
the qualification gateway. The four "includes" examples are illustrative,
not exhaustive, and therefore do not form a closed list of qualifying conduct.
-/

inductive DVASection1ControllingBehaviourEffect
  | makesComplainantDependentOnRespondent
  | makesComplainantSubservientToRespondent
  deriving DecidableEq, Repr

def dvaSection1ControllingBehaviourEffects :
    List DVASection1ControllingBehaviourEffect :=
  [ .makesComplainantDependentOnRespondent
  , .makesComplainantSubservientToRespondent ]

theorem dva_s1_controlling_behaviour_has_two_effect_alternatives :
    dvaSection1ControllingBehaviourEffects.length = 2 := by decide

inductive DVASection1ControllingBehaviourIllustration
  | isolatingFromSourcesOfSupport
  | exploitingResourcesOrCapacitiesForPersonalGain
  | deprivingMeansForIndependenceResistanceOrEscape
  | regulatingEverydayBehaviour
  deriving DecidableEq, Repr

/-- The four nested source units for the enacted “includes” illustrations.
The opening dependence/subservience effects remain in the parent definition. -/
inductive DVASection1ControllingBehaviourSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def dvaSection1ControllingBehaviourSourceUnits :
    List DVASection1ControllingBehaviourSourceUnit :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD]

def dvaSection1ControllingBehaviourIllustrationForSourceUnit :
    DVASection1ControllingBehaviourSourceUnit →
      DVASection1ControllingBehaviourIllustration
  | .paragraphA => .isolatingFromSourcesOfSupport
  | .paragraphB => .exploitingResourcesOrCapacitiesForPersonalGain
  | .paragraphC => .deprivingMeansForIndependenceResistanceOrEscape
  | .paragraphD => .regulatingEverydayBehaviour

def dvaSection1ControllingBehaviourSourceUnitForIllustration :
    DVASection1ControllingBehaviourIllustration →
      DVASection1ControllingBehaviourSourceUnit
  | .isolatingFromSourcesOfSupport => .paragraphA
  | .exploitingResourcesOrCapacitiesForPersonalGain => .paragraphB
  | .deprivingMeansForIndependenceResistanceOrEscape => .paragraphC
  | .regulatingEverydayBehaviour => .paragraphD

theorem dva_s1_controlling_behaviour_source_unit_illustration_roundtrip
    (unit : DVASection1ControllingBehaviourSourceUnit) :
    dvaSection1ControllingBehaviourSourceUnitForIllustration
      (dvaSection1ControllingBehaviourIllustrationForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_controlling_behaviour_illustration_source_unit_roundtrip
    (illustration : DVASection1ControllingBehaviourIllustration) :
    dvaSection1ControllingBehaviourIllustrationForSourceUnit
      (dvaSection1ControllingBehaviourSourceUnitForIllustration illustration) =
        illustration := by
  cases illustration <;> rfl

theorem dva_s1_controlling_behaviour_source_unit_inventory_has_four_entries :
    dvaSection1ControllingBehaviourSourceUnits.length = 4 := by
  decide

def dvaSection1ControllingBehaviourIllustrations :
    List DVASection1ControllingBehaviourIllustration :=
  [ .isolatingFromSourcesOfSupport
  , .exploitingResourcesOrCapacitiesForPersonalGain
  , .deprivingMeansForIndependenceResistanceOrEscape
  , .regulatingEverydayBehaviour ]

theorem dva_s1_controlling_behaviour_source_units_are_exact_illustration_image :
    dvaSection1ControllingBehaviourIllustrations =
      dvaSection1ControllingBehaviourSourceUnits.map
        dvaSection1ControllingBehaviourIllustrationForSourceUnit := by
  rfl


theorem dva_s1_controlling_behaviour_has_four_express_illustrations :
    dvaSection1ControllingBehaviourIllustrations.length = 4 := by decide

structure DVASection1ControllingBehaviourFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  behaviourTowardsComplainant : Prop
  effects : List DVASection1ControllingBehaviourEffect
  expressIllustrationsPresent : List DVASection1ControllingBehaviourIllustration := []

def DVASection1ControllingBehaviourQualifies
    (f : DVASection1ControllingBehaviourFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    f.behaviourTowardsComplainant ∧
    ¬ f.effects.isEmpty

def DVASection1ControllingBehaviourFacts.form
    (_f : DVASection1ControllingBehaviourFacts) :
    DVASection1DomesticViolenceForm :=
  .controllingBehaviour

theorem dva_s1_controlling_behaviour_requires_same_respondent_actor
    (f : DVASection1ControllingBehaviourFacts)
    (h : DVASection1ControllingBehaviourQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_controlling_behaviour_requires_behaviour_towards_complainant
    (f : DVASection1ControllingBehaviourFacts)
    (h : DVASection1ControllingBehaviourQualifies f) :
    f.behaviourTowardsComplainant :=
  h.2.1

theorem dva_s1_controlling_behaviour_requires_dependence_or_subservience_effect
    (f : DVASection1ControllingBehaviourFacts)
    (h : DVASection1ControllingBehaviourQualifies f) :
    f.effects ≠ [] :=
  by
    simpa using h.2.2

/-- The "includes" examples are not a closed qualification list. A behaviour
meeting the opening gateway can qualify without one of the four examples. -/
example : DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantDependentOnRespondent]
      expressIllustrationsPresent := [] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantSubservientToRespondent]
      expressIllustrationsPresent := [.isolatingFromSourcesOfSupport] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantDependentOnRespondent]
      expressIllustrationsPresent := [.exploitingResourcesOrCapacitiesForPersonalGain] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantSubservientToRespondent]
      expressIllustrationsPresent :=
        [.deprivingMeansForIndependenceResistanceOrEscape] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantDependentOnRespondent]
      expressIllustrationsPresent := [.regulatingEverydayBehaviour] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : ¬ DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := []
      expressIllustrationsPresent := [.isolatingFromSourcesOfSupport] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : ¬ DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      behaviourTowardsComplainant := False
      effects := [.makesComplainantDependentOnRespondent] } := by
  simp [DVASection1ControllingBehaviourQualifies]

example : ¬ DVASection1ControllingBehaviourQualifies
    { respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      behaviourTowardsComplainant := True
      effects := [.makesComplainantDependentOnRespondent] } := by
  simp [DVASection1ControllingBehaviourQualifies]

end DomesticViolenceAct
