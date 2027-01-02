import DVAActOnly.DomesticViolenceUmbrella
import DVAActOnly.RespondentAttribution
import DVAActOnly.ThirdPartyDeeming
import DVAActOnly.RespondentComplainantLink

namespace DomesticViolenceAct

/-!
# DVA section 1: respondent and typed domestic-violence evidence link

The section 1 respondent definition and the section 1 domestic-violence
umbrella are separate statutory models. This bridge binds them to the same
complainant and checks the actor identity where the selected form's own facts
supply one. A form with no actor field does not acquire an invented one.

For an actor recorded as the respondent, the respondent's direct-act route
must qualify. For a different actor, that identity must be the same qualifying
third-party actor carried by the respondent definition. The respondent's
domestic-relationship and direct/third-party routes remain those of the DVA.
This link does not itself grant the subsection 1(2)(c) personal-deeming
consequence; that distinct rule remains in ThirdPartyDeeming.
-/

structure DVASection1RespondentDomesticViolenceEvidenceLinkFacts where
  respondentFacts : DVASection1RespondentFacts
  complainantEvidence : DVASection1ComplainantEvidence
  domesticViolenceFacts : DVASection1DomesticViolenceFacts

def DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    (f : DVASection1RespondentDomesticViolenceEvidenceLinkFacts) : Prop :=
  DVASection1RespondentComplainantDefinitionLinkQualifies {
    respondentFacts := f.respondentFacts
    complainantEvidence := f.complainantEvidence } ∧
  DVASection1ComplainantPrimaryPersonIdentity f.complainantEvidence =
    f.domesticViolenceFacts.complainantIdentity ∧
  DVASection1DomesticViolenceQualifies f.domesticViolenceFacts ∧
  match DVASection1DomesticViolenceEvidenceActorIdentity
      f.domesticViolenceFacts.evidence with
  | none => True
  | some actor =>
      if actor = f.respondentFacts.respondentIdentity then
        f.respondentFacts.respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant
      else
        ∃ thirdParty,
          f.respondentFacts.thirdPartyActorEvidence = some thirdParty ∧
          thirdParty.actorIdentity = actor ∧
          thirdParty.respondentIdentity = f.respondentFacts.respondentIdentity ∧
          thirdParty.complainantIdentity = f.respondentFacts.complainantIdentity ∧
          DVASection1ThirdPartyActorQualifies thirdParty

theorem dva_s1_respondent_typed_link_requires_same_complainant
    (f : DVASection1RespondentDomesticViolenceEvidenceLinkFacts)
    (h : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies f) :
    f.respondentFacts.complainantIdentity =
      f.domesticViolenceFacts.complainantIdentity := by
  calc
    f.respondentFacts.complainantIdentity =
        DVASection1ComplainantPrimaryPersonIdentity f.complainantEvidence :=
      h.1.2.2.1.symm
    _ = f.domesticViolenceFacts.complainantIdentity := h.2.1

theorem dva_s1_respondent_typed_link_requires_DVA_respondent_definition
    (f : DVASection1RespondentDomesticViolenceEvidenceLinkFacts)
    (h : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies f) :
    DVASection1RespondentQualifies f.respondentFacts :=
  h.1.1

