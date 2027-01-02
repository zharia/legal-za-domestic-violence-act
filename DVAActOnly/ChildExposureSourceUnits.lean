import DVAActOnly.ChildExposure

namespace DomesticViolenceAct

/-!
# Section 1 “expose a child to domestic violence” source-unit mapping

Canonical parent: DVA:s1-def:L348:expose-a-child-to-domestic-violence.
The two paragraph children are alternatives: (a) see OR hear domestic
violence, and (b) experience its effects. The opening intentionality
requirement remains in the existing predicate and is not repeated here.
-/

inductive DVASection1ChildExposureSourceUnit
  | paragraphA
  | paragraphB
  deriving DecidableEq, Repr

def dvaSection1ChildExposureSourceUnits :
    List DVASection1ChildExposureSourceUnit :=
  [ .paragraphA, .paragraphB ]

def dvaSection1ChildExposureModesForSourceUnit :
    DVASection1ChildExposureSourceUnit →
      List DVASection1ChildExposureMode
  | .paragraphA => [ .seeDomesticViolence, .hearDomesticViolence ]
  | .paragraphB => [ .experienceEffectsOfDomesticViolence ]

def dvaSection1ChildExposureSourceUnitId :
    DVASection1ChildExposureSourceUnit → String
  | .paragraphA => "DVA:s-1:L350:a"
  | .paragraphB => "DVA:s-1:L352:b"

def dvaSection1ChildExposureSourceUnitIds : List String :=
  dvaSection1ChildExposureSourceUnits.map
    dvaSection1ChildExposureSourceUnitId

theorem dva_s1_child_exposure_source_unit_inventory_has_two_entries :
    dvaSection1ChildExposureSourceUnits.length = 2 := by
  decide

theorem dva_s1_child_exposure_source_units_are_exact_mode_image :
    dvaSection1ChildExposureModes =
      dvaSection1ChildExposureSourceUnits.flatMap
        dvaSection1ChildExposureModesForSourceUnit := by
  rfl

end DomesticViolenceAct
