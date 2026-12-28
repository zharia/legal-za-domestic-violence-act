import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1: domestic relationship and related person

The route list and evidence conditions are transcribed from the DVA's own
section 1 definition. The close-relationship conclusion is retained as a
court assessment; this model does not invent a numeric threshold.
-/

inductive DVASection1DomesticRelationshipRoute
  | marriedUnderLawCustomOrReligion
  | cohabitingInNatureOfMarriage
  | parentOrParentalResponsibility
  | familyConsanguinityAffinityOrAdoption
  | engagedDatingCustomaryOrActualOrPerceivedIntimate
  | closeRelationshipAndSharedResidence
  deriving DecidableEq, Repr

def dvaSection1DomesticRelationshipRoutes :
    List DVASection1DomesticRelationshipRoute :=
  [ .marriedUnderLawCustomOrReligion
  , .cohabitingInNatureOfMarriage
  , .parentOrParentalResponsibility
  , .familyConsanguinityAffinityOrAdoption
  , .engagedDatingCustomaryOrActualOrPerceivedIntimate
  , .closeRelationshipAndSharedResidence ]

structure DVASection1CloseRelationshipAssessment where
  complainantIdentity : Nat
  respondentIdentity : Nat
  trustFactorConsidered : Prop
  dependenceFactorConsidered : Prop
  commitmentFactorConsidered : Prop
  durationFactorConsidered : Prop
  frequencyOfContactFactorConsidered : Prop
  intimacyFactorConsidered : Prop
  courtDeterminesCloseRelationship : Prop

def DVASection1CloseRelationshipAssessmentConcernsParties
    (f : DVASection1CloseRelationshipAssessment)
    (complainant respondent : Nat) : Prop :=
  f.complainantIdentity = complainant ∧
    f.respondentIdentity = respondent

def DVASection1CloseRelationshipAssessmentValid
    (f : DVASection1CloseRelationshipAssessment) : Prop :=
  f.trustFactorConsidered ∧
    f.dependenceFactorConsidered ∧
    f.commitmentFactorConsidered ∧
    f.durationFactorConsidered ∧
    f.frequencyOfContactFactorConsidered ∧
    f.intimacyFactorConsidered ∧
    f.courtDeterminesCloseRelationship

structure DVASection1DomesticRelationshipEvidence where
  complainantIdentity : Nat
  respondentIdentity : Nat
  route : DVASection1DomesticRelationshipRoute
  marriedUnderLawCustomOrReligion : Prop
  cohabitedInNatureOfMarriage : Prop
  parentOrHadParentalResponsibility : Prop
  familyRelatedByConsanguinityAffinityOrAdoption : Prop
  engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship : Prop
  closeRelationshipAssessment : Option DVASection1CloseRelationshipAssessment
  sharedOrFormerlySharedResidence : Prop

def DVASection1DomesticRelationshipEstablished
    (f : DVASection1DomesticRelationshipEvidence) : Prop :=
  match f.route with
  | .marriedUnderLawCustomOrReligion =>
      f.marriedUnderLawCustomOrReligion
  | .cohabitingInNatureOfMarriage =>
      f.cohabitedInNatureOfMarriage
  | .parentOrParentalResponsibility =>
      f.parentOrHadParentalResponsibility
  | .familyConsanguinityAffinityOrAdoption =>
      f.familyRelatedByConsanguinityAffinityOrAdoption
  | .engagedDatingCustomaryOrActualOrPerceivedIntimate =>
      f.engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship
  | .closeRelationshipAndSharedResidence =>
      (∃ assessment, f.closeRelationshipAssessment = some assessment ∧
        DVASection1CloseRelationshipAssessmentValid assessment ∧
        DVASection1CloseRelationshipAssessmentConcernsParties assessment
          f.complainantIdentity f.respondentIdentity) ∧
      f.sharedOrFormerlySharedResidence

theorem dva_s1_domestic_relationship_has_six_routes :
    dvaSection1DomesticRelationshipRoutes.length = 6 := by decide

theorem dva_s1_relationship_close_route_requires_court_assessment_and_shared_residence
    (f : DVASection1DomesticRelationshipEvidence)
    (h : DVASection1DomesticRelationshipEstablished f)
    (hRoute : f.route = .closeRelationshipAndSharedResidence) :
    (∃ assessment, f.closeRelationshipAssessment = some assessment ∧
      DVASection1CloseRelationshipAssessmentValid assessment ∧
      DVASection1CloseRelationshipAssessmentConcernsParties assessment
        f.complainantIdentity f.respondentIdentity) ∧
      f.sharedOrFormerlySharedResidence := by
  simp [DVASection1DomesticRelationshipEstablished,hRoute] at h
  exact h

