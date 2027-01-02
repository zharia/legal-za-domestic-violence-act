import DVAActOnly.Section10Variation
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 10(3) and 13(1)(a): service of the varied/set-aside notice

Section 10(3)'s prescribed notice to the complainant and respondent is a
document under the Act. This bridge requires each triggered s 13(1)(a)
ordinary-service record to concern that exact notice and recipient, and to
use the same DVA-defined clerk who is responsible for the s 10(3) notice.
The two recipient services retain independent event identities: the Act
does not require them to be distinct or identical.
-/

structure DVASection10Section13OutcomeNoticeServiceFacts where
  noticeFacts : DVASection10ClerkNoticeIdentityFacts
  prescribedNoticeFacts : DVASection10OutcomeNoticePrescribedLinkFacts
  complainantServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts
  respondentServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection10Section13OutcomeNoticeServiceCompliant
    (f : DVASection10Section13OutcomeNoticeServiceFacts) : Prop :=
  DVASection10ClerkNoticeIdentityCompliant f.noticeFacts ∧
  DVASection10OutcomeNoticePrescribedLinked f.prescribedNoticeFacts ∧
  f.prescribedNoticeFacts.noticeFacts = f.noticeFacts ∧
  (f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside →
    (DVASection13OrdinaryServicePrescribedLinked f.complainantServiceFacts ∧
      DVASection13OrdinaryServicePrescribedLinked f.respondentServiceFacts ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.baseFacts.noticeIdentity ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.noticeComplainantIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.baseFacts.noticeIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.noticeRespondentIdentity ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noticeFacts.baseFacts.clerkIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noticeFacts.baseFacts.clerkIdentity ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noticeFacts.baseFacts.clerkFacts ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noticeFacts.baseFacts.clerkFacts))

theorem dva_s10_3_notice_service_uses_same_notice_and_both_recipients
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (h : DVASection10Section13OutcomeNoticeServiceCompliant f)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    f.complainantServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.baseFacts.noticeIdentity ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.noticeComplainantIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.baseFacts.noticeIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.noticeRespondentIdentity := by
  rcases h with ⟨_, _, _, hTriggeredFacts⟩
  rcases hTriggeredFacts hTriggered with
    ⟨_, _, hComplainantDocument, hComplainantRecipient,
      hRespondentDocument, hRespondentRecipient, _, _, _, _, _, _⟩
  exact ⟨hComplainantDocument, hComplainantRecipient,
    hRespondentDocument, hRespondentRecipient⟩

theorem dva_s10_3_notice_service_uses_same_clerk_actor
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (h : DVASection10Section13OutcomeNoticeServiceCompliant f)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noticeFacts.baseFacts.clerkIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noticeFacts.baseFacts.clerkIdentity ∧
      f.complainantServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noticeFacts.baseFacts.clerkFacts ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noticeFacts.baseFacts.clerkFacts := by
  rcases h with ⟨_, _, _, hTriggeredFacts⟩
  rcases hTriggeredFacts hTriggered with
    ⟨_, _, _, _, _, _, hComplainantRoute, hRespondentRoute,
      hComplainantActor, hRespondentActor, hComplainantClerk, hRespondentClerk⟩
  exact ⟨hComplainantRoute, hRespondentRoute, hComplainantActor,
    hRespondentActor, hComplainantClerk, hRespondentClerk⟩

theorem dva_s10_3_notice_service_rejects_wrong_complainant_document
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      f.complainantServiceFacts.serviceFacts.serviceFacts.documentIdentity ≠
        f.noticeFacts.baseFacts.noticeIdentity) :
    ¬ DVASection10Section13OutcomeNoticeServiceCompliant f := by
  intro h
  have hSame := dva_s10_3_notice_service_uses_same_notice_and_both_recipients
    f h hTriggered
  exact hWrong hSame.1

theorem dva_s10_3_notice_service_rejects_wrong_respondent
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity ≠
        f.noticeFacts.noticeRespondentIdentity) :
    ¬ DVASection10Section13OutcomeNoticeServiceCompliant f := by
  intro h
  have hSame := dva_s10_3_notice_service_uses_same_notice_and_both_recipients
    f h hTriggered
  exact hWrong hSame.2.2.2

theorem dva_s10_3_notice_service_rejects_substituted_clerk
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        f.noticeFacts.baseFacts.clerkIdentity) :
    ¬ DVASection10Section13OutcomeNoticeServiceCompliant f := by
  intro h
  have hSame := dva_s10_3_notice_service_uses_same_clerk_actor f h hTriggered
  exact hWrong hSame.2.2.2.2.1

end DomesticViolenceAct
