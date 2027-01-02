import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1: domestic relationship and related person

The route list and evidence conditions are transcribed from the DVA's own
section 1 definition. The close-relationship conclusion is retained as a
court assessment; this model does not invent a numeric threshold.

Canonical source unit for the close-relationship parent: DVA:s1-def:L120:close-relationship.
Its five labelled child units are L123(a), L125(b), L127(c), L129(d) and L131(e).
Its exact legal threshold remains subject to U-083. The domestic-relationship parent is
DVA:s1-def:L186:domestic-relationship, with six separately mapped routes L189(a),
L192(b), L196(c), L199(d), L201(e) and L204(f).
-/

inductive DVASection1DomesticRelationshipRoute
  | marriedUnderLawCustomOrReligion
  | cohabitingInNatureOfMarriage
  | parentOrParentalResponsibility
  | familyConsanguinityAffinityOrAdoption
  | engagedDatingCustomaryOrActualOrPerceivedIntimate
  | closeRelationshipAndSharedResidence
  deriving DecidableEq, Repr

/-- Canonical section 1 source units for the six domestic-relationship routes. -/
inductive DVASection1DomesticRelationshipSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  | paragraphE
  | paragraphF
  deriving DecidableEq, Repr

def dvaSection1DomesticRelationshipSourceUnits :
    List DVASection1DomesticRelationshipSourceUnit :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD,.paragraphE,.paragraphF]

def dvaSection1DomesticRelationshipRouteForSourceUnit :
    DVASection1DomesticRelationshipSourceUnit → DVASection1DomesticRelationshipRoute
  | .paragraphA => .marriedUnderLawCustomOrReligion
  | .paragraphB => .cohabitingInNatureOfMarriage
  | .paragraphC => .parentOrParentalResponsibility
  | .paragraphD => .familyConsanguinityAffinityOrAdoption
  | .paragraphE => .engagedDatingCustomaryOrActualOrPerceivedIntimate
  | .paragraphF => .closeRelationshipAndSharedResidence

def dvaSection1DomesticRelationshipSourceUnitForRoute :
    DVASection1DomesticRelationshipRoute → DVASection1DomesticRelationshipSourceUnit
  | .marriedUnderLawCustomOrReligion => .paragraphA
  | .cohabitingInNatureOfMarriage => .paragraphB
  | .parentOrParentalResponsibility => .paragraphC
  | .familyConsanguinityAffinityOrAdoption => .paragraphD
  | .engagedDatingCustomaryOrActualOrPerceivedIntimate => .paragraphE
  | .closeRelationshipAndSharedResidence => .paragraphF

theorem dva_s1_domestic_relationship_source_unit_route_roundtrip
    (unit : DVASection1DomesticRelationshipSourceUnit) :
    dvaSection1DomesticRelationshipSourceUnitForRoute
      (dvaSection1DomesticRelationshipRouteForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_domestic_relationship_route_source_unit_roundtrip
    (route : DVASection1DomesticRelationshipRoute) :
    dvaSection1DomesticRelationshipRouteForSourceUnit
      (dvaSection1DomesticRelationshipSourceUnitForRoute route) = route := by
  cases route <;> rfl

theorem dva_s1_domestic_relationship_source_unit_inventory_has_six_entries :
    dvaSection1DomesticRelationshipSourceUnits.length = 6 := by
  decide

def dvaSection1DomesticRelationshipRoutes :
    List DVASection1DomesticRelationshipRoute :=
  [ .marriedUnderLawCustomOrReligion
  , .cohabitingInNatureOfMarriage
  , .parentOrParentalResponsibility
  , .familyConsanguinityAffinityOrAdoption
  , .engagedDatingCustomaryOrActualOrPerceivedIntimate
  , .closeRelationshipAndSharedResidence ]

theorem dva_s1_domestic_relationship_routes_are_exact_source_unit_image :
    dvaSection1DomesticRelationshipRoutes =
      dvaSection1DomesticRelationshipSourceUnits.map
        dvaSection1DomesticRelationshipRouteForSourceUnit := by
  rfl


/-- The five nested statutory source units under the section 1
“close relationship” definition. Each paragraph is retained separately. -/
inductive DVASection1CloseRelationshipSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  | paragraphE
  deriving DecidableEq, Repr

def dvaSection1CloseRelationshipSourceUnits :
    List DVASection1CloseRelationshipSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD, .paragraphE ]

