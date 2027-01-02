import DVAActOnly.EmotionalVerbalPsychologicalAbuse

namespace DomesticViolenceAct

/-!
# Section 1 emotional, verbal or psychological abuse source-unit mapping

Canonical parent: DVA:s1-def:L324:emotional-verbal-or-psychological-abuse.
Eight labelled examples map to eight optional illustration constructors.
They remain illustrative and are not turned into mandatory qualification
conditions; the six general conduct descriptors remain a separate inventory.
-/

inductive DVASection1EmotionalAbuseSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  | paragraphE
  | paragraphF
  | paragraphG
  | paragraphH
  deriving DecidableEq, Repr

inductive DVASection1EmotionalAbuseIllustrationKind
  | insultsRidiculeOrNameCalling
  | threatsToCauseEmotionalPain
  | obsessivePossessivenessOrJealousy
  | wilfulPropertyDamageInCloseVicinity
  | harmOrThreatToAnimal
  | nonConsensualDisclosureOfPrivateInformation
  | threatAgainstAnotherPersonOrTheirProperty
  | threatOfSuicideOrSelfHarm
  deriving DecidableEq, Repr

def dvaSection1EmotionalAbuseSourceUnits :
    List DVASection1EmotionalAbuseSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD
  , .paragraphE, .paragraphF, .paragraphG, .paragraphH ]

def dvaSection1EmotionalAbuseIllustrationKindForSourceUnit :
    DVASection1EmotionalAbuseSourceUnit →
      DVASection1EmotionalAbuseIllustrationKind
  | .paragraphA => .insultsRidiculeOrNameCalling
  | .paragraphB => .threatsToCauseEmotionalPain
  | .paragraphC => .obsessivePossessivenessOrJealousy
  | .paragraphD => .wilfulPropertyDamageInCloseVicinity
  | .paragraphE => .harmOrThreatToAnimal
  | .paragraphF => .nonConsensualDisclosureOfPrivateInformation
  | .paragraphG => .threatAgainstAnotherPersonOrTheirProperty
  | .paragraphH => .threatOfSuicideOrSelfHarm

def dvaSection1EmotionalAbuseSourceUnitForIllustrationKind :
    DVASection1EmotionalAbuseIllustrationKind →
      DVASection1EmotionalAbuseSourceUnit
  | .insultsRidiculeOrNameCalling => .paragraphA
  | .threatsToCauseEmotionalPain => .paragraphB
  | .obsessivePossessivenessOrJealousy => .paragraphC
  | .wilfulPropertyDamageInCloseVicinity => .paragraphD
  | .harmOrThreatToAnimal => .paragraphE
  | .nonConsensualDisclosureOfPrivateInformation => .paragraphF
  | .threatAgainstAnotherPersonOrTheirProperty => .paragraphG
  | .threatOfSuicideOrSelfHarm => .paragraphH

def dvaSection1EmotionalAbuseIllustrationKind :
    DVASection1EmotionalVerbalPsychologicalAbuseIllustration →
      DVASection1EmotionalAbuseIllustrationKind
  | .insultsRidiculeOrNameCalling _ _ => .insultsRidiculeOrNameCalling
  | .threatsToCauseEmotionalPain _ _ => .threatsToCauseEmotionalPain
  | .obsessivePossessivenessOrJealousy _ _ _ => .obsessivePossessivenessOrJealousy
  | .wilfulPropertyDamageInCloseVicinity _ _ _ => .wilfulPropertyDamageInCloseVicinity
  | .harmOrThreatToAnimal _ _ _ _ => .harmOrThreatToAnimal
  | .nonConsensualDisclosureOfPrivateInformation _ _ _ _ _ =>
      .nonConsensualDisclosureOfPrivateInformation
  | .threatAgainstAnotherPersonOrTheirProperty _ _ _ =>
      .threatAgainstAnotherPersonOrTheirProperty
  | .threatOfSuicideOrSelfHarm _ _ => .threatOfSuicideOrSelfHarm

def dvaSection1EmotionalAbuseSourceUnitId :
    DVASection1EmotionalAbuseSourceUnit → String
  | .paragraphA => "DVA:s-1:L328:a"
  | .paragraphB => "DVA:s-1:L330:b"
  | .paragraphC => "DVA:s-1:L332:c"
  | .paragraphD => "DVA:s-1:L335:d"
  | .paragraphE => "DVA:s-1:L337:e"
  | .paragraphF => "DVA:s-1:L340:f"
  | .paragraphG => "DVA:s-1:L343:g"
  | .paragraphH => "DVA:s-1:L346:h"

def dvaSection1EmotionalAbuseSourceUnitIds : List String :=
  dvaSection1EmotionalAbuseSourceUnits.map
    dvaSection1EmotionalAbuseSourceUnitId

theorem dva_s1_emotional_abuse_source_unit_inventory_has_eight_entries :
    dvaSection1EmotionalAbuseSourceUnits.length = 8 := by
  decide

theorem dva_s1_emotional_abuse_source_unit_illustration_roundtrip
    (unit : DVASection1EmotionalAbuseSourceUnit) :
    dvaSection1EmotionalAbuseSourceUnitForIllustrationKind
      (dvaSection1EmotionalAbuseIllustrationKindForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_emotional_abuse_illustration_source_unit_roundtrip
    (kind : DVASection1EmotionalAbuseIllustrationKind) :
    dvaSection1EmotionalAbuseIllustrationKindForSourceUnit
      (dvaSection1EmotionalAbuseSourceUnitForIllustrationKind kind) = kind := by
  cases kind <;> rfl

theorem dva_s1_emotional_abuse_source_units_are_exact_illustration_image :
    [ DVASection1EmotionalAbuseIllustrationKind.insultsRidiculeOrNameCalling
    , .threatsToCauseEmotionalPain
    , .obsessivePossessivenessOrJealousy
    , .wilfulPropertyDamageInCloseVicinity
    , .harmOrThreatToAnimal
    , .nonConsensualDisclosureOfPrivateInformation
    , .threatAgainstAnotherPersonOrTheirProperty
    , .threatOfSuicideOrSelfHarm ] =
      dvaSection1EmotionalAbuseSourceUnits.map
        dvaSection1EmotionalAbuseIllustrationKindForSourceUnit := by
  rfl

theorem dva_s1_emotional_abuse_parent_keeps_six_general_conduct_kinds :
    dvaSection1EmotionalAbuseConductKinds.length = 6 :=
  dva_s1_emotional_abuse_has_six_conduct_kinds

end DomesticViolenceAct
