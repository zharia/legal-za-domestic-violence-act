import DVAActOnly.Section5CaptureLifecycle
import DVAActOnly.Section13SharedResidenceEndToEnd
import DVAActOnly.Section13AlternativeServiceExecution
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# Section 13 shared-residence service joined to the section 5 order routes

The s 13 document groups include both s 5 and s 6 documents. This module
binds the section 5 interim-order and no-interim-order branches to their
respective s 5 service/capture lifecycles, preserving the same document,
service event, actor and affected party.
-/

structure DVASection13Section5InterimOrderLifecycleFacts where
  lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts
  notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts
  respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts
  effectFacts : DVASection5InterimOrderEffectFacts
  postRespondentServiceFacts : DVASection5PostRespondentServicePrescribedLinkFacts
  section13ServiceFacts : DVASection13SharedResidenceEndToEndFacts

def DVASection13Section5InterimOrderLifecycleCompliant
    (f : DVASection13Section5InterimOrderLifecycleFacts) : Prop :=
  DVASection5InterimOrderFullPrescribedLifecycleCompliant
    f.lifecycleFacts f.orderPrescribedLinkFacts f.notificationPrescribedLinkFacts
    f.respondentServicePrescribedLinkFacts f.effectFacts ∧
  DVASection5PostRespondentServicePrescribedLinked f.postRespondentServiceFacts ∧
  f.postRespondentServiceFacts.serviceFacts.interimOrderIdentity =
    f.lifecycleFacts.orderIdentity ∧
  DVASection13SharedResidenceEndToEndCompliant f.section13ServiceFacts ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection =
    .section5InterimOrder ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.complainantIdentity =
    f.lifecycleFacts.orderFacts.applicationComplainantIdentity ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.respondentIdentity =
    f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
  (match f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup with
   | .documentsUnderSection5_3aOr5_4Or6_5a =>
       (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
          f.lifecycleFacts.orderIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
          f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceEventIdentity =
          f.respondentServicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceActorFacts.actorIdentity =
          f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.actorIdentity)
   | .documentsUnderSection5_7cOr6_5b =>
       (f.postRespondentServiceFacts.serviceFacts.respondentServedOrReturnReceived ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
          f.lifecycleFacts.orderIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
          f.lifecycleFacts.orderFacts.applicationComplainantIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceEventIdentity =
          f.postRespondentServiceFacts.serviceFacts.serviceEventIdentity ∧
        f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceActorFacts.actorIdentity =
          f.postRespondentServiceFacts.serviceFacts.clerkIdentity))

theorem dva_s13_s5_interim_join_requires_same_order_and_parties
    (f : DVASection13Section5InterimOrderLifecycleFacts)
    (h : DVASection13Section5InterimOrderLifecycleCompliant f) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection =
      .section5InterimOrder ∧
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.complainantIdentity =
      f.lifecycleFacts.orderFacts.applicationComplainantIdentity ∧
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.respondentIdentity =
      f.lifecycleFacts.orderFacts.applicationRespondentIdentity := by
  rcases h with ⟨_,_,_,_,hSource,hComplainant,hRespondent,_⟩
  exact ⟨hSource,hComplainant,hRespondent⟩

theorem dva_s13_s5_interim_join_rejects_wrong_order_document
    (f : DVASection13Section5InterimOrderLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.lifecycleFacts.orderIdentity) :
    ¬ DVASection13Section5InterimOrderLifecycleCompliant f := by
  intro h
  have hRoute := h.2.2.2.2.2.2.2
  simp [hGroup] at hRoute
  exact hWrong hRoute.1

structure DVASection13Section5NoOrderLifecycleFacts where
  lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts
  servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts
  notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts
  section13ServiceFacts : DVASection13SharedResidenceEndToEndFacts

def DVASection13Section5NoOrderLifecycleCompliant
    (f : DVASection13Section5NoOrderLifecycleFacts) : Prop :=
  DVASection5NoOrderPrescribedReturnLifecycleCompliant
    f.lifecycleFacts f.servicePrescribedLinkFacts f.notificationPrescribedLinkFacts ∧
  DVASection13SharedResidenceEndToEndCompliant f.section13ServiceFacts ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection =
    .section5NoInterimOrder ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
    .documentsUnderSection5_3aOr5_4Or6_5a ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.complainantIdentity =
    f.lifecycleFacts.applicationFacts.applicantIdentity ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.respondentIdentity =
    DVASection1ComplainantPrimaryRespondentIdentity
      f.lifecycleFacts.applicationFacts.complainantEvidence ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceEventIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
    DVASection1ComplainantPrimaryRespondentIdentity
      f.lifecycleFacts.applicationFacts.complainantEvidence ∧
  f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.serviceActorFacts.actorIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.clerkIdentity

