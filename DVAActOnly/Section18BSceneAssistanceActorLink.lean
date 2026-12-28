import DVAActOnly.Section18BDirectives
import DVAActOnly.MemberOfSAPS
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 1 peace officer / member of SAPS — section 18B(2)(d) actor link

The s 18B(2)(d) minimum directive topic concerns assistance by a member of
SAPS or a peace officer. This bridge keeps the two statutory actor routes
distinct and requires the selected actor's identity to match the relevant
DVA section 1 qualification. The Criminal Procedure Act and Police Service
Act definitions remain opaque.
-/

inductive DVASection18BSceneAssistanceActorRoute
  | memberOfSAPS
  | peaceOfficer
  deriving DecidableEq, Repr

structure DVASection18BSceneAssistanceActorLinkFacts where
  directiveContentFacts : DVASection18BDirectiveContentFacts
  actorIdentity : Nat
  actorRoute : DVASection18BSceneAssistanceActorRoute
  memberOfSAPSFact : Option DVASection1MemberOfSAPSFact
  peaceOfficerFact : Option DVASection1PeaceOfficerFacts

def DVASection18BSceneAssistanceActorLinked
    (f : DVASection18BSceneAssistanceActorLinkFacts) : Prop :=
  DVASection18BSubsection2Compliant f.directiveContentFacts ∧
  match f.actorRoute with
  | .memberOfSAPS =>
      ∃ memberFacts,
        f.memberOfSAPSFact = some memberFacts ∧
        memberFacts.personIdentity = f.actorIdentity ∧
        DVASection1MemberOfSAPSQualifies memberFacts
  | .peaceOfficer =>
      ∃ peaceOfficerFacts,
        f.peaceOfficerFact = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts

theorem dva_s18b_2_d_scene_assistance_actor_uses_DVA_saps_member_route
    (f : DVASection18BSceneAssistanceActorLinkFacts)
    (h : DVASection18BSceneAssistanceActorLinked f)
    (hRoute : f.actorRoute = .memberOfSAPS) :
    ∃ memberFacts,
      f.memberOfSAPSFact = some memberFacts ∧
      memberFacts.personIdentity = f.actorIdentity ∧
      DVASection1MemberOfSAPSQualifies memberFacts := by
  simpa [hRoute] using h.2

theorem dva_s18b_2_d_scene_assistance_actor_uses_DVA_peace_officer_route
    (f : DVASection18BSceneAssistanceActorLinkFacts)
    (h : DVASection18BSceneAssistanceActorLinked f)
    (hRoute : f.actorRoute = .peaceOfficer) :
    ∃ peaceOfficerFacts,
      f.peaceOfficerFact = some peaceOfficerFacts ∧
      peaceOfficerFacts.personIdentity = f.actorIdentity ∧
      DVASection1PeaceOfficerQualifies peaceOfficerFacts := by
  simpa [hRoute] using h.2

private def s18bSceneAssistanceTopicFacts :
    DVASection18BDirectiveContentFacts :=
  { requiredTopicProvided := fun _ => True }

private def s18bSAPSSceneAssistance :
    DVASection18BSceneAssistanceActorLinkFacts :=
  { directiveContentFacts := s18bSceneAssistanceTopicFacts
    actorIdentity := 301
    actorRoute := .memberOfSAPS
    memberOfSAPSFact := some {
      personIdentity := 301
      qualifiesAsMemberUnderReferencedDefinition := True }
    peaceOfficerFact := none }

private def s18bPeaceOfficerSceneAssistance :
    DVASection18BSceneAssistanceActorLinkFacts :=
  { directiveContentFacts := s18bSceneAssistanceTopicFacts
    actorIdentity := 302
    actorRoute := .peaceOfficer
    memberOfSAPSFact := none
    peaceOfficerFact := some {
      personIdentity := 302
      qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }

example : DVASection18BSceneAssistanceActorLinked
    s18bSAPSSceneAssistance := by
  simp [DVASection18BSceneAssistanceActorLinked,
    DVASection18BSubsection2Compliant,
    DVASection1MemberOfSAPSQualifies,
    s18bSAPSSceneAssistance,s18bSceneAssistanceTopicFacts]

example : DVASection18BSceneAssistanceActorLinked
    s18bPeaceOfficerSceneAssistance := by
  simp [DVASection18BSceneAssistanceActorLinked,
    DVASection18BSubsection2Compliant,
    DVASection1PeaceOfficerQualifies,
    s18bPeaceOfficerSceneAssistance,s18bSceneAssistanceTopicFacts]

example : ¬ DVASection18BSceneAssistanceActorLinked
    { s18bSAPSSceneAssistance with
      memberOfSAPSFact := some {
        personIdentity := 999
        qualifiesAsMemberUnderReferencedDefinition := True } } := by
  simp [DVASection18BSceneAssistanceActorLinked,
    DVASection18BSubsection2Compliant,
    DVASection1MemberOfSAPSQualifies,
    s18bSAPSSceneAssistance,s18bSceneAssistanceTopicFacts]

example : ¬ DVASection18BSceneAssistanceActorLinked
    { s18bPeaceOfficerSceneAssistance with
      peaceOfficerFact := some {
        personIdentity := 999
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } := by
  simp [DVASection18BSceneAssistanceActorLinked,
    DVASection18BSubsection2Compliant,
    DVASection1PeaceOfficerQualifies,
    s18bPeaceOfficerSceneAssistance,s18bSceneAssistanceTopicFacts]

example : ¬ DVASection18BSceneAssistanceActorLinked
    { s18bPeaceOfficerSceneAssistance with
      peaceOfficerFact := some {
        personIdentity := 302
        qualifiesAsPeaceOfficerUnderReferencedSection1 := False } } := by
  simp [DVASection18BSceneAssistanceActorLinked,
    DVASection18BSubsection2Compliant,
    DVASection1PeaceOfficerQualifies,
    s18bPeaceOfficerSceneAssistance,s18bSceneAssistanceTopicFacts]

end DomesticViolenceAct
