import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1: respondent and third-party actor definitions

Both definitions are formalised only from the DVA's own section 1 wording.
The third-party actor's absence of a domestic relationship is checked using
the DVA's own six-route relationship predicate. No external law is imported.
-/


def dvaSection1ThirdPartyActorNexusRoutes : List String :=
  ["conspired with respondent","procured by respondent","used by respondent"]

theorem dva_s1_third_party_actor_has_three_respondent_nexus_routes :
    dvaSection1ThirdPartyActorNexusRoutes.length = 3 := by decide

def dvaSection1ThirdPartyActorParticipationRoutes : List String :=
  ["committed or allegedly committed an act","aided or allegedly aided respondent"]

theorem dva_s1_third_party_actor_has_two_participation_routes :
    dvaSection1ThirdPartyActorParticipationRoutes.length = 2 := by decide

def dvaSection1RespondentRoutes : List String :=
  ["committed or allegedly committed an act","used or allegedly used a third-party actor"]

theorem dva_s1_respondent_has_two_routes :
    dvaSection1RespondentRoutes.length = 2 := by decide

structure DVASection1ThirdPartyActorRelationshipEvidence where
  married : DVASection1DomesticRelationshipEvidence
  cohabiting : DVASection1DomesticRelationshipEvidence
  parental : DVASection1DomesticRelationshipEvidence
  family : DVASection1DomesticRelationshipEvidence
  intimate : DVASection1DomesticRelationshipEvidence
  close : DVASection1DomesticRelationshipEvidence

def DVASection1ThirdPartyActorRelationshipRouteAbsent
    (evidence : DVASection1DomesticRelationshipEvidence)
    (complainant actor : Nat)
    (expectedRoute : DVASection1DomesticRelationshipRoute) : Prop :=
  evidence.complainantIdentity = complainant ∧
  evidence.respondentIdentity = actor ∧
  evidence.route = expectedRoute ∧
  ¬ DVASection1DomesticRelationshipEstablished evidence

def DVASection1ThirdPartyActorOutsiderEvidenceQualifies
    (evidence : DVASection1ThirdPartyActorRelationshipEvidence)
    (complainant actor : Nat) : Prop :=
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.married complainant actor
      DVASection1DomesticRelationshipRoute.marriedUnderLawCustomOrReligion ∧
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.cohabiting complainant actor
      DVASection1DomesticRelationshipRoute.cohabitingInNatureOfMarriage ∧
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.parental complainant actor
      DVASection1DomesticRelationshipRoute.parentOrParentalResponsibility ∧
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.family complainant actor
      DVASection1DomesticRelationshipRoute.familyConsanguinityAffinityOrAdoption ∧
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.intimate complainant actor
      DVASection1DomesticRelationshipRoute.engagedDatingCustomaryOrActualOrPerceivedIntimate ∧
  DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.close complainant actor
      .closeRelationshipAndSharedResidence

def thirdPartyActorRelationshipEvidenceForRoute
    (complainant actor : Nat)
    (route : DVASection1DomesticRelationshipRoute) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := actor
    route := route
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := False
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

def DVASection1ThirdPartyActorNoRelationshipEvidence
    (complainant actor : Nat) : DVASection1ThirdPartyActorRelationshipEvidence :=
  { married := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .marriedUnderLawCustomOrReligion
    cohabiting := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .cohabitingInNatureOfMarriage
    parental := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .parentOrParentalResponsibility
    family := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .familyConsanguinityAffinityOrAdoption
    intimate := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .engagedDatingCustomaryOrActualOrPerceivedIntimate
    close := thirdPartyActorRelationshipEvidenceForRoute complainant actor
      .closeRelationshipAndSharedResidence }

structure DVASection1ThirdPartyActorFacts where
  actorIdentity : Nat
  respondentIdentity : Nat
  complainantIdentity : Nat
  actorDomesticRelationshipEvidence : DVASection1ThirdPartyActorRelationshipEvidence
  conspiredWithRespondent : Prop
  procuredByRespondent : Prop
  usedByRespondent : Prop
  committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant : Prop
  aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant : Prop

def DVASection1ThirdPartyActorQualifies
    (f : DVASection1ThirdPartyActorFacts) : Prop :=
  DVASection1ThirdPartyActorOutsiderEvidenceQualifies
    f.actorDomesticRelationshipEvidence f.complainantIdentity f.actorIdentity ∧
    (f.conspiredWithRespondent ∨ f.procuredByRespondent ∨ f.usedByRespondent) ∧
    (f.committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant ∨
      f.aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant)

