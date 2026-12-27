import DVAActOnly.Definitions
import DVAActOnly.Section18BDirectives

namespace DomesticViolenceAct

/-!
# DVA section 1(1): official in the employ of a public health establishment

The DVA definition requires a person to be employed by a public health
establishment as defined in the expressly referenced external Act AND to
belong to a category or class designated by the Director-General: Health,
under a directive contemplated in DVA section 18B, as a functionary. Both
conditions are cumulative. The external establishment definition and
directive designation remain opaque; no external content is imported.
-/

structure DVASection1PublicHealthEstablishmentOfficialFacts where
  personIdentity : Nat
  employedByPublicHealthEstablishmentUnderReferencedDefinition : Prop
  belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective : Prop

def DVASection1PublicHealthEstablishmentOfficialQualifies
    (f : DVASection1PublicHealthEstablishmentOfficialFacts) : Prop :=
  f.employedByPublicHealthEstablishmentUnderReferencedDefinition ∧
  f.belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective

theorem dva_s1_public_health_official_requires_both_conditions
    (f : DVASection1PublicHealthEstablishmentOfficialFacts)
    (h : DVASection1PublicHealthEstablishmentOfficialQualifies f) :
    f.employedByPublicHealthEstablishmentUnderReferencedDefinition ∧
    f.belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective :=
  h

example : DVASection1PublicHealthEstablishmentOfficialQualifies
    { personIdentity := 1
      employedByPublicHealthEstablishmentUnderReferencedDefinition := True
      belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective := True } := by
  simp [DVASection1PublicHealthEstablishmentOfficialQualifies]

example : ¬ DVASection1PublicHealthEstablishmentOfficialQualifies
    { personIdentity := 2
      employedByPublicHealthEstablishmentUnderReferencedDefinition := True
      belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective := False } := by
  simp [DVASection1PublicHealthEstablishmentOfficialQualifies]

example : ¬ DVASection1PublicHealthEstablishmentOfficialQualifies
    { personIdentity := 3
      employedByPublicHealthEstablishmentUnderReferencedDefinition := False
      belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective := True } := by
  simp [DVASection1PublicHealthEstablishmentOfficialQualifies]

end DomesticViolenceAct