theorem dva_s13_s5_no_order_join_requires_show_cause_notice_and_same_respondent
    (f : DVASection13Section5NoOrderLifecycleFacts)
    (h : DVASection13Section5NoOrderLifecycleCompliant f) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
      f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
      DVASection1ComplainantPrimaryRespondentIdentity
        f.lifecycleFacts.applicationFacts.complainantEvidence := by
  rcases h with ⟨_,_,_,_,_,_,hDocument,hEvent,hRecipient,_⟩
  exact ⟨hDocument,hRecipient⟩

theorem dva_s13_s5_no_order_join_rejects_wrong_show_cause_notice
    (f : DVASection13Section5NoOrderLifecycleFacts)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity) :
    ¬ DVASection13Section5NoOrderLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2.1



/-! ## U-229 — s 13(1)(c) alternative service of a section 5 interim order

The s 5(2)/(3) interim-order capture/notification lifecycle is the source of
the actual interim-order identity and both application-party identities.
This composition binds an effected s 13(1)(c) alternative service and its
prescribed-use record to that same order and one of those parties.
-/

structure DVASection13Section5InterimAlternativeServiceLifecycleFacts where
  section5LifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  alternativeServiceExecutionFacts : DVASection13AlternativeServiceExecutionFacts
  prescribedAlternativeServiceFacts : DVASection13AlternativeServicePrescribedLinkFacts

def DVASection13Section5InterimAlternativeServiceLifecycleCompliant
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts) : Prop :=
  DVASection5InterimOrderCaptureNotificationLinked f.section5LifecycleFacts ∧
  DVASection13AlternativeServiceExecutionCompliant f.alternativeServiceExecutionFacts ∧
  DVASection13AlternativeServicePrescribedLinked f.prescribedAlternativeServiceFacts ∧
  f.prescribedAlternativeServiceFacts.executionFacts =
    f.alternativeServiceExecutionFacts ∧
  f.alternativeServiceExecutionFacts.alternativeServiceWasEffected ∧
  f.alternativeServiceExecutionFacts.documentIdentity =
    f.section5LifecycleFacts.orderIdentity ∧
  (f.alternativeServiceExecutionFacts.personAffectedIdentity =
      f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity ∨
    f.alternativeServiceExecutionFacts.personAffectedIdentity =
      f.section5LifecycleFacts.orderFacts.applicationComplainantIdentity)

theorem dva_s13_s5_interim_alternative_service_uses_same_order_and_party
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts)
    (h : DVASection13Section5InterimAlternativeServiceLifecycleCompliant f) :
    f.alternativeServiceExecutionFacts.documentIdentity =
        f.section5LifecycleFacts.orderIdentity ∧
      (f.alternativeServiceExecutionFacts.personAffectedIdentity =
          f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity ∨
        f.alternativeServiceExecutionFacts.personAffectedIdentity =
          f.section5LifecycleFacts.orderFacts.applicationComplainantIdentity) :=
  ⟨h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩

theorem dva_s13_s5_interim_alternative_service_prescribed_evidence_uses_same_order
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts)
    (h : DVASection13Section5InterimAlternativeServiceLifecycleCompliant f) :
    f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.useSite =
        .section13AlternativeServiceManner ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.eventIdentity =
        f.alternativeServiceExecutionFacts.orderFacts.alternativeServiceOrderIdentity ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.matterIdentity =
        f.section5LifecycleFacts.orderIdentity := by
  have hSame := h.2.2.2.1
  have hOrderMadeExecution :
      f.alternativeServiceExecutionFacts.orderFacts.courtMadeAlternativeServiceOrder :=
    h.2.1.2.1 h.2.2.2.2.1
  have hOrderMadePrescribed :
      f.prescribedAlternativeServiceFacts.executionFacts.orderFacts.courtMadeAlternativeServiceOrder := by
    rw [hSame]
    exact hOrderMadeExecution
  have hEvidence :=
    dva_s13_1_c_alternative_service_requires_prescribed_manner_evidence
      f.prescribedAlternativeServiceFacts h.2.2.1 hOrderMadePrescribed
  have hOrderEvent := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts =>
      x.orderFacts.alternativeServiceOrderIdentity) hSame
  have hDocument := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts => x.documentIdentity)
    hSame
  have hS5Order := h.2.2.2.2.2.1
  exact ⟨hEvidence.1, hEvidence.2.1.trans hOrderEvent,
    (hEvidence.2.2.trans hDocument).trans hS5Order⟩

theorem dva_s13_s5_interim_alternative_service_rejects_detached_prescribed_facts
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts)
    (hDetached :
      f.prescribedAlternativeServiceFacts.executionFacts ≠
        f.alternativeServiceExecutionFacts) :
    ¬ DVASection13Section5InterimAlternativeServiceLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2.2.1

