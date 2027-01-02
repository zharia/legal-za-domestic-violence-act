import DVAActOnly.Relationships
import DVAActOnly.ResidenceDefinition

namespace DomesticViolenceAct

/-!
# DVA section 1 domestic relationship — close relationship/shared residence route

The sixth domestic-relationship route requires a court-assessed close
relationship and a shared or formerly shared residence. This bridge binds
the qualifying residence evidence to the same complainant and respondent.
It does not impose residence evidence on the other five domestic-relationship
routes, and does not add shared residence to the separate related-person
definition.
-/

structure DVASection1DomesticRelationshipResidenceRelationFacts where
  residenceIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  sharedOrFormerlySharedByTheseParties : Prop

structure DVASection1DomesticRelationshipResidenceLinkFacts where
  relationshipFacts : DVASection1DomesticRelationshipEvidence
  residenceFacts : DVASection1ResidenceFacts
  relationFacts : DVASection1DomesticRelationshipResidenceRelationFacts

def DVASection1DomesticRelationshipResidenceDefinitionLinked
    (f : DVASection1DomesticRelationshipResidenceLinkFacts) : Prop :=
  DVASection1DomesticRelationshipEstablished f.relationshipFacts ∧
  (f.relationshipFacts.route = .closeRelationshipAndSharedResidence →
    (DVASection1ResidenceQualifies f.residenceFacts ∧
      f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
      f.relationFacts.complainantIdentity =
        f.relationshipFacts.complainantIdentity ∧
      f.relationFacts.respondentIdentity =
        f.relationshipFacts.respondentIdentity ∧
      f.relationFacts.sharedOrFormerlySharedByTheseParties ∧
      f.relationshipFacts.sharedOrFormerlySharedResidence))

theorem dva_s1_close_relationship_route_uses_same_DVA_residence_and_parties
    (f : DVASection1DomesticRelationshipResidenceLinkFacts)
    (h : DVASection1DomesticRelationshipResidenceDefinitionLinked f)
    (hRoute : f.relationshipFacts.route = .closeRelationshipAndSharedResidence) :
    DVASection1ResidenceQualifies f.residenceFacts ∧
    f.relationFacts.residenceIdentity = f.residenceFacts.residenceIdentity ∧
    f.relationFacts.complainantIdentity = f.relationshipFacts.complainantIdentity ∧
    f.relationFacts.respondentIdentity = f.relationshipFacts.respondentIdentity ∧
    f.relationFacts.sharedOrFormerlySharedByTheseParties ∧
    f.relationshipFacts.sharedOrFormerlySharedResidence := by
  exact h.2 hRoute

theorem dva_s1_other_domestic_relationship_routes_do_not_require_residence_evidence
    (f : DVASection1DomesticRelationshipResidenceLinkFacts)
    (h : DVASection1DomesticRelationshipResidenceDefinitionLinked f)
    (hOtherRoute :
      f.relationshipFacts.route ≠ .closeRelationshipAndSharedResidence) :
    DVASection1DomesticRelationshipEstablished f.relationshipFacts ∧
      f.relationshipFacts.route ≠ .closeRelationshipAndSharedResidence :=
  ⟨h.1,hOtherRoute⟩

private def s1CloseRelationshipAssessment :
    DVASection1CloseRelationshipAssessment :=
  { complainantIdentity := 1
    respondentIdentity := 2
    evidenceForCriterion := fun _ => True
    criteriaConsidered := [.degreeOfTrust]
    courtDeterminesCloseRelationship := True }

private def s1CloseRelationshipResidenceLink :
    DVASection1DomesticRelationshipResidenceLinkFacts :=
  { relationshipFacts := {
      complainantIdentity := 1
      respondentIdentity := 2
      route := .closeRelationshipAndSharedResidence
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := some s1CloseRelationshipAssessment
      sharedOrFormerlySharedResidence := True }
    residenceFacts := {
      residenceIdentity := 30
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    relationFacts := {
      residenceIdentity := 30
      complainantIdentity := 1
      respondentIdentity := 2
      sharedOrFormerlySharedByTheseParties := True } }

example : DVASection1DomesticRelationshipResidenceDefinitionLinked
    s1CloseRelationshipResidenceLink := by
  simp [DVASection1DomesticRelationshipResidenceDefinitionLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1ResidenceQualifies,s1CloseRelationshipResidenceLink,
    s1CloseRelationshipAssessment]

example : ¬ DVASection1DomesticRelationshipResidenceDefinitionLinked
    { s1CloseRelationshipResidenceLink with
      relationFacts := {
        s1CloseRelationshipResidenceLink.relationFacts with
        respondentIdentity := 99 } } := by
  simp [DVASection1DomesticRelationshipResidenceDefinitionLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1ResidenceQualifies,s1CloseRelationshipResidenceLink,
    s1CloseRelationshipAssessment]

example : ¬ DVASection1DomesticRelationshipResidenceDefinitionLinked
    { s1CloseRelationshipResidenceLink with
      residenceFacts := {
        s1CloseRelationshipResidenceLink.residenceFacts with
        usedAsPlaceOfResidenceByNaturalPerson := False } } := by
  simp [DVASection1DomesticRelationshipResidenceDefinitionLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1ResidenceQualifies,s1CloseRelationshipResidenceLink,
    s1CloseRelationshipAssessment]

private def s1MarriageWithoutResidenceLink :
    DVASection1DomesticRelationshipResidenceLinkFacts :=
  { relationshipFacts := {
      complainantIdentity := 3
      respondentIdentity := 4
      route := .marriedUnderLawCustomOrReligion
      marriedUnderLawCustomOrReligion := True
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    residenceFacts := {
      residenceIdentity := 0
      kind := .otherPlace
      usedAsPlaceOfResidenceByNaturalPerson := False
      otherPersonsAlsoOccupy := False }
    relationFacts := {
      residenceIdentity := 0
      complainantIdentity := 3
      respondentIdentity := 4
      sharedOrFormerlySharedByTheseParties := False } }

example : DVASection1DomesticRelationshipResidenceDefinitionLinked
    s1MarriageWithoutResidenceLink := by
  simp [DVASection1DomesticRelationshipResidenceDefinitionLinked,
    DVASection1DomesticRelationshipEstablished,
    s1MarriageWithoutResidenceLink]

end DomesticViolenceAct
