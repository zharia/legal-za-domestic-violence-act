import DVAActOnly.Definitions
import DVAActOnly.RespondentAttribution
import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: residual domestic-violence behaviour, paragraph (j)

This module formalises only the residual paragraph (j) of the DVA definition
of "domestic violence", as substituted by Act 14 of 2021, section 2. Its
harm/reasonable-belief condition is confined to this paragraph and is not
imposed on paragraphs (a)–(i).
-/

inductive DVASection1ResidualBehaviourNature
  | intimidating
  | threatening
  | abusive
  | degrading
  | offensive
  | humiliating
  deriving DecidableEq, Repr

def dvaSection1ResidualBehaviourNatures :
    List DVASection1ResidualBehaviourNature :=
  [ .intimidating, .threatening, .abusive
  , .degrading, .offensive, .humiliating ]

theorem dva_s1_residual_behaviour_has_six_natures :
    dvaSection1ResidualBehaviourNatures.length = 6 := by decide

structure DVASection1ResidualDomesticViolenceFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  actorAttribution : DVASection1RespondentAttribution
  complainantIdentity : Nat
  behaviourNature : DVASection1ResidualBehaviourNature
  behaviourTowardsComplainant : Prop
  isOtherBehaviourThanFormsAThroughI : Prop
  actualHarmToComplainant : Prop
  inspiresReasonableBeliefHarmMayBeCausedToComplainant : Prop

def DVASection1ResidualDomesticViolenceQualifies
    (f : DVASection1ResidualDomesticViolenceFacts) : Prop :=
  DVASection1RespondentAttributionQualifies
      f.respondentIdentity f.complainantIdentity f.actorIdentity f.actorAttribution ∧
    f.behaviourTowardsComplainant ∧
    f.isOtherBehaviourThanFormsAThroughI ∧
    (f.actualHarmToComplainant ∨
      f.inspiresReasonableBeliefHarmMayBeCausedToComplainant)

def DVASection1ResidualDomesticViolenceFacts.form
    (_f : DVASection1ResidualDomesticViolenceFacts) :
    DVASection1DomesticViolenceForm :=
  .residualConduct

theorem dva_s1_residual_behaviour_requires_towards_complainant
    (f : DVASection1ResidualDomesticViolenceFacts)
    (h : DVASection1ResidualDomesticViolenceQualifies f) :
    f.behaviourTowardsComplainant :=
  h.2.1

theorem dva_s1_residual_behaviour_requires_other_than_forms_a_to_i
    (f : DVASection1ResidualDomesticViolenceFacts)
    (h : DVASection1ResidualDomesticViolenceQualifies f) :
    f.isOtherBehaviourThanFormsAThroughI :=
  h.2.2.1

theorem dva_s1_residual_behaviour_requires_harm_or_reasonable_belief
    (f : DVASection1ResidualDomesticViolenceFacts)
    (h : DVASection1ResidualDomesticViolenceQualifies f) :
    f.actualHarmToComplainant ∨
      f.inspiresReasonableBeliefHarmMayBeCausedToComplainant :=
  h.2.2.2

private def residualNoRelationshipEvidence (complainant actor : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := actor
    route := .marriedUnderLawCustomOrReligion
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := False
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .intimidating
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 99
      actorAttribution := .thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := residualNoRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }
      complainantIdentity := 20
      behaviourNature := .threatening
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := False
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := True } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies, DVASection1ThirdPartyActorQualifies,
    DVASection1DomesticRelationshipEstablished,residualNoRelationshipEvidence]

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .abusive
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := False
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := True } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .degrading
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := True } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .offensive
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .humiliating
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := False
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := True } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .intimidating
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := False
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .abusive
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := False
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1ResidualDomesticViolenceQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .threatening
      behaviourTowardsComplainant := False
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } := by
  simp [DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

end DomesticViolenceAct
