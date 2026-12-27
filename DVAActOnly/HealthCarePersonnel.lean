import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): health care personnel

The DVA definition has two cumulative requirements: the person qualifies
under the expressly referenced external definition, AND belongs to a category
or class of health care personnel designated as a functionary under a
directive contemplated by DVA section 18B. The external definition and the
directive's designation content remain opaque. No National Health Act or
directive content is imported.
-/

structure DVASection1HealthCarePersonnelFacts where
  personIdentity : Nat
  qualifiesUnderReferencedDefinition : Prop
  belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective : Prop

def DVASection1HealthCarePersonnelQualifies
    (f : DVASection1HealthCarePersonnelFacts) : Prop :=
  f.qualifiesUnderReferencedDefinition ∧
    f.belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective

theorem dva_s1_health_care_personnel_requires_both_cumulative_conditions
    (f : DVASection1HealthCarePersonnelFacts)
    (h : DVASection1HealthCarePersonnelQualifies f) :
    f.qualifiesUnderReferencedDefinition ∧
    f.belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective :=
  h

example : DVASection1HealthCarePersonnelQualifies
    { personIdentity := 1
      qualifiesUnderReferencedDefinition := True
      belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := True } := by
  simp [DVASection1HealthCarePersonnelQualifies]

example : ¬ DVASection1HealthCarePersonnelQualifies
    { personIdentity := 2
      qualifiesUnderReferencedDefinition := True
      belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := False } := by
  simp [DVASection1HealthCarePersonnelQualifies]

example : ¬ DVASection1HealthCarePersonnelQualifies
    { personIdentity := 3
      qualifiesUnderReferencedDefinition := False
      belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := True } := by
  simp [DVASection1HealthCarePersonnelQualifies]

end DomesticViolenceAct
