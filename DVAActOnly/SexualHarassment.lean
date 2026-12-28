import DVAActOnly.DomesticViolenceForms
import DVAActOnly.Relationships
import DVAActOnly.ElectronicCommunication

namespace DomesticViolenceAct

/-!
# DVA section 1: sexual harassment

This module formalises only the four routes in the DVA's section 1 definition
of "sexual harassment", substituted by Act 14 of 2021, section 2. No external
statute, regulation, policy or case-law test is imported.
-/

inductive DVASection1SexualHarassmentMechanism
  | unwelcomeSexualAttention
  | unwelcomeSexualConductOrCommunication
  | promiseOfRewardForSexualCompliance
  | threatOrReprisalForRefusal
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentMechanisms :
    List DVASection1SexualHarassmentMechanism :=
  [ .unwelcomeSexualAttention
  , .unwelcomeSexualConductOrCommunication
  , .promiseOfRewardForSexualCompliance
  , .threatOrReprisalForRefusal ]

theorem dva_s1_sexual_harassment_has_four_routes :
    dvaSection1SexualHarassmentMechanisms.length = 4 := by decide

inductive DVASection1SexualHarassmentConductKind
  | behaviour
  | suggestion
  | gesture
  | remark
  | communicationSentOrDelivered
  | electronicCommunicationDisclosed
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentConductKinds :
    List DVASection1SexualHarassmentConductKind :=
  [ .behaviour, .suggestion, .gesture, .remark
  , .communicationSentOrDelivered, .electronicCommunicationDisclosed ]

theorem dva_s1_sexual_harassment_has_six_paragraph_b_conduct_kinds :
    dvaSection1SexualHarassmentConductKinds.length = 6 := by decide

inductive DVASection1SexualHarassmentExpressionMode
  | explicit
  | implicit
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentExpressionModes :
    List DVASection1SexualHarassmentExpressionMode :=
  [.explicit,.implicit]

theorem dva_s1_sexual_harassment_has_two_expression_modes :
    dvaSection1SexualHarassmentExpressionModes.length = 2 := by decide

inductive DVASection1SexualHarassmentPromiseMode
  | implied
  | expressed
  deriving DecidableEq, Repr

inductive DVASection1SexualHarassmentThreatMode
  | implied
  | expressed
  deriving DecidableEq, Repr

inductive DVASection1SexualHarassmentContentNature
  | sexualNature
  | regardingComplainantSexualOrientationGenderOrGenderExpression
  | regardingRelatedPersonSexualOrientationGenderOrGenderExpression
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentContentNatures :
    List DVASection1SexualHarassmentContentNature :=
  [ .sexualNature
  , .regardingComplainantSexualOrientationGenderOrGenderExpression
  , .regardingRelatedPersonSexualOrientationGenderOrGenderExpression ]

theorem dva_s1_sexual_harassment_has_three_content_natures :
    dvaSection1SexualHarassmentContentNatures.length = 3 := by decide

structure DVASection1SexualHarassmentFacts where
  mechanism : DVASection1SexualHarassmentMechanism
  respondentIdentity : Nat
  complainantIdentity : Nat
  actorIdentity : Nat
  targetIdentity : Nat

  sexualAttentionOccurred : Prop := False
  respondentKnowsOrOughtToKnowAttentionIsUnwelcome : Prop := False

  unwelcomeConductOccurred : Prop := False
  conductKind : Option DVASection1SexualHarassmentConductKind := none
  expressionMode : Option DVASection1SexualHarassmentExpressionMode := none
  contentNature : Option DVASection1SexualHarassmentContentNature := none
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence := none
  conductOffendsIntimidatesOrHumiliatesComplainant : Prop := False
  /-- For the statutory electronic-communication-disclosed conduct kind,
  carry the qualifying section 1 electronic communication itself. -/
  electronicCommunicationEvidence : Option DVASection1ElectronicCommunicationFacts := none
  /-- The communication was disclosed to this complainant. This recipient
  fact is distinct from the section 1 service/disclosure qualification. -/
  electronicCommunicationDisclosedToComplainant : Prop := False

  promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest : Prop := False
  promiseMode : Option DVASection1SexualHarassmentPromiseMode := none
  sexuallyOrientedRequest : Prop := False

  threatOfReprisalForRefusalMadeToComplainant : Prop := False
  threatMode : Option DVASection1SexualHarassmentThreatMode := none
  actualReprisalForRefusalAgainstComplainant : Prop := False
  refusalToComplyWithSexuallyOrientedRequest : Prop := False