theorem dva_s1_relationship_route_is_not_established_by_label_alone
    (f : DVASection1DomesticRelationshipEvidence)
    (hNoMarriage : ¬ f.marriedUnderLawCustomOrReligion)
    (hRoute : f.route = .marriedUnderLawCustomOrReligion) :
    ¬ DVASection1DomesticRelationshipEstablished f := by
  simp [DVASection1DomesticRelationshipEstablished,hRoute,hNoMarriage]

/-- Section 1 related-person routes: family membership, household membership
or a court-assessed close relationship. Unlike domestic relationship route
(f), this definition does not add a shared-residence requirement. -/
structure DVASection1RelatedPersonEvidence where
  complainantIdentity : Nat
  relatedPersonIdentity : Nat
  familyMemberOfComplainant : Prop
  memberOfComplainantHousehold : Prop
  closeRelationshipAssessment : Option DVASection1CloseRelationshipAssessment

def DVASection1RelatedPersonEstablished
    (f : DVASection1RelatedPersonEvidence) : Prop :=
  f.familyMemberOfComplainant ∨
    f.memberOfComplainantHousehold ∨
    ∃ assessment, f.closeRelationshipAssessment = some assessment ∧
      DVASection1CloseRelationshipAssessmentValid assessment ∧
      DVASection1CloseRelationshipAssessmentConcernsParties assessment
        f.complainantIdentity f.relatedPersonIdentity

theorem dva_s1_related_person_has_three_routes
    (f : DVASection1RelatedPersonEvidence)
    (h : DVASection1RelatedPersonEstablished f) :
    f.familyMemberOfComplainant ∨
      f.memberOfComplainantHousehold ∨
      (∃ assessment, f.closeRelationshipAssessment = some assessment ∧
        DVASection1CloseRelationshipAssessmentValid assessment ∧
        DVASection1CloseRelationshipAssessmentConcernsParties assessment
          f.complainantIdentity f.relatedPersonIdentity) :=
  h

theorem dva_s1_related_person_close_route_does_not_require_shared_residence
    (f : DVASection1RelatedPersonEvidence)
    (h : DVASection1RelatedPersonEstablished f)
    (hNoFamily : ¬ f.familyMemberOfComplainant)
    (hNoHousehold : ¬ f.memberOfComplainantHousehold) :
    ∃ assessment, f.closeRelationshipAssessment = some assessment ∧
      DVASection1CloseRelationshipAssessmentValid assessment ∧
      DVASection1CloseRelationshipAssessmentConcernsParties assessment
        f.complainantIdentity f.relatedPersonIdentity := by
  rcases h with hFamily | hHousehold | hClose
  · exact False.elim (hNoFamily hFamily)
  · exact False.elim (hNoHousehold hHousehold)
  · exact hClose

example : DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .marriedUnderLawCustomOrReligion
      marriedUnderLawCustomOrReligion := True
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .closeRelationshipAndSharedResidence
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : DVASection1RelatedPersonEstablished
    { complainantIdentity := 1
      relatedPersonIdentity := 3
      familyMemberOfComplainant := False
      memberOfComplainantHousehold := True
      closeRelationshipAssessment := none } := by
  simp [DVASection1RelatedPersonEstablished]


example : DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .closeRelationshipAndSharedResidence
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := some {
        complainantIdentity := 1
        respondentIdentity := 2
        trustFactorConsidered := True
        dependenceFactorConsidered := True
        commitmentFactorConsidered := True
        durationFactorConsidered := True
        frequencyOfContactFactorConsidered := True
        intimacyFactorConsidered := True
        courtDeterminesCloseRelationship := True }
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentConcernsParties]

example : ¬ DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .closeRelationshipAndSharedResidence
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := some {
        complainantIdentity := 9
        respondentIdentity := 2
        trustFactorConsidered := True
        dependenceFactorConsidered := True
        commitmentFactorConsidered := True
        durationFactorConsidered := True
        frequencyOfContactFactorConsidered := True
        intimacyFactorConsidered := True
        courtDeterminesCloseRelationship := True }
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentConcernsParties]

