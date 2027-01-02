import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: damage to property

Canonical source unit: `DVA:s1-def:L159:damage-to-property` (Act 14 of 2021, s 2).

This module formalises only the DVA section 1 definition of "damage to
property", as substituted by Act 14 of 2021, section 2. It preserves the
actual-damage/threat alternatives and all four property-nexus alternatives.
-/

inductive DVASection1DamageToPropertyMechanism
  | wilfulDamageOrDestruction
  | threatToDamageOrDestroy
  deriving DecidableEq, Repr

/-- The two nested source units in the s 1 “damage to property” definition. -/
inductive DVASection1DamageToPropertySourceUnit
  | paragraphA
  | paragraphB
  deriving DecidableEq, Repr

def dvaSection1DamageToPropertySourceUnits :
    List DVASection1DamageToPropertySourceUnit :=
  [.paragraphA,.paragraphB]

def dvaSection1DamageToPropertyMechanismForSourceUnit :
    DVASection1DamageToPropertySourceUnit → DVASection1DamageToPropertyMechanism
  | .paragraphA => .wilfulDamageOrDestruction
  | .paragraphB => .threatToDamageOrDestroy

def dvaSection1DamageToPropertySourceUnitForMechanism :
    DVASection1DamageToPropertyMechanism → DVASection1DamageToPropertySourceUnit
  | .wilfulDamageOrDestruction => .paragraphA
  | .threatToDamageOrDestroy => .paragraphB

