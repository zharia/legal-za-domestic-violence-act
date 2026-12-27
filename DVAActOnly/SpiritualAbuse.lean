import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: spiritual abuse

This module formalises only the three routes in the DVA's section 1 definition
of "spiritual abuse", inserted by Act 14 of 2021, section 2. No external
constitutional, religious, policy or case-law test is imported.
-/

inductive DVASection1SpiritualAbuseMechanism
  | advocacyOfHatredConstitutingIncitement
  | preventionOfConstitutionalFreedom
  | manipulationOfBeliefsToJustifyOrRationaliseAbuse
  deriving DecidableEq, Repr

def dvaSection1SpiritualAbuseMechanisms :
    List DVASection1SpiritualAbuseMechanism :=
  [ .advocacyOfHatredConstitutingIncitement
  , .preventionOfConstitutionalFreedom
  , .manipulationOfBeliefsToJustifyOrRationaliseAbuse ]

theorem dva_s1_spiritual_abuse_has_three_routes :
    dvaSection1SpiritualAbuseMechanisms.length = 3 := by decide

inductive DVASection1SpiritualFreedomInterest
  | conscience
  | religion
  | thought
  | belief
  | opinion
  | externalManifestationOfReligiousOrSpiritualConvictions
  deriving DecidableEq, Repr

def dvaSection1SpiritualFreedomInterests :
    List DVASection1SpiritualFreedomInterest :=
  [ .conscience
  , .religion
  , .thought
  , .belief
  , .opinion
  , .externalManifestationOfReligiousOrSpiritualConvictions ]

theorem dva_s1_spiritual_abuse_has_six_freedom_interests :
    dvaSection1SpiritualFreedomInterests.length = 6 := by decide

structure DVASection1SpiritualAbuseFacts where
  mechanism : DVASection1SpiritualAbuseMechanism
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat

  hatredAdvocatedAgainstComplainantBecauseOfReligiousOrSpiritualBeliefs : Prop := False
  advocacyConstitutesIncitementToCauseHarmToComplainant : Prop := False

  complainantPreventedFromExercisingConstitutionalFreedom : Prop := False
  spiritualFreedomInterferences : List DVASection1SpiritualFreedomInterest := []

  complainantBeliefsManipulatedToJustifyOrRationaliseAbuse : Prop := False

def DVASection1SpiritualAbuseActorLinked
    (f : DVASection1SpiritualAbuseFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity

def DVASection1SpiritualAbuseQualifies
    (f : DVASection1SpiritualAbuseFacts) : Prop :=
  DVASection1SpiritualAbuseActorLinked f ∧
    match f.mechanism with
    | .advocacyOfHatredConstitutingIncitement =>
        f.hatredAdvocatedAgainstComplainantBecauseOfReligiousOrSpiritualBeliefs ∧
        f.advocacyConstitutesIncitementToCauseHarmToComplainant
    | .preventionOfConstitutionalFreedom =>
        f.complainantPreventedFromExercisingConstitutionalFreedom ∧
        ¬ f.spiritualFreedomInterferences.isEmpty
    | .manipulationOfBeliefsToJustifyOrRationaliseAbuse =>
        f.complainantBeliefsManipulatedToJustifyOrRationaliseAbuse

def DVASection1SpiritualAbuseFacts.form
    (_f : DVASection1SpiritualAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .spiritualAbuse

theorem dva_s1_spiritual_abuse_requires_same_respondent_actor
    (f : DVASection1SpiritualAbuseFacts)
    (h : DVASection1SpiritualAbuseQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_spiritual_abuse_advocacy_requires_hatred_and_inciting_harm
    (f : DVASection1SpiritualAbuseFacts)
    (h : DVASection1SpiritualAbuseQualifies f)
    (hRoute : f.mechanism =
      .advocacyOfHatredConstitutingIncitement) :
    f.hatredAdvocatedAgainstComplainantBecauseOfReligiousOrSpiritualBeliefs ∧
      f.advocacyConstitutesIncitementToCauseHarmToComplainant := by
  simp [DVASection1SpiritualAbuseQualifies,hRoute] at h
  exact h.2

theorem dva_s1_spiritual_abuse_freedom_route_requires_prevention_and_interest
    (f : DVASection1SpiritualAbuseFacts)
    (h : DVASection1SpiritualAbuseQualifies f)
    (hRoute : f.mechanism = .preventionOfConstitutionalFreedom) :
    f.complainantPreventedFromExercisingConstitutionalFreedom ∧
      ¬ f.spiritualFreedomInterferences.isEmpty := by
  simp [DVASection1SpiritualAbuseQualifies,hRoute] at h
  exact h.2

example : DVASection1SpiritualAbuseQualifies
    { mechanism := .advocacyOfHatredConstitutingIncitement
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      hatredAdvocatedAgainstComplainantBecauseOfReligiousOrSpiritualBeliefs := True
      advocacyConstitutesIncitementToCauseHarmToComplainant := True } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : ¬ DVASection1SpiritualAbuseQualifies
    { mechanism := .advocacyOfHatredConstitutingIncitement
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      hatredAdvocatedAgainstComplainantBecauseOfReligiousOrSpiritualBeliefs := True
      advocacyConstitutesIncitementToCauseHarmToComplainant := False } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : DVASection1SpiritualAbuseQualifies
    { mechanism := .preventionOfConstitutionalFreedom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantPreventedFromExercisingConstitutionalFreedom := True
      spiritualFreedomInterferences := [.conscience] } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : DVASection1SpiritualAbuseQualifies
    { mechanism := .preventionOfConstitutionalFreedom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantPreventedFromExercisingConstitutionalFreedom := True
      spiritualFreedomInterferences :=
        [.religion,.thought,.belief,.opinion,
          .externalManifestationOfReligiousOrSpiritualConvictions] } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : ¬ DVASection1SpiritualAbuseQualifies
    { mechanism := .preventionOfConstitutionalFreedom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantPreventedFromExercisingConstitutionalFreedom := True
      spiritualFreedomInterferences := [] } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : DVASection1SpiritualAbuseQualifies
    { mechanism := .manipulationOfBeliefsToJustifyOrRationaliseAbuse
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantBeliefsManipulatedToJustifyOrRationaliseAbuse := True } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : ¬ DVASection1SpiritualAbuseQualifies
    { mechanism := .manipulationOfBeliefsToJustifyOrRationaliseAbuse
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantBeliefsManipulatedToJustifyOrRationaliseAbuse := False } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : ¬ DVASection1SpiritualAbuseQualifies
    { mechanism := .manipulationOfBeliefsToJustifyOrRationaliseAbuse
      respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      complainantBeliefsManipulatedToJustifyOrRationaliseAbuse := True } := by
  simp [DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

end DomesticViolenceAct
