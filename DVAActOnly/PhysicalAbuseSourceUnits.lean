import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# Section 1 “physical abuse” source-unit mapping

Canonical parent: DVA:s1-def:L460:physical-abuse.
Four top-level paragraphs map to nine enumerated mechanisms. Paragraph (c)
has three nested substance-class source units. The open-ended “includes”
route remains outside the numbered paragraph inventory.
-/

inductive DVASection1PhysicalAbuseSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def dvaSection1PhysicalAbuseSourceUnits :
    List DVASection1PhysicalAbuseSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD ]

def dvaSection1PhysicalAbuseMechanismsForSourceUnit :
    DVASection1PhysicalAbuseSourceUnit →
      List DVASection1PhysicalAbuseMechanism
  | .paragraphA => [ .physicalViolence, .threatOfPhysicalViolence ]
  | .paragraphB => [ .deprivationOfLiberty, .threatOfDeprivationOfLiberty ]
  | .paragraphC =>
      [ .nonConsensualHarmfulSubstanceAdministration
      , .attemptedAdministration, .threatenedAdministration ]
  | .paragraphD => [ .withholdingMedication, .threatToWithholdMedication ]

def dvaSection1PhysicalAbuseSourceUnitId :
    DVASection1PhysicalAbuseSourceUnit → String
  | .paragraphA => "DVA:s-1:L462:a"
  | .paragraphB => "DVA:s-1:L464:b"
  | .paragraphC => "DVA:s-1:L466:c"
  | .paragraphD => "DVA:s-1:L480:d"

def dvaSection1PhysicalAbuseSourceUnitIds : List String :=
  dvaSection1PhysicalAbuseSourceUnits.map dvaSection1PhysicalAbuseSourceUnitId

theorem dva_s1_physical_abuse_source_unit_inventory_has_four_entries :
    dvaSection1PhysicalAbuseSourceUnits.length = 4 := by
  decide

theorem dva_s1_physical_abuse_source_units_are_exact_mechanism_image :
    dvaSection1PhysicalAbuseMechanisms =
      dvaSection1PhysicalAbuseSourceUnits.flatMap
        dvaSection1PhysicalAbuseMechanismsForSourceUnit := by
  rfl

inductive DVASection1PhysicalAbuseSubstanceSourceUnit
  | drug
  | scheduledSubstance
  | harmfulChemicalOrOtherSubstance
  deriving DecidableEq, Repr

def dvaSection1PhysicalAbuseSubstanceSourceUnits :
    List DVASection1PhysicalAbuseSubstanceSourceUnit :=
  [ .drug, .scheduledSubstance, .harmfulChemicalOrOtherSubstance ]

def dvaSection1PhysicalAbuseSubstanceClassForSourceUnit :
    DVASection1PhysicalAbuseSubstanceSourceUnit →
      DVASection1PhysicalAbuseSubstanceClass
  | .drug => .drugDefinedByReferencedDrugLegislation
  | .scheduledSubstance => .scheduledSubstanceAffectingJudgementOrHarmful
  | .harmfulChemicalOrOtherSubstance => .harmfulChemicalOrOtherSubstance

def dvaSection1PhysicalAbuseSubstanceSourceUnitId :
    DVASection1PhysicalAbuseSubstanceSourceUnit → String
  | .drug => "DVA:s-1:L468:i"
  | .scheduledSubstance => "DVA:s-1:L470:ii"
  | .harmfulChemicalOrOtherSubstance => "DVA:s-1:L475:iii"

def dvaSection1PhysicalAbuseSubstanceSourceUnitIds : List String :=
  dvaSection1PhysicalAbuseSubstanceSourceUnits.map
    dvaSection1PhysicalAbuseSubstanceSourceUnitId

def dvaSection1PhysicalAbuseSubstanceClasses :
    List DVASection1PhysicalAbuseSubstanceClass :=
  [ .drugDefinedByReferencedDrugLegislation
  , .scheduledSubstanceAffectingJudgementOrHarmful
  , .harmfulChemicalOrOtherSubstance ]

theorem dva_s1_physical_abuse_substance_source_unit_inventory_has_three_entries :
    dvaSection1PhysicalAbuseSubstanceSourceUnits.length = 3 := by
  decide

theorem dva_s1_physical_abuse_substance_source_units_are_exact_class_image :
    dvaSection1PhysicalAbuseSubstanceClasses =
      dvaSection1PhysicalAbuseSubstanceSourceUnits.map
        dvaSection1PhysicalAbuseSubstanceClassForSourceUnit := by
  rfl

end DomesticViolenceAct
