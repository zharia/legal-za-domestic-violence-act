import DVAActOnly.Definitions
import DVAActOnly.ProtectionOrder
import DVAActOnly.Relationships
import DVAActOnly.ResidenceDefinition
import DVAActOnly.ThisActDefinition

namespace DomesticViolenceAct

/-!
# Remaining section 1 definition and contextual source units

This final structural batch maps the s 1(1) interpretive lead-in and the
remaining unnumbered definitions/qualifiers: prescribed, protection order
(including its s 6-specific interim-order exclusion), related person,
residence (including its examples and natural-person-use condition), sheriff,
social worker and "this Act". External qualifications remain opaque.
-/

inductive DVARemainingSection1SourceUnit
  | definitionsContextQualifier
  | prescribed
  | protectionOrder
  | protectionOrderSection6InterimExclusion
  | relatedPerson
  | residence
  | residenceExamples
  | residenceUseCondition
  | sheriff
  | socialWorker
  | thisAct
  deriving DecidableEq, Repr

def dvaRemainingSection1SourceUnits : List DVARemainingSection1SourceUnit :=
  [ .definitionsContextQualifier, .prescribed, .protectionOrder,
    .protectionOrderSection6InterimExclusion, .relatedPerson,
    .residence, .residenceExamples, .residenceUseCondition,
    .sheriff, .socialWorker, .thisAct ]

def dvaRemainingSection1NestedChildUnits : List DVARemainingSection1SourceUnit :=
  [ .protectionOrderSection6InterimExclusion,
    .residenceExamples, .residenceUseCondition ]

def dvaRemainingSection1SourceUnitId :
    DVARemainingSection1SourceUnit → String
  | .definitionsContextQualifier => "DVA:s-1:L101:1"
  | .prescribed => "DVA:s1-def:L482:prescribed"
  | .protectionOrder => "DVA:s1-def:L484:protection-order"
  | .protectionOrderSection6InterimExclusion =>
      "DVA:s1-def:L484:section6-interim-exclusion"
  | .relatedPerson => "DVA:s1-def:L487:related-person"
  | .residence => "DVA:s1-def:L506:residence"
  | .residenceExamples => "DVA:s1-def:L506:residence-examples"
  | .residenceUseCondition => "DVA:s1-def:L507:residence-use-condition"
  | .sheriff => "DVA:s1-def:L545:sheriff"
  | .socialWorker => "DVA:s1-def:L548:social-worker"
  | .thisAct => "DVA:s1-def:L578:this-act"

def dvaRemainingSection1SourceUnitIds : List String :=
  dvaRemainingSection1SourceUnits.map dvaRemainingSection1SourceUnitId

def dvaRemainingSection1ChildrenForParent :
    DVARemainingSection1SourceUnit → List DVARemainingSection1SourceUnit
  | .protectionOrder => [ .protectionOrderSection6InterimExclusion ]
  | .residence => [ .residenceExamples, .residenceUseCondition ]
  | _ => []

theorem dva_remaining_section1_source_unit_inventory_has_eleven_entries :
    dvaRemainingSection1SourceUnits.length = 11 := by
  decide

theorem dva_remaining_section1_has_three_nested_qualifier_units :
    dvaRemainingSection1NestedChildUnits.length = 3 := by
  decide

theorem dva_remaining_section1_protection_order_parent_has_one_contextual_child :
    dvaRemainingSection1ChildrenForParent .protectionOrder =
      [ .protectionOrderSection6InterimExclusion ] := by
  rfl

theorem dva_remaining_section1_residence_parent_has_two_internal_units :
    dvaRemainingSection1ChildrenForParent .residence =
      [ .residenceExamples, .residenceUseCondition ] := by
  rfl

def dvaRemainingSection1ThisActReferenceForSourceUnit :
    DVARemainingSection1SourceUnit →
      Option DVASection1ThisActExternalReference
  | .thisAct => some .regulations
  | _ => none

theorem dva_remaining_section1_prescribed_keeps_section19_regulation_condition
    (evidence : DVASection1PrescribedEvidence)
    (qualifies : DVASection1PrescribedQualifies evidence) :
    evidence.providedForBySection19Regulation :=
  qualifies

theorem dva_remaining_section1_this_act_maps_only_to_regulations :
    dvaRemainingSection1ThisActReferenceForSourceUnit .thisAct =
      some .regulations := rfl

theorem dva_remaining_section1_residence_examples_reuse_ten_kinds :
    dvaSection1ResidenceKinds.length = 10 :=
  dva_s1_residence_examples_inventory

theorem dva_remaining_section1_protection_order_excludes_interim_order_in_s6
    (facts : DVASection1ProtectionOrderFacts)
    (qualifies : DVASection1ProtectionOrderQualifies facts)
    (inSection6 : facts.termUsedInSection6) :
    facts.issueSource = .section6Final :=
  dva_s1_protection_order_section6_context_excludes_interim facts qualifies inSection6

theorem dva_remaining_section1_residence_requires_natural_person_use
    (facts : DVASection1ResidenceFacts)
    (qualifies : DVASection1ResidenceQualifies facts) :
    facts.usedAsPlaceOfResidenceByNaturalPerson :=
  dva_s1_residence_requires_natural_person_residential_use facts qualifies

theorem dva_remaining_section1_related_person_preserves_three_alternatives
    (facts : DVASection1RelatedPersonEvidence)
    (qualifies : DVASection1RelatedPersonEstablished facts) :
    facts.familyMemberOfComplainant ∨
    facts.memberOfComplainantHousehold ∨
    (∃ assessment, facts.closeRelationshipAssessment = some assessment ∧
      DVASection1CloseRelationshipAssessmentValid assessment ∧
      DVASection1CloseRelationshipAssessmentConcernsParties assessment
        facts.complainantIdentity facts.relatedPersonIdentity) :=
  dva_s1_related_person_has_three_routes facts qualifies

end DomesticViolenceAct
