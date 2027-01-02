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

Canonical source unit: DVA:s1-def:L111:care-giver.
-/

structure DVASection1CareRecipientFacts where
  personIdentity : Nat
  statusEvidence : DVASection1ProtectedPersonFacts

def DVASection1CareRecipientQualifies
    (f : DVASection1CareRecipientFacts) : Prop :=
  f.statusEvidence.personIdentity = f.personIdentity ∧
    DVASection1ProtectedPersonFactsQualifies f.statusEvidence

structure DVASection1CareGiverFacts where
  personIdentity : Nat
  personAgeInYears : Nat
  careRecipientIdentity : Nat
  careRecipientFacts : DVASection1CareRecipientFacts
  takesResponsibilityForMeetingDailyNeeds : Prop
  isInSubstantialContact : Prop

def DVASection1CareGiverQualifies
    (f : DVASection1CareGiverFacts) : Prop :=
  18 < f.personAgeInYears ∧
  f.careRecipientFacts.personIdentity = f.careRecipientIdentity ∧
  DVASection1CareRecipientQualifies f.careRecipientFacts ∧
  (f.takesResponsibilityForMeetingDailyNeeds ∨ f.isInSubstantialContact)

theorem dva_s1_care_giver_must_be_older_than_18
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    18 < f.personAgeInYears :=
  h.1

theorem dva_s1_care_giver_recipient_status_evidence_belongs_to_same_person
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    f.careRecipientFacts.statusEvidence.personIdentity =
      f.careRecipientFacts.personIdentity :=
  h.2.2.1.1

theorem dva_s1_care_giver_recipient_must_be_DVA_protected_class
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    DVASection1CareRecipientQualifies f.careRecipientFacts :=
  h.2.2.1

theorem dva_s1_care_giver_requires_daily_needs_or_substantial_contact
    (f : DVASection1CareGiverFacts)
    (h : DVASection1CareGiverQualifies f) :
    f.takesResponsibilityForMeetingDailyNeeds ∨ f.isInSubstantialContact :=
  h.2.2.2

example : DVASection1CareGiverQualifies
    { personIdentity := 1
      personAgeInYears := 19
      careRecipientIdentity := 2
      careRecipientFacts := { personIdentity := 2, statusEvidence := { personIdentity := 2, statusEvidence := .child 12 } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies,DVASection1Child]

example : DVASection1CareGiverQualifies
    { personIdentity := 3
      personAgeInYears := 35
      careRecipientIdentity := 4
      careRecipientFacts := { personIdentity := 4, statusEvidence := DVASection1ProtectedPersonFacts.ofDisability 4 {
        impairment := .sensory
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True } }
      takesResponsibilityForMeetingDailyNeeds := False
      isInSubstantialContact := True } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies,DVASection1DisabilityQualifies]

example : DVASection1CareGiverQualifies
    { personIdentity := 5
      personAgeInYears := 70
      careRecipientIdentity := 6
      careRecipientFacts := { personIdentity := 6, statusEvidence := { personIdentity := 6, statusEvidence := .olderPerson True } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 7
      personAgeInYears := 18
      careRecipientIdentity := 8
      careRecipientFacts := { personIdentity := 8, statusEvidence := { personIdentity := 8, statusEvidence := .child 10 } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := True } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies,DVASection1Child]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 9
      personAgeInYears := 21
      careRecipientIdentity := 10
      careRecipientFacts := { personIdentity := 10, statusEvidence := { personIdentity := 10, statusEvidence := .child 17 } }
      takesResponsibilityForMeetingDailyNeeds := False
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 11
      personAgeInYears := 21
      careRecipientIdentity := 12
      careRecipientFacts := { personIdentity := 12, statusEvidence := DVASection1ProtectedPersonFacts.ofDisability 12 {
        impairment := .physical
        limitationSeverity := .severe
        limitationOfFunctionOrDailyActivities := False
        impairmentCausesLimitationOfFunctionOrDailyActivities := True } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies,DVASection1DisabilityQualifies]


example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 13
      personAgeInYears := 30
      careRecipientIdentity := 14
      careRecipientFacts := { personIdentity := 15, statusEvidence := { personIdentity := 15, statusEvidence := .child 8 } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1CareRecipientQualifies,
    DVASection1Child]


example : ¬ DVASection1CareGiverQualifies
    { personIdentity := 20
      personAgeInYears := 30
      careRecipientIdentity := 21
      careRecipientFacts := {
        personIdentity := 21
        statusEvidence := {
          personIdentity := 22
          statusEvidence := .child 10 } }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False } := by
  simp [DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,
    DVASection1Child]

end DomesticViolenceAct