/-- The five labelled criteria in the DVA definition. Paragraph (b)
is one criterion: each person's dependence on, and commitment to, the other. -/
inductive DVASection1CloseRelationshipCriterion
  | degreeOfTrust
  | dependenceAndCommitment
  | lengthOfRelationship
  | frequencyOfContact
  | degreeOfIntimacy
  deriving DecidableEq, Repr

/-- Source-unit-to-criterion mapping. The five source paragraphs remain
distinct; paragraph (b) maps to the single combined dependence/commitment
criterion, exactly as enacted. -/
def dvaSection1CloseRelationshipCriterionForSourceUnit :
    DVASection1CloseRelationshipSourceUnit → DVASection1CloseRelationshipCriterion
  | .paragraphA => .degreeOfTrust
  | .paragraphB => .dependenceAndCommitment
  | .paragraphC => .lengthOfRelationship
  | .paragraphD => .frequencyOfContact
  | .paragraphE => .degreeOfIntimacy

def dvaSection1CloseRelationshipSourceUnitForCriterion :
    DVASection1CloseRelationshipCriterion → DVASection1CloseRelationshipSourceUnit
  | .degreeOfTrust => .paragraphA
  | .dependenceAndCommitment => .paragraphB
  | .lengthOfRelationship => .paragraphC
  | .frequencyOfContact => .paragraphD
  | .degreeOfIntimacy => .paragraphE