structure DVASection1RespondentFacts where
  respondentIdentity : Nat
  complainantIdentity : Nat
  domesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence
  respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant : Prop
  respondentUsedOrAllegedlyUsedThirdPartyActor : Prop
  thirdPartyActorEvidence : Option DVASection1ThirdPartyActorFacts

def DVASection1RespondentDomesticRelationshipLinked
    (f : DVASection1RespondentFacts) : Prop :=
  f.domesticRelationshipEvidence.complainantIdentity = f.complainantIdentity ∧
    f.domesticRelationshipEvidence.respondentIdentity = f.respondentIdentity ∧
    DVASection1DomesticRelationshipEstablished f.domesticRelationshipEvidence

def DVASection1RespondentThirdPartyRouteQualifies
    (f : DVASection1RespondentFacts) : Prop :=
  f.respondentUsedOrAllegedlyUsedThirdPartyActor ∧
    ∃ actor, f.thirdPartyActorEvidence = some actor ∧
      actor.respondentIdentity = f.respondentIdentity ∧
      actor.complainantIdentity = f.complainantIdentity ∧
      DVASection1ThirdPartyActorQualifies actor

def DVASection1RespondentQualifies
    (f : DVASection1RespondentFacts) : Prop :=
  DVASection1RespondentDomesticRelationshipLinked f ∧
    (f.respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant ∨
      DVASection1RespondentThirdPartyRouteQualifies f)

inductive DVASection1RespondentAttribution
  | respondent
  | thirdPartyActorUsedByRespondent (facts : DVASection1ThirdPartyActorFacts)

def DVASection1RespondentAttributionQualifies
    (respondentIdentity complainantIdentity actorIdentity : Nat) :
    DVASection1RespondentAttribution → Prop
  | .respondent => actorIdentity = respondentIdentity
  | .thirdPartyActorUsedByRespondent facts =>
      facts.actorIdentity = actorIdentity ∧
        facts.respondentIdentity = respondentIdentity ∧
        facts.complainantIdentity = complainantIdentity ∧
        DVASection1ThirdPartyActorQualifies facts

theorem dva_s1_third_party_actor_requires_absence_of_all_six_relationship_routes
    (f : DVASection1ThirdPartyActorFacts)
    (h : DVASection1ThirdPartyActorQualifies f) :
    DVASection1ThirdPartyActorOutsiderEvidenceQualifies
      f.actorDomesticRelationshipEvidence f.complainantIdentity f.actorIdentity :=
  h.1

theorem dva_s1_third_party_actor_outsider_evidence_requires_all_six_identity_bound_routes
    (evidence : DVASection1ThirdPartyActorRelationshipEvidence)
    (complainant actor : Nat)
    (h : DVASection1ThirdPartyActorOutsiderEvidenceQualifies evidence complainant actor) :
    DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.married complainant actor
        DVASection1DomesticRelationshipRoute.marriedUnderLawCustomOrReligion ∧
      DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.cohabiting complainant actor
        DVASection1DomesticRelationshipRoute.cohabitingInNatureOfMarriage ∧
      DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.parental complainant actor
        DVASection1DomesticRelationshipRoute.parentOrParentalResponsibility ∧
      DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.family complainant actor
        DVASection1DomesticRelationshipRoute.familyConsanguinityAffinityOrAdoption ∧
      DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.intimate complainant actor
        DVASection1DomesticRelationshipRoute.engagedDatingCustomaryOrActualOrPerceivedIntimate ∧
      DVASection1ThirdPartyActorRelationshipRouteAbsent evidence.close complainant actor
        DVASection1DomesticRelationshipRoute.closeRelationshipAndSharedResidence :=
  h

theorem dva_s1_third_party_actor_requires_respondent_nexus
    (f : DVASection1ThirdPartyActorFacts)
    (h : DVASection1ThirdPartyActorQualifies f) :
    f.conspiredWithRespondent ∨ f.procuredByRespondent ∨ f.usedByRespondent :=
  h.2.1

theorem dva_s1_third_party_actor_requires_participation_or_aiding
    (f : DVASection1ThirdPartyActorFacts)
    (h : DVASection1ThirdPartyActorQualifies f) :
    f.committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant ∨
      f.aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant :=
  h.2.2

theorem dva_s1_respondent_requires_domestic_relationship
    (f : DVASection1RespondentFacts)
    (h : DVASection1RespondentQualifies f) :
    DVASection1DomesticRelationshipEstablished f.domesticRelationshipEvidence :=
  h.1.2.2

