import DVAActOnly.RespondentAttribution

namespace DomesticViolenceAct

/-!
# DVA section 1(2)(a)–(b): third-party harassment remedy and concurrent application

Only the DVA's own preservation and concurrent-application rules are modelled.
The Protection from Harassment Act classification and remedy remain opaque;
no provision of that Act is imported or formalised.
-/

structure DVASection1ThirdPartyHarassmentReliefFacts where
  actorFacts : DVASection1ThirdPartyActorFacts
  complainantIdentity : Nat
  actorIdentity : Nat
  /-- Section 1(2)(a) says the third-party actor "committed an act". This is
  stricter than the section 1(1) definition's "committed or allegedly
  committed" alternative and is therefore kept as a separate fact. -/
  actorActuallyCommittedActAgainstComplainant : Prop
  /-- DVA's counterfactual: if this act were committed by a respondent, it
  would amount to domestic violence against this complainant. -/
  WouldAmountToDVAWhenCommittedByRespondent : Prop
  /-- Opaque qualification under the external Act named by DVA s 1(2)(a).
  No external Act content is imported. -/
  constitutesHarassmentUnderReferencedAct : Prop

def DVASection1ThirdPartyHarassmentReliefQualifies
    (f : DVASection1ThirdPartyHarassmentReliefFacts) : Prop :=
  f.actorFacts.actorIdentity = f.actorIdentity ∧
    f.actorFacts.complainantIdentity = f.complainantIdentity ∧
    DVASection1ThirdPartyActorQualifies f.actorFacts ∧
    f.actorActuallyCommittedActAgainstComplainant ∧
    f.WouldAmountToDVAWhenCommittedByRespondent ∧
    f.constitutesHarassmentUnderReferencedAct

/-- The DVA's s 1(2)(a) consequence is non-preclusion of an application for
external relief, not a grant or determination of that external relief. -/
inductive DVASection1PHAApplicationNotPrecluded
    (f : DVASection1ThirdPartyHarassmentReliefFacts) : Prop
  | underSection1Subsection2ParagraphA
      (h : DVASection1ThirdPartyHarassmentReliefQualifies f) :
      DVASection1PHAApplicationNotPrecluded f

theorem dva_s1_2_a_requires_actual_actor_commission
    (f : DVASection1ThirdPartyHarassmentReliefFacts)
    (h : DVASection1ThirdPartyHarassmentReliefQualifies f) :
    f.actorActuallyCommittedActAgainstComplainant :=
  h.2.2.2.1

theorem dva_s1_2_a_requires_DVA_counterfactual
    (f : DVASection1ThirdPartyHarassmentReliefFacts)
    (h : DVASection1ThirdPartyHarassmentReliefQualifies f) :
    f.WouldAmountToDVAWhenCommittedByRespondent :=
  h.2.2.2.2.1

theorem dva_s1_2_a_external_harassment_qualification_remains_explicit
    (f : DVASection1ThirdPartyHarassmentReliefFacts)
    (h : DVASection1ThirdPartyHarassmentReliefQualifies f) :
    f.constitutesHarassmentUnderReferencedAct :=
  h.2.2.2.2.2

theorem dva_s1_2_a_yields_non_preclusion
    (f : DVASection1ThirdPartyHarassmentReliefFacts)
    (h : DVASection1ThirdPartyHarassmentReliefQualifies f) :
    DVASection1PHAApplicationNotPrecluded f :=
  .underSection1Subsection2ParagraphA h

structure DVASection1ConcurrentThirdPartyApplicationFacts where
  paragraphARelief : DVASection1ThirdPartyHarassmentReliefFacts
  complainantIdentity : Nat
  actorIdentity : Nat
  section4ProtectionOrderApplicationMade : Prop
  paragraphAReliefApplicationMade : Prop
  applicationsMadeSimultaneously : Prop

def DVASection1ConcurrentThirdPartyApplicationQualifies
    (f : DVASection1ConcurrentThirdPartyApplicationFacts) : Prop :=
  f.paragraphARelief.complainantIdentity = f.complainantIdentity ∧
    f.paragraphARelief.actorIdentity = f.actorIdentity ∧
    DVASection1ThirdPartyHarassmentReliefQualifies f.paragraphARelief ∧
    f.section4ProtectionOrderApplicationMade ∧
    f.paragraphAReliefApplicationMade ∧
    f.applicationsMadeSimultaneously

/-- Section 1(2)(b) permits the complainant to make the paragraph (a) relief
application simultaneously with the DVA section 4 protection-order
application. It does not determine the merits of the external relief. -/
inductive DVASection1ConcurrentThirdPartyApplicationPermitted
    (f : DVASection1ConcurrentThirdPartyApplicationFacts) : Prop
  | underSection1Subsection2ParagraphB
      (h : DVASection1ConcurrentThirdPartyApplicationQualifies f) :
      DVASection1ConcurrentThirdPartyApplicationPermitted f

theorem dva_s1_2_b_requires_section4_application
    (f : DVASection1ConcurrentThirdPartyApplicationFacts)
    (h : DVASection1ConcurrentThirdPartyApplicationQualifies f) :
    f.section4ProtectionOrderApplicationMade :=
  h.2.2.2.1