theorem dva_s1_close_relationship_source_unit_criterion_roundtrip
    (unit : DVASection1CloseRelationshipSourceUnit) :
    dvaSection1CloseRelationshipSourceUnitForCriterion
      (dvaSection1CloseRelationshipCriterionForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_close_relationship_criterion_source_unit_roundtrip
    (criterion : DVASection1CloseRelationshipCriterion) :
    dvaSection1CloseRelationshipCriterionForSourceUnit
      (dvaSection1CloseRelationshipSourceUnitForCriterion criterion) = criterion := by
  cases criterion <;> rfl

theorem dva_s1_close_relationship_source_unit_inventory_is_complete :
    dvaSection1CloseRelationshipSourceUnits =
      [.paragraphA,.paragraphB,.paragraphC,.paragraphD,.paragraphE] := by
  rfl

theorem dva_s1_close_relationship_source_unit_inventory_has_five_entries :
    dvaSection1CloseRelationshipSourceUnits.length = 5 := by
  decide

def dvaSection1CloseRelationshipCriteria :
    List DVASection1CloseRelationshipCriterion :=
  [ .degreeOfTrust
  , .dependenceAndCommitment
  , .lengthOfRelationship
  , .frequencyOfContact
  , .degreeOfIntimacy ]

theorem dva_s1_close_relationship_criterion_inventory_is_exact_image :
    dvaSection1CloseRelationshipCriteria =
      dvaSection1CloseRelationshipSourceUnits.map
        dvaSection1CloseRelationshipCriterionForSourceUnit := by
  rfl

theorem dva_s1_close_relationship_has_five_criteria :
    dvaSection1CloseRelationshipCriteria.length = 5 := by decide

structure DVASection1CloseRelationshipAssessment where
  complainantIdentity : Nat
  respondentIdentity : Nat
  evidenceForCriterion : DVASection1CloseRelationshipCriterion → Prop
  criteriaConsidered : List DVASection1CloseRelationshipCriterion
  courtDeterminesCloseRelationship : Prop

def DVASection1CloseRelationshipAssessmentConcernsParties
    (f : DVASection1CloseRelationshipAssessment)
    (complainant respondent : Nat) : Prop :=
  f.complainantIdentity = complainant ∧
    f.respondentIdentity = respondent

/-- U-083's unresolved scope question is represented explicitly. The
statutory text lists five criteria joined by a terminal “or”. The model
retains two candidate readings without selecting one as settled law:
(1) all five criteria must be considered; or
(2) one or more criteria may inform the court's assessment.
Neither interpretation converts consideration into a requirement for
positive evidence on every criterion. -/
inductive DVASection1CloseRelationshipCriteriaInterpretation
  | allFiveCriteriaConsidered
  | oneOrMoreCriteriaConsidered
  deriving DecidableEq, Repr

def dvaSection1CloseRelationshipCriteriaInterpretations :
    List DVASection1CloseRelationshipCriteriaInterpretation :=
  [ .allFiveCriteriaConsidered, .oneOrMoreCriteriaConsidered ]

def DVASection1CloseRelationshipCriteriaScopeSatisfied
    (interpretation : DVASection1CloseRelationshipCriteriaInterpretation)
    (criteriaConsidered : List DVASection1CloseRelationshipCriterion) : Prop :=
  match interpretation with
  | .allFiveCriteriaConsidered =>
      ∀ criterion, criterion ∈ dvaSection1CloseRelationshipCriteria →
        criterion ∈ criteriaConsidered
  | .oneOrMoreCriteriaConsidered => criteriaConsidered ≠ []

def DVASection1CloseRelationshipAssessmentValidUnder
    (interpretation : DVASection1CloseRelationshipCriteriaInterpretation)
    (f : DVASection1CloseRelationshipAssessment) : Prop :=
  DVASection1CloseRelationshipCriteriaScopeSatisfied
    interpretation f.criteriaConsidered ∧
  f.courtDeterminesCloseRelationship

/-- Provisional default under U-083: one or more listed criteria inform the
court's assessment. This alias preserves the prior model behaviour while
the alternative all-five reading remains explicit and testable. -/
def DVASection1CloseRelationshipAssessmentValid
    (f : DVASection1CloseRelationshipAssessment) : Prop :=
  DVASection1CloseRelationshipAssessmentValidUnder
    .oneOrMoreCriteriaConsidered f

theorem dva_s1_close_relationship_criteria_interpretations_are_two :
    dvaSection1CloseRelationshipCriteriaInterpretations.length = 2 := by decide

theorem dva_s1_close_relationship_criteria_interpretations_are_nodup :
    dvaSection1CloseRelationshipCriteriaInterpretations.Nodup := by decide

theorem dva_s1_close_relationship_default_preserves_one_or_more_reading
    (f : DVASection1CloseRelationshipAssessment) :
    DVASection1CloseRelationshipAssessmentValid f =
      DVASection1CloseRelationshipAssessmentValidUnder
        .oneOrMoreCriteriaConsidered f := rfl

theorem dva_s1_close_relationship_all_five_reading_requires_each_criterion
    (f : DVASection1CloseRelationshipAssessment)
    (h : DVASection1CloseRelationshipAssessmentValidUnder
      .allFiveCriteriaConsidered f) :
    ∀ criterion, criterion ∈ dvaSection1CloseRelationshipCriteria →
      criterion ∈ f.criteriaConsidered :=
  h.1

theorem dva_s1_close_relationship_one_or_more_reading_requires_nonempty_criteria
    (f : DVASection1CloseRelationshipAssessment)
    (h : DVASection1CloseRelationshipAssessmentValidUnder
      .oneOrMoreCriteriaConsidered f) :
    f.criteriaConsidered ≠ [] :=
  h.1

theorem dva_s1_close_relationship_requires_nonempty_criteria_and_court_evaluation
    (f : DVASection1CloseRelationshipAssessment)
    (h : DVASection1CloseRelationshipAssessmentValid f) :
    f.criteriaConsidered ≠ [] ∧ f.courtDeterminesCloseRelationship :=
  ⟨h.1,h.2⟩

def dvaSection1CloseRelationshipAllFiveFixture :
    DVASection1CloseRelationshipAssessment :=
  { complainantIdentity := 1
    respondentIdentity := 2
    evidenceForCriterion := fun _ => True
    criteriaConsidered := dvaSection1CloseRelationshipCriteria
    courtDeterminesCloseRelationship := True }

def dvaSection1CloseRelationshipSingleCriterionFixture :
    DVASection1CloseRelationshipAssessment :=
  { complainantIdentity := 3
    respondentIdentity := 4
    evidenceForCriterion := fun _ => False
    criteriaConsidered := [.degreeOfTrust]
    courtDeterminesCloseRelationship := True }

example :
    DVASection1CloseRelationshipAssessmentValidUnder
      .allFiveCriteriaConsidered dvaSection1CloseRelationshipAllFiveFixture := by
  simp [DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    dvaSection1CloseRelationshipAllFiveFixture,
    dvaSection1CloseRelationshipCriteria]

example :
    DVASection1CloseRelationshipAssessmentValid
      dvaSection1CloseRelationshipSingleCriterionFixture := by
  simp [DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    dvaSection1CloseRelationshipSingleCriterionFixture]

example :
    ¬ DVASection1CloseRelationshipAssessmentValidUnder
      .allFiveCriteriaConsidered
      dvaSection1CloseRelationshipSingleCriterionFixture := by
  simp [DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    dvaSection1CloseRelationshipSingleCriterionFixture,
    dvaSection1CloseRelationshipCriteria]

example :
    ¬ DVASection1CloseRelationshipAssessmentValidUnder
      .oneOrMoreCriteriaConsidered
      { dvaSection1CloseRelationshipSingleCriterionFixture with
        criteriaConsidered := [] } := by
  simp [DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    dvaSection1CloseRelationshipSingleCriterionFixture]

example :
    ¬ DVASection1CloseRelationshipAssessmentValidUnder
      .oneOrMoreCriteriaConsidered
      { dvaSection1CloseRelationshipSingleCriterionFixture with
        courtDeterminesCloseRelationship := False } := by
  simp [DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    dvaSection1CloseRelationshipSingleCriterionFixture]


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

example : DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .cohabitingInNatureOfMarriage
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := True
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .cohabitingInNatureOfMarriage
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .engagedDatingCustomaryOrActualOrPerceivedIntimate
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := True
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } := by
  simp [DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1DomesticRelationshipEstablished
    { complainantIdentity := 1
      respondentIdentity := 2
      route := .engagedDatingCustomaryOrActualOrPerceivedIntimate
      marriedUnderLawCustomOrReligion := False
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
        evidenceForCriterion := fun criterion =>
          criterion = .degreeOfTrust
        criteriaConsidered := [.degreeOfTrust]
        courtDeterminesCloseRelationship := True }
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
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
        evidenceForCriterion := fun criterion =>
          criterion = .degreeOfTrust
        criteriaConsidered := [.degreeOfTrust]
        courtDeterminesCloseRelationship := True }
      sharedOrFormerlySharedResidence := True } := by
  simp [DVASection1DomesticRelationshipEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties]

