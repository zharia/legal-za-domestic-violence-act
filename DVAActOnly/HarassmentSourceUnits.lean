import DVAActOnly.Harassment

namespace DomesticViolenceAct

/-!
# Section 1 “harassment” source-unit mapping

Canonical parent: DVA:s1-def:L361:harassment.
Nine top-level paragraphs map to ten operational mechanisms because paragraph
(a) has two routes. Nested Roman units remain children of their statutory
parents: (a)(i)-(ii), (b)(i)-(ii), (h)(i)-(iii), and (i)(i)-(iv).
The unresolved scope of paragraph (a)'s trailing belief clause is preserved.
-/

inductive DVASection1HarassmentSourceUnit
  | paragraphA | paragraphB | paragraphC | paragraphD | paragraphE
  | paragraphF | paragraphG | paragraphH | paragraphI
  deriving DecidableEq, Repr

def dvaSection1HarassmentSourceUnits :
    List DVASection1HarassmentSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD, .paragraphE
  , .paragraphF, .paragraphG, .paragraphH, .paragraphI ]

def dvaSection1HarassmentParagraphForSourceUnit :
    DVASection1HarassmentSourceUnit → DVASection1HarassmentParagraph
  | .paragraphA => .paragraphA
  | .paragraphB => .paragraphB
  | .paragraphC => .paragraphC
  | .paragraphD => .paragraphD
  | .paragraphE => .paragraphE
  | .paragraphF => .paragraphF
  | .paragraphG => .paragraphG
  | .paragraphH => .paragraphH
  | .paragraphI => .paragraphI

def dvaSection1HarassmentSourceUnitForParagraph :
    DVASection1HarassmentParagraph → DVASection1HarassmentSourceUnit
  | .paragraphA => .paragraphA
  | .paragraphB => .paragraphB
  | .paragraphC => .paragraphC
  | .paragraphD => .paragraphD
  | .paragraphE => .paragraphE
  | .paragraphF => .paragraphF
  | .paragraphG => .paragraphG
  | .paragraphH => .paragraphH
  | .paragraphI => .paragraphI

def dvaSection1HarassmentMechanismsForSourceUnit :
    DVASection1HarassmentSourceUnit → List DVASection1HarassmentMechanism
  | .paragraphA =>
      [ .followingWatchingStalkingPursuingAccosting, .loiteringNearRelevantPlace ]
  | .paragraphB => [ .repeatedElectronicServiceContact ]
  | .paragraphC => [ .repeatedSendingOrDeliveryOrPlacement ]
  | .paragraphD => [ .unauthorisedAccessToCommunication ]
  | .paragraphE => [ .nonConsensualMonitoringOrTracking ]
  | .paragraphF => [ .unauthorisedEntryIntoExclusiveArea ]
  | .paragraphG => [ .unreasonableInterferenceWithProperty ]
  | .paragraphH => [ .abusiveCommunicationToComplainant ]
  | .paragraphI => [ .abusiveCommunicationMadeAvailableToAnother ]

def dvaSection1HarassmentSourceUnitId :
    DVASection1HarassmentSourceUnit → String
  | .paragraphA => "DVA:s-1:L363:a"
  | .paragraphB => "DVA:s-1:L374:b"
  | .paragraphC => "DVA:s-1:L381:c"
  | .paragraphD => "DVA:s-1:L385:d"
  | .paragraphE => "DVA:s-1:L387:e"
  | .paragraphF => "DVA:s-1:L391:f"
  | .paragraphG => "DVA:s-1:L394:g"
  | .paragraphH => "DVA:s-1:L397:h"
  | .paragraphI => "DVA:s-1:L407:i"

def dvaSection1HarassmentSourceUnitIds : List String :=
  dvaSection1HarassmentSourceUnits.map dvaSection1HarassmentSourceUnitId

theorem dva_s1_harassment_source_unit_inventory_has_nine_entries :
    dvaSection1HarassmentSourceUnits.length = 9 := by
  decide

