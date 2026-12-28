import DVAActOnly.DomesticViolenceForms
import DVAActOnly.SexualAbuse
import DVAActOnly.EmotionalVerbalPsychologicalAbuse
import DVAActOnly.EconomicAbuse
import DVAActOnly.Intimidation
import DVAActOnly.Harassment
import DVAActOnly.SexualHarassment
import DVAActOnly.RelatedPersonAbuse
import DVAActOnly.SpiritualAbuse
import DVAActOnly.DamageToProperty
import DVAActOnly.ElderAbuse
import DVAActOnly.CoerciveBehaviour
import DVAActOnly.ControllingBehaviour
import DVAActOnly.ChildExposure
import DVAActOnly.UnauthorisedEntry
import DVAActOnly.ResidualConduct

namespace DomesticViolenceAct

/-!
# DVA section 1: domestic-violence umbrella composition

This module composes the sixteen DVA form-specific predicates. A case carries
one typed evidence constructor; its statutory form and complainant identity
are derived from that evidence. A separately claimed form must match the
constructor, and the constituent predicate must itself qualify.

No general harm/reasonable-belief condition is added here. That condition is
already internal to residual paragraph (j) and is not imposed on paragraphs
(a)–(i). Likewise, respondent/third-party attribution remains governed by the
DVA's respondent definition, subsection 1(2)(c), and any form-specific
predicate that expressly requires it; this umbrella does not invent a
universal actor condition absent from the enumerated form wording.
-/

inductive DVASection1DomesticViolenceEvidence
  | physicalAbuse (facts : DVASection1PhysicalAbuseFacts)
  | sexualAbuse (facts : DVASection1SexualAbuseFacts)
  | emotionalVerbalPsychologicalAbuse (facts : DVASection1EmotionalAbuseFacts)
  | economicAbuse (evidence : DVASection1EconomicAbuseEvidence)
  | intimidation (facts : DVASection1IntimidationFacts)
  | harassment (facts : DVASection1HarassmentFacts)
  | sexualHarassment (facts : DVASection1SexualHarassmentFacts)
  | relatedPersonAbuse (facts : DVASection1RelatedPersonAbuseFacts)
  | spiritualAbuse (facts : DVASection1SpiritualAbuseFacts)
  | damageToProperty (facts : DVASection1DamageToPropertyFacts)
  | elderAbuse (facts : DVASection1ElderAbuseFacts)
  | coerciveBehaviour (facts : DVASection1CoerciveBehaviourFacts)
  | controllingBehaviour (facts : DVASection1ControllingBehaviourFacts)
  | exposingChildToDomesticViolence (facts : DVASection1ChildExposureFacts)
  | unauthorisedEntry (facts : DVASection1UnauthorisedEntryFacts)
  | residualConduct (facts : DVASection1ResidualDomesticViolenceFacts)

def DVASection1DomesticViolenceEvidenceForm :
    DVASection1DomesticViolenceEvidence → DVASection1DomesticViolenceForm
  | .physicalAbuse _ => .physicalAbuse
  | .sexualAbuse _ => .sexualAbuse
  | .emotionalVerbalPsychologicalAbuse _ => .emotionalVerbalPsychologicalAbuse
  | .economicAbuse _ => .economicAbuse
  | .intimidation _ => .intimidation
  | .harassment _ => .harassment
  | .sexualHarassment _ => .sexualHarassment
  | .relatedPersonAbuse _ => .relatedPersonAbuse
  | .spiritualAbuse _ => .spiritualAbuse
  | .damageToProperty _ => .damageToProperty
  | .elderAbuse _ => .elderAbuse
  | .coerciveBehaviour _ => .coerciveBehaviour
  | .controllingBehaviour _ => .controllingBehaviour
  | .exposingChildToDomesticViolence _ => .exposingChildToDomesticViolence
  | .unauthorisedEntry _ => .unauthorisedEntry
  | .residualConduct _ => .residualConduct

def DVASection1DomesticViolenceEvidenceComplainantIdentity :
    DVASection1DomesticViolenceEvidence → Nat
  | .physicalAbuse facts => facts.complainantIdentity
  | .sexualAbuse facts => facts.complainantIdentity
  | .emotionalVerbalPsychologicalAbuse facts => facts.complainantIdentity
  | .economicAbuse (.deprivation facts) => facts.complainantIdentity
  | .economicAbuse (.disposal facts) => facts.complainantIdentity
  | .economicAbuse (.useOfResources facts) => facts.complainantIdentity
  | .economicAbuse (.coercion facts) => facts.complainantIdentity
  | .economicAbuse (.otherIncluded facts) => facts.complainantIdentity
  | .intimidation facts => facts.complainantIdentity
  | .harassment facts => facts.complainantIdentity
  | .sexualHarassment facts => facts.complainantIdentity
  | .relatedPersonAbuse facts => facts.complainantIdentity
  | .spiritualAbuse facts => facts.complainantIdentity
  | .damageToProperty facts => facts.complainantIdentity
  | .elderAbuse facts => facts.complainantIdentity
  | .coerciveBehaviour facts => facts.complainantIdentity
  | .controllingBehaviour facts => facts.complainantIdentity
  | .exposingChildToDomesticViolence facts => facts.complainantIdentity
  | .unauthorisedEntry facts => facts.complainantIdentity
  | .residualConduct facts => facts.complainantIdentity