theorem dva_s13_s5_interim_alternative_service_rejects_wrong_order_document
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.documentIdentity ≠
        f.section5LifecycleFacts.orderIdentity) :
    ¬ DVASection13Section5InterimAlternativeServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.1

theorem dva_s13_s5_interim_alternative_service_rejects_wrong_affected_party
    (f : DVASection13Section5InterimAlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.personAffectedIdentity ≠
        f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity ∧
      f.alternativeServiceExecutionFacts.personAffectedIdentity ≠
        f.section5LifecycleFacts.orderFacts.applicationComplainantIdentity) :
    ¬ DVASection13Section5InterimAlternativeServiceLifecycleCompliant f := by
  intro h
  rcases h.2.2.2.2.2.2 with hRespondent | hComplainant
  · exact hWrong.1 hRespondent
  · exact hWrong.2 hComplainant



/-! ## U-230 — alternative service of the s 5(4)(a) show-cause notice

The s 5(4)(a) route keeps the prescribed notice form and the other s 5
service items, while replacing the ordinary prescribed-manner condition
with the court-ordered alternative-service execution. The alternative
execution is joined to the s 5 show-cause notice and service-event record.
-/

structure DVASection13Section5NoOrderAlternativeServiceLifecycleFacts where
  section5LifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts
  servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts
  alternativeServiceExecutionFacts : DVASection13AlternativeServiceExecutionFacts
  prescribedAlternativeServiceFacts : DVASection13AlternativeServicePrescribedLinkFacts

def DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts) : Prop :=
  DVASection5NoInterimOrderReturnCaptureLinked f.section5LifecycleFacts ∧
  f.servicePrescribedLinkFacts.applicationIdentity =
    f.section5LifecycleFacts.applicationIdentity ∧
  DVASection1ClerkOfCourtQualifies
    f.servicePrescribedLinkFacts.serviceFacts.clerkFacts ∧
  f.servicePrescribedLinkFacts.serviceFacts.clerkFacts.personIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.clerkIdentity ∧
  f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService ∧
  0 < f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
  0 < f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
  f.servicePrescribedLinkFacts.serviceFacts.certifiedApplicationAndSupportingAffidavitsServed ∧
  f.servicePrescribedLinkFacts.serviceFacts.prescribedShowCauseNoticeServed ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.servicePrescribedLinkFacts.noticeEvidence
    .section5NoOrderShowCauseNotice
    f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity
    f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
  DVASection13AlternativeServiceExecutionCompliant f.alternativeServiceExecutionFacts ∧
  DVASection13AlternativeServicePrescribedLinked f.prescribedAlternativeServiceFacts ∧
  f.prescribedAlternativeServiceFacts.executionFacts =
    f.alternativeServiceExecutionFacts ∧
  f.alternativeServiceExecutionFacts.alternativeServiceWasEffected ∧
  f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
  f.alternativeServiceExecutionFacts.documentIdentity =
    f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
  f.alternativeServiceExecutionFacts.personAffectedIdentity =
    DVASection1ComplainantPrimaryRespondentIdentity
      f.section5LifecycleFacts.applicationFacts.complainantEvidence

theorem dva_s13_s5_no_order_alternative_service_uses_same_notice_respondent_and_event
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (h : DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f) :
    f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.alternativeServiceExecutionFacts.documentIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
      f.alternativeServiceExecutionFacts.personAffectedIdentity =
        DVASection1ComplainantPrimaryRespondentIdentity
          f.section5LifecycleFacts.applicationFacts.complainantEvidence ∧
      0 < f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity := by
  rcases h with
    ⟨_, _, _, _, _, _, _, _, _, _, hExecution, _, _, hEffect, hEvent, hDocument, hRespondent⟩
  have hPositive :=
    dva_s13_1_c_effected_alternative_service_requires_positive_event_identity
      f.alternativeServiceExecutionFacts hExecution hEffect
  exact ⟨hEvent, hDocument, hRespondent, hPositive⟩

