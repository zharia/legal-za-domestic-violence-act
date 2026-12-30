import DVAActOnly.Complainant
import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1 — parent/parental-responsibility relationship consumer link

This bridge joins the enriched parent-child relationship evidence to the
same direct complainant evidence used by the DVA's complainant definition.
The child must be under 18, both parties' child references must identify the
same child, and each party's parent/parental-responsibility relationship is
retained as evidence. No external parental-responsibility law is imported.
-/

structure DVASection1ParentChildComplainantLinkFacts where
  complainantFacts : DVASection1DirectComplainantFacts
  parentChildFacts : DVASection1ParentChildRelationshipEvidence

/-- The parent-child relationship route is accepted only when it is the
same relationship record used by the direct DVA complainant and the complete
section 1 parent-child predicate qualifies. -/
def DVASection1ParentChildComplainantRelationshipLinked
    (f : DVASection1ParentChildComplainantLinkFacts) : Prop :=
  DVASection1DirectComplainantQualifies f.complainantFacts ∧
  f.parentChildFacts.relationshipFacts =
    f.complainantFacts.domesticRelationshipEvidence ∧
  DVASection1ParentChildDomesticRelationshipQualifies f.parentChildFacts

theorem dva_s1_parent_child_complainant_link_requires_direct_complainant
    (f : DVASection1ParentChildComplainantLinkFacts)
    (h : DVASection1ParentChildComplainantRelationshipLinked f) :
    DVASection1DirectComplainantQualifies f.complainantFacts :=
  h.1

theorem dva_s1_parent_child_complainant_link_uses_same_relationship
    (f : DVASection1ParentChildComplainantLinkFacts)
    (h : DVASection1ParentChildComplainantRelationshipLinked f) :
    f.parentChildFacts.relationshipFacts =
      f.complainantFacts.domesticRelationshipEvidence :=
  h.2.1

theorem dva_s1_parent_child_complainant_link_requires_same_underage_child
    (f : DVASection1ParentChildComplainantLinkFacts)
    (h : DVASection1ParentChildComplainantRelationshipLinked f) :
    DVASection1Child f.parentChildFacts.childAgeInYears ∧
    f.parentChildFacts.complainantChildIdentity =
      f.parentChildFacts.childIdentity ∧
    f.parentChildFacts.respondentChildIdentity =
      f.parentChildFacts.childIdentity :=
  dva_s1_parent_child_relationship_requires_DVA_child_and_same_child
    f.parentChildFacts h.2.2

theorem dva_s1_parent_child_complainant_link_requires_both_party_parental_links
    (f : DVASection1ParentChildComplainantLinkFacts)
    (h : DVASection1ParentChildComplainantRelationshipLinked f) :
    f.parentChildFacts.complainantIsParentOrHadParentalResponsibilityForChild ∧
    f.parentChildFacts.respondentIsParentOrHadParentalResponsibilityForChild :=
  dva_s1_parent_child_relationship_requires_both_parties_parental_link
    f.parentChildFacts h.2.2

private def s1ParentChildRelationshipFixture :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 1
    respondentIdentity := 2
    route := .parentOrParentalResponsibility
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := True
    familyRelatedByConsanguinityAffinityOrAdoption := False
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s1ParentChildDomesticViolenceFixture :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 1
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 1
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s1ParentChildDirectComplainantFixture :
    DVASection1DirectComplainantFacts :=
  { personIdentity := 1
    respondentIdentity := 2
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s1ParentChildRelationshipFixture
    domesticViolenceFacts := s1ParentChildDomesticViolenceFixture }

private def s1ParentChildLinkFixture :
    DVASection1ParentChildComplainantLinkFacts :=
  { complainantFacts := s1ParentChildDirectComplainantFixture
    parentChildFacts := {
      relationshipFacts := s1ParentChildRelationshipFixture
      childIdentity := 3
      childAgeInYears := 12
      complainantChildIdentity := 3
      respondentChildIdentity := 3
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := True } }

example : DVASection1ParentChildComplainantRelationshipLinked
    s1ParentChildLinkFixture := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

example : ¬ DVASection1ParentChildComplainantRelationshipLinked
    { s1ParentChildLinkFixture with
      parentChildFacts := {
        s1ParentChildLinkFixture.parentChildFacts with
        respondentChildIdentity := 4 } } := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

example : ¬ DVASection1ParentChildComplainantRelationshipLinked
    { s1ParentChildLinkFixture with
      parentChildFacts := {
        s1ParentChildLinkFixture.parentChildFacts with
        childAgeInYears := 18 } } := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

example : ¬ DVASection1ParentChildComplainantRelationshipLinked
    { s1ParentChildLinkFixture with
      parentChildFacts := {
        s1ParentChildLinkFixture.parentChildFacts with
        complainantIsParentOrHadParentalResponsibilityForChild := False } } := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

example : ¬ DVASection1ParentChildComplainantRelationshipLinked
    { s1ParentChildLinkFixture with
      parentChildFacts := {
        s1ParentChildLinkFixture.parentChildFacts with
        respondentIsParentOrHadParentalResponsibilityForChild := False } } := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

example : ¬ DVASection1ParentChildComplainantRelationshipLinked
    { s1ParentChildLinkFixture with
      parentChildFacts := {
        s1ParentChildLinkFixture.parentChildFacts with
        relationshipFacts := {
          s1ParentChildLinkFixture.parentChildFacts.relationshipFacts with
          respondentIdentity := 99 } } } := by
  simp [DVASection1ParentChildComplainantRelationshipLinked,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1Child,s1ParentChildLinkFixture,
    s1ParentChildDirectComplainantFixture,
    s1ParentChildRelationshipFixture,s1ParentChildDomesticViolenceFixture]

end DomesticViolenceAct
