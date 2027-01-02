import DVAActOnly.SexualHarassment

namespace DomesticViolenceAct

/-!
# Section 1 “sexual harassment” source-unit mapping

Canonical parent: DVA:s1-def:L522:sexual-harassment.
Four top-level paragraphs map to four mechanisms. Paragraph (b) has two
nested subject-matter units; the second maps to separate complainant and
related-person content-nature tags, preserving the model's subject distinction.
-/

inductive DVASection1SexualHarassmentSourceUnit
  | paragraphA | paragraphB | paragraphC | paragraphD
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentSourceUnits :
    List DVASection1SexualHarassmentSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD ]

def dvaSection1SexualHarassmentMechanismForSourceUnit :
    DVASection1SexualHarassmentSourceUnit →
      DVASection1SexualHarassmentMechanism
  | .paragraphA => .unwelcomeSexualAttention
  | .paragraphB => .unwelcomeSexualConductOrCommunication
  | .paragraphC => .promiseOfRewardForSexualCompliance
  | .paragraphD => .threatOrReprisalForRefusal

def dvaSection1SexualHarassmentSourceUnitForMechanism :
    DVASection1SexualHarassmentMechanism →
      DVASection1SexualHarassmentSourceUnit
  | .unwelcomeSexualAttention => .paragraphA
  | .unwelcomeSexualConductOrCommunication => .paragraphB
  | .promiseOfRewardForSexualCompliance => .paragraphC
  | .threatOrReprisalForRefusal => .paragraphD

def dvaSection1SexualHarassmentSourceUnitId :
    DVASection1SexualHarassmentSourceUnit → String
  | .paragraphA => "DVA:s-1:L524:a"
  | .paragraphB => "DVA:s-1:L527:b"
  | .paragraphC => "DVA:s-1:L539:c"
  | .paragraphD => "DVA:s-1:L542:d"

def dvaSection1SexualHarassmentSourceUnitIds : List String :=
  dvaSection1SexualHarassmentSourceUnits.map
    dvaSection1SexualHarassmentSourceUnitId

theorem dva_s1_sexual_harassment_source_unit_inventory_has_four_entries :
    dvaSection1SexualHarassmentSourceUnits.length = 4 := by
  decide

theorem dva_s1_sexual_harassment_source_unit_route_roundtrip
    (unit : DVASection1SexualHarassmentSourceUnit) :
    dvaSection1SexualHarassmentSourceUnitForMechanism
      (dvaSection1SexualHarassmentMechanismForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_sexual_harassment_route_source_unit_roundtrip
    (mechanism : DVASection1SexualHarassmentMechanism) :
    dvaSection1SexualHarassmentMechanismForSourceUnit
      (dvaSection1SexualHarassmentSourceUnitForMechanism mechanism) = mechanism := by
  cases mechanism <;> rfl

theorem dva_s1_sexual_harassment_source_units_are_exact_mechanism_image :
    dvaSection1SexualHarassmentMechanisms =
      dvaSection1SexualHarassmentSourceUnits.map
        dvaSection1SexualHarassmentMechanismForSourceUnit := by
  rfl

inductive DVASection1SexualHarassmentParagraphBSourceUnit
  | sexualNature
  | complainantOrRelatedPersonOrientationGenderOrExpression
  deriving DecidableEq, Repr

def dvaSection1SexualHarassmentParagraphBSourceUnits :
    List DVASection1SexualHarassmentParagraphBSourceUnit :=
  [ .sexualNature, .complainantOrRelatedPersonOrientationGenderOrExpression ]

def dvaSection1SexualHarassmentContentNaturesForSourceUnit :
    DVASection1SexualHarassmentParagraphBSourceUnit →
      List DVASection1SexualHarassmentContentNature
  | .sexualNature => [ .sexualNature ]
  | .complainantOrRelatedPersonOrientationGenderOrExpression =>
      [ .regardingComplainantSexualOrientationGenderOrGenderExpression
      , .regardingRelatedPersonSexualOrientationGenderOrGenderExpression ]

def dvaSection1SexualHarassmentParagraphBSourceUnitId :
    DVASection1SexualHarassmentParagraphBSourceUnit → String
  | .sexualNature => "DVA:s-1:L531:i"
  | .complainantOrRelatedPersonOrientationGenderOrExpression => "DVA:s-1:L533:ii"

def dvaSection1SexualHarassmentParagraphBSourceUnitIds : List String :=
  dvaSection1SexualHarassmentParagraphBSourceUnits.map
    dvaSection1SexualHarassmentParagraphBSourceUnitId

theorem dva_s1_sexual_harassment_paragraph_b_has_two_nested_units :
    dvaSection1SexualHarassmentParagraphBSourceUnits.length = 2 := by
  decide

theorem dva_s1_sexual_harassment_nested_units_preserve_three_content_natures :
    dvaSection1SexualHarassmentContentNatures =
      dvaSection1SexualHarassmentParagraphBSourceUnits.flatMap
        dvaSection1SexualHarassmentContentNaturesForSourceUnit := by
  rfl

end DomesticViolenceAct
