import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# DVA section 1(2)(c): personal attribution of a third-party actor's act

This provision states that a respondent who uses a third-party actor to commit
an act of domestic violence against a complainant is, for DVA purposes,
regarded as having committed that act personally. The model keeps this
deeming rule distinct from the section 1(1) definitions of "respondent" and
"third party actor", and requires the same respondent, complainant and actor
throughout.
-/

structure DVASection1ThirdPartyDeemingFacts where
  respondentFacts : DVASection1RespondentFacts
  actorFacts : DVASection1ThirdPartyActorFacts
  respondentIdentity : Nat
  complainantIdentity : Nat
  actorIdentity : Nat

def DVASection1ThirdPartyDeemingQualifies
    (f : DVASection1ThirdPartyDeemingFacts) : Prop :=
  f.respondentFacts.respondentIdentity = f.respondentIdentity ∧
    f.respondentFacts.complainantIdentity = f.complainantIdentity ∧
    f.respondentFacts.thirdPartyActorEvidence = some f.actorFacts ∧
    f.actorFacts.respondentIdentity = f.respondentIdentity ∧
    f.actorFacts.complainantIdentity = f.complainantIdentity ∧
    f.actorFacts.actorIdentity = f.actorIdentity ∧
    DVASection1RespondentQualifies f.respondentFacts ∧
    f.actorFacts.usedByRespondent ∧
    DVASection1ThirdPartyActorQualifies f.actorFacts

/-- The statutory consequence in s 1(2)(c) is a distinct attribution
proposition, not merely the actor's underlying conduct predicate. -/
inductive DVASection1RespondentPersonalAttribution
    (f : DVASection1ThirdPartyDeemingFacts) : Prop
  | bySection1Subsection2ParagraphC
      (h : DVASection1ThirdPartyDeemingQualifies f) :
      DVASection1RespondentPersonalAttribution f

def DVASection1RespondentPersonallyDeemedToHaveCommitted
    (f : DVASection1ThirdPartyDeemingFacts) : Prop :=
  DVASection1RespondentPersonalAttribution f

theorem dva_s1_2_c_deeming_requires_respondent_identity
    (f : DVASection1ThirdPartyDeemingFacts)
    (h : DVASection1ThirdPartyDeemingQualifies f) :
    f.respondentFacts.respondentIdentity = f.respondentIdentity :=
  h.1

theorem dva_s1_2_c_deeming_requires_same_complainant
    (f : DVASection1ThirdPartyDeemingFacts)
    (h : DVASection1ThirdPartyDeemingQualifies f) :
    f.respondentFacts.complainantIdentity = f.complainantIdentity :=
  h.2.1

theorem dva_s1_2_c_deeming_requires_actor_used_by_respondent
    (f : DVASection1ThirdPartyDeemingFacts)
    (h : DVASection1ThirdPartyDeemingQualifies f) :
    f.actorFacts.usedByRespondent := by
  exact h.2.2.2.2.2.2.2.1

theorem dva_s1_2_c_deeming_yields_personal_attribution
    (f : DVASection1ThirdPartyDeemingFacts)
    (h : DVASection1ThirdPartyDeemingQualifies f) :
    DVASection1RespondentPersonallyDeemedToHaveCommitted f :=
  .bySection1Subsection2ParagraphC h

private def s12cActorEvidence (complainant actor : Nat) :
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

private def s12cRespondentRelationship (complainant respondent : Nat) :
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

private def s12cActor (respondent complainant actor : Nat) :
    DVASection1ThirdPartyActorFacts :=
  { actorIdentity := actor
    respondentIdentity := respondent
    complainantIdentity := complainant
    actorDomesticRelationshipEvidence := s12cActorEvidence complainant actor
    conspiredWithRespondent := False
    procuredByRespondent := False
    usedByRespondent := True
    committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }

private def s12cRespondent (respondent complainant actor : Nat) :
    DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence := s12cRespondentRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := False
    respondentUsedOrAllegedlyUsedThirdPartyActor := True
    thirdPartyActorEvidence := some (s12cActor respondent complainant actor) }

example : DVASection1ThirdPartyDeemingQualifies
    { respondentFacts := s12cRespondent 10 20 30
      actorFacts := s12cActor 10 20 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 30 } := by
  simp [DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    s12cRespondent,s12cActor,s12cActorEvidence,s12cRespondentRelationship,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyDeemingQualifies
    { respondentFacts := s12cRespondent 10 20 30
      actorFacts := s12cActor 10 20 30
      respondentIdentity := 11
      complainantIdentity := 20
      actorIdentity := 30 } := by
  simp [DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    s12cRespondent,s12cActor,s12cActorEvidence,s12cRespondentRelationship,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyDeemingQualifies
    { respondentFacts := s12cRespondent 10 20 30
      actorFacts := s12cActor 10 20 30
      respondentIdentity := 10
      complainantIdentity := 21
      actorIdentity := 30 } := by
  simp [DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    s12cRespondent,s12cActor,s12cActorEvidence,s12cRespondentRelationship,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyDeemingQualifies
    { respondentFacts := s12cRespondent 10 20 30
      actorFacts := s12cActor 10 20 30
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 31 } := by
  simp [DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    s12cRespondent,s12cActor,s12cActorEvidence,s12cRespondentRelationship,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyDeemingQualifies
    { respondentFacts := s12cRespondent 10 20 30
      actorFacts := { (s12cActor 10 20 30) with usedByRespondent := False }
      respondentIdentity := 10
      complainantIdentity := 20
      actorIdentity := 30 } := by
  simp [DVASection1ThirdPartyDeemingQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1RespondentThirdPartyRouteQualifies,
    DVASection1ThirdPartyActorQualifies,
    s12cRespondent,s12cActor,s12cActorEvidence,s12cRespondentRelationship,
    DVASection1DomesticRelationshipEstablished]

end DomesticViolenceAct