theorem dva_s1_respondent_requires_direct_act_or_third_party_use
    (f : DVASection1RespondentFacts)
    (h : DVASection1RespondentQualifies f) :
    f.respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant ∨
      DVASection1RespondentThirdPartyRouteQualifies f :=
  h.2

private def noRelationshipEvidence (complainant actor : Nat) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor

private def familyRelationshipEvidence (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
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

private def respondentNoRelationshipEvidence (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .marriedUnderLawCustomOrReligion
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := False
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def thirdPartyActorEvidenceWithRelationshipRoute
    (complainant actor : Nat)
    (route : DVASection1DomesticRelationshipRoute) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  let routeEvidence : DVASection1DomesticRelationshipEvidence :=
    { complainantIdentity := complainant
      respondentIdentity := actor
      route := route
      marriedUnderLawCustomOrReligion :=
        route = .marriedUnderLawCustomOrReligion
      cohabitedInNatureOfMarriage :=
        route = .cohabitingInNatureOfMarriage
      parentOrHadParentalResponsibility :=
        route = .parentOrParentalResponsibility
      familyRelatedByConsanguinityAffinityOrAdoption :=
        route = .familyConsanguinityAffinityOrAdoption
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship :=
        route = .engagedDatingCustomaryOrActualOrPerceivedIntimate
      closeRelationshipAssessment :=
        if route = .closeRelationshipAndSharedResidence then
          some {
            complainantIdentity := complainant
            respondentIdentity := actor
            evidenceForCriterion := fun _ => True
            criteriaConsidered := [.degreeOfTrust]
            courtDeterminesCloseRelationship := True }
        else none
      sharedOrFormerlySharedResidence :=
        route = .closeRelationshipAndSharedResidence }
  let base := DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor
  match route with
  | .marriedUnderLawCustomOrReligion => { base with married := routeEvidence }
  | .cohabitingInNatureOfMarriage => { base with cohabiting := routeEvidence }
  | .parentOrParentalResponsibility => { base with parental := routeEvidence }
  | .familyConsanguinityAffinityOrAdoption => { base with family := routeEvidence }
  | .engagedDatingCustomaryOrActualOrPerceivedIntimate =>
      { base with intimate := routeEvidence }
  | .closeRelationshipAndSharedResidence => { base with close := routeEvidence }

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1DomesticRelationshipEstablished]

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
      conspiredWithRespondent := False
      procuredByRespondent := True
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := True } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
      conspiredWithRespondent := False
      procuredByRespondent := False
      usedByRespondent := True
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := thirdPartyActorEvidenceWithRelationshipRoute 20 30 .familyConsanguinityAffinityOrAdoption
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .marriedUnderLawCustomOrReligion
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .cohabitingInNatureOfMarriage
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .parentOrParentalResponsibility
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .familyConsanguinityAffinityOrAdoption
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .engagedDatingCustomaryOrActualOrPerceivedIntimate
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithRelationshipRoute 20 30 .closeRelationshipAndSharedResidence
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithRelationshipRoute,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
      conspiredWithRespondent := False
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := familyRelationshipEvidence 20 10
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      respondentUsedOrAllegedlyUsedThirdPartyActor := False
      thirdPartyActorEvidence := none } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    familyRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished]

example : DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := familyRelationshipEvidence 20 10
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      respondentUsedOrAllegedlyUsedThirdPartyActor := True
      thirdPartyActorEvidence := some {
        actorIdentity := 30
        respondentIdentity := 10
        complainantIdentity := 20
        actorDomesticRelationshipEvidence := noRelationshipEvidence 20 30
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    familyRelationshipEvidence,noRelationshipEvidence,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := respondentNoRelationshipEvidence 20 10
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      respondentUsedOrAllegedlyUsedThirdPartyActor := False
      thirdPartyActorEvidence := none } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    respondentNoRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished]

private def thirdPartyActorEvidenceWithWrongFamilyIdentity
    (complainant actor : Nat) : DVASection1ThirdPartyActorRelationshipEvidence :=
  let base := DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor
  { base with
    family := { base.family with complainantIdentity := complainant + 1 } }

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorDomesticRelationshipEvidence :=
        thirdPartyActorEvidenceWithWrongFamilyIdentity 20 30
      conspiredWithRespondent := False
      procuredByRespondent := False
      usedByRespondent := True
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    thirdPartyActorEvidenceWithWrongFamilyIdentity,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,DVASection1DomesticRelationshipEstablished]

end DomesticViolenceAct
