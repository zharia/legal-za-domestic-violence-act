import DVAActOnly.DomesticViolenceForms
import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1: elder abuse

The DVA defines elder abuse by express reference to abuse of an older person
as contemplated in the Older Persons Act 13 of 2006. The external enactment's
substantive definition is deliberately not imported. It remains one opaque
qualification proposition, tied to the same complainant.
-/

def dvaSection1ElderAbuseRouteLabels : List String :=
  ["abuse of an older person as contemplated in the DVA cross-reference"]

theorem dva_s1_elder_abuse_has_one_cross_referenced_route :
    dvaSection1ElderAbuseRouteLabels.length = 1 := by decide

structure DVASection1ElderAbuseFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  olderPersonIdentity : Nat
  domesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence
  abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference : Prop

def DVASection1ElderAbuseDomesticRelationshipLinked
    (f : DVASection1ElderAbuseFacts) : Prop :=
  f.domesticRelationshipEvidence.complainantIdentity = f.complainantIdentity ∧
    f.domesticRelationshipEvidence.respondentIdentity = f.respondentIdentity ∧
    DVASection1DomesticRelationshipEstablished f.domesticRelationshipEvidence

def DVASection1ElderAbuseQualifies
    (f : DVASection1ElderAbuseFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    f.olderPersonIdentity = f.complainantIdentity ∧
    DVASection1ElderAbuseDomesticRelationshipLinked f ∧
    f.abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference

def DVASection1ElderAbuseFacts.form
    (_f : DVASection1ElderAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .elderAbuse

theorem dva_s1_elder_abuse_requires_same_respondent_actor
    (f : DVASection1ElderAbuseFacts)
    (h : DVASection1ElderAbuseQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_elder_abuse_requires_older_person_to_be_complainant
    (f : DVASection1ElderAbuseFacts)
    (h : DVASection1ElderAbuseQualifies f) :
    f.olderPersonIdentity = f.complainantIdentity :=
  h.2.1

example : DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := False } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 30
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]


example : ¬ DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 21
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ElderAbuseQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } := by
  simp [DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

end DomesticViolenceAct