theorem dva_s13_s5_no_order_alternative_service_prescribed_evidence_uses_same_notice
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (h : DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f) :
    f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.useSite =
        .section13AlternativeServiceManner ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.eventIdentity =
        f.alternativeServiceExecutionFacts.orderFacts.alternativeServiceOrderIdentity ∧
      f.prescribedAlternativeServiceFacts.prescribedMannerEvidence.matterIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity := by
  rcases h with
    ⟨_, _, _, _, _, _, _, _, _, _, hExecution, hPrescribed, hSame, hEffect,
      _, hDocument, _⟩
  have hOrderMadeExecution :
      f.alternativeServiceExecutionFacts.orderFacts.courtMadeAlternativeServiceOrder :=
    hExecution.2.1 hEffect
  have hOrderMadePrescribed :
      f.prescribedAlternativeServiceFacts.executionFacts.orderFacts.courtMadeAlternativeServiceOrder := by
    rw [hSame]
    exact hOrderMadeExecution
  have hEvidence :=
    dva_s13_1_c_alternative_service_requires_prescribed_manner_evidence
      f.prescribedAlternativeServiceFacts hPrescribed hOrderMadePrescribed
  have hOrderEvent := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts =>
      x.orderFacts.alternativeServiceOrderIdentity) hSame
  have hAltDocument := congrArg
    (fun x : DVASection13AlternativeServiceExecutionFacts => x.documentIdentity)
    hSame
  exact ⟨hEvidence.1, hEvidence.2.1.trans hOrderEvent,
    (hEvidence.2.2.trans hAltDocument).trans hDocument⟩

theorem dva_s13_s5_no_order_alternative_service_rejects_detached_execution_facts
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (hDetached :
      f.prescribedAlternativeServiceFacts.executionFacts ≠
        f.alternativeServiceExecutionFacts) :
    ¬ DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hSame, _, _, _, _⟩
  exact hDetached hSame

theorem dva_s13_s5_no_order_alternative_service_rejects_wrong_show_cause_notice
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.documentIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity) :
    ¬ DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hDocument, _⟩
  exact hWrong hDocument

theorem dva_s13_s5_no_order_alternative_service_rejects_wrong_service_event
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.serviceAttemptEventIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hEvent, _, _⟩
  exact hWrong hEvent

theorem dva_s13_s5_no_order_alternative_service_rejects_wrong_respondent
    (f : DVASection13Section5NoOrderAlternativeServiceLifecycleFacts)
    (hWrong :
      f.alternativeServiceExecutionFacts.personAffectedIdentity ≠
        DVASection1ComplainantPrimaryRespondentIdentity
          f.section5LifecycleFacts.applicationFacts.complainantEvidence) :
    ¬ DVASection13Section5NoOrderAlternativeServiceLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hRespondent⟩
  exact hWrong hRespondent


/-! ## U-233 — ordinary immediate service of the s 5(2) interim order

The shared-residence and alternative-service compositions do not replace
ordinary service under s 13(1)(a). This composition binds the ordinary
affected-recipient service record for the s 5(2) interim order to the
respondent-service record already consumed by the full s 5(2)/(3)(a)/(6)
lifecycle.
-/

def DVASection13ActorRouteMatchesSection5
    (section5Route : DVASection5And6ServiceActorRoute)
    (section13Route : DVASection13ServiceActorRoute) : Prop :=
  match section5Route, section13Route with
  | .clerk, .clerk => True
  | .sheriff, .sheriff => True
  | .peaceOfficerIdentifiedByCourt, .peaceOfficer => True
  | _, _ => False

structure DVASection13Section5OrdinaryServiceLifecycleFacts where
  lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts
  notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts
  respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts
  effectFacts : DVASection5InterimOrderEffectFacts
  ordinaryServiceFacts : DVASection13AffectedRecipientFacts

def DVASection13Section5OrdinaryServiceLifecycleCompliant
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts) : Prop :=
  DVASection5InterimOrderFullPrescribedLifecycleCompliant
    f.lifecycleFacts f.orderPrescribedLinkFacts
    f.notificationPrescribedLinkFacts
    f.respondentServicePrescribedLinkFacts f.effectFacts ∧
  DVASection13AffectedRecipientCompliant f.ordinaryServiceFacts ∧
  f.ordinaryServiceFacts.serviceFacts.documentIdentity =
    f.lifecycleFacts.orderIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
    f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
  f.ordinaryServiceFacts.servedPersonIdentity =
    some f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
    f.respondentServicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
  f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
    f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.actorIdentity ∧
  DVASection13ActorRouteMatchesSection5
    f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.route
    f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route

theorem dva_s13_s5_ordinary_service_uses_same_interim_order_respondent_event_and_actor
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts)
    (h : DVASection13Section5OrdinaryServiceLifecycleCompliant f) :
    f.ordinaryServiceFacts.serviceFacts.documentIdentity =
        f.lifecycleFacts.orderIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
        f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
      f.ordinaryServiceFacts.servedPersonIdentity =
        some f.lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
        f.respondentServicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.actorIdentity ∧
      DVASection13ActorRouteMatchesSection5
        f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.route
        f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route := by
  exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1,
    h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

theorem dva_s13_s5_ordinary_service_rejects_wrong_interim_order_document
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.documentIdentity ≠
        f.lifecycleFacts.orderIdentity) :
    ¬ DVASection13Section5OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s13_s5_ordinary_service_rejects_wrong_respondent
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.servedPersonIdentity ≠
        some f.lifecycleFacts.orderFacts.applicationRespondentIdentity) :
    ¬ DVASection13Section5OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

