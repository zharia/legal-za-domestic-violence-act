import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.ClerkConsumersSections5And6
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “prescribed” → section 5 operational consumers

The twelve current s 5 use-sites are joined to the interim order, directed
service, clerk notification, no-order service, post-service and forwarding
records. Conditional triggers remain conditional; prescribed forms/notices
and procedural contents remain opaque.
-/

/-! ## s 5(2) — prescribed interim-order form -/

structure DVASection5InterimOrderPrescribedLinkFacts where
  orderFacts : DVASection5InterimProtectionOrderFacts
  formEvidence : DVASection1PrescribedUseEvidence

def DVASection5InterimOrderPrescribedLinked
    (f : DVASection5InterimOrderPrescribedLinkFacts) : Prop :=
  DVASection5InterimProtectionOrderCompliant f.orderFacts ∧
  (f.orderFacts.interimProtectionOrderIssued →
    (f.orderFacts.interimProtectionOrderInPrescribedForm ∧
      DVASection1PrescribedUseEvidenceQualifies f.formEvidence
        .section5InterimOrderForm
        f.orderFacts.interimOrderIdentity
        f.orderFacts.interimOrderIdentity))

theorem dva_s5_2_issued_interim_order_requires_prescribed_form
    (f : DVASection5InterimOrderPrescribedLinkFacts)
    (h : DVASection5InterimOrderPrescribedLinked f)
    (hIssued : f.orderFacts.interimProtectionOrderIssued) :
    f.orderFacts.interimProtectionOrderInPrescribedForm ∧
      DVASection1PrescribedQualifies f.formEvidence.prescribedMatter := by
  rcases h.2 hIssued with ⟨hForm,hEvidence⟩
  exact ⟨hForm,hEvidence.2.2.2.2⟩

theorem dva_s5_2_interim_order_rejects_wrong_form_event
    (f : DVASection5InterimOrderPrescribedLinkFacts)
    (hIssued : f.orderFacts.interimProtectionOrderIssued)
    (hWrong : f.formEvidence.eventIdentity ≠ f.orderFacts.interimOrderIdentity) :
    ¬ DVASection5InterimOrderPrescribedLinked f := by
  intro h
  exact hWrong ((h.2 hIssued).2).2.1

/-! ## s 5(3)(a) — service on respondent in prescribed manner -/

structure DVASection5RespondentServicePrescribedLinkFacts where
  serviceFacts : DVASection5And6DirectedServiceFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5RespondentServicePrescribedLinked
    (f : DVASection5RespondentServicePrescribedLinkFacts) : Prop :=
  DVASection5And6DirectedServiceCompliant f.serviceFacts ∧
  DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
    .section5RespondentServiceManner
    f.serviceFacts.serviceEventIdentity
    f.serviceFacts.servedMatterIdentity

theorem dva_s5_3_a_respondent_service_requires_section1_prescribed_manner
    (f : DVASection5RespondentServicePrescribedLinkFacts)
    (h : DVASection5RespondentServicePrescribedLinked f) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter :=
  h.2.2.2.2.2

theorem dva_s5_3_a_service_rejects_wrong_event
    (f : DVASection5RespondentServicePrescribedLinkFacts)
    (hWrong : f.mannerEvidence.eventIdentity ≠ f.serviceFacts.serviceEventIdentity) :
    ¬ DVASection5RespondentServicePrescribedLinked f := by
  intro h
  exact hWrong h.2.2.1

/-! ## s 5(3)(c)(i) — notification form and manner -/

structure DVASection5InterimNotificationPrescribedLinkFacts where
  notificationFacts : DVASection5ClerkInterimOrderNotificationFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5InterimNotificationPrescribedLinked
    (f : DVASection5InterimNotificationPrescribedLinkFacts) : Prop :=
  DVASection5ClerkInterimOrderNotificationSatisfied f.notificationFacts ∧
  (f.notificationFacts.interimOrderIssued →
    (DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section5InterimOrderNotificationForm
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.interimOrderIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section5InterimOrderNotificationManner
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.interimOrderIdentity))

