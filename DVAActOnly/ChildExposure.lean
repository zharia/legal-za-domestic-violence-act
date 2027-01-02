import DVAActOnly.Definitions
import DVAActOnly.RespondentAttribution
import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): expose a child to domestic violence

The DVA definition requires intentional causation of a child to see OR hear
domestic violence, OR to experience its effects. The age threshold comes
solely from the DVA's own definition of "child". The evidence record binds
the same child and underlying DVA event to the intentional exposure. No
external child-protection rule is imported.
-/

inductive DVASection1ChildExposureMode
  | seeDomesticViolence
  | hearDomesticViolence
  | experienceEffectsOfDomesticViolence
  deriving DecidableEq, Repr

def dvaSection1ChildExposureModes : List DVASection1ChildExposureMode :=
  [ .seeDomesticViolence
  , .hearDomesticViolence
  , .experienceEffectsOfDomesticViolence ]

theorem dva_s1_child_exposure_has_three_modes :
    dvaSection1ChildExposureModes.length = 3 := by decide

structure DVASection1UnderlyingDomesticViolenceEvent where
  eventIdentity : Nat
  respondentIdentity : Nat
  actorIdentity : Nat
  complainantIdentity : Nat
  form : DVASection1DomesticViolenceForm
  qualifiesAsDomesticViolenceUnderDVA : Prop

structure DVASection1ChildExposureEvidence where
  childIdentity : Nat
  underlyingDomesticViolenceEventIdentity : Nat
  mode : DVASection1ChildExposureMode
  intentionallyCaused : Prop

structure DVASection1ChildExposureFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  actorAttribution : DVASection1RespondentAttribution
  complainantIdentity : Nat
  childIdentity : Nat
  childAgeInYears : Nat
  underlyingDomesticViolenceEvent : DVASection1UnderlyingDomesticViolenceEvent
  exposureEvidence : DVASection1ChildExposureEvidence

def DVASection1ChildExposureUnderlyingEventLinked
    (f : DVASection1ChildExposureFacts) : Prop :=
  f.underlyingDomesticViolenceEvent.respondentIdentity = f.respondentIdentity ∧
    f.underlyingDomesticViolenceEvent.actorIdentity = f.actorIdentity ∧
    f.underlyingDomesticViolenceEvent.complainantIdentity = f.complainantIdentity ∧
    f.underlyingDomesticViolenceEvent.qualifiesAsDomesticViolenceUnderDVA

def DVASection1ChildExposureQualifies
    (f : DVASection1ChildExposureFacts) : Prop :=
  DVASection1RespondentAttributionQualifies
      f.respondentIdentity f.complainantIdentity f.actorIdentity f.actorAttribution ∧
    DVASection1Child f.childAgeInYears ∧
    DVASection1ChildExposureUnderlyingEventLinked f ∧
    f.exposureEvidence.childIdentity = f.childIdentity ∧
    f.exposureEvidence.underlyingDomesticViolenceEventIdentity =
      f.underlyingDomesticViolenceEvent.eventIdentity ∧
    f.exposureEvidence.intentionallyCaused

def DVASection1ChildExposureFacts.form
    (_f : DVASection1ChildExposureFacts) :
    DVASection1DomesticViolenceForm :=
  .exposingChildToDomesticViolence

theorem dva_s1_child_exposure_requires_DVA_child
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    DVASection1Child f.childAgeInYears :=
  h.2.1

theorem dva_s1_child_exposure_requires_intention
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    f.exposureEvidence.intentionallyCaused :=
  by
    rcases h with ⟨_, _, _, _, _, hIntentional⟩
    exact hIntentional

theorem dva_s1_child_exposure_binds_same_child_and_underlying_event
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    f.exposureEvidence.childIdentity = f.childIdentity ∧
    f.exposureEvidence.underlyingDomesticViolenceEventIdentity =
      f.underlyingDomesticViolenceEvent.eventIdentity :=
  by
    rcases h with ⟨_, _, _, hChild, hEvent, _⟩
    exact ⟨hChild,hEvent⟩

private def childExposureFixture
    (age : Nat)
    (mode : DVASection1ChildExposureMode)
    (intentional underlyingQualifies : Prop)
    (actorAttribution : DVASection1RespondentAttribution := .respondent)
    (actor : Nat := 10)
    (evidenceChild : Nat := 30)
    (evidenceEvent : Nat := 40) :
    DVASection1ChildExposureFacts :=
  { respondentIdentity := 10
    actorIdentity := actor
    actorAttribution := actorAttribution
    complainantIdentity := 20
    childIdentity := 30
    childAgeInYears := age
    underlyingDomesticViolenceEvent :=
      { eventIdentity := 40
        respondentIdentity := 10
        actorIdentity := actor
        complainantIdentity := 20
        form := .physicalAbuse
        qualifiesAsDomesticViolenceUnderDVA := underlyingQualifies }
    exposureEvidence :=
      { childIdentity := evidenceChild
        underlyingDomesticViolenceEventIdentity := evidenceEvent
        mode := mode
        intentionallyCaused := intentional } }

private def childNoRelationshipEvidence (complainant actor : Nat) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor

private def childFamilyRelationshipEvidence (complainant actor : Nat) :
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

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence True True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    childNoRelationshipEvidence,
    childFamilyRelationshipEvidence,DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 17 .hearDomesticViolence True True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 8 .experienceEffectsOfDomesticViolence True True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence True True
      (.thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := childNoRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False })
      99) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    childNoRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 18 .seeDomesticViolence True True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence False True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 .experienceEffectsOfDomesticViolence True False) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence True True
      (.thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := childFamilyRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False })
      99) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    childNoRelationshipEvidence,
    childFamilyRelationshipEvidence,DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence True True
      .respondent 10 31 40) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 .seeDomesticViolence True True
      .respondent 10 30 41) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

end DomesticViolenceAct