theorem dva_s1_2_b_requires_paragraph_a_relief_application
    (f : DVASection1ConcurrentThirdPartyApplicationFacts)
    (h : DVASection1ConcurrentThirdPartyApplicationQualifies f) :
    f.paragraphAReliefApplicationMade :=
  h.2.2.2.2.1

theorem dva_s1_2_b_requires_simultaneity
    (f : DVASection1ConcurrentThirdPartyApplicationFacts)
    (h : DVASection1ConcurrentThirdPartyApplicationQualifies f) :
    f.applicationsMadeSimultaneously :=
  h.2.2.2.2.2

theorem dva_s1_2_b_yields_concurrent_application_permission
    (f : DVASection1ConcurrentThirdPartyApplicationFacts)
    (h : DVASection1ConcurrentThirdPartyApplicationQualifies f) :
    DVASection1ConcurrentThirdPartyApplicationPermitted f :=
  .underSection1Subsection2ParagraphB h


private def phaActorRelationship (complainant actor : Nat) :
    DVASection1ThirdPartyActorRelationshipEvidence :=
  DVASection1ThirdPartyActorNoRelationshipEvidence complainant actor

private def phaActor (respondent complainant actor : Nat) :
    DVASection1ThirdPartyActorFacts :=
  { actorIdentity := actor
    respondentIdentity := respondent
    complainantIdentity := complainant
    actorDomesticRelationshipEvidence := phaActorRelationship complainant actor
    conspiredWithRespondent := False
    procuredByRespondent := False
    usedByRespondent := True
    committedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    aidedOrAllegedlyAidedRespondentInActOfDomesticViolenceAgainstComplainant := False }

private def phaReliefFixture (actual counterfactual externalClass : Prop) :
    DVASection1ThirdPartyHarassmentReliefFacts :=
  { actorFacts := phaActor 10 20 30
    complainantIdentity := 20
    actorIdentity := 30
    actorActuallyCommittedActAgainstComplainant := actual
    WouldAmountToDVAWhenCommittedByRespondent := counterfactual
    constitutesHarassmentUnderReferencedAct := externalClass }

example : DVASection1ThirdPartyHarassmentReliefQualifies
    (phaReliefFixture True True True) := by
  simp [DVASection1ThirdPartyHarassmentReliefQualifies,
    phaReliefFixture,phaActor,phaActorRelationship,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ThirdPartyHarassmentReliefQualifies
    (phaReliefFixture False True True) := by
  simp [DVASection1ThirdPartyHarassmentReliefQualifies,phaReliefFixture]

example : ¬ DVASection1ThirdPartyHarassmentReliefQualifies
    (phaReliefFixture True False True) := by
  simp [DVASection1ThirdPartyHarassmentReliefQualifies,phaReliefFixture]

example : ¬ DVASection1ThirdPartyHarassmentReliefQualifies
    (phaReliefFixture True True False) := by
  simp [DVASection1ThirdPartyHarassmentReliefQualifies,phaReliefFixture]

private def concurrentApplicationFixture
    (section4 relief simultaneous : Prop) :
    DVASection1ConcurrentThirdPartyApplicationFacts :=
  { paragraphARelief := phaReliefFixture True True True
    complainantIdentity := 20
    actorIdentity := 30
    section4ProtectionOrderApplicationMade := section4
    paragraphAReliefApplicationMade := relief
    applicationsMadeSimultaneously := simultaneous }

example : DVASection1ConcurrentThirdPartyApplicationQualifies
    (concurrentApplicationFixture True True True) := by
  simp [DVASection1ConcurrentThirdPartyApplicationQualifies,
    concurrentApplicationFixture, DVASection1ThirdPartyHarassmentReliefQualifies,
    phaReliefFixture,phaActor,phaActorRelationship,
    DVASection1ThirdPartyActorQualifies,DVASection1ThirdPartyActorOutsiderEvidenceQualifies,
    DVASection1ThirdPartyActorRelationshipRouteAbsent,
    DVASection1ThirdPartyActorNoRelationshipEvidence,
    thirdPartyActorRelationshipEvidenceForRoute,
    DVASection1CloseRelationshipAssessmentValid,
    DVASection1CloseRelationshipAssessmentValidUnder,
    DVASection1CloseRelationshipCriteriaScopeSatisfied,
    DVASection1CloseRelationshipAssessmentConcernsParties,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection1ConcurrentThirdPartyApplicationQualifies
    (concurrentApplicationFixture True True False) := by
  simp [DVASection1ConcurrentThirdPartyApplicationQualifies,
    concurrentApplicationFixture]

example : ¬ DVASection1ConcurrentThirdPartyApplicationQualifies
    (concurrentApplicationFixture False True True) := by
  simp [DVASection1ConcurrentThirdPartyApplicationQualifies,
    concurrentApplicationFixture]

example : ¬ DVASection1ConcurrentThirdPartyApplicationQualifies
    (concurrentApplicationFixture True False True) := by
  simp [DVASection1ConcurrentThirdPartyApplicationQualifies,
    concurrentApplicationFixture]

end DomesticViolenceAct