theorem dva_s1_harassment_source_units_are_exact_paragraph_image :
    dvaSection1HarassmentParagraphs =
      dvaSection1HarassmentSourceUnits.map
        dvaSection1HarassmentParagraphForSourceUnit := by
  rfl

theorem dva_s1_harassment_source_units_are_exact_mechanism_image :
    dvaSection1HarassmentMechanisms =
      dvaSection1HarassmentSourceUnits.flatMap
        dvaSection1HarassmentMechanismsForSourceUnit := by
  rfl

inductive DVASection1HarassmentParagraphASourceUnit
  | followingWatchingStalkingPursuingAccosting
  | loiteringNearRelevantPlace
  deriving DecidableEq, Repr

def dvaSection1HarassmentParagraphASourceUnits :
    List DVASection1HarassmentParagraphASourceUnit :=
  [ .followingWatchingStalkingPursuingAccosting, .loiteringNearRelevantPlace ]

def dvaSection1HarassmentParagraphAMechanismForSourceUnit :
    DVASection1HarassmentParagraphASourceUnit → DVASection1HarassmentMechanism
  | .followingWatchingStalkingPursuingAccosting =>
      .followingWatchingStalkingPursuingAccosting
  | .loiteringNearRelevantPlace => .loiteringNearRelevantPlace

def dvaSection1HarassmentParagraphASourceUnitId :
    DVASection1HarassmentParagraphASourceUnit → String
  | .followingWatchingStalkingPursuingAccosting => "DVA:s-1:L365:i"
  | .loiteringNearRelevantPlace => "DVA:s-1:L368:ii"

def dvaSection1HarassmentParagraphASourceUnitIds : List String :=
  dvaSection1HarassmentParagraphASourceUnits.map
    dvaSection1HarassmentParagraphASourceUnitId

theorem dva_s1_harassment_paragraph_a_nested_units_preserve_two_mechanisms :
    [DVASection1HarassmentMechanism.followingWatchingStalkingPursuingAccosting,
     DVASection1HarassmentMechanism.loiteringNearRelevantPlace] =
      dvaSection1HarassmentParagraphASourceUnits.map
        dvaSection1HarassmentParagraphAMechanismForSourceUnit := by
  rfl

inductive DVASection1HarassmentParagraphBClarifier
  | conversationNeedNotEnsue
  | informationNeedNotBeConveyed
  deriving DecidableEq, Repr

def dvaSection1HarassmentParagraphBClarifiers :
    List DVASection1HarassmentParagraphBClarifier :=
  [ .conversationNeedNotEnsue, .informationNeedNotBeConveyed ]

def dvaSection1HarassmentParagraphBSourceUnitId :
    DVASection1HarassmentParagraphBClarifier → String
  | .conversationNeedNotEnsue => "DVA:s-1:L377:i"
  | .informationNeedNotBeConveyed => "DVA:s-1:L379:ii"

def dvaSection1HarassmentParagraphBSourceUnitIds : List String :=
  dvaSection1HarassmentParagraphBClarifiers.map
    dvaSection1HarassmentParagraphBSourceUnitId

theorem dva_s1_harassment_paragraph_b_has_two_nonrequirement_clarifiers :
    dvaSection1HarassmentParagraphBClarifiers.length = 2 := by
  decide

inductive DVASection1HarassmentParagraphHSourceUnit
  | abusiveDegradingOffensiveOrHumiliating
  | sexualIntegrityOrDignity
  | beliefOfHarmOrPropertyDamage
  deriving DecidableEq, Repr

def dvaSection1HarassmentParagraphHSourceUnits :
    List DVASection1HarassmentParagraphHSourceUnit :=
  [ .abusiveDegradingOffensiveOrHumiliating, .sexualIntegrityOrDignity
  , .beliefOfHarmOrPropertyDamage ]

def dvaSection1HarassmentParagraphHEffectForSourceUnit :
    DVASection1HarassmentParagraphHSourceUnit → DVASection1HarassmentDisclosureEffect
  | .abusiveDegradingOffensiveOrHumiliating => .abusiveDegradingOffensiveOrHumiliating
  | .sexualIntegrityOrDignity => .violatesOrOffendsSexualIntegrityOrDignity
  | .beliefOfHarmOrPropertyDamage => .inspiresBeliefOfHarmOrPropertyDamage

