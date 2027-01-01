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

end DomesticViolenceAct