example : DVASection1RelatedPersonEstablished
    { complainantIdentity := 1
      relatedPersonIdentity := 2
      familyMemberOfComplainant := False
      memberOfComplainantHousehold := False
      closeRelationshipAssessment := some {
        complainantIdentity := 1
        respondentIdentity := 2
        trustFactorConsidered := True
        dependenceFactorConsidered := True
        commitmentFactorConsidered := True
        durationFactorConsidered := True
        frequencyOfContactFactorConsidered := True
        intimacyFactorConsidered := True
        courtDeterminesCloseRelationship := True } } := by
  simp [DVASection1RelatedPersonEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentConcernsParties]



/-! The parent/parental-responsibility route names the same child for both
parties. This enrichment binds that child identity and its DVA-defined
under-18 status at the relevant relationship time. The status of each party
as parent or person with past/current parental responsibility remains an
evidence proposition; no external parental-responsibility law is imported. -/

structure DVASection1ParentChildRelationshipEvidence where
  relationshipFacts : DVASection1DomesticRelationshipEvidence
  childIdentity : Nat
  childAgeAtRelevantRelationship : Nat
  complainantChildIdentity : Nat
  respondentChildIdentity : Nat
  complainantIsParentOrHadParentalResponsibilityForChild : Prop
  respondentIsParentOrHadParentalResponsibilityForChild : Prop

def DVASection1ParentChildDomesticRelationshipQualifies
    (f : DVASection1ParentChildRelationshipEvidence) : Prop :=
  f.relationshipFacts.route = .parentOrParentalResponsibility ∧
  DVASection1DomesticRelationshipEstablished f.relationshipFacts ∧
  DVASection1Child f.childAgeAtRelevantRelationship ∧
  f.complainantChildIdentity = f.childIdentity ∧
  f.respondentChildIdentity = f.childIdentity ∧
  f.complainantIsParentOrHadParentalResponsibilityForChild ∧
  f.respondentIsParentOrHadParentalResponsibilityForChild

theorem dva_s1_parent_child_relationship_requires_DVA_child_and_same_child
    (f : DVASection1ParentChildRelationshipEvidence)
    (h : DVASection1ParentChildDomesticRelationshipQualifies f) :
    DVASection1Child f.childAgeAtRelevantRelationship ∧
    f.complainantChildIdentity = f.childIdentity ∧
    f.respondentChildIdentity = f.childIdentity :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2.1⟩

theorem dva_s1_parent_child_relationship_requires_both_parties_parental_link
    (f : DVASection1ParentChildRelationshipEvidence)
    (h : DVASection1ParentChildDomesticRelationshipQualifies f) :
    f.complainantIsParentOrHadParentalResponsibilityForChild ∧
    f.respondentIsParentOrHadParentalResponsibilityForChild :=
  ⟨h.2.2.2.2.2.1,h.2.2.2.2.2.2⟩

example : DVASection1ParentChildDomesticRelationshipQualifies
    { relationshipFacts := {
        complainantIdentity := 1
        respondentIdentity := 2
        route := .parentOrParentalResponsibility
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := True
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      childIdentity := 3
      childAgeAtRelevantRelationship := 12
      complainantChildIdentity := 3
      respondentChildIdentity := 3
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := True } := by
  simp [DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1DomesticRelationshipEstablished,DVASection1Child]

example : ¬ DVASection1ParentChildDomesticRelationshipQualifies
    { relationshipFacts := {
        complainantIdentity := 1
        respondentIdentity := 2
        route := .parentOrParentalResponsibility
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := True
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      childIdentity := 3
      childAgeAtRelevantRelationship := 12
      complainantChildIdentity := 3
      respondentChildIdentity := 4
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := True } := by
  simp [DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1DomesticRelationshipEstablished,DVASection1Child]

example : ¬ DVASection1ParentChildDomesticRelationshipQualifies
    { relationshipFacts := {
        complainantIdentity := 1
        respondentIdentity := 2
        route := .parentOrParentalResponsibility
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := True
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      childIdentity := 3
      childAgeAtRelevantRelationship := 18
      complainantChildIdentity := 3
      respondentChildIdentity := 3
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := True } := by
  simp [DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1DomesticRelationshipEstablished,DVASection1Child]

example : ¬ DVASection1ParentChildDomesticRelationshipQualifies
    { relationshipFacts := {
        complainantIdentity := 1
        respondentIdentity := 2
        route := .parentOrParentalResponsibility
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := True
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      childIdentity := 3
      childAgeAtRelevantRelationship := 12
      complainantChildIdentity := 3
      respondentChildIdentity := 3
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := False } := by
  simp [DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1DomesticRelationshipEstablished,DVASection1Child]

end DomesticViolenceAct
