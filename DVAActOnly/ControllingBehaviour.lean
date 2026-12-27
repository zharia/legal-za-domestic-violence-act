import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: controlling behaviour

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

def dvaSection1ControllingBehaviourIllustrations :
    List DVASection1ControllingBehaviourIllustration :=
  [ .isolatingFromSourcesOfSupport
  , .exploitingResourcesOrCapacitiesForPersonalGain
  , .deprivingMeansForIndependenceResistanceOrEscape
  , .regulatingEverydayBehaviour ]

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