theorem dva_s5_3_c_interim_order_notification_requires_prescribed_form_and_manner
    (f : DVASection5InterimNotificationPrescribedLinkFacts)
    (h : DVASection5InterimNotificationPrescribedLinked f)
    (hIssued : f.notificationFacts.interimOrderIssued) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hIssued with ⟨hForm,hManner⟩
  exact ⟨hForm.2.2.2.2,hManner.2.2.2.2⟩

theorem dva_s5_3_c_notification_rejects_wrong_event
    (f : DVASection5InterimNotificationPrescribedLinkFacts)
    (hIssued : f.notificationFacts.interimOrderIssued)
    (hWrong : f.formEvidence.eventIdentity ≠
      f.notificationFacts.notificationEventIdentity) :
    ¬ DVASection5InterimNotificationPrescribedLinked f := by
  intro h
  exact hWrong ((h.2 hIssued).1).2.1

/-! ## s 5(4)(a) — prescribed show-cause notice and respondent service -/

structure DVASection5NoOrderServicePrescribedLinkFacts where
  /-- Application to which the no-order service record belongs. -/
  applicationIdentity : Nat
  serviceFacts : DVASection5ClerkCauseServiceFacts
  noticeEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5NoOrderServicePrescribedLinked
    (f : DVASection5NoOrderServicePrescribedLinkFacts) : Prop :=
  DVASection5ClerkCauseRespondentServiceSatisfied f.serviceFacts ∧
  (f.serviceFacts.courtDirectedClerkToCauseRespondentService →
    (DVASection1PrescribedUseEvidenceQualifies f.noticeEvidence
      .section5NoOrderShowCauseNotice
      f.serviceFacts.showCauseNoticeIdentity
      f.serviceFacts.showCauseNoticeIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section5NoOrderServiceManner
      f.serviceFacts.serviceEventIdentity
      f.serviceFacts.showCauseNoticeIdentity))

theorem dva_s5_4_a_show_cause_service_requires_prescribed_notice_and_manner
    (f : DVASection5NoOrderServicePrescribedLinkFacts)
    (h : DVASection5NoOrderServicePrescribedLinked f)
    (hDirected : f.serviceFacts.courtDirectedClerkToCauseRespondentService) :
    DVASection1PrescribedQualifies f.noticeEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hDirected with ⟨hNotice,hManner⟩
  exact ⟨hNotice.2.2.2.2,hManner.2.2.2.2⟩

theorem dva_s5_4_a_service_rejects_wrong_show_cause_notice_event
    (f : DVASection5NoOrderServicePrescribedLinkFacts)
    (hDirected : f.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong : f.noticeEvidence.eventIdentity ≠ f.serviceFacts.showCauseNoticeIdentity) :
    ¬ DVASection5NoOrderServicePrescribedLinked f := by
  intro h
  exact hWrong ((h.2 hDirected).1).2.1

/-! ## s 5(4)(b) — no-interim-order notification form and manner -/

structure DVASection5NoOrderNotificationPrescribedLinkFacts where
  notificationFacts : DVASection5ClerkNoInterimOrderNotificationFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5NoOrderNotificationPrescribedLinked
    (f : DVASection5NoOrderNotificationPrescribedLinkFacts) : Prop :=
  DVASection5ClerkNoInterimOrderNotificationSatisfied f.notificationFacts ∧
  (f.notificationFacts.interimOrderNotIssued →
    (DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section5NoOrderNotificationForm
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.applicationIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section5NoOrderNotificationManner
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.applicationIdentity))

