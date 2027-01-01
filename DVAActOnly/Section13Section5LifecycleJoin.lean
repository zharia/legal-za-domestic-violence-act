import DVAActOnly.Section5CaptureLifecycle
import DVAActOnly.Section13SharedResidenceEndToEnd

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

end DomesticViolenceAct