/-- Actor identity where the selected form's facts expressly carry one.
A missing identity means that the constituent statutory definition does not
supply an actor field; the umbrella does not invent one. -/
def DVASection1DomesticViolenceEvidenceActorIdentity :
    DVASection1DomesticViolenceEvidence → Option Nat
  | .sexualHarassment facts => some facts.actorIdentity
  | .relatedPersonAbuse facts => some facts.actorIdentity
  | .spiritualAbuse facts => some facts.actorIdentity
  | .damageToProperty facts => some facts.actorIdentity
  | .elderAbuse facts => some facts.actorIdentity
  | .coerciveBehaviour _ => none
  | .controllingBehaviour facts => some facts.actorIdentity
  | .exposingChildToDomesticViolence facts => some facts.actorIdentity
  | .unauthorisedEntry facts => some facts.actorIdentity
  | .residualConduct facts => some facts.actorIdentity
  | .physicalAbuse _ => none
  | .sexualAbuse _ => none
  | .emotionalVerbalPsychologicalAbuse _ => none
  | .economicAbuse _ => none
  | .intimidation _ => none
  | .harassment _ => none
theorem dva_s1_coercive_behaviour_form_does_not_supply_actor_identity
    (facts : DVASection1CoerciveBehaviourFacts) :
    DVASection1DomesticViolenceEvidenceActorIdentity
      (.coerciveBehaviour facts) = none := rfl


def DVASection1DomesticViolenceEvidenceQualifies :
    DVASection1DomesticViolenceEvidence → Prop
  | .physicalAbuse facts => DVASection1PhysicalAbuseQualifies facts
  | .sexualAbuse facts => DVASection1SexualAbuseQualifies facts
  | .emotionalVerbalPsychologicalAbuse facts =>
      DVASection1EmotionalAbuseQualifies facts
  | .economicAbuse evidence => DVASection1EconomicAbuseQualifies evidence
  | .intimidation facts => DVASection1IntimidationQualifies facts
  | .harassment facts => DVASection1HarassmentQualifies facts
  | .sexualHarassment facts => DVASection1SexualHarassmentQualifies facts
  | .relatedPersonAbuse facts => DVASection1RelatedPersonAbuseQualifies facts
  | .spiritualAbuse facts => DVASection1SpiritualAbuseQualifies facts
  | .damageToProperty facts => DVASection1DamageToPropertyQualifies facts
  | .elderAbuse facts => DVASection1ElderAbuseQualifies facts
  | .coerciveBehaviour facts => DVASection1CoerciveBehaviourQualifies facts
  | .controllingBehaviour facts => DVASection1ControllingBehaviourQualifies facts
  | .exposingChildToDomesticViolence facts => DVASection1ChildExposureQualifies facts
  | .unauthorisedEntry facts => DVASection1UnauthorisedEntryQualifies facts
  | .residualConduct facts => DVASection1ResidualDomesticViolenceQualifies facts

structure DVASection1DomesticViolenceFacts where
  complainantIdentity : Nat
  form : DVASection1DomesticViolenceForm
  evidence : DVASection1DomesticViolenceEvidence

def DVASection1DomesticViolenceQualifies
    (f : DVASection1DomesticViolenceFacts) : Prop :=
  DVASection1DomesticViolenceEvidenceForm f.evidence = f.form ∧
  DVASection1DomesticViolenceEvidenceComplainantIdentity f.evidence =
    f.complainantIdentity ∧
  DVASection1DomesticViolenceEvidenceQualifies f.evidence

theorem dva_s1_domestic_violence_requires_form_evidence_match
    (f : DVASection1DomesticViolenceFacts)
    (h : DVASection1DomesticViolenceQualifies f) :
    DVASection1DomesticViolenceEvidenceForm f.evidence = f.form :=
  h.1

theorem dva_s1_domestic_violence_requires_same_complainant
    (f : DVASection1DomesticViolenceFacts)
    (h : DVASection1DomesticViolenceQualifies f) :
    DVASection1DomesticViolenceEvidenceComplainantIdentity f.evidence =
      f.complainantIdentity :=
  h.2.1

theorem dva_s1_domestic_violence_requires_constituent_predicate
    (f : DVASection1DomesticViolenceFacts)
    (h : DVASection1DomesticViolenceQualifies f) :
    DVASection1DomesticViolenceEvidenceQualifies f.evidence :=
  h.2.2

