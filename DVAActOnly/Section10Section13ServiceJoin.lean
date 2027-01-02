import DVAActOnly.Section10Variation
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 10(3) and 13(1)(a): service of the varied/set-aside notice

Section 10(3) makes the clerk responsible for causing the prescribed notice
to be served on both parties. Section 13(1)(a) separately governs service of
any document under the Act and identifies the permitted service actors.
The clerk's s 10(3) responsibility is not treated as a requirement that the
clerk personally perform both acts: each s 13 service record independently
retains its DVA-defined actor qualification.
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
        f.noticeFacts.noticeRespondentIdentity))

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
      hRespondentDocument, hRespondentRecipient⟩
  exact ⟨hComplainantDocument, hComplainantRecipient,
    hRespondentDocument, hRespondentRecipient⟩

theorem dva_s10_3_notice_service_retains_section13_actor_qualification
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (h : DVASection10Section13OutcomeNoticeServiceCompliant f)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    DVASection13AffectedRecipientCompliant
        f.complainantServiceFacts.serviceFacts ∧
      DVASection13AffectedRecipientCompliant
        f.respondentServiceFacts.serviceFacts := by
  rcases h with ⟨_, _, _, hTriggeredFacts⟩
  rcases hTriggeredFacts hTriggered with
    ⟨hComplainantService, hRespondentService, _, _, _, _⟩
  exact ⟨hComplainantService.1, hRespondentService.1⟩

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

theorem dva_s10_3_notice_service_rejects_unqualified_s13_service_actor
    (f : DVASection10Section13OutcomeNoticeServiceFacts)
    (hTriggered : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      ¬ DVASection13AffectedRecipientCompliant
        f.respondentServiceFacts.serviceFacts) :
    ¬ DVASection10Section13OutcomeNoticeServiceCompliant f := by
  intro h
  have hActors :=
    dva_s10_3_notice_service_retains_section13_actor_qualification f h hTriggered
  exact hWrong hActors.2

end DomesticViolenceAct