theorem dva_s1_respondent_typed_link_requires_DVA_complainant_definition
    (f : DVASection1RespondentDomesticViolenceEvidenceLinkFacts)
    (h : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPrimaryPersonIdentity f.complainantEvidence =
        f.respondentFacts.complainantIdentity :=
  ⟨h.1.2.1,h.1.2.2.1⟩

theorem dva_s1_respondent_typed_link_requires_typed_domestic_violence
    (f : DVASection1RespondentDomesticViolenceEvidenceLinkFacts)
    (h : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies f) :
    DVASection1DomesticViolenceQualifies f.domesticViolenceFacts :=
  h.2.2.1

/-! The s 1(2)(c) personal-deeming consequence is connected to the same typed
domestic-violence evidence, but remains conditional on the distinct
third-party-deeming predicate (including use by the respondent). -/

structure DVASection1ThirdPartyDeemingEvidenceLinkFacts where
  deemingFacts : DVASection1ThirdPartyDeemingFacts
  domesticViolenceFacts : DVASection1DomesticViolenceFacts

def DVASection1ThirdPartyDeemingEvidenceLinkQualifies
    (f : DVASection1ThirdPartyDeemingEvidenceLinkFacts) : Prop :=
  DVASection1ThirdPartyDeemingQualifies f.deemingFacts ∧
  DVASection1DomesticViolenceQualifies f.domesticViolenceFacts ∧
  f.deemingFacts.complainantIdentity =
    f.domesticViolenceFacts.complainantIdentity ∧
  match DVASection1DomesticViolenceEvidenceActorIdentity
      f.domesticViolenceFacts.evidence with
  | none => True
  | some actor => actor = f.deemingFacts.actorIdentity

theorem dva_s1_2_c_typed_evidence_link_yields_personal_deeming
    (f : DVASection1ThirdPartyDeemingEvidenceLinkFacts)
    (h : DVASection1ThirdPartyDeemingEvidenceLinkQualifies f) :
    DVASection1RespondentPersonallyDeemedToHaveCommitted f.deemingFacts :=
  dva_s1_2_c_deeming_yields_personal_attribution f.deemingFacts h.1

theorem dva_s1_2_c_typed_link_requires_same_actor_where_form_supplies_one
    (f : DVASection1ThirdPartyDeemingEvidenceLinkFacts)
    (h : DVASection1ThirdPartyDeemingEvidenceLinkQualifies f)
    (actor : Nat)
    (hActor : DVASection1DomesticViolenceEvidenceActorIdentity
      f.domesticViolenceFacts.evidence = some actor) :
    actor = f.deemingFacts.actorIdentity := by
  simpa [DVASection1ThirdPartyDeemingEvidenceLinkQualifies,hActor] using h.2.2.2

private def respondentLinkNoRelationshipEvidence
    (complainant actor : Nat) : DVASection1ThirdPartyActorRelationshipEvidence :=
  DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor

private def respondentLinkRelationship
    (complainant respondent : Nat) : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def respondentLinkThirdParty
    (respondent complainant actor : Nat) : DVASection1ThirdPartyActorFacts :=
  { actorIdentity := actor
    respondentIdentity := respondent
    complainantIdentity := complainant
    actorDomesticRelationshipEvidence :=
      respondentLinkNoRelationshipEvidence complainant actor
    conspiredWithRespondent := False
    procuredByRespondent := False
    usedByRespondent := True
    committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }

private def respondentLinkDirectRespondent
    (respondent complainant : Nat) : DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence :=
      respondentLinkRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def respondentLinkThirdPartyRespondent
    (respondent complainant actor : Nat) : DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence :=
      respondentLinkRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
    respondentUsedOrAllegedlyUsedThirdPartyActor := True
    thirdPartyActorEvidence :=
      some (respondentLinkThirdParty respondent complainant actor) }

private def respondentLinkPhysicalAbuse
    (complainant : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .physicalAbuse
    evidence := .physicalAbuse
      { complainantIdentity := complainant
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } }

private def respondentLinkDirectComplainantFacts
    (complainant respondent : Nat) :
    DVASection1DirectComplainantFacts :=
  { personIdentity := complainant
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence :=
      respondentLinkRelationship complainant respondent
    domesticViolenceFacts := respondentLinkPhysicalAbuse complainant }

private def respondentLinkChildExposure
    (respondent complainant actor : Nat)
    (actorFacts : DVASection1ThirdPartyActorFacts) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .exposingChildToDomesticViolence
    evidence := .exposingChildToDomesticViolence
      { respondentIdentity := respondent
        actorIdentity := actor
        actorAttribution := .thirdPartyActorUsedByRespondent actorFacts
        complainantIdentity := complainant
        childIdentity := 40
        childAgeInYears := 12
        underlyingDomesticViolenceEvent :=
          { eventIdentity := 50
            respondentIdentity := respondent
            actorIdentity := actor
            complainantIdentity := complainant
            form := .physicalAbuse
            qualifiesAsDomesticViolenceUnderDVA := True }
        exposureEvidence :=
          { childIdentity := 40
            underlyingDomesticViolenceEventIdentity := 50
            mode := .seeDomesticViolence
            intentionallyCaused := True } } }

private def respondentLinkCoerciveBehaviour
    (complainant : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .coerciveBehaviour
    evidence := .coerciveBehaviour
      { mechanism := .compelComplainantToAbstainFromLawfulAct
        complainantIdentity := complainant
        complainantWasCompelledOrForced := True
        complainantHasLawfulRightToDoAct := True } }

example : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    { respondentFacts := respondentLinkThirdPartyRespondent 10 20 30
      complainantEvidence := .direct (respondentLinkDirectComplainantFacts 20 10)
      domesticViolenceFacts := respondentLinkCoerciveBehaviour 20 } := by
  simp [DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    respondentLinkDirectComplainantFacts,
    respondentLinkPhysicalAbuse,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    respondentLinkThirdPartyRespondent,respondentLinkThirdParty,respondentLinkNoRelationshipEvidence,
    respondentLinkRelationship,respondentLinkCoerciveBehaviour]

example : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    { respondentFacts := respondentLinkDirectRespondent 10 20
      complainantEvidence := .direct (respondentLinkDirectComplainantFacts 20 10)
      domesticViolenceFacts := respondentLinkPhysicalAbuse 20 } := by
  simp [DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    respondentLinkDirectComplainantFacts,
    respondentLinkPhysicalAbuse,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1PhysicalAbuseQualifies,
    respondentLinkDirectRespondent,respondentLinkDirectComplainantFacts,respondentLinkRelationship,
    respondentLinkPhysicalAbuse]

example : DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    { respondentFacts := respondentLinkThirdPartyRespondent 10 20 30
      complainantEvidence := .direct (respondentLinkDirectComplainantFacts 20 10)
      domesticViolenceFacts :=
        respondentLinkChildExposure 10 20 30
          (respondentLinkThirdParty 10 20 30) } := by
  simp [DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    respondentLinkDirectComplainantFacts,
    respondentLinkPhysicalAbuse,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child,
    respondentLinkDirectRespondent,respondentLinkThirdPartyRespondent,
    respondentLinkThirdParty,respondentLinkRelationship,
    respondentLinkNoRelationshipEvidence,respondentLinkChildExposure]

example : ¬ DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    { respondentFacts := respondentLinkThirdPartyRespondent 10 20 30
      complainantEvidence := .direct (respondentLinkDirectComplainantFacts 20 10)
      domesticViolenceFacts :=
        respondentLinkChildExposure 10 20 31
          (respondentLinkThirdParty 10 20 31) } := by
  simp [DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    respondentLinkDirectComplainantFacts,
    respondentLinkPhysicalAbuse,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child,
    respondentLinkDirectRespondent,respondentLinkThirdPartyRespondent,
    respondentLinkThirdParty,respondentLinkRelationship,
    respondentLinkNoRelationshipEvidence,respondentLinkChildExposure]

example : ¬ DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    { respondentFacts := respondentLinkDirectRespondent 10 20
      complainantEvidence := .direct (respondentLinkDirectComplainantFacts 20 10)
      domesticViolenceFacts := respondentLinkPhysicalAbuse 21 } := by
  simp [DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    respondentLinkDirectComplainantFacts,
    respondentLinkPhysicalAbuse,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1PhysicalAbuseQualifies,
    respondentLinkDirectRespondent,respondentLinkDirectComplainantFacts,respondentLinkRelationship,
    respondentLinkPhysicalAbuse]


private def respondentLinkDeemingFacts
    (respondent complainant actor : Nat) :
    DVASection1ThirdPartyDeemingFacts :=
  { respondentFacts :=
      respondentLinkThirdPartyRespondent respondent complainant actor
    actorFacts := respondentLinkThirdParty respondent complainant actor
    respondentIdentity := respondent
    complainantIdentity := complainant
    actorIdentity := actor }

example : DVASection1ThirdPartyDeemingEvidenceLinkQualifies
    { deemingFacts := respondentLinkDeemingFacts 10 20 30
      domesticViolenceFacts :=
        respondentLinkChildExposure 10 20 30
          (respondentLinkThirdParty 10 20 30) } := by
  simp [DVASection1ThirdPartyDeemingEvidenceLinkQualifies,
    DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child,
    respondentLinkThirdPartyRespondent,respondentLinkThirdParty,respondentLinkNoRelationshipEvidence,
    respondentLinkRelationship,respondentLinkNoRelationshipEvidence,
    respondentLinkChildExposure,respondentLinkDeemingFacts]

example : ¬ DVASection1ThirdPartyDeemingEvidenceLinkQualifies
    { deemingFacts := respondentLinkDeemingFacts 10 20 30
      domesticViolenceFacts :=
        respondentLinkChildExposure 10 20 31
          (respondentLinkThirdParty 10 20 31) } := by
  simp [DVASection1ThirdPartyDeemingEvidenceLinkQualifies,
    DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child,
    respondentLinkThirdPartyRespondent,respondentLinkThirdParty,respondentLinkNoRelationshipEvidence,
    respondentLinkRelationship,respondentLinkNoRelationshipEvidence,
    respondentLinkChildExposure,respondentLinkDeemingFacts]

example : ¬ DVASection1ThirdPartyDeemingEvidenceLinkQualifies
    { deemingFacts :=
        { respondentFacts := respondentLinkThirdPartyRespondent 10 20 30
          actorFacts := { (respondentLinkThirdParty 10 20 30) with
            usedByRespondent := False }
          respondentIdentity := 10
          complainantIdentity := 20
          actorIdentity := 30 }
      domesticViolenceFacts :=
        respondentLinkChildExposure 10 20 30
          (respondentLinkThirdParty 10 20 30) } := by
  simp [DVASection1ThirdPartyDeemingEvidenceLinkQualifies,
    DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child,
    respondentLinkThirdPartyRespondent,respondentLinkThirdParty,respondentLinkNoRelationshipEvidence,
    respondentLinkRelationship,respondentLinkNoRelationshipEvidence,
    respondentLinkChildExposure,respondentLinkDeemingFacts]

end DomesticViolenceAct
