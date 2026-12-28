import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 1(1): care giver

The DVA definition requires a person older than 18 years, in relation to a
child, person with a disability or older person, to satisfy either of two
alternatives: taking responsibility for meeting that person's daily needs,
OR being in substantial contact with that person. The child and disability
classes reuse the DVA's own definitions. The older-person qualification
remains an opaque DVA cross-reference; no Older Persons Act content is
imported.
-/

structure DVASection1CareGiverFacts where
  personIdentity : Nat
  personAgeInYears : Nat
  careRecipientIdentity : Nat
  careRecipientEvidence : DVASection1ProtectedPersonEvidence
  takesResponsibilityForMeetingDailyNeeds : Prop
  isInSubstantialContact : Prop

def DVASection1CareGiverQualifies
    (f : DVASection1CareGiverFacts) : Prop :=
  18 < f.personAgeInYears ∧
  DVASection1ProtectedPersonQualifies f.careRecipientEvidence ∧
  (f.takesResponsibilityForMeetingDailyNeeds ∨ f.isInSubstantialContact)

theorem dva_s1_care_giver_must_be_older_than_18
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    18 < f.personAgeInYears :=
  h.1

theorem dva_s1_care_giver_recipient_must_be_DVA_protected_class
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    DVASection1ProtectedPersonQualifies f.careRecipientEvidence :=
  h.2.1

theorem dva_s1_care_giver_requires_daily_needs_or_substantial_contact
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    f.takesResponsibilityForMeetingDailyNeeds ∨ f.isInSubstantialContact :=
  h.2.2

example : DVASection1CareGiverQualifies
    { personIdentity := 1
      personAgeInYears := 19
      careRecipientIdentity := 2
      careRecipientEvidence := .child 12
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1CareGiverQualifies
    { personIdentity := 3
      personAgeInYears := 35
      careRecipientIdentity := 4
      careRecipientEvidence := .personWithDisability {
        impairment := .sensory
        severity := .moderate
        limitationOfFunctionOrDailyActivities := True }
      takesResponsibilityForMeetingDailyNeeds := False
      isInSubstantialContact := True } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

example : DVASection1CareGiverQualifies
    { personIdentity := 5
      personAgeInYears := 70
      careRecipientIdentity := 6
      careRecipientEvidence := .olderPerson True
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 7
      personAgeInYears := 18
      careRecipientIdentity := 8
      careRecipientEvidence := .child 10
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := True } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 9
      personAgeInYears := 21
      careRecipientIdentity := 10
      careRecipientEvidence := .child 17
      takesResponsibilityForMeetingDailyNeeds := False
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 11
      personAgeInYears := 21
      careRecipientIdentity := 12
      careRecipientEvidence := .personWithDisability {
        impairment := .physical
        severity := .severe
        limitationOfFunctionOrDailyActivities := False }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1DisabilityQualifies]

end DomesticViolenceAct
