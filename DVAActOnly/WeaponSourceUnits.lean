import DVAActOnly.Weapon

namespace DomesticViolenceAct

/-!
# Section 1 “weapon” definition source-unit mapping

Canonical parent: DVA:s1-def:L580:weapon.
Paragraph (a) maps to six FCA-classified objects; paragraph (b) is the
residual-object alternative and expressly excludes paragraph (a) objects.
-/

inductive DVASection1WeaponSourceUnit
  | paragraphA
  | paragraphB
  deriving DecidableEq, Repr

def dvaSection1WeaponSourceUnits : List DVASection1WeaponSourceUnit :=
  [ .paragraphA, .paragraphB ]

def dvaSection1WeaponClassesForSourceUnit :
    DVASection1WeaponSourceUnit → List DVASection1WeaponClass
  | .paragraphA =>
      [ .airgun, .ammunition, .imitationFirearm, .muzzleLoadingFirearm
      , .firearm, .handgun ]
  | .paragraphB => [ .otherObject ]

def dvaSection1WeaponSourceUnitId :
    DVASection1WeaponSourceUnit → String
  | .paragraphA => "DVA:s-1:L582:a"
  | .paragraphB => "DVA:s-1:L585:b"

def dvaSection1WeaponSourceUnitIds : List String :=
  dvaSection1WeaponSourceUnits.map dvaSection1WeaponSourceUnitId

theorem dva_s1_weapon_source_unit_inventory_has_two_entries :
    dvaSection1WeaponSourceUnits.length = 2 := by
  decide

theorem dva_s1_weapon_source_units_are_exact_class_image :
    dvaSection1WeaponClasses =
      dvaSection1WeaponSourceUnits.flatMap
        dvaSection1WeaponClassesForSourceUnit := by
  rfl

theorem dva_s1_weapon_paragraph_a_has_six_external_classes :
    (dvaSection1WeaponClassesForSourceUnit .paragraphA).length = 6 := by
  decide

theorem dva_s1_weapon_paragraph_b_is_one_residual_class :
    dvaSection1WeaponClassesForSourceUnit .paragraphB = [ .otherObject ] := by
  rfl

end DomesticViolenceAct
