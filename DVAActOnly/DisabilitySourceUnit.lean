import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “disability” definition source-unit mapping

Canonical parent: DVA:s1-def:L182:disability.
The definition is one unnumbered source unit. Its six impairment domains
are alternatives within the sentence, not enacted paragraph children.
Qualification retains the moderate-or-severe limitation threshold, actual
functional/daily-activity limitation, and causation by the impairment.
-/

inductive DVASection1DisabilitySourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1DisabilitySourceUnits : List DVASection1DisabilitySourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1DisabilityImpairmentKinds : List DVASection1Impairment :=
  [ .physical, .sensory, .communication, .intellectual, .mental, .psychological ]

def dvaSection1DisabilityImpairmentsForSourceUnit :
    DVASection1DisabilitySourceUnit → List DVASection1Impairment
  | .unnumberedDefinition => dvaSection1DisabilityImpairmentKinds

def dvaSection1DisabilitySourceUnitId :
    DVASection1DisabilitySourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L182:disability"

def dvaSection1DisabilitySourceUnitIds : List String :=
  dvaSection1DisabilitySourceUnits.map dvaSection1DisabilitySourceUnitId

theorem dva_s1_disability_source_unit_inventory_has_one_entry :
    dvaSection1DisabilitySourceUnits.length = 1 := by
  decide

theorem dva_s1_disability_parent_maps_to_six_impairment_kinds :
    dvaSection1DisabilityImpairmentKinds =
      dvaSection1DisabilitySourceUnits.flatMap
        dvaSection1DisabilityImpairmentsForSourceUnit := by
  rfl

theorem dva_s1_disability_source_unit_has_six_impairment_kinds :
    dvaSection1DisabilityImpairmentKinds.length = 6 := by
  decide

theorem dva_s1_disability_source_unit_preserves_all_qualification_limbs
    (facts : DVASection1DisabilityFacts)
    (qualifies : DVASection1DisabilityQualifies facts) :
    (facts.limitationSeverity = .moderate ∨ facts.limitationSeverity = .severe) ∧
      facts.limitationOfFunctionOrDailyActivities ∧
      facts.impairmentCausesLimitationOfFunctionOrDailyActivities :=
  ⟨dva_s1_disability_requires_moderate_to_severe_limitation facts qualifies,
   dva_s1_disability_requires_functional_or_daily_activity_limitation facts qualifies,
   dva_s1_disability_requires_impairment_causation facts qualifies⟩

end DomesticViolenceAct