theorem dva_s13_s5_ordinary_service_rejects_wrong_service_event
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ≠
        f.respondentServicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section5OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.1

theorem dva_s13_s5_ordinary_service_rejects_wrong_service_actor
    (f : DVASection13Section5OrdinaryServiceLifecycleFacts)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        f.respondentServicePrescribedLinkFacts.serviceFacts.serviceActorFacts.actorIdentity) :
    ¬ DVASection13Section5OrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.2.1




/-! U-233 positive witness: the s 5 respondent-service and s 13 ordinary
service records are jointly satisfiable with the same sheriff, order,
respondent and service event. -/

private def u233Relationship : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 90
    respondentIdentity := 20
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def u233PhysicalAbuse : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 90
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 90
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def u233OrderFacts : DVASection5InterimProtectionOrderFacts :=
  { applicationSubmittedUnderSection4_1_b := True
    applicationComplainantIdentity := 90
    applicationRespondentIdentity := 20
    respondentNoticeGiven := True
    respondentDomesticViolenceEvidenceLink := {
      respondentFacts := {
        respondentIdentity := 20
        complainantIdentity := 90
        domesticRelationshipEvidence := u233Relationship
        respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        respondentUsedOrAllegedlyUsedThirdPartyActor := False
        thirdPartyActorEvidence := none }
      complainantEvidence := .direct {
        personIdentity := 90
        respondentIdentity := 20
        isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
        domesticRelationshipEvidence := u233Relationship
        domesticViolenceFacts := u233PhysicalAbuse }
      domesticViolenceFacts := u233PhysicalAbuse }
    courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
    complainantSufferingOrMaySufferHarmAsResult := True
    issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
    applicationCourtFacts := {
      courtIdentity := 70
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    applicationCourtIdentity := 70
    interimProtectionOrderIssued := True
    interimOrderIdentity := 600
    interimProtectionOrderInPrescribedForm := True }

private def u233OrderCaptureConsumer : DVASection1CaptureConsumerFacts :=
  { consumerKind := .section5InterimProtectionOrder
    documentIdentity := 600
    capturingClerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := 600
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def u233LifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts :=
  { orderFacts := u233OrderFacts
    notificationFacts := {
      clerkIdentity := 50
      clerkFacts := u233OrderCaptureConsumer.clerkFacts
      interimOrderIssued := True
      complainantNotifiedImmediately := True
      notificationInPrescribedFormAndManner := True
      notificationEventIdentity := 610
      interimOrderIdentity := 600 }
    notificationComplainantIdentity := 90
    orderIdentity := 600
    orderCapture := u233OrderCaptureConsumer }

private def u233OrderPrescribedLink : DVASection5InterimOrderPrescribedLinkFacts :=
  { orderFacts := u233OrderFacts
    formEvidence := {
      useSite := .section5InterimOrderForm
      eventIdentity := 600
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def u233NotificationPrescribedLink : DVASection5InterimNotificationPrescribedLinkFacts :=
  { notificationFacts := u233LifecycleFacts.notificationFacts
    formEvidence := {
      useSite := .section5InterimOrderNotificationForm
      eventIdentity := 610
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5InterimOrderNotificationManner
      eventIdentity := 610
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def u233RespondentServicePrescribedLink : DVASection5RespondentServicePrescribedLinkFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .sheriff
        actorIdentity := 30
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 30
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none
        peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True
      serviceEventIdentity := 620
      servedMatterIdentity := 600
      servedRespondentIdentity := 20 }
    mannerEvidence := {
      useSite := .section5RespondentServiceManner
      eventIdentity := 620
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def u233EffectFacts : DVASection5InterimOrderEffectFacts :=
  { orderFacts := u233OrderFacts
    orderIdentity := 600
    issuedOrderIdentity := 600
    servedOrderIdentity := 600
    servedRespondentIdentity := 20
    orderIssued := True
    noticeOfExistenceAndContentServedOnRespondent := True
    serviceDateYYYYMMDD := 20270102
    effectiveDateYYYYMMDD := 20270102
    orderEffective := True }

private def u233OrdinaryServiceFacts : DVASection13AffectedRecipientFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .sheriff
        actorIdentity := 30
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 30
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none }
      personAffectedIdentity := 20
      documentIdentity := 600
      serviceEventIdentity := 620
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True }
    peaceOfficerFacts := none
    servedPersonIdentity := some 20 }

private def u233PositiveFixture : DVASection13Section5OrdinaryServiceLifecycleFacts :=
  { lifecycleFacts := u233LifecycleFacts
    orderPrescribedLinkFacts := u233OrderPrescribedLink
    notificationPrescribedLinkFacts := u233NotificationPrescribedLink
    respondentServicePrescribedLinkFacts := u233RespondentServicePrescribedLink
    effectFacts := u233EffectFacts
    ordinaryServiceFacts := u233OrdinaryServiceFacts }

example : DVASection13Section5OrdinaryServiceLifecycleCompliant u233PositiveFixture := by
  simp [DVASection13Section5OrdinaryServiceLifecycleCompliant,
    DVASection5InterimOrderFullPrescribedLifecycleCompliant,
    DVASection5InterimOrderPrescribedCaptureNotificationCompliant,
    DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimOrderPrescribedLinked,
    DVASection5InterimNotificationPrescribedLinked,
    DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection5RespondentServicePrescribedLinked,
    DVASection5And6DirectedServiceCompliant,
    DVASection5And6ServiceActorQualifies,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5InterimOrderEffectQualifies,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13ActorRouteMatchesSection5,
    DVASection1CourtQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    DVASection1SheriffQualifies,
    u233PositiveFixture,u233LifecycleFacts,u233OrderFacts,
    u233OrderCaptureConsumer,u233OrderPrescribedLink,
    u233NotificationPrescribedLink,u233RespondentServicePrescribedLink,
    u233EffectFacts,u233OrdinaryServiceFacts,u233Relationship,u233PhysicalAbuse]


/-! ## U-234 — ordinary immediate service of the s 5(4)(a) show-cause notice

The no-interim-order branch has a distinct clerk-directed show-cause notice.
Where that service is directed and effected in the prescribed manner, the
s 13(1)(a) affected-recipient record must describe the same notice, respondent,
service event and clerk. The implication preserves the no-service branch.
Court-authorised alternative service remains the separate U-230 route.
-/

structure DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts where
  lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts
  servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts
  notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts
  ordinaryServiceFacts : DVASection13AffectedRecipientFacts

def DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts) : Prop :=
  DVASection5NoOrderPrescribedReturnLifecycleCompliant
    f.lifecycleFacts f.servicePrescribedLinkFacts
    f.notificationPrescribedLinkFacts ∧
  (f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService →
    (DVASection13AffectedRecipientCompliant f.ordinaryServiceFacts ∧
      f.ordinaryServiceFacts.serviceFacts.documentIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
        DVASection1ComplainantPrimaryRespondentIdentity
          f.lifecycleFacts.applicationFacts.complainantEvidence ∧
      f.ordinaryServiceFacts.servedPersonIdentity =
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.lifecycleFacts.applicationFacts.complainantEvidence) ∧
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.clerkIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.servicePrescribedLinkFacts.serviceFacts.clerkFacts))

theorem dva_s13_s5_no_order_ordinary_service_uses_same_notice_respondent_event_and_clerk
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts)
    (h : DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f)
    (hDirected :
      f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService) :
    f.ordinaryServiceFacts.serviceFacts.documentIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.personAffectedIdentity =
        DVASection1ComplainantPrimaryRespondentIdentity
          f.lifecycleFacts.applicationFacts.complainantEvidence ∧
      f.ordinaryServiceFacts.servedPersonIdentity =
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.lifecycleFacts.applicationFacts.complainantEvidence) ∧
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.servicePrescribedLinkFacts.serviceFacts.clerkIdentity ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.servicePrescribedLinkFacts.serviceFacts.clerkFacts := by
  exact (h.2 hDirected).2

