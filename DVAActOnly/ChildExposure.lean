import DVAActOnly.Definitions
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

/-- The DVA's own respondent definition can include use of a third-party
actor. The detailed s 1 "third party actor" definition remains a separate
DVA-internal qualification, represented here as an opaque proposition. -/
inductive DVASection1ChildExposureActorAttribution
  | respondent
  | thirdPartyActorUsedByRespondent (qualifiesUnderDVASection1Definition : Prop)

def DVASection1ChildExposureActorAttributionQualifies
    (respondentIdentity actorIdentity : Nat) :
    DVASection1ChildExposureActorAttribution → Prop
  | .respondent => actorIdentity = respondentIdentity
  | .thirdPartyActorUsedByRespondent qualification => qualification

structure DVASection1UnderlyingDomesticViolenceEvent where
  eventIdentity : Nat
  respondentIdentity : Nat
  complainantIdentity : Nat
  form : DVASection1DomesticViolenceForm
  qualifiesAsDomesticViolenceUnderDVA : Prop

structure DVASection1ChildExposureFacts where
  respondentIdentity : Nat
  actorIdentity : Nat
  actorAttribution : DVASection1ChildExposureActorAttribution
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
  DVASection1ChildExposureActorAttributionQualifies
      f.respondentIdentity f.actorIdentity f.actorAttribution ∧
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
    (actorAttribution : DVASection1ChildExposureActorAttribution :=
      .respondent) : DVASection1ChildExposureFacts :=
  { respondentIdentity := 10
    actorIdentity := 10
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

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 17 True [.hearDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 8 True [.experienceEffectsOfDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence,.hearDomesticViolence] True
      (.thirdPartyActorUsedByRespondent True)) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 18 True [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 False [.seeDomesticViolence] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [] True) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.experienceEffectsOfDomesticViolence] False) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

example : ¬ DVASection1ChildExposureQualifies
    (childExposureFixture 12 True [.seeDomesticViolence] True
      (.thirdPartyActorUsedByRespondent False)) := by
  simp [childExposureFixture,DVASection1ChildExposureQualifies,
    DVASection1ChildExposureActorAttributionQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1Child]

end DomesticViolenceAct