theorem dva_s1_damage_to_property_source_unit_mechanism_roundtrip
    (unit : DVASection1DamageToPropertySourceUnit) :
    dvaSection1DamageToPropertySourceUnitForMechanism
      (dvaSection1DamageToPropertyMechanismForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_damage_to_property_mechanism_source_unit_roundtrip
    (mechanism : DVASection1DamageToPropertyMechanism) :
    dvaSection1DamageToPropertyMechanismForSourceUnit
      (dvaSection1DamageToPropertySourceUnitForMechanism mechanism) = mechanism := by
  cases mechanism <;> rfl

theorem dva_s1_damage_to_property_source_unit_inventory_has_two_entries :
    dvaSection1DamageToPropertySourceUnits.length = 2 := by
  decide

def dvaSection1DamageToPropertyMechanisms :
    List DVASection1DamageToPropertyMechanism :=
  [.wilfulDamageOrDestruction,.threatToDamageOrDestroy]

theorem dva_s1_damage_to_property_mechanisms_are_exact_source_unit_image :
    dvaSection1DamageToPropertyMechanisms =
      dvaSection1DamageToPropertySourceUnits.map
        dvaSection1DamageToPropertyMechanismForSourceUnit := by
  rfl


theorem dva_s1_damage_to_property_has_two_mechanisms :
    dvaSection1DamageToPropertyMechanisms.length = 2 := by decide

inductive DVASection1PropertyNexusKind
  | belongingToComplainant
  | inPossessionOfComplainant
  | underControlOfComplainant
  | vestedInterestOfComplainant
  deriving DecidableEq, Repr

def dvaSection1DamageToPropertyNexusKinds :
    List DVASection1PropertyNexusKind :=
  [ .belongingToComplainant
  , .inPossessionOfComplainant
  , .underControlOfComplainant
  , .vestedInterestOfComplainant ]

theorem dva_s1_damage_to_property_has_four_property_nexuses :
    dvaSection1DamageToPropertyNexusKinds.length = 4 := by decide

structure DVASection1PropertyNexusEvidence where
  complainantIdentity : Nat
  propertyIdentity : Nat
  nexusKind : DVASection1PropertyNexusKind
  nexusEstablished : Prop

def DVASection1PropertyNexusEvidence.Qualifies
    (e : DVASection1PropertyNexusEvidence) : Prop :=
  e.nexusEstablished

structure DVASection1DamageToPropertyFacts where
  mechanism : DVASection1DamageToPropertyMechanism
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  propertyIdentity : Nat
  propertyEvidence : DVASection1PropertyNexusEvidence
  wilfulDamageOrDestructionOccurred : Prop := False
  threatToDamageOrDestroyMade : Prop := False

def DVASection1DamageToPropertyEvidenceLinked
    (f : DVASection1DamageToPropertyFacts) : Prop :=
  f.propertyEvidence.complainantIdentity = f.complainantIdentity ∧
    f.propertyEvidence.propertyIdentity = f.propertyIdentity ∧
    f.propertyEvidence.Qualifies

def DVASection1DamageToPropertyQualifies
    (f : DVASection1DamageToPropertyFacts) : Prop :=
  f.actorIdentity = f.respondentIdentity ∧
    DVASection1DamageToPropertyEvidenceLinked f ∧
    match f.mechanism with
    | .wilfulDamageOrDestruction =>
        f.wilfulDamageOrDestructionOccurred
    | .threatToDamageOrDestroy =>
        f.threatToDamageOrDestroyMade

def DVASection1DamageToPropertyFacts.form
    (_f : DVASection1DamageToPropertyFacts) :
    DVASection1DomesticViolenceForm :=
  .damageToProperty

theorem dva_s1_damage_to_property_requires_same_respondent_actor
    (f : DVASection1DamageToPropertyFacts)
    (h : DVASection1DamageToPropertyQualifies f) :
    f.actorIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_damage_to_property_requires_same_property_and_complainant
    (f : DVASection1DamageToPropertyFacts)
    (h : DVASection1DamageToPropertyQualifies f) :
    f.propertyEvidence.complainantIdentity = f.complainantIdentity ∧
      f.propertyEvidence.propertyIdentity = f.propertyIdentity :=
  ⟨h.2.1.1,h.2.1.2.1⟩

theorem dva_s1_damage_to_property_actual_route_requires_wilful_damage
    (f : DVASection1DamageToPropertyFacts)
    (h : DVASection1DamageToPropertyQualifies f)
    (hRoute : f.mechanism = .wilfulDamageOrDestruction) :
    f.wilfulDamageOrDestructionOccurred := by
  simp [DVASection1DamageToPropertyQualifies,hRoute] at h
  exact h.2.2

theorem dva_s1_damage_to_property_threat_route_requires_threat
    (f : DVASection1DamageToPropertyFacts)
    (h : DVASection1DamageToPropertyQualifies f)
    (hRoute : f.mechanism = .threatToDamageOrDestroy) :
    f.threatToDamageOrDestroyMade := by
  simp [DVASection1DamageToPropertyQualifies,hRoute] at h
  exact h.2.2

example : DVASection1DamageToPropertyQualifies
    { mechanism := .wilfulDamageOrDestruction
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .belongingToComplainant
        nexusEstablished := True }
      wilfulDamageOrDestructionOccurred := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : DVASection1DamageToPropertyQualifies
    { mechanism := .threatToDamageOrDestroy
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .inPossessionOfComplainant
        nexusEstablished := True }
      threatToDamageOrDestroyMade := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : DVASection1DamageToPropertyQualifies
    { mechanism := .wilfulDamageOrDestruction
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .underControlOfComplainant
        nexusEstablished := True }
      wilfulDamageOrDestructionOccurred := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : DVASection1DamageToPropertyQualifies
    { mechanism := .threatToDamageOrDestroy
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .vestedInterestOfComplainant
        nexusEstablished := True }
      threatToDamageOrDestroyMade := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : ¬ DVASection1DamageToPropertyQualifies
    { mechanism := .wilfulDamageOrDestruction
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .belongingToComplainant
        nexusEstablished := True }
      wilfulDamageOrDestructionOccurred := False } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : ¬ DVASection1DamageToPropertyQualifies
    { mechanism := .threatToDamageOrDestroy
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .belongingToComplainant
        nexusEstablished := True }
      threatToDamageOrDestroyMade := False } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : ¬ DVASection1DamageToPropertyQualifies
    { mechanism := .wilfulDamageOrDestruction
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 21
        propertyIdentity := 30
        nexusKind := .vestedInterestOfComplainant
        nexusEstablished := True }
      wilfulDamageOrDestructionOccurred := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

example : ¬ DVASection1DamageToPropertyQualifies
    { mechanism := .threatToDamageOrDestroy
      respondentIdentity := 10
      actorIdentity := 99
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .vestedInterestOfComplainant
        nexusEstablished := True }
      threatToDamageOrDestroyMade := True } := by
  simp [DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]

end DomesticViolenceAct