theorem dva_s13_s5_no_order_ordinary_service_rejects_wrong_notice
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts)
    (hDirected :
      f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.documentIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity) :
    ¬ DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.1

theorem dva_s13_s5_no_order_ordinary_service_rejects_wrong_respondent
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts)
    (hDirected :
      f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.ordinaryServiceFacts.servedPersonIdentity ≠
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.lifecycleFacts.applicationFacts.complainantEvidence)) :
    ¬ DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.1

theorem dva_s13_s5_no_order_ordinary_service_rejects_wrong_event
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts)
    (hDirected :
      f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceEventIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.2.1

theorem dva_s13_s5_no_order_ordinary_service_rejects_wrong_clerk
    (f : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts)
    (hDirected :
      f.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.ordinaryServiceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        f.servicePrescribedLinkFacts.serviceFacts.clerkIdentity) :
    ¬ DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.2.2.1



/-! U-234 positive witness: triggered ordinary s 5(4)(a) clerk service and
the s 13(1)(a) record share the same show-cause notice, respondent, event
and exact DVA-defined clerk facts. -/

private def u234NoOrderApplicationFacts : DVASection4DirectApplicationFacts :=
  { applicantIdentity := 90
    applicationIdentity := 500
    complainantEvidence := .direct {
      personIdentity := 90
      respondentIdentity := 20
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := u233Relationship
      domesticViolenceFacts := u233PhysicalAbuse }
    applicationMade := True
    applicationMadeExParte := True
    prescribedFormAndMannerRequirementSatisfied := True }

private def u234NoOrderReturnConsumer : DVASection1CaptureConsumerFacts :=
  { consumerKind := .section5NoInterimOrderReturnOfService
    documentIdentity := 700
    capturingClerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := 700
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def u234NoOrderReturnCaptureFacts : DVASection5NoInterimOrderReturnCaptureFacts :=
  { applicationFacts := u234NoOrderApplicationFacts
    applicationIdentity := 500
    notificationFacts := {
      clerkIdentity := 50
      clerkFacts := u234NoOrderReturnConsumer.clerkFacts
      interimOrderNotIssued := True
      complainantNotifiedOfNonIssue := True
      returnDateNotified := True
      notificationInPrescribedFormAndManner := True
      notificationEventIdentity := 521
      applicationIdentity := 500 }
    notificationComplainantIdentity := 90
    returnOfServiceExists := True
    returnIdentity := 700
    returnCapture := u234NoOrderReturnConsumer }

private def u234NoOrderServicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts :=
  { applicationIdentity := 500
    serviceFacts := {
      clerkIdentity := 50
      clerkFacts := u234NoOrderReturnConsumer.clerkFacts
      courtDirectedClerkToCauseRespondentService := True
      certifiedApplicationAndSupportingAffidavitsServed := True
      prescribedShowCauseNoticeServed := True
      serviceEffectedInPrescribedManner := True
      serviceEventIdentity := 520
      showCauseNoticeIdentity := 501 }
    noticeEvidence := {
      useSite := .section5NoOrderShowCauseNotice
      eventIdentity := 501
      matterIdentity := 501
      prescribedMatter := {
        matterIdentity := 501
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5NoOrderServiceManner
      eventIdentity := 520
      matterIdentity := 501
      prescribedMatter := {
        matterIdentity := 501
        providedForBySection19Regulation := True } } }

private def u234NoOrderNotificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts :=
  { notificationFacts := u234NoOrderReturnCaptureFacts.notificationFacts
    formEvidence := {
      useSite := .section5NoOrderNotificationForm
      eventIdentity := 521
      matterIdentity := 500
      prescribedMatter := {
        matterIdentity := 500
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5NoOrderNotificationManner
      eventIdentity := 521
      matterIdentity := 500
      prescribedMatter := {
        matterIdentity := 500
        providedForBySection19Regulation := True } } }

private def u234OrdinaryServiceFacts : DVASection13AffectedRecipientFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .clerk
        actorIdentity := 50
        clerkFacts := some u234NoOrderReturnConsumer.clerkFacts
        sheriffFacts := none
        peaceOfficerFacts := none }
      personAffectedIdentity := 20
      documentIdentity := 501
      serviceEventIdentity := 520
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True }
    peaceOfficerFacts := none
    servedPersonIdentity := some 20 }

private def u234PositiveFixture : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts :=
  { lifecycleFacts := u234NoOrderReturnCaptureFacts
    servicePrescribedLinkFacts := u234NoOrderServicePrescribedLinkFacts
    notificationPrescribedLinkFacts := u234NoOrderNotificationPrescribedLinkFacts
    ordinaryServiceFacts := u234OrdinaryServiceFacts }

example : DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant
    u234PositiveFixture := by
  simp [DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant,
    DVASection5NoOrderPrescribedReturnLifecycleCompliant,
    DVASection5NoInterimOrderReturnCaptureLinked,
    DVASection5NoOrderServicePrescribedLinked,
    DVASection5NoOrderNotificationPrescribedLinked,
    DVASection4DirectApplicationPermitted,
    DVASection5ClerkNoInterimOrderNotificationSatisfied,
    DVASection5ClerkCauseRespondentServiceSatisfied,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    u234PositiveFixture,u234NoOrderReturnCaptureFacts,
    u234NoOrderApplicationFacts,u234NoOrderReturnConsumer,
    u234NoOrderServicePrescribedLinkFacts,
    u234NoOrderNotificationPrescribedLinkFacts,
    u234OrdinaryServiceFacts,u233Relationship,u233PhysicalAbuse]



/-! ## U-236 — ordinary s 13 service of the s 5(4)(a) application packet

The no-order route serves both the prescribed show-cause notice and a copy
of the application with supporting affidavits. U-234 binds the notice;
this composition binds the application/affidavit packet to its own s 13
ordinary-service record, under the same clerk-directed trigger and event.
-/

structure DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts where
  noOrderLifecycleFacts : DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts
  applicationPacketServiceFacts : DVASection13AffectedRecipientFacts

def DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts) : Prop :=
  DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant
    f.noOrderLifecycleFacts ∧
  (f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService →
    (DVASection13AffectedRecipientCompliant f.applicationPacketServiceFacts ∧
      f.applicationPacketServiceFacts.serviceFacts.documentIdentity =
        f.noOrderLifecycleFacts.lifecycleFacts.applicationIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.personAffectedIdentity =
        DVASection1ComplainantPrimaryRespondentIdentity
          f.noOrderLifecycleFacts.lifecycleFacts.applicationFacts.complainantEvidence ∧
      f.applicationPacketServiceFacts.servedPersonIdentity =
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.noOrderLifecycleFacts.lifecycleFacts.applicationFacts.complainantEvidence) ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceEventIdentity =
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.clerkIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.clerkFacts))

