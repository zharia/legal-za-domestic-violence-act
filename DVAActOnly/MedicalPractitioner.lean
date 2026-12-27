import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): medical practitioner

The DVA definition requires a person to be registered as a medical
practitioner in terms of the expressly referenced external Act. The
registration qualification is opaque. No external statute or professional
registration rule is imported.
-/

structure DVASection1MedicalPractitionerFacts where
  personIdentity : Nat
  registeredAsMedicalPractitionerUnderReferencedAct : Prop

def DVASection1MedicalPractitionerQualifies
    (f : DVASection1MedicalPractitionerFacts) : Prop :=
  f.registeredAsMedicalPractitionerUnderReferencedAct

@[simp] theorem dva_s1_medical_practitioner_qualification_iff
    (f : DVASection1MedicalPractitionerFacts) :
    DVASection1MedicalPractitionerQualifies f ↔
      f.registeredAsMedicalPractitionerUnderReferencedAct :=
  Iff.rfl

theorem dva_s1_medical_practitioner_requires_referenced_registration
    (f : DVASection1MedicalPractitionerFacts)
    (h : DVASection1MedicalPractitionerQualifies f) :
    f.registeredAsMedicalPractitionerUnderReferencedAct :=
  h

example : DVASection1MedicalPractitionerQualifies
    { personIdentity := 1
      registeredAsMedicalPractitionerUnderReferencedAct := True } := by
  simp [DVASection1MedicalPractitionerQualifies]

example : ¬ DVASection1MedicalPractitionerQualifies
    { personIdentity := 2
      registeredAsMedicalPractitionerUnderReferencedAct := False } := by
  simp [DVASection1MedicalPractitionerQualifies]

end DomesticViolenceAct
