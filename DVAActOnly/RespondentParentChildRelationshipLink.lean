import DVAActOnly.RespondentAttribution
import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1 respondent — parent/parental-responsibility child link

The respondent definition consumes the DVA domestic-relationship definition.
Where the selected relationship route is that the parties are parents of a
child or have/had parental responsibility for that child, this bridge binds
the same child identity and DVA child-age qualification to the respondent's
domestic-relationship evidence.

The two parties' parent/parental-responsibility status is represented as
evidence propositions. No external parental-responsibility law is imported.
-/

structure DVASection1RespondentParentChildRelationshipLinkFacts where
  respondentFacts : DVASection1RespondentFacts
  parentChildRelationshipFacts : DVASection1ParentChildRelationshipEvidence
  respondentRelationshipChildIdentity : Nat

def DVASection1RespondentParentChildRelationshipLinkQualifies
    (f : DVASection1RespondentParentChildRelationshipLinkFacts) : Prop :=
  DVASection1RespondentQualifies f.respondentFacts ∧
  DVASection1ParentChildDomesticRelationshipQualifies
    f.parentChildRelationshipFacts ∧
  f.respondentFacts.domesticRelationshipEvidence =
    f.parentChildRelationshipFacts.relationshipFacts ∧
  f.respondentRelationshipChildIdentity =
    f.parentChildRelationshipFacts.childIdentity

theorem dva_s1_respondent_parent_child_link_requires_respondent_and_child_route
    (f : DVASection1RespondentParentChildRelationshipLinkFacts)
    (h : DVASection1RespondentParentChildRelationshipLinkQualifies f) :
    DVASection1RespondentQualifies f.respondentFacts ∧
    DVASection1ParentChildDomesticRelationshipQualifies
      f.parentChildRelationshipFacts :=
  ⟨h.1,h.2.1⟩

theorem dva_s1_respondent_parent_child_link_binds_same_relationship_evidence
    (f : DVASection1RespondentParentChildRelationshipLinkFacts)
    (h : DVASection1RespondentParentChildRelationshipLinkQualifies f) :
    f.respondentFacts.domesticRelationshipEvidence =
      f.parentChildRelationshipFacts.relationshipFacts :=
  h.2.2.1

theorem dva_s1_respondent_parent_child_link_requires_same_child_and_parties
    (f : DVASection1RespondentParentChildRelationshipLinkFacts)
    (h : DVASection1RespondentParentChildRelationshipLinkQualifies f) :
    f.parentChildRelationshipFacts.childIdentity =
        f.parentChildRelationshipFacts.complainantChildIdentity ∧
    f.parentChildRelationshipFacts.childIdentity =
        f.parentChildRelationshipFacts.respondentChildIdentity ∧
    f.respondentRelationshipChildIdentity =
        f.parentChildRelationshipFacts.childIdentity ∧
    f.respondentFacts.complainantIdentity =
        f.parentChildRelationshipFacts.relationshipFacts.complainantIdentity ∧
    f.respondentFacts.respondentIdentity =
        f.parentChildRelationshipFacts.relationshipFacts.respondentIdentity := by
  have hRelationship := h.1.1
  have hSameChild := dva_s1_parent_child_relationship_requires_DVA_child_and_same_child
    f.parentChildRelationshipFacts h.2.1
  have hSameEvidence := h.2.2.1
  have hComplainant := hRelationship.1
  have hRespondent := hRelationship.2.1
  constructor
  · exact hSameChild.2.1.symm
  constructor
  · exact hSameChild.2.2.symm
  constructor
  · exact h.2.2.2
  constructor
  · simpa [hSameEvidence] using hComplainant.symm
  · simpa [hSameEvidence] using hRespondent.symm

private def respondentParentChildRelationshipFixture
    (complainant respondent child : Nat) :
    DVASection1ParentChildRelationshipEvidence :=
  { relationshipFacts := {
      complainantIdentity := complainant
      respondentIdentity := respondent
      route := .parentOrParentalResponsibility
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := True
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    childIdentity := child
    childAgeAtRelevantRelationship := 12
    complainantChildIdentity := child
    respondentChildIdentity := child
    complainantIsParentOrHadParentalResponsibilityForChild := True
    respondentIsParentOrHadParentalResponsibilityForChild := True }

private def respondentParentChildRespondentFacts
    (complainant respondent : Nat)
    (relationshipFacts : DVASection1DomesticRelationshipEvidence) :
    DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence := relationshipFacts
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

example : DVASection1RespondentParentChildRelationshipLinkQualifies
    { parentChildRelationshipFacts :=
        respondentParentChildRelationshipFixture 1 2 3
      respondentFacts :=
        respondentParentChildRespondentFacts 1 2
          (respondentParentChildRelationshipFixture 1 2 3).relationshipFacts
      respondentRelationshipChildIdentity := 3 } := by
  simp [DVASection1RespondentParentChildRelationshipLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,
    respondentParentChildRelationshipFixture,
    respondentParentChildRespondentFacts]

example : ¬ DVASection1RespondentParentChildRelationshipLinkQualifies
    { parentChildRelationshipFacts :=
        respondentParentChildRelationshipFixture 1 2 3
      respondentFacts :=
        respondentParentChildRespondentFacts 1 2
          (respondentParentChildRelationshipFixture 1 2 3).relationshipFacts
      respondentRelationshipChildIdentity := 4 } := by
  simp [DVASection1RespondentParentChildRelationshipLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,
    respondentParentChildRelationshipFixture,
    respondentParentChildRespondentFacts]

end DomesticViolenceAct