theorem dva_s13_s5_no_order_application_packet_uses_same_application_respondent_event_and_clerk
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts)
    (h : DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f)
    (hDirected :
      f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService) :
    f.applicationPacketServiceFacts.serviceFacts.documentIdentity =
        f.noOrderLifecycleFacts.lifecycleFacts.applicationIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.personAffectedIdentity =
        DVASection1ComplainantPrimaryRespondentIdentity
          f.noOrderLifecycleFacts.lifecycleFacts.applicationFacts.complainantEvidence ∧
      f.applicationPacketServiceFacts.servedPersonIdentity =
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.noOrderLifecycleFacts.lifecycleFacts.applicationFacts.complainantEvidence) ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceEventIdentity =
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.actorIdentity =
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.clerkIdentity ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.route = .clerk ∧
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.clerkFacts =
        some f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.clerkFacts := by
  exact (h.2 hDirected).2

theorem dva_s13_s5_no_order_application_packet_rejects_wrong_application_document
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts)
    (hDirected :
      f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.applicationPacketServiceFacts.serviceFacts.documentIdentity ≠
        f.noOrderLifecycleFacts.lifecycleFacts.applicationIdentity) :
    ¬ DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.1

theorem dva_s13_s5_no_order_application_packet_rejects_wrong_respondent
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts)
    (hDirected :
      f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.applicationPacketServiceFacts.servedPersonIdentity ≠
        some (DVASection1ComplainantPrimaryRespondentIdentity
          f.noOrderLifecycleFacts.lifecycleFacts.applicationFacts.complainantEvidence)) :
    ¬ DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.1

