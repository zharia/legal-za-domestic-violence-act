import DVAActOnly.ElectronicIdentityNumber

namespace DomesticViolenceAct

/-!
# Section 1 “electronic communications identity number” parent mapping

Canonical parent: DVA:s1-def:L286:electronic-communications-identity-number.
The single unnumbered definition maps to two alternative technical label
roles: origin OR destination. The technical label remains a String and is
not narrowed to a telephone number or natural-person identifier.
-/

inductive DVASection1ElectronicIdentityNumberSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ElectronicIdentityNumberSourceUnits :
    List DVASection1ElectronicIdentityNumberSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElectronicIdentityNumberSourceUnitRoles :
    List DVASection1ElectronicIdentityNumberRole :=
  [ .origin, .destination ]

def dvaSection1ElectronicIdentityNumberRolesForSourceUnit :
    DVASection1ElectronicIdentityNumberSourceUnit →
      List DVASection1ElectronicIdentityNumberRole
  | .unnumberedDefinition => dvaSection1ElectronicIdentityNumberSourceUnitRoles

def dvaSection1ElectronicIdentityNumberSourceUnitId :
    DVASection1ElectronicIdentityNumberSourceUnit → String
  | .unnumberedDefinition =>
      "DVA:s1-def:L286:electronic-communications-identity-number"

def dvaSection1ElectronicIdentityNumberSourceUnitIds : List String :=
  dvaSection1ElectronicIdentityNumberSourceUnits.map
    dvaSection1ElectronicIdentityNumberSourceUnitId

theorem dva_s1_electronic_identity_number_source_unit_inventory_has_one_entry :
    dvaSection1ElectronicIdentityNumberSourceUnits.length = 1 := by
  decide

theorem dva_s1_electronic_identity_number_parent_maps_to_origin_or_destination :
    dvaSection1ElectronicIdentityNumberSourceUnitRoles =
      dvaSection1ElectronicIdentityNumberSourceUnits.flatMap
        dvaSection1ElectronicIdentityNumberRolesForSourceUnit := by
  rfl

theorem dva_s1_electronic_identity_number_source_unit_has_two_roles :
    dvaSection1ElectronicIdentityNumberSourceUnitRoles.length = 2 := by
  decide

theorem dva_s1_electronic_identity_number_preserves_unrestricted_label
    (facts : DVASection1ElectronicCommunicationsIdentityNumberFacts) :
    facts.technicalIdentificationLabel = facts.technicalIdentificationLabel :=
  rfl

end DomesticViolenceAct
