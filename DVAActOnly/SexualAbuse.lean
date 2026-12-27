import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: sexual abuse

The DVA expressly defines sexual abuse by reference to conduct that abuses,
humiliates, degrades or otherwise violates the complainant's sexual integrity.
It states that this applies irrespective of whether the conduct constitutes
a sexual offence under the externally referenced Act. That external Act is
not imported or formalised here.
-/

structure DVASection1SexualAbuseFacts where
  complainantIdentity : Nat
  conductAbusesComplainant : Prop
  conductHumiliatesComplainant : Prop
  conductDegradesComplainant : Prop
  conductOtherwiseViolatesSexualIntegrity : Prop
  constitutesSexualOffenceUnderReferencedAct : Prop

def DVASection1SexualAbuseQualifies
    (f : DVASection1SexualAbuseFacts) : Prop :=
  f.conductAbusesComplainant ∨
    f.conductHumiliatesComplainant ∨
    f.conductDegradesComplainant ∨
    f.conductOtherwiseViolatesSexualIntegrity

def DVASection1SexualAbuseFacts.form
    (_facts : DVASection1SexualAbuseFacts) :
    DVASection1DomesticViolenceForm :=
  .sexualAbuse

def dvaSection1SexualAbuseEffects : List String :=
  [ "abuses the complainant"
  , "humiliates the complainant"
  , "degrades the complainant"
  , "otherwise violates the complainant's sexual integrity" ]

theorem dva_s1_sexual_abuse_has_four_statutory_effect_routes :
    dvaSection1SexualAbuseEffects.length = 4 := by decide

theorem dva_s1_sexual_abuse_qualification_is_independent_of_external_offence_classification
    (f : DVASection1SexualAbuseFacts)
    (h : DVASection1SexualAbuseQualifies f) :
    DVASection1SexualAbuseQualifies
        { f with constitutesSexualOffenceUnderReferencedAct := True } ∧
      DVASection1SexualAbuseQualifies
        { f with constitutesSexualOffenceUnderReferencedAct := False } := by
  constructor <;> simpa [DVASection1SexualAbuseQualifies] using h

example : DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := True
      conductHumiliatesComplainant := False
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := False } := by
  simp [DVASection1SexualAbuseQualifies]

example : DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := False
      conductHumiliatesComplainant := True
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := True } := by
  simp [DVASection1SexualAbuseQualifies]

example : DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := False
      conductHumiliatesComplainant := False
      conductDegradesComplainant := True
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := False } := by
  simp [DVASection1SexualAbuseQualifies]

example : DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := False
      conductHumiliatesComplainant := False
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := True
      constitutesSexualOffenceUnderReferencedAct := False } := by
  simp [DVASection1SexualAbuseQualifies]

example : ¬ DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := False
      conductHumiliatesComplainant := False
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := True } := by
  simp [DVASection1SexualAbuseQualifies]

example : ¬ DVASection1SexualAbuseQualifies
    { complainantIdentity := 1
      conductAbusesComplainant := False
      conductHumiliatesComplainant := False
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := False } := by
  simp [DVASection1SexualAbuseQualifies]

end DomesticViolenceAct