theorem dva_s13_s5_no_order_application_packet_rejects_wrong_service_event
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts)
    (hDirected :
      f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.applicationPacketServiceFacts.serviceFacts.serviceEventIdentity ≠
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.2.1

theorem dva_s13_s5_no_order_application_packet_rejects_wrong_clerk
    (f : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts)
    (hDirected :
      f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrong :
      f.applicationPacketServiceFacts.serviceFacts.serviceActorFacts.actorIdentity ≠
        f.noOrderLifecycleFacts.servicePrescribedLinkFacts.serviceFacts.clerkIdentity) :
    ¬ DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant f := by
  intro h
  exact hWrong (h.2 hDirected).2.2.2.2.2.1

private def u236ApplicationPacketServiceFacts : DVASection13AffectedRecipientFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .clerk
        actorIdentity := 50
        clerkFacts := some u234NoOrderReturnConsumer.clerkFacts
        sheriffFacts := none
        peaceOfficerFacts := none }
      personAffectedIdentity := 20
      documentIdentity := 500
      serviceEventIdentity := 520
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True }
    peaceOfficerFacts := none
    servedPersonIdentity := some 20 }

private def u236PositiveFixture : DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts :=
  { noOrderLifecycleFacts := u234PositiveFixture
    applicationPacketServiceFacts := u236ApplicationPacketServiceFacts }

example : DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant
    u236PositiveFixture := by
  simp [DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant,
    DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant,
    DVASection5NoOrderPrescribedReturnLifecycleCompliant,
    DVASection5NoInterimOrderReturnCaptureLinked,
    DVASection5NoOrderServicePrescribedLinked,
    DVASection5NoOrderNotificationPrescribedLinked,
    DVASection4DirectApplicationPermitted,
    DVASection5ClerkNoInterimOrderNotificationSatisfied,
    DVASection5ClerkCauseRespondentServiceSatisfied,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    u236PositiveFixture,u236ApplicationPacketServiceFacts,
    u234PositiveFixture,u234NoOrderReturnCaptureFacts,
    u234NoOrderApplicationFacts,u234NoOrderReturnConsumer,
    u234NoOrderServicePrescribedLinkFacts,
    u234NoOrderNotificationPrescribedLinkFacts,
    u234OrdinaryServiceFacts,u233Relationship,u233PhysicalAbuse]


end DomesticViolenceAct
