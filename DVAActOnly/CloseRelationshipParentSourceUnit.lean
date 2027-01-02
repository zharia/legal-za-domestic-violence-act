import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# Section 1 “close relationship” parent source-unit mapping

Canonical parent: DVA:s1-def:L120:close-relationship.
The parent is one unnumbered definition unit. Its five enacted criterion
paragraphs are already mapped separately by U-251. This module exposes the
parent-to-criterion inventory and preserves the existing provisional court
assessment contract without resolving U-083.
-/

inductive DVASection1CloseRelationshipParentSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1CloseRelationshipParentSourceUnits :
    List DVASection1CloseRelationshipParentSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1CloseRelationshipParentCriteria :
    List DVASection1CloseRelationshipCriterion :=
  [ .degreeOfTrust
  , .dependenceAndCommitment
  , .lengthOfRelationship
  , .frequencyOfContact
  , .degreeOfIntimacy ]

def dvaSection1CloseRelationshipParentCriteriaForSourceUnit :
    DVASection1CloseRelationshipParentSourceUnit →
      List DVASection1CloseRelationshipCriterion
  | .unnumberedDefinition => dvaSection1CloseRelationshipParentCriteria

def dvaSection1CloseRelationshipParentSourceUnitId :
    DVASection1CloseRelationshipParentSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L120:close-relationship"

def dvaSection1CloseRelationshipParentSourceUnitIds : List String :=
  dvaSection1CloseRelationshipParentSourceUnits.map
    dvaSection1CloseRelationshipParentSourceUnitId

theorem dva_s1_close_relationship_parent_source_unit_has_one_entry :
    dvaSection1CloseRelationshipParentSourceUnits.length = 1 := by
  decide

theorem dva_s1_close_relationship_parent_maps_to_five_criteria :
    dvaSection1CloseRelationshipParentCriteria =
      dvaSection1CloseRelationshipParentSourceUnits.flatMap
        dvaSection1CloseRelationshipParentCriteriaForSourceUnit := by
  rfl

theorem dva_s1_close_relationship_parent_criteria_equal_nested_unit_image :
    dvaSection1CloseRelationshipParentCriteria =
      dvaSection1CloseRelationshipCriteria := by
  rfl

theorem dva_s1_close_relationship_parent_preserves_assessment_contract
    (assessment : DVASection1CloseRelationshipAssessment)
    (valid : DVASection1CloseRelationshipAssessmentValid assessment) :
    assessment.criteriaConsidered ≠ [] ∧
      assessment.courtDeterminesCloseRelationship :=
  dva_s1_close_relationship_requires_nonempty_criteria_and_court_evaluation
    assessment valid

end DomesticViolenceAct
