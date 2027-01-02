import DVAActOnly.SpiritualAbuse

namespace DomesticViolenceAct

/-!
# Section 1 “spiritual abuse” source-unit mapping

Canonical parent: DVA:s1-def:L551:spiritual-abuse.
Three paragraph units map to three distinct statutory mechanisms. The six
constitutional-freedom interests remain a typed qualification inventory
within paragraph (b), not six additional paragraph source units.
-/

inductive DVASection1SpiritualAbuseSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  deriving DecidableEq, Repr

def dvaSection1SpiritualAbuseSourceUnits :
    List DVASection1SpiritualAbuseSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC ]

def dvaSection1SpiritualAbuseMechanismForSourceUnit :
    DVASection1SpiritualAbuseSourceUnit →
      DVASection1SpiritualAbuseMechanism
  | .paragraphA => .advocacyOfHatredConstitutingIncitement
  | .paragraphB => .preventionOfConstitutionalFreedom
  | .paragraphC => .manipulationOfBeliefsToJustifyOrRationaliseAbuse

def dvaSection1SpiritualAbuseSourceUnitForMechanism :
    DVASection1SpiritualAbuseMechanism →
      DVASection1SpiritualAbuseSourceUnit
  | .advocacyOfHatredConstitutingIncitement => .paragraphA
  | .preventionOfConstitutionalFreedom => .paragraphB
  | .manipulationOfBeliefsToJustifyOrRationaliseAbuse => .paragraphC

def dvaSection1SpiritualAbuseSourceUnitId :
    DVASection1SpiritualAbuseSourceUnit → String
  | .paragraphA => "DVA:s-1:L553:a"
  | .paragraphB => "DVA:s-1:L556:b"
  | .paragraphC => "DVA:s-1:L560:c"

def dvaSection1SpiritualAbuseSourceUnitIds : List String :=
  dvaSection1SpiritualAbuseSourceUnits.map
    dvaSection1SpiritualAbuseSourceUnitId

theorem dva_s1_spiritual_abuse_source_unit_mechanism_roundtrip
    (unit : DVASection1SpiritualAbuseSourceUnit) :
    dvaSection1SpiritualAbuseSourceUnitForMechanism
      (dvaSection1SpiritualAbuseMechanismForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_spiritual_abuse_mechanism_source_unit_roundtrip
    (mechanism : DVASection1SpiritualAbuseMechanism) :
    dvaSection1SpiritualAbuseMechanismForSourceUnit
      (dvaSection1SpiritualAbuseSourceUnitForMechanism mechanism) = mechanism := by
  cases mechanism <;> rfl

theorem dva_s1_spiritual_abuse_source_unit_inventory_has_three_entries :
    dvaSection1SpiritualAbuseSourceUnits.length = 3 := by
  decide

theorem dva_s1_spiritual_abuse_source_units_are_exact_mechanism_image :
    dvaSection1SpiritualAbuseMechanisms =
      dvaSection1SpiritualAbuseSourceUnits.map
        dvaSection1SpiritualAbuseMechanismForSourceUnit := by
  rfl

end DomesticViolenceAct
