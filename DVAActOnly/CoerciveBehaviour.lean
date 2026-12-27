import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: coercive behaviour

This module formalises only the two alternatives in the DVA definition of
"coercive behaviour", inserted by Act 14 of 2021, section 2. The complainant's
lawful-right status remains an opaque factual/legal qualification; no external
statute or general legal test is imported.
-/

inductive DVASection1CoerciveBehaviourMechanism
  | compelComplainantToAbstainFromLawfulAct
  | compelComplainantToDoActTheyMayLawfullyAbstainFrom
  deriving DecidableEq, Repr

def dvaSection1CoerciveBehaviourMechanisms :
    List DVASection1CoerciveBehaviourMechanism :=
  [ .compelComplainantToAbstainFromLawfulAct
  , .compelComplainantToDoActTheyMayLawfullyAbstainFrom ]

theorem dva_s1_coercive_behaviour_has_two_alternatives :
    dvaSection1CoerciveBehaviourMechanisms.length = 2 := by decide

structure DVASection1CoerciveBehaviourFacts where
  mechanism : DVASection1CoerciveBehaviourMechanism
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  complainantWasCompelledOrForced : Prop
  complainantHasLawfulRightToDoAct : Prop := False
  complainantHasLawfulRightToAbstainFromAct : Prop := False

def DVASection1CoerciveBehaviourQualifies
    (f : DVASection1CoerciveBehaviourFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    f.complainantWasCompelledOrForced ∧
    match f.mechanism with
    | .compelComplainantToAbstainFromLawfulAct =>
        f.complainantHasLawfulRightToDoAct
    | .compelComplainantToDoActTheyMayLawfullyAbstainFrom =>
        f.complainantHasLawfulRightToAbstainFromAct

def DVASection1CoerciveBehaviourFacts.form
    (_f : DVASection1CoerciveBehaviourFacts) :
    DVASection1DomesticViolenceForm :=
  .coerciveBehaviour

theorem dva_s1_coercive_behaviour_requires_same_respondent_actor
    (f : DVASection1CoerciveBehaviourFacts)
    (h : DVASection1CoerciveBehaviourQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_coercive_behaviour_requires_compulsion_or_force
    (f : DVASection1CoerciveBehaviourFacts)
    (h : DVASection1CoerciveBehaviourQualifies f) :
    f.complainantWasCompelledOrForced :=
  h.2.1

theorem dva_s1_coercive_behaviour_abstention_route_requires_lawful_right_to_do
    (f : DVASection1CoerciveBehaviourFacts)
    (h : DVASection1CoerciveBehaviourQualifies f)
    (hRoute : f.mechanism = .compelComplainantToAbstainFromLawfulAct) :
    f.complainantHasLawfulRightToDoAct := by
  simp [DVASection1CoerciveBehaviourQualifies,hRoute] at h
  exact h.2.2

theorem dva_s1_coercive_behaviour_action_route_requires_lawful_right_to_abstain
    (f : DVASection1CoerciveBehaviourFacts)
    (h : DVASection1CoerciveBehaviourQualifies f)
    (hRoute : f.mechanism =
      .compelComplainantToDoActTheyMayLawfullyAbstainFrom) :
    f.complainantHasLawfulRightToAbstainFromAct := by
  simp [DVASection1CoerciveBehaviourQualifies,hRoute] at h
  exact h.2.2

example : DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToAbstainFromLawfulAct
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToDoAct := True } := by
  simp [DVASection1CoerciveBehaviourQualifies]

example : DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToDoActTheyMayLawfullyAbstainFrom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToAbstainFromAct := True } := by
  simp [DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToAbstainFromLawfulAct
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToDoAct := False } := by
  simp [DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToDoActTheyMayLawfullyAbstainFrom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToAbstainFromAct := False } := by
  simp [DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToAbstainFromLawfulAct
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantWasCompelledOrForced := False
      complainantHasLawfulRightToDoAct := True } := by
  simp [DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection1CoerciveBehaviourQualifies
    { mechanism := .compelComplainantToDoActTheyMayLawfullyAbstainFrom
      respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToAbstainFromAct := True } := by
  simp [DVASection1CoerciveBehaviourQualifies]

end DomesticViolenceAct