theorem dva_s5_4_b_no_order_notification_requires_prescribed_form_and_manner
    (f : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (h : DVASection5NoOrderNotificationPrescribedLinked f)
    (hNoOrder : f.notificationFacts.interimOrderNotIssued) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hNoOrder with ⟨hForm,hManner⟩
  exact ⟨hForm.2.2.2.2,hManner.2.2.2.2⟩

/-! ## s 5(7)(b)–(c) — complainant notification and service -/

structure DVASection5PostRespondentServicePrescribedLinkFacts where
  serviceFacts : DVASection5ClerkPostRespondentServiceFacts
  notificationFormEvidence : DVASection1PrescribedUseEvidence
  notificationMannerEvidence : DVASection1PrescribedUseEvidence
  complainantServiceMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5PostRespondentServicePrescribedLinked
    (f : DVASection5PostRespondentServicePrescribedLinkFacts) : Prop :=
  DVASection5ClerkPostRespondentServiceSatisfied f.serviceFacts ∧
  (f.serviceFacts.respondentServedOrReturnReceived →
    (f.serviceFacts.notificationInPrescribedFormAndManner ∧
    DVASection1PrescribedUseEvidenceQualifies f.notificationFormEvidence
      .section5PostRespondentNotificationForm
      f.serviceFacts.notificationEventIdentity
      f.serviceFacts.interimOrderIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.notificationMannerEvidence
      .section5PostRespondentNotificationManner
      f.serviceFacts.notificationEventIdentity
      f.serviceFacts.interimOrderIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.complainantServiceMannerEvidence
      .section5ComplainantServiceManner
      f.serviceFacts.serviceEventIdentity
      f.serviceFacts.interimOrderIdentity))

theorem dva_s5_7_b_c_post_service_requires_prescribed_notification_and_service
    (f : DVASection5PostRespondentServicePrescribedLinkFacts)
    (h : DVASection5PostRespondentServicePrescribedLinked f)
    (hTriggered : f.serviceFacts.respondentServedOrReturnReceived) :
    DVASection1PrescribedQualifies f.notificationFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.notificationMannerEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.complainantServiceMannerEvidence.prescribedMatter := by
  rcases h.2 hTriggered with ⟨_,hForm,hManner,hService⟩
  exact ⟨hForm.2.2.2.2,hManner.2.2.2.2,hService.2.2.2.2⟩

theorem dva_s5_7_b_post_service_rejects_unprescribed_notification
    (f : DVASection5PostRespondentServicePrescribedLinkFacts)
    (hTriggered : f.serviceFacts.respondentServedOrReturnReceived)
    (hNotPrescribed : ¬ f.serviceFacts.notificationInPrescribedFormAndManner) :
    ¬ DVASection5PostRespondentServicePrescribedLinked f := by
  intro h
  exact hNotPrescribed (h.2 hTriggered).1

theorem dva_s5_7_b_c_post_service_rejects_wrong_notification_event
    (f : DVASection5PostRespondentServicePrescribedLinkFacts)
    (hTriggered : f.serviceFacts.respondentServedOrReturnReceived)
    (hWrong : f.notificationFormEvidence.eventIdentity ≠
      f.serviceFacts.notificationEventIdentity) :
    ¬ DVASection5PostRespondentServicePrescribedLinked f := by
  intro h
  rcases h.2 hTriggered with ⟨_, hForm, _, _⟩
  exact hWrong hForm.2.1

/-! ## s 5(8)(b) — forwarding to the complainant's chosen police station -/

structure DVASection5ForwardCopiesPrescribedLinkFacts where
  forwardingFacts : DVASection5ClerkForwardCopiesFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection5ForwardCopiesPrescribedLinked
    (f : DVASection5ForwardCopiesPrescribedLinkFacts) : Prop :=
  DVASection5ClerkForwardCopiesSatisfied f.forwardingFacts ∧
  (f.forwardingFacts.complainantServedOrReturnReceived →
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section5PoliceStationForwardingManner
      f.forwardingFacts.forwardingEventIdentity
      f.forwardingFacts.interimOrderIdentity)

theorem dva_s5_8_b_forwarding_requires_section1_prescribed_manner
    (f : DVASection5ForwardCopiesPrescribedLinkFacts)
    (h : DVASection5ForwardCopiesPrescribedLinked f)
    (hTriggered : f.forwardingFacts.complainantServedOrReturnReceived) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hTriggered with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

end DomesticViolenceAct
