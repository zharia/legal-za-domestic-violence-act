import DVAActOnly.CareGiver

namespace DomesticViolenceAct

/-!
# Section 1 “care giver” definition source-unit mapping

Canonical parent: DVA:s1-def:L111:care-giver.
The unnumbered definition has no enacted paragraph children. The model
preserves two alternative care routes under a shared age, recipient-class
and same-recipient identity gateway.
-/

inductive DVASection1CareGiverSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

inductive DVASection1CareGiverRouteKind
  | responsibilityForDailyNeeds
  | substantialContact
  deriving DecidableEq, Repr

def dvaSection1CareGiverSourceUnits : List DVASection1CareGiverSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1CareGiverRouteKinds : List DVASection1CareGiverRouteKind :=
  [ .responsibilityForDailyNeeds, .substantialContact ]

def dvaSection1CareGiverRouteKindsForSourceUnit :
    DVASection1CareGiverSourceUnit → List DVASection1CareGiverRouteKind
  | .unnumberedDefinition => [ .responsibilityForDailyNeeds, .substantialContact ]

def dvaSection1CareGiverSourceUnitId :
    DVASection1CareGiverSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L111:care-giver"

def dvaSection1CareGiverSourceUnitIds : List String :=
  dvaSection1CareGiverSourceUnits.map dvaSection1CareGiverSourceUnitId

theorem dva_s1_care_giver_source_unit_inventory_has_one_entry :
    dvaSection1CareGiverSourceUnits.length = 1 := by
  decide

theorem dva_s1_care_giver_source_unit_maps_to_two_alternatives :
    dvaSection1CareGiverRouteKinds =
      dvaSection1CareGiverSourceUnits.flatMap
        dvaSection1CareGiverRouteKindsForSourceUnit := by
  rfl

theorem dva_s1_care_giver_source_unit_preserves_age_and_recipient_identity
    (facts : DVASection1CareGiverFacts)
    (qualifies : DVASection1CareGiverQualifies facts) :
    18 < facts.personAgeInYears ∧
      facts.careRecipientFacts.personIdentity = facts.careRecipientIdentity ∧
      facts.careRecipientFacts.statusEvidence.personIdentity =
        facts.careRecipientFacts.personIdentity :=
  ⟨dva_s1_care_giver_must_be_older_than_18 facts qualifies,
   qualifies.2.1,
   dva_s1_care_giver_recipient_status_evidence_belongs_to_same_person facts qualifies⟩

end DomesticViolenceAct