example : DVASection1RelatedPersonEstablished
    { complainantIdentity := 1
      relatedPersonIdentity := 2
      familyMemberOfComplainant := False
      memberOfComplainantHousehold := False
      closeRelationshipAssessment := some {
        complainantIdentity := 1
        respondentIdentity := 2
        evidenceForCriterion := fun criterion =>
          criterion = .degreeOfTrust
        criteriaConsidered := [.degreeOfTrust]
        courtDeterminesCloseRelationship := True } } := by
  simp [DVASection1RelatedPersonEstablished,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties]


example : ¬ DVASection1CloseRelationshipAssessmentValid
    { complainantIdentity := 1
      respondentIdentity := 2
      evidenceForCriterion := fun _ => False
      criteriaConsidered := []
      courtDeterminesCloseRelationship := True } := by
  simp [DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied]

example : DVASection1CloseRelationshipAssessmentValid
    { complainantIdentity := 1
      respondentIdentity := 2
      evidenceForCriterion := fun _ => False
      criteriaConsidered := [.dependenceAndCommitment]
      courtDeterminesCloseRelationship := True } := by
  simp [DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied]



/-! The parent/parental-responsibility route names the same child for both
parties. This enrichment binds that child identity and its DVA-defined
under-18 status at the relevant relationship time. The status of each party
as parent or person with past/current parental responsibility remains an
evidence proposition; no external parental-responsibility law is imported. -/

structure DVASection1ParentChildRelationshipEvidence where
  relationshipFacts : DVASection1DomesticRelationshipEvidence
  childIdentity : Nat
  childAgeInYears : Nat
  complainantChildIdentity : Nat
  respondentChildIdentity : Nat
  complainantIsParentOrHadParentalResponsibilityForChild : Prop
  respondentIsParentOrHadParentalResponsibilityForChild : Prop

def DVASection1ParentChildDomesticRelationshipQualifies
    (f : DVASection1ParentChildRelationshipEvidence) : Prop :=
  f.relationshipFacts.route = .parentOrParentalResponsibility ∧
  DVASection1DomesticRelationshipEstablished f.relationshipFacts ∧
  DVASection1Child f.childAgeInYears ∧
  f.complainantChildIdentity = f.childIdentity ∧
  f.respondentChildIdentity = f.childIdentity ∧
  f.complainantIsParentOrHadParentalResponsibilityForChild ∧
  f.respondentIsParentOrHadParentalResponsibilityForChild

theorem dva_s1_parent_child_relationship_requires_DVA_child_and_same_child
    (f : DVASection1ParentChildRelationshipEvidence)
    (h : DVASection1ParentChildDomesticRelationshipQualifies f) :
    DVASection1Child f.childAgeInYears ∧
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
      childAgeInYears := 12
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
      childAgeInYears := 12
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
      childAgeInYears := 18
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
      childAgeInYears := 12
      complainantChildIdentity := 3
      respondentChildIdentity := 3
      complainantIsParentOrHadParentalResponsibilityForChild := True
      respondentIsParentOrHadParentalResponsibilityForChild := False } := by
  simp [DVASection1ParentChildDomesticRelationshipQualifies,
    DVASection1DomesticRelationshipEstablished,DVASection1Child]

end DomesticViolenceAct