def dvaSection1HarassmentParagraphHSourceUnitId :
    DVASection1HarassmentParagraphHSourceUnit → String
  | .abusiveDegradingOffensiveOrHumiliating => "DVA:s-1:L400:i"
  | .sexualIntegrityOrDignity => "DVA:s-1:L402:ii"
  | .beliefOfHarmOrPropertyDamage => "DVA:s-1:L404:iii"

def dvaSection1HarassmentParagraphHSourceUnitIds : List String :=
  dvaSection1HarassmentParagraphHSourceUnits.map
    dvaSection1HarassmentParagraphHSourceUnitId

theorem dva_s1_harassment_paragraph_h_nested_units_preserve_effects :
    [ DVASection1HarassmentDisclosureEffect.abusiveDegradingOffensiveOrHumiliating
    , .violatesOrOffendsSexualIntegrityOrDignity
    , .inspiresBeliefOfHarmOrPropertyDamage ] =
      dvaSection1HarassmentParagraphHSourceUnits.map
        dvaSection1HarassmentParagraphHEffectForSourceUnit := by
  rfl

inductive DVASection1HarassmentParagraphISourceUnit
  | privateNature
  | sexualIntegrityOrDignity
  | abusiveDegradingOffensiveOrHumiliating
  | beliefOfHarmOrPropertyDamage
  deriving DecidableEq, Repr

def dvaSection1HarassmentParagraphISourceUnits :
    List DVASection1HarassmentParagraphISourceUnit :=
  [ .privateNature, .sexualIntegrityOrDignity
  , .abusiveDegradingOffensiveOrHumiliating, .beliefOfHarmOrPropertyDamage ]

def dvaSection1HarassmentParagraphIEffectForSourceUnit :
    DVASection1HarassmentParagraphISourceUnit → DVASection1HarassmentDisclosureEffect
  | .privateNature => .containsInformationOfPrivateNature
  | .sexualIntegrityOrDignity => .violatesOrOffendsSexualIntegrityOrDignity
  | .abusiveDegradingOffensiveOrHumiliating => .abusiveDegradingOffensiveOrHumiliating
  | .beliefOfHarmOrPropertyDamage => .inspiresBeliefOfHarmOrPropertyDamage

def dvaSection1HarassmentParagraphISourceUnitId :
    DVASection1HarassmentParagraphISourceUnit → String
  | .privateNature => "DVA:s-1:L410:i"
  | .sexualIntegrityOrDignity => "DVA:s-1:L412:ii"
  | .abusiveDegradingOffensiveOrHumiliating => "DVA:s-1:L414:iii"
  | .beliefOfHarmOrPropertyDamage => "DVA:s-1:L416:iv"

def dvaSection1HarassmentParagraphISourceUnitIds : List String :=
  dvaSection1HarassmentParagraphISourceUnits.map
    dvaSection1HarassmentParagraphISourceUnitId

theorem dva_s1_harassment_paragraph_i_nested_units_preserve_effects :
    [ DVASection1HarassmentDisclosureEffect.containsInformationOfPrivateNature
    , .violatesOrOffendsSexualIntegrityOrDignity
    , .abusiveDegradingOffensiveOrHumiliating
    , .inspiresBeliefOfHarmOrPropertyDamage ] =
      dvaSection1HarassmentParagraphISourceUnits.map
        dvaSection1HarassmentParagraphIEffectForSourceUnit := by
  rfl

def dvaSection1HarassmentParagraphABeliefScopes :
    List DVASection1HarassmentParagraphABeliefScope :=
  [ .bothFollowingAndLoitering, .loiteringOnly ]

theorem dva_s1_harassment_paragraph_a_belief_scope_remains_open :
    dvaSection1HarassmentParagraphABeliefScopes.length = 2 := by
  decide

end DomesticViolenceAct