def DVASection1SexualHarassmentActorTargetLinked
    (f : DVASection1SexualHarassmentFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    f.targetIdentity = f.complainantIdentity

def DVASection1SexualHarassmentContentNatureQualifies
    (f : DVASection1SexualHarassmentFacts) : Prop :=
  match f.contentNature with
  | some .sexualNature => True
  | some .regardingComplainantSexualOrientationGenderOrGenderExpression => True
  | some .regardingRelatedPersonSexualOrientationGenderOrGenderExpression =>
      ∃ evidence,
        f.relatedPersonEvidence = some evidence ∧
        evidence.complainantIdentity = f.complainantIdentity ∧
        DVASection1RelatedPersonEstablished evidence
  | none => False

@[simp] def DVASection1SexualHarassmentElectronicDisclosureQualifies
    (f : DVASection1SexualHarassmentFacts) : Prop :=
  match f.mechanism, f.conductKind with
  | .unwelcomeSexualConductOrCommunication,
      some .electronicCommunicationDisclosed =>
      ∃ communicationFacts,
        f.electronicCommunicationEvidence = some communicationFacts ∧
        DVASection1ElectronicCommunicationQualifies communicationFacts ∧
        f.electronicCommunicationDisclosedToComplainant
  | _, _ => True

def DVASection1SexualHarassmentQualifies
    (f : DVASection1SexualHarassmentFacts) : Prop :=
  DVASection1SexualHarassmentActorTargetLinked f ∧
    DVASection1SexualHarassmentElectronicDisclosureQualifies f ∧
    match f.mechanism with
    | .unwelcomeSexualAttention =>
        f.sexualAttentionOccurred ∧
        f.respondentKnowsOrOughtToKnowAttentionIsUnwelcome
    | .unwelcomeSexualConductOrCommunication =>
        f.unwelcomeConductOccurred ∧
        f.conductKind.isSome ∧
        f.expressionMode.isSome ∧
        DVASection1SexualHarassmentContentNatureQualifies f ∧
        f.conductOffendsIntimidatesOrHumiliatesComplainant
    | .promiseOfRewardForSexualCompliance =>
        f.promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest ∧
        f.promiseMode.isSome ∧
        f.sexuallyOrientedRequest
    | .threatOrReprisalForRefusal =>
        ((f.threatOfReprisalForRefusalMadeToComplainant ∧ f.threatMode.isSome) ∨
          f.actualReprisalForRefusalAgainstComplainant) ∧
        f.sexuallyOrientedRequest ∧
        f.refusalToComplyWithSexuallyOrientedRequest

theorem dva_s1_sexual_harassment_electronic_route_requires_typed_disclosure
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f)
    (hRoute : f.mechanism = .unwelcomeSexualConductOrCommunication)
    (hKind : f.conductKind = some .electronicCommunicationDisclosed) :
    ∃ communicationFacts,
      f.electronicCommunicationEvidence = some communicationFacts ∧
      DVASection1ElectronicCommunicationQualifies communicationFacts ∧
      f.electronicCommunicationDisclosedToComplainant := by
  have hEvidence := h.2.1
  simpa [DVASection1SexualHarassmentElectronicDisclosureQualifies,hRoute,hKind]
    using hEvidence

def DVASection1SexualHarassmentFacts.form
    (_f : DVASection1SexualHarassmentFacts) :
    DVASection1DomesticViolenceForm :=
  .sexualHarassment

theorem dva_s1_sexual_harassment_requires_same_respondent_actor_and_complainant_target
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f) :
    f.actorIdentity = f.respondentIdentity ∧
      f.targetIdentity = f.complainantIdentity :=
  h.1

theorem dva_s1_sexual_harassment_attention_requires_knowledge_or_constructive_knowledge
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f)
    (hRoute : f.mechanism = .unwelcomeSexualAttention) :
    f.respondentKnowsOrOughtToKnowAttentionIsUnwelcome := by
  simp [DVASection1SexualHarassmentQualifies,hRoute] at h
  exact h.2.2.2

theorem dva_s1_sexual_harassment_paragraph_b_requires_effect
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f)
    (hRoute : f.mechanism = .unwelcomeSexualConductOrCommunication) :
    f.conductOffendsIntimidatesOrHumiliatesComplainant := by
  simp [DVASection1SexualHarassmentQualifies,hRoute] at h
  exact h.2.2.2.2.2.2

theorem dva_s1_sexual_harassment_reward_requires_sexually_oriented_request
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f)
    (hRoute : f.mechanism = .promiseOfRewardForSexualCompliance) :
    f.sexuallyOrientedRequest := by
  simp [DVASection1SexualHarassmentQualifies,hRoute] at h
  exact h.2.2.2.2

theorem dva_s1_sexual_harassment_reprisal_requires_refusal_and_request
    (f : DVASection1SexualHarassmentFacts)
    (h : DVASection1SexualHarassmentQualifies f)
    (hRoute : f.mechanism = .threatOrReprisalForRefusal) :
    f.sexuallyOrientedRequest ∧
      f.refusalToComplyWithSexuallyOrientedRequest := by
  simp [DVASection1SexualHarassmentQualifies,hRoute] at h
  exact ⟨h.2.2.2.1,h.2.2.2.2⟩

private def sexualHarassmentElectronicCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 700
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 700
        serviceFacts :=
          { serviceIdentity := 701
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 20 .intendedRecipient } }

example : DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .electronicCommunicationDisclosed
      expressionMode := some .explicit
      contentNature := some .sexualNature
      conductOffendsIntimidatesOrHumiliatesComplainant := True
      electronicCommunicationEvidence := some sexualHarassmentElectronicCommunicationFixture
      electronicCommunicationDisclosedToComplainant := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentElectronicDisclosureQualifies,
    DVASection1SexualHarassmentContentNatureQualifies,
    sexualHarassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .electronicCommunicationDisclosed
      expressionMode := some .explicit
      contentNature := some .sexualNature
      conductOffendsIntimidatesOrHumiliatesComplainant := True
      electronicCommunicationEvidence := none
      electronicCommunicationDisclosedToComplainant := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentElectronicDisclosureQualifies,
    DVASection1SexualHarassmentContentNatureQualifies]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .electronicCommunicationDisclosed
      expressionMode := some .explicit
      contentNature := some .sexualNature
      conductOffendsIntimidatesOrHumiliatesComplainant := True
      electronicCommunicationEvidence := some sexualHarassmentElectronicCommunicationFixture
      electronicCommunicationDisclosedToComplainant := False } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentElectronicDisclosureQualifies,
    DVASection1SexualHarassmentContentNatureQualifies,
    sexualHarassmentElectronicCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualAttention
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      sexualAttentionOccurred := True
      respondentKnowsOrOughtToKnowAttentionIsUnwelcome := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualAttention
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      sexualAttentionOccurred := True
      respondentKnowsOrOughtToKnowAttentionIsUnwelcome := False } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .gesture
      expressionMode := some .implicit
      contentNature := some .sexualNature
      conductOffendsIntimidatesOrHumiliatesComplainant := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentContentNatureQualifies]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .communicationSentOrDelivered
      expressionMode := some .explicit
      contentNature := some .sexualNature
      conductOffendsIntimidatesOrHumiliatesComplainant := False } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentContentNatureQualifies]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .remark
      expressionMode := some .explicit
      contentNature :=
        some .regardingRelatedPersonSexualOrientationGenderOrGenderExpression
      relatedPersonEvidence := some {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      conductOffendsIntimidatesOrHumiliatesComplainant := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentContentNatureQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualConductOrCommunication
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      unwelcomeConductOccurred := True
      conductKind := some .remark
      expressionMode := some .implicit
      contentNature :=
        some .regardingRelatedPersonSexualOrientationGenderOrGenderExpression
      relatedPersonEvidence := some {
        complainantIdentity := 21
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      conductOffendsIntimidatesOrHumiliatesComplainant := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked,
    DVASection1SexualHarassmentContentNatureQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .promiseOfRewardForSexualCompliance
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest := True
      promiseMode := some .implied
      sexuallyOrientedRequest := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .promiseOfRewardForSexualCompliance
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest := True
      promiseMode := some .expressed
      sexuallyOrientedRequest := False } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .threatOrReprisalForRefusal
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      threatOfReprisalForRefusalMadeToComplainant := True
      threatMode := some .expressed
      sexuallyOrientedRequest := True
      refusalToComplyWithSexuallyOrientedRequest := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : DVASection1SexualHarassmentQualifies
    { mechanism := .threatOrReprisalForRefusal
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      actualReprisalForRefusalAgainstComplainant := True
      sexuallyOrientedRequest := True
      refusalToComplyWithSexuallyOrientedRequest := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .threatOrReprisalForRefusal
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      actualReprisalForRefusalAgainstComplainant := True
      sexuallyOrientedRequest := True
      refusalToComplyWithSexuallyOrientedRequest := False } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .unwelcomeSexualAttention
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 99
      targetIdentity := 20
      sexualAttentionOccurred := True
      respondentKnowsOrOughtToKnowAttentionIsUnwelcome := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]


example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .promiseOfRewardForSexualCompliance
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest := True
      sexuallyOrientedRequest := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

example : ¬ DVASection1SexualHarassmentQualifies
    { mechanism := .threatOrReprisalForRefusal
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 10
      targetIdentity := 20
      threatOfReprisalForRefusalMadeToComplainant := True
      sexuallyOrientedRequest := True
      refusalToComplyWithSexuallyOrientedRequest := True } := by
  simp [DVASection1SexualHarassmentQualifies,
    DVASection1SexualHarassmentActorTargetLinked]

end DomesticViolenceAct
