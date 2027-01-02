import DVAActOnly.Capture

namespace DomesticViolenceAct

/-!
# Section 1 "capture" definition source-unit mapping

Canonical parent: DVA:s1-def:L103:capture.
The parent is followed by two conjunctive children: directive-provided
manner and format. The trailing integrated-repository/directive qualifier
is shared by both children, not a third sibling limb. Directive content
and the s 6A commencement question remain outside this mapping.
-/

inductive DVASection1CaptureSourceUnit
  | unnumberedDefinition
  | manner
  | format
  deriving DecidableEq, Repr

def dvaSection1CaptureSourceUnits : List DVASection1CaptureSourceUnit :=
  [ .unnumberedDefinition, .manner, .format ]

def dvaSection1CaptureChildUnits : List DVASection1CaptureSourceUnit :=
  [ .manner, .format ]

def dvaSection1CaptureSourceUnitId :
    DVASection1CaptureSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L103:capture"
  | .manner => "DVA:s-1:L105:a"
  | .format => "DVA:s-1:L107:b"

def dvaSection1CaptureSourceUnitIds : List String :=
  dvaSection1CaptureSourceUnits.map dvaSection1CaptureSourceUnitId

def dvaSection1CaptureChildrenForParent :
    DVASection1CaptureSourceUnit → List DVASection1CaptureSourceUnit
  | .unnumberedDefinition => dvaSection1CaptureChildUnits
  | _ => []

def dvaSection1CaptureConditionForSourceUnit :
    DVASection1CaptureSourceUnit → Option (DVASection1CaptureFacts → Prop)
  | .manner => some (fun f => f.mannerProvidedForInDVASection6A3iDirective)
  | .format => some (fun f => f.formatProvidedForInDVASection6A3iDirective)
  | .unnumberedDefinition => none

theorem dva_s1_capture_source_unit_inventory_has_three_entries :
    dvaSection1CaptureSourceUnits.length = 3 := by
  decide

theorem dva_s1_capture_parent_has_two_conjunctive_children :
    dvaSection1CaptureChildrenForParent .unnumberedDefinition =
      dvaSection1CaptureChildUnits := by
  rfl

theorem dva_s1_capture_definition_requires_both_source_children
    (facts : DVASection1CaptureFacts)
    (qualifies : DVASection1CaptureQualifies facts) :
    facts.mannerProvidedForInDVASection6A3iDirective ∧
    facts.formatProvidedForInDVASection6A3iDirective :=
  dva_s1_capture_requires_directive_manner_and_format facts qualifies

end DomesticViolenceAct