theorem dva_s1_domestic_violence_residual_route_requires_harm_or_reasonable_belief
    (facts : DVASection1ResidualDomesticViolenceFacts)
    (h : DVASection1DomesticViolenceEvidenceQualifies
      (.residualConduct facts)) :
    facts.actualHarmToComplainant ∨
      facts.inspiresReasonableBeliefHarmMayBeCausedToComplainant :=
  dva_s1_residual_behaviour_requires_harm_or_reasonable_belief facts h

example : DVASection1DomesticViolenceQualifies
    { complainantIdentity := 1
      form := .physicalAbuse
      evidence := .physicalAbuse
        { complainantIdentity := 1
          mechanism := .physicalViolence
          directedAtComplainant := True
          substanceClass := none
          substanceAdministrationWithoutConsent := False } } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection1DomesticViolenceQualifies
    { complainantIdentity := 1
      form := .sexualAbuse
      evidence := .physicalAbuse
        { complainantIdentity := 1
          mechanism := .physicalViolence
          directedAtComplainant := True
          substanceClass := none
          substanceAdministrationWithoutConsent := False } } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection1DomesticViolenceQualifies
    { complainantIdentity := 2
      form := .physicalAbuse
      evidence := .physicalAbuse
        { complainantIdentity := 1
          mechanism := .physicalViolence
          directedAtComplainant := True
          substanceClass := none
          substanceAdministrationWithoutConsent := False } } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection1DomesticViolenceQualifies
    { complainantIdentity := 1
      form := .residualConduct
      evidence := .residualConduct
        { respondentIdentity := 10
          actorIdentity := 10
          actorAttribution := .respondent
          complainantIdentity := 1
          behaviourNature := .intimidating
          behaviourTowardsComplainant := True
          isOtherBehaviourThanFormsAThroughI := True
          actualHarmToComplainant := False
          inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1DomesticViolenceQualifies
    { complainantIdentity := 1
      form := .residualConduct
      evidence := .residualConduct
        { respondentIdentity := 10
          actorIdentity := 10
          actorAttribution := .respondent
          complainantIdentity := 1
          behaviourNature := .threatening
          behaviourTowardsComplainant := True
          isOtherBehaviourThanFormsAThroughI := True
          actualHarmToComplainant := False
          inspiresReasonableBeliefHarmMayBeCausedToComplainant := True } } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]


/- The non-exhaustive economic-abuse route remains a typed constituent of
the section 1 domestic-violence umbrella and retains complainant identity. -/
private def economicAbuseOpenRouteUmbrellaFixture
    (complainantIdentity : Nat)
    (otherConductQualifies : Prop) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainantIdentity
    form := .economicAbuse
    evidence := .economicAbuse
      (.otherIncluded {
        complainantIdentity := complainantIdentity
        otherConductFallsWithinEconomicAbuseMeaning := otherConductQualifies }) }

example : DVASection1DomesticViolenceQualifies
    (economicAbuseOpenRouteUmbrellaFixture 20 True) := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1EconomicAbuseQualifies,
    economicAbuseOpenRouteUmbrellaFixture]

example : ¬ DVASection1DomesticViolenceQualifies
    (economicAbuseOpenRouteUmbrellaFixture 20 False) := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1EconomicAbuseQualifies,
    economicAbuseOpenRouteUmbrellaFixture]

example : ¬ DVASection1DomesticViolenceQualifies
    { (economicAbuseOpenRouteUmbrellaFixture 20 True) with
      complainantIdentity := 21 } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1EconomicAbuseQualifies,
    economicAbuseOpenRouteUmbrellaFixture]


/- The non-exhaustive physical-abuse route is preserved without weakening
the enumerated substance-administration qualifiers. -/
private def physicalAbuseOpenRouteUmbrellaFixture
    (complainantIdentity : Nat)
    (otherConductQualifies : Prop) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainantIdentity
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := complainantIdentity
      mechanism := .otherIncluded
      directedAtComplainant := False
      substanceClass := none
      substanceAdministrationWithoutConsent := False
      otherConductFallsWithinPhysicalAbuseMeaning := otherConductQualifies } }

example : DVASection1DomesticViolenceQualifies
    (physicalAbuseOpenRouteUmbrellaFixture 20 True) := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1PhysicalAbuseQualifies,
    physicalAbuseOpenRouteUmbrellaFixture]

example : ¬ DVASection1DomesticViolenceQualifies
    (physicalAbuseOpenRouteUmbrellaFixture 20 False) := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1PhysicalAbuseQualifies,
    physicalAbuseOpenRouteUmbrellaFixture]

example : ¬ DVASection1DomesticViolenceQualifies
    { (physicalAbuseOpenRouteUmbrellaFixture 20 True) with
      complainantIdentity := 21 } := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1PhysicalAbuseQualifies,
    physicalAbuseOpenRouteUmbrellaFixture]

end DomesticViolenceAct
