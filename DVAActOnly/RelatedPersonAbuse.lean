import DVAActOnly.DomesticViolenceForms
import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1: related person abuse

This module formalises only the four routes in the DVA's section 1 definition
of "related person abuse", substituted by Act 14 of 2021, section 2. The
shared concluding harm condition and the DVA definition of "related person"
are preserved. No external enactment is imported.
-/

inductive DVASection1RelatedPersonAbuseRoute
  | threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
      (threatMadeToComplainant : Prop)
      (threatensPhysicalViolenceToRelatedPerson : Prop)
      (threatensDamageToRelatedPersonProperty : Prop)
  | threatenRelatedPersonWithViolenceOrDamageToTheirProperty
      (threatMadeToRelatedPerson : Prop)
      (threatensPhysicalViolenceToRelatedPerson : Prop)
      (threatensDamageToRelatedPersonProperty : Prop)
  | threatenRelatedPersonWithViolenceToOrDamageOfComplainantProperty
      (threatMadeToRelatedPerson : Prop)
      (threatensPhysicalViolenceToComplainant : Prop)
      (threatensDamageToComplainantProperty : Prop)
  | commitViolenceAgainstOrDamageRelatedPersonProperty
      (physicalViolenceCommittedAgainstRelatedPerson : Prop)
      (damageToRelatedPersonPropertyCommitted : Prop)

def DVASection1RelatedPersonAbuseRouteQualifies :
    DVASection1RelatedPersonAbuseRoute → Prop
  | .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
      threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
      threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .threatenRelatedPersonWithViolenceToOrDamageOfComplainantProperty
      threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .commitViolenceAgainstOrDamageRelatedPersonProperty violence damage =>
      violence ∨ damage

/-- A finite route inventory independent of fact-bearing constructors. -/
inductive DVASection1RelatedPersonAbuseRouteKind
  | threatenComplainant
  | threatenRelatedPerson
  | threatenRelatedPersonRegardingComplainant
  | completedActAgainstRelatedPerson
  deriving DecidableEq, Repr

def dvaSection1RelatedPersonAbuseRouteKinds :
    List DVASection1RelatedPersonAbuseRouteKind :=
  [ .threatenComplainant
  , .threatenRelatedPerson
  , .threatenRelatedPersonRegardingComplainant
  , .completedActAgainstRelatedPerson ]

theorem dva_s1_related_person_abuse_has_four_routes :
    dvaSection1RelatedPersonAbuseRouteKinds.length = 4 := by decide

structure DVASection1RelatedPersonAbuseFacts where
  route : DVASection1RelatedPersonAbuseRoute
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  relatedPersonIdentity : Nat
  relatedPersonEvidence : DVASection1RelatedPersonEvidence
  actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant : Prop

def DVASection1RelatedPersonAbuseIdentityLinked
    (f : DVASection1RelatedPersonAbuseFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    f.relatedPersonEvidence.complainantIdentity = f.complainantIdentity ∧
    f.relatedPersonEvidence.relatedPersonIdentity = f.relatedPersonIdentity ∧
    DVASection1RelatedPersonEstablished f.relatedPersonEvidence

def DVASection1RelatedPersonAbuseQualifies
    (f : DVASection1RelatedPersonAbuseFacts) : Prop :=
  DVASection1RelatedPersonAbuseIdentityLinked f ∧
    DVASection1RelatedPersonAbuseRouteQualifies f.route ∧
    f.actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant

def DVASection1RelatedPersonAbuseFacts.form
    (_f : DVASection1RelatedPersonAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .relatedPersonAbuse

theorem dva_s1_related_person_abuse_requires_same_actor_as_respondent
    (f : DVASection1RelatedPersonAbuseFacts)
    (h : DVASection1RelatedPersonAbuseQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1.1

theorem dva_s1_related_person_abuse_requires_same_complainant_related_person_link
    (f : DVASection1RelatedPersonAbuseFacts)
    (h : DVASection1RelatedPersonAbuseQualifies f) :
    f.relatedPersonEvidence.complainantIdentity = f.complainantIdentity ∧
      f.relatedPersonEvidence.relatedPersonIdentity = f.relatedPersonIdentity :=
  ⟨h.1.2.1,h.1.2.2.1⟩

theorem dva_s1_related_person_abuse_requires_common_harm_condition
    (f : DVASection1RelatedPersonAbuseFacts)
    (h : DVASection1RelatedPersonAbuseQualifies f) :
    f.actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant :=
  h.2.2

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
        True False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := True
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceToOrDamageOfComplainantProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .commitViolenceAgainstOrDamageRelatedPersonProperty
        False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := True
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
        True False False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .commitViolenceAgainstOrDamageRelatedPersonProperty
        True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := False } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 21
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]


/-! Additional boundary regressions: each threat route retains its own
violence/property-damage disjunction, and the completed-act route retains its
separate disjunction without a threat prerequisite. -/

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
        True False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := True
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceToOrDamageOfComplainantProperty
        True False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : DVASection1RelatedPersonAbuseQualifies
    { route := .commitViolenceAgainstOrDamageRelatedPersonProperty
        True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := True
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
        False True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceOrDamageToTheirProperty
        False False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := False
        memberOfComplainantHousehold := True
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .threatenRelatedPersonWithViolenceToOrDamageOfComplainantProperty
        False True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .commitViolenceAgainstOrDamageRelatedPersonProperty
        False False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

example : ¬ DVASection1RelatedPersonAbuseQualifies
    { route := .commitViolenceAgainstOrDamageRelatedPersonProperty
        False True
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 31
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } := by
  simp [DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]

end DomesticViolenceAct
