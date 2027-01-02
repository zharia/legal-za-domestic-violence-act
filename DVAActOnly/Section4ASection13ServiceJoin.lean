import DVAActOnly.Section4A8NoticeService
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 4A(8) and 13(1)(a): notice service continuity

Section 4A(8) requires service of the notice on the station commander and
respondent. Section 13(1)(a) governs service of any document under the Act.
This bridge binds each s 13 ordinary-service record to the same s 4A(8)
notice, recipient and service event. The s 13 service-actor alternatives
remain independently qualified; no same-actor rule is inferred.
-/

structure DVASection4ASection13NoticeServiceFacts where
  noticeFacts : DVASection4A8NoticeServiceFacts
  stationCommanderServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts
  respondentServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection4ASection13NoticeServiceCompliant
    (f : DVASection4ASection13NoticeServiceFacts) : Prop :=
  DVASection4A8NoticeServiceCompliant f.noticeFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.stationCommanderServiceFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.respondentServiceFacts ∧
  f.stationCommanderServiceFacts.serviceFacts.serviceFacts.documentIdentity =
    f.noticeFacts.noticeDocumentIdentity ∧
  f.stationCommanderServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
    f.noticeFacts.stationCommanderServiceRecipientIdentity ∧
  f.stationCommanderServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
    f.noticeFacts.stationCommanderServiceEventIdentity ∧
  f.respondentServiceFacts.serviceFacts.serviceFacts.documentIdentity =
    f.noticeFacts.noticeDocumentIdentity ∧
  f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
    f.noticeFacts.respondentServiceRecipientIdentity ∧
  f.respondentServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
    f.noticeFacts.respondentServiceEventIdentity

theorem dva_s4a_8_notice_service_uses_same_document_recipients_and_events
    (f : DVASection4ASection13NoticeServiceFacts)
    (h : DVASection4ASection13NoticeServiceCompliant f) :
    f.stationCommanderServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.noticeDocumentIdentity ∧
      f.stationCommanderServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.stationCommanderServiceRecipientIdentity ∧
      f.stationCommanderServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
        f.noticeFacts.stationCommanderServiceEventIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.noticeFacts.noticeDocumentIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.noticeFacts.respondentServiceRecipientIdentity ∧
      f.respondentServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
        f.noticeFacts.respondentServiceEventIdentity := by
  exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2⟩

theorem dva_s4a_8_notice_service_retains_qualified_section13_actors
    (f : DVASection4ASection13NoticeServiceFacts)
    (h : DVASection4ASection13NoticeServiceCompliant f) :
    DVASection13AffectedRecipientCompliant
        f.stationCommanderServiceFacts.serviceFacts ∧
      DVASection13AffectedRecipientCompliant
        f.respondentServiceFacts.serviceFacts := by
  exact ⟨h.2.1.1, h.2.2.1.1⟩

theorem dva_s4a_8_notice_service_rejects_wrong_station_commander_event
    (f : DVASection4ASection13NoticeServiceFacts)
    (hWrong :
      f.stationCommanderServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity ≠
        f.noticeFacts.stationCommanderServiceEventIdentity) :
    ¬ DVASection4ASection13NoticeServiceCompliant f := by
  intro h
  exact hWrong (dva_s4a_8_notice_service_uses_same_document_recipients_and_events f h).2.2.1

theorem dva_s4a_8_notice_service_rejects_wrong_respondent_recipient
    (f : DVASection4ASection13NoticeServiceFacts)
    (hWrong :
      f.respondentServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity ≠
        f.noticeFacts.respondentServiceRecipientIdentity) :
    ¬ DVASection4ASection13NoticeServiceCompliant f := by
  intro h
  exact hWrong
    (dva_s4a_8_notice_service_uses_same_document_recipients_and_events f h).2.2.2.2.1

theorem dva_s4a_8_notice_service_rejects_wrong_document
    (f : DVASection4ASection13NoticeServiceFacts)
    (hWrong :
      f.respondentServiceFacts.serviceFacts.serviceFacts.documentIdentity ≠
        f.noticeFacts.noticeDocumentIdentity) :
    ¬ DVASection4ASection13NoticeServiceCompliant f := by
  intro h
  exact hWrong
    (dva_s4a_8_notice_service_uses_same_document_recipients_and_events f h).2.2.2.1

end DomesticViolenceAct
