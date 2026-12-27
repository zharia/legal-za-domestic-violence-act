import DVAActOnly.Relationships

namespace DomesticViolenceAct

/-!
# DVA section 1: respondent and third-party actor definitions

Both definitions are formalised only from the DVA's own section 1 wording.
No external law is imported. A third-party actor's relationship status,
respondent nexus and participation/assistance route remain distinct conditions.
-/

structure DVASection1ThirdPartyActorFacts where
  actorIdentity : Nat
  respondentIdentity : Nat
  complainantIdentity : Nat
  notOrHasNotBeenInDomesticRelationshipWithComplainant : Prop
  conspiredWithRespondent : Prop
  procuredByRespondent : Prop
  usedByRespondent : Prop
  committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant : Prop
  aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant : Prop

def DVASection1ThirdPartyActorQualifies
    (f : DVASection1ThirdPartyActorFacts) : Prop :=
  f.notOrHasNotBeenInDomesticRelationshipWithComplainant ∧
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
      actor.actorIdentity ≠ f.respondentIdentity ∧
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

theorem dva_s1_third_party_actor_requires_nonrelationship
    (f : DVASection1ThirdPartyActorFacts)
    (h : DVASection1ThirdPartyActorQualifies f) :
    f.notOrHasNotBeenInDomesticRelationshipWithComplainant :=
  h.1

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

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := True
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := True
      conspiredWithRespondent := False
      procuredByRespondent := True
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := True } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := True
      conspiredWithRespondent := False
      procuredByRespondent := False
      usedByRespondent := True
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := False
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := True
      conspiredWithRespondent := False
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : ¬ DVASection1ThirdPartyActorQualifies
    { actorIdentity := 30
      respondentIdentity := 10
      complainantIdentity := 20
      notOrHasNotBeenInDomesticRelationshipWithComplainant := True
      conspiredWithRespondent := True
      procuredByRespondent := False
      usedByRespondent := False
      committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } := by
  simp [DVASection1ThirdPartyActorQualifies]

example : DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      respondentUsedOrAllegedlyUsedThirdPartyActor := False
      thirdPartyActorEvidence := none } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

example : DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := True
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
      respondentUsedOrAllegedlyUsedThirdPartyActor := True
      thirdPartyActorEvidence := some {
        actorIdentity := 30
        respondentIdentity := 10
        complainantIdentity := 20
        notOrHasNotBeenInDomesticRelationshipWithComplainant := True
        conspiredWithRespondent := False
        procuredByRespondent := False
        usedByRespondent := True
        committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False } } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1RespondentQualifies
    { respondentIdentity := 10
      complainantIdentity := 20
      domesticRelationshipEvidence := {
        complainantIdentity := 20
        respondentIdentity := 10
        route := .familyConsanguinityAffinityOrAdoption
        marriedUnderLawCustomOrReligion := False
        cohabitedInNatureOfMarriage := False
        parentOrHadParentalResponsibility := False
        familyRelatedByConsanguinityAffinityOrAdoption := False
        engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
        closeRelationshipAssessment := none
        sharedOrFormerlySharedResidence := False }
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      respondentUsedOrAllegedlyUsedThirdPartyActor := False
      thirdPartyActorEvidence := none } := by
  simp [DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished]

end DomesticViolenceAct
