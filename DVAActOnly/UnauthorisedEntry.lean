import DVAActOnly.Definitions
import DVAActOnly.RespondentAttribution
import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: unauthorised entry

This module formalises only paragraph (i) of the DVA definition of
"domestic violence", substituted by Act 14 of 2021, section 2. The premises
type controls which non-sharing condition applies. No additional harm,
remaining, damage or intent condition is added.
-/

inductive DVASection1UnauthorisedEntryPremisesKind
  | permanentResidence
  | temporaryResidence
  | workplace
  | placeOfStudy
  deriving DecidableEq, Repr

def dvaSection1UnauthorisedEntryPremisesKinds :
    List DVASection1UnauthorisedEntryPremisesKind :=
  [ .permanentResidence
  , .temporaryResidence
  , .workplace
  , .placeOfStudy ]

theorem dva_s1_unauthorised_entry_has_four_premises_kinds :
    dvaSection1UnauthorisedEntryPremisesKinds.length = 4 := by decide

structure DVASection1UnauthorisedEntryFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  actorAttribution : DVASection1RespondentAttribution
  complainantIdentity : Nat
  premisesIdentity : Nat
  premisesKind : DVASection1UnauthorisedEntryPremisesKind
  entryOccurred : Prop
  complainantConsentGiven : Prop
  partiesShareSameResidence : Prop := False
  partiesShareSameWorkplace : Prop := False
  partiesShareSamePlaceOfStudy : Prop := False

def DVASection1UnauthorisedEntryQualifies
    (f : DVASection1UnauthorisedEntryFacts) : Prop :=
  DVASection1RespondentAttributionQualifies
      f.respondentIdentity f.complainantIdentity f.actorIdentity f.actorAttribution ∧
    f.entryOccurred ∧
    ¬ f.complainantConsentGiven ∧
    match f.premisesKind with
    | .permanentResidence
    | .temporaryResidence => ¬ f.partiesShareSameResidence
    | .workplace => ¬ f.partiesShareSameWorkplace
    | .placeOfStudy => ¬ f.partiesShareSamePlaceOfStudy

def DVASection1UnauthorisedEntryFacts.form
    (_f : DVASection1UnauthorisedEntryFacts) :
    DVASection1DomesticViolenceForm :=
  .unauthorisedEntry

theorem dva_s1_unauthorised_entry_requires_entry
    (f : DVASection1UnauthorisedEntryFacts)
    (h : DVASection1UnauthorisedEntryQualifies f) :
    f.entryOccurred :=
  h.2.1

theorem dva_s1_unauthorised_entry_requires_absence_of_consent
    (f : DVASection1UnauthorisedEntryFacts)
    (h : DVASection1UnauthorisedEntryQualifies f) :
    ¬ f.complainantConsentGiven :=
  h.2.2.1

theorem dva_s1_unauthorised_entry_residence_requires_nonsharing
    (f : DVASection1UnauthorisedEntryFacts)
    (h : DVASection1UnauthorisedEntryQualifies f)
    (hPremises : f.premisesKind = .permanentResidence ∨
      f.premisesKind = .temporaryResidence) :
    ¬ f.partiesShareSameResidence := by
  rcases hPremises with hPermanent | hTemporary
  · simp [DVASection1UnauthorisedEntryQualifies,hPermanent] at h
    exact h.2.2.2
  · simp [DVASection1UnauthorisedEntryQualifies,hTemporary] at h
    exact h.2.2.2

theorem dva_s1_unauthorised_entry_workplace_requires_nonsharing
    (f : DVASection1UnauthorisedEntryFacts)
    (h : DVASection1UnauthorisedEntryQualifies f)
    (hPremises : f.premisesKind = .workplace) :
    ¬ f.partiesShareSameWorkplace := by
  simp [DVASection1UnauthorisedEntryQualifies,hPremises] at h
  exact h.2.2.2

theorem dva_s1_unauthorised_entry_study_requires_nonsharing
    (f : DVASection1UnauthorisedEntryFacts)
    (h : DVASection1UnauthorisedEntryQualifies f)
    (hPremises : f.premisesKind = .placeOfStudy) :
    ¬ f.partiesShareSamePlaceOfStudy := by
  simp [DVASection1UnauthorisedEntryQualifies,hPremises] at h
  exact h.2.2.2

private def entryNoRelationshipEvidence (complainant actor : Nat) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor

private def entryFamilyRelationshipEvidence (complainant actor : Nat) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  { (DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor) with
    family := {
      complainantIdentity := complainant
      respondentIdentity := actor
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False } }

example : DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 31
      premisesKind := .temporaryResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 32
      premisesKind := .workplace
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameWorkplace := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 33
      premisesKind := .placeOfStudy
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSamePlaceOfStudy := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 99
      actorAttribution := .thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := entryNoRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies, DVASection1ThirdPartyActorQualifies,
    DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,entryNoRelationshipEvidence,
    entryFamilyRelationshipEvidence]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := True
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := True } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 32
      premisesKind := .workplace
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameWorkplace := True } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 33
      premisesKind := .placeOfStudy
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSamePlaceOfStudy := True } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := False
      complainantConsentGiven := False
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection1UnauthorisedEntryQualifies
    { respondentIdentity := 10
      actorIdentity := 99
      actorAttribution := .thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := entryFamilyRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := False } := by
  simp [DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies, DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    entryNoRelationshipEvidence,
    entryFamilyRelationshipEvidence,DVASection1DomesticRelationshipEstablished]

end DomesticViolenceAct
