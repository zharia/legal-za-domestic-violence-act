import DVAActOnly.Definitions
import DVAActOnly.RespondentAttribution
import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1: exposing a child to domestic violence

This module formalises the DVA definition inserted by Act 14 of 2021,
section 2. The child's age threshold is taken from the DVA's own section 1
definition. The underlying domestic-violence event remains a DVA-internal
qualification input pending complete umbrella composition; no external
definition is imported.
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
  complainantIdentity : Nat
  form : DVASection1DomesticViolenceForm
  qualifiesAsDomesticViolenceUnderDVA : Prop

structure DVASection1ChildExposureFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  actorAttribution : DVASection1RespondentAttribution
  complainantIdentity : Nat
  childIdentity : Nat
  childAgeInYears : Nat
  underlyingDomesticViolenceEvent : DVASection1UnderlyingDomesticViolenceEvent
  intentionallyCausedChildExposure : Prop
  exposureModes : List DVASection1ChildExposureMode

def DVASection1ChildExposureUnderlyingEventLinked
    (f : DVASection1ChildExposureFacts) : Prop :=
  f.underlyingDomesticViolenceEvent.respondentIdentity = f.respondentIdentity ∧
    f.underlyingDomesticViolenceEvent.complainantIdentity = f.complainantIdentity ∧
    f.underlyingDomesticViolenceEvent.qualifiesAsDomesticViolenceUnderDVA

def DVASection1ChildExposureQualifies
    (f : DVASection1ChildExposureFacts) : Prop :=
  DVASection1RespondentAttributionQualifies
      f.respondentIdentity f.complainantIdentity f.actorIdentity f.actorAttribution ∧
    DVASection1Child f.childAgeInYears ∧
    DVASection1ChildExposureUnderlyingEventLinked f ∧
    f.intentionallyCausedChildExposure ∧
    ¬ f.exposureModes.isEmpty

def DVASection1ChildExposureFacts.form
    (_f : DVASection1ChildExposureFacts) :
    DVASection1DomesticViolenceForm :=
  .exposingChildToDomesticViolence

theorem dva_s1_child_exposure_requires_dva_child
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    DVASection1Child f.childAgeInYears :=
  h.2.1

theorem dva_s1_child_exposure_requires_intention
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    f.intentionallyCausedChildExposure :=
  h.2.2.2.1

theorem dva_s1_child_exposure_requires_at_least_one_mode
    (f : DVASection1ChildExposureFacts)
    (h : DVASection1ChildExposureQualifies f) :
    f.exposureModes ≠ [] := by
  simpa using h.2.2.2.2

private def childExposureFixture
    (age : Nat)
    (intentional : Prop)
    (modes : List DVASection1ChildExposureMode)
    (underlyingQualifies : Prop)
    (actorAttribution : DVASection1RespondentAttribution :=
      .respondent)
    (actor : Nat := 10) : DVASection1ChildExposureFacts :=
  { respondentIdentity := 10
    actorIdentity := actor
    actorAttribution := actorAttribution
    complainantIdentity := 20
    childIdentity := 30
    childAgeInYears := age
    underlyingDomesticViolenceEvent := {
      eventIdentity := 40
      respondentIdentity := 10
      complainantIdentity := 20
      form := .physicalAbuse
      qualifiesAsDomesticViolenceUnderDVA := underlyingQualifies }
    intentionallyCausedChildExposure := intentional
    exposureModes := modes }


private def childNoRelationshipEvidence (complainant actor : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := actor
    route := .marriedUnderLawCustomOrReligion
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := False
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,childNoRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 17 True [.hearDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 8 True [.experienceEffectsOfDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence,.hearDomesticViolence] True
      (.thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := childNoRelationshipEvidence 20 99
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }) 99) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,childNoRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 18 True [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 False [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.experienceEffectsOfDomesticViolence] False) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence] True
      (.thirdPartyActorUsedByRespondent {
        actorIdentity := 99
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := {
          complainantIdentity := 20
          respondentIdentity := 99
          route := .familyConsanguinityAffinityOrAdoption
          marriedUnderLawCustomOrReligion := False
          cohabitedInNatureOfMarriage := False
          parentOrHadParentalResponsibility := False
          familyRelatedByConsanguinityAffinityOrAdoption := True
          engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
          closeRelationshipAssessment := none
          sharedOrFormerlySharedResidence := False }
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }) 99) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1RespondentAttributionQualifies,
    DVASection1ThirdPartyActorQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

end DomesticViolenceAct
