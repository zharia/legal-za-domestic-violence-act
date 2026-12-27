import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: weapon

This module formalises only the two limbs of the DVA definition of "weapon",
inserted by Act 14 of 2021, section 2. The six classifications incorporated
from Firearms Control Act section 1 are represented by one opaque external
qualification input. No Firearms Control Act definition or category test is
imported. Paragraph (b) is the DVA's own residual-object likelihood test and,
by its wording, excludes objects in paragraph (a).
-/

inductive DVASection1WeaponClass
  | airgun
  | ammunition
  | imitationFirearm
  | muzzleLoadingFirearm
  | firearm
  | handgun
  | otherObject
  deriving DecidableEq, Repr

def dvaSection1WeaponClasses : List DVASection1WeaponClass :=
  [ .airgun, .ammunition, .imitationFirearm, .muzzleLoadingFirearm
  , .firearm, .handgun, .otherObject ]

def dvaSection1FCAWeaponClasses : List DVASection1WeaponClass :=
  [ .airgun, .ammunition, .imitationFirearm, .muzzleLoadingFirearm
  , .firearm, .handgun ]

theorem dva_s1_weapon_has_seven_class_routes :
    dvaSection1WeaponClasses.length = 7 := by decide

theorem dva_s1_weapon_has_six_external_class_routes :
    dvaSection1FCAWeaponClasses.length = 6 := by decide

structure DVASection1WeaponEvidence where
  weaponIdentity : Nat
  weaponClass : DVASection1WeaponClass
  /-- Opaque qualification under the DVA's express FCA s 1 cross-reference. -/
  qualifiesUnderFirearmsControlActSection1 : Prop := False
  /-- DVA s 1(1)(b): likelihood of grievous bodily harm OR a dangerous wound
  if the object were used to commit an assault. -/
  likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault : Prop := False
  likelyToInflictDangerousWoundIfUsedToCommitAssault : Prop := False

def DVASection1WeaponQualifies (e : DVASection1WeaponEvidence) : Prop :=
  match e.weaponClass with
  | .airgun | .ammunition | .imitationFirearm | .muzzleLoadingFirearm
  | .firearm | .handgun =>
      e.qualifiesUnderFirearmsControlActSection1
  | .otherObject =>
      (e.likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault ∨
        e.likelyToInflictDangerousWoundIfUsedToCommitAssault)

theorem dva_s1_weapon_external_class_routes_require_opaque_FCA_qualification
    (e : DVASection1WeaponEvidence)
    (hClass : e.weaponClass ∈ dvaSection1FCAWeaponClasses)
    (h : DVASection1WeaponQualifies e) :
    e.qualifiesUnderFirearmsControlActSection1 := by
  cases e with
  | mk weaponIdentity weaponClass fcaQualification grievousHarm dangerousWound =>
    cases weaponClass <;>
      simp_all [dvaSection1FCAWeaponClasses, DVASection1WeaponQualifies]

theorem dva_s1_weapon_residual_object_requires_DVA_likelihood
    (e : DVASection1WeaponEvidence)
    (hClass : e.weaponClass = .otherObject)
    (h : DVASection1WeaponQualifies e) :
    e.likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault ∨
      e.likelyToInflictDangerousWoundIfUsedToCommitAssault := by
  simpa [DVASection1WeaponQualifies, hClass] using h

def DVASection1WeaponEvidence.MatchesIdentity
    (e : DVASection1WeaponEvidence) (expectedIdentity : Nat) : Prop :=
  e.weaponIdentity = expectedIdentity

example : DVASection1WeaponQualifies
    { weaponIdentity := 1, weaponClass := .airgun
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 2, weaponClass := .ammunition
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 3, weaponClass := .imitationFirearm
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 4, weaponClass := .muzzleLoadingFirearm
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 5, weaponClass := .firearm
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 6, weaponClass := .handgun
      qualifiesUnderFirearmsControlActSection1 := True } := by
  simp [DVASection1WeaponQualifies]

example : DVASection1WeaponQualifies
    { weaponIdentity := 7, weaponClass := .otherObject
      likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := True } := by
  simp [DVASection1WeaponQualifies]


example : DVASection1WeaponQualifies
    { weaponIdentity := 70, weaponClass := .otherObject
      likelyToInflictDangerousWoundIfUsedToCommitAssault := True } := by
  simp [DVASection1WeaponQualifies]

example : ¬ DVASection1WeaponQualifies
    { weaponIdentity := 8, weaponClass := .otherObject
      likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := False
      likelyToInflictDangerousWoundIfUsedToCommitAssault := False } := by
  simp [DVASection1WeaponQualifies]

example : ¬ DVASection1WeaponQualifies
    { weaponIdentity := 9, weaponClass := .firearm
      qualifiesUnderFirearmsControlActSection1 := False } := by
  simp [DVASection1WeaponQualifies]

end DomesticViolenceAct
