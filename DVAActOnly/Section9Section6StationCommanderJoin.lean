import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section9WeaponSeizure
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 9(4)(b): station-commander decision lifecycle join

The section 9(4)(b) station-commander decision is based on the clerk's
section 9(4)(a) notification. This composition binds that notification and
decision to the same section 6 final order, respondent and issuing court.
-/

structure DVASection9Section6StationCommanderDecisionLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  section9DecisionFacts : DVASection9StationCommanderDecisionFacts

def DVASection9Section6StationCommanderDecisionLifecycleCompliant
    (f : DVASection9Section6StationCommanderDecisionLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection9StationCommanderDecisionCompliant f.section9DecisionFacts ∧
    f.section9DecisionFacts.notificationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.section9DecisionFacts.notificationFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
    f.section9DecisionFacts.notificationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.section9DecisionFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent =
      f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued ∧
    f.section9DecisionFacts.notificationFacts.finalProtectionOrderIssuedUnderSection6 =
      f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued

theorem dva_s9_4_b_section6_join_binds_same_order_respondent_and_court
    (f : DVASection9Section6StationCommanderDecisionLifecycleFacts)
    (h : DVASection9Section6StationCommanderDecisionLifecycleCompliant f) :
    f.section9DecisionFacts.notificationFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.section9DecisionFacts.notificationFacts.respondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
      f.section9DecisionFacts.notificationFacts.courtIdentity =
        f.section6LifecycleFacts.courtIdentity := by
  rcases h with ⟨_, _, hOrder, hRespondent, hCourt, _, _⟩
  exact ⟨hOrder, hRespondent, hCourt⟩

theorem dva_s9_4_b_section6_join_rejects_wrong_order_identity
    (f : DVASection9Section6StationCommanderDecisionLifecycleFacts)
    (hWrong :
      f.section9DecisionFacts.notificationFacts.protectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection9Section6StationCommanderDecisionLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, hOrder, _, _, _, _⟩
  exact hWrong hOrder

theorem dva_s9_4_b_section6_join_rejects_wrong_respondent_identity
    (f : DVASection9Section6StationCommanderDecisionLifecycleFacts)
    (hWrong :
      f.section9DecisionFacts.notificationFacts.respondentIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection9Section6StationCommanderDecisionLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, hRespondent, _, _, _⟩
  exact hWrong hRespondent

theorem dva_s9_4_b_section6_join_rejects_wrong_court_identity
    (f : DVASection9Section6StationCommanderDecisionLifecycleFacts)
    (hWrong :
      f.section9DecisionFacts.notificationFacts.courtIdentity ≠
        f.section6LifecycleFacts.courtIdentity) :
    ¬ DVASection9Section6StationCommanderDecisionLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, hCourt, _, _⟩
  exact hWrong hCourt



/-! ## U-227 — prescribed s 9(4)(a) notification evidence joined to s 6 lifecycle

The prescribed-manner consumer and the s 6-linked s 9(4)(a)/(b) notification
lifecycle were previously separate. This wrapper requires the prescribed-use
record to describe the exact notification facts used by the joined lifecycle.
-/

/-- The s 9(4)(a) prescribed notification record is attached to the same
clerk notification and s 6 final-order lifecycle used by the station-commander
decision route. -/
structure DVASection9Section6NotificationPrescribedLifecycleFacts where
  lifecycleFacts : DVASection9Section6StationCommanderDecisionLifecycleFacts
  prescribedNotificationFacts : DVASection9FinalOrderNotificationPrescribedLinkFacts

def DVASection9Section6NotificationPrescribedLifecycleCompliant
    (f : DVASection9Section6NotificationPrescribedLifecycleFacts) : Prop :=
  DVASection9Section6StationCommanderDecisionLifecycleCompliant f.lifecycleFacts ∧
    DVASection9FinalOrderNotificationPrescribedLinked f.prescribedNotificationFacts ∧
    f.prescribedNotificationFacts.notificationFacts =
      f.lifecycleFacts.section9DecisionFacts.notificationFacts

theorem dva_s9_s6_prescribed_notification_uses_same_event_and_final_order
    (f : DVASection9Section6NotificationPrescribedLifecycleFacts)
    (h : DVASection9Section6NotificationPrescribedLifecycleCompliant f)
    (hTriggered :
      f.lifecycleFacts.section9DecisionFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent) :
    f.prescribedNotificationFacts.prescribedMannerEvidence.useSite =
        .section9FinalOrderNotificationManner ∧
      f.prescribedNotificationFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.section9DecisionFacts.notificationFacts.baseFacts.notificationEventIdentity ∧
      f.prescribedNotificationFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity := by
  have hSame := h.2.2
  have hTriggeredPrescribed :
      f.prescribedNotificationFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent := by
    rw [hSame]
    exact hTriggered
  have hEvidence :=
    dva_s9_4_a_notification_requires_prescribed_manner_evidence
      f.prescribedNotificationFacts h.2.1 hTriggeredPrescribed
  have hEvent := congrArg
    (fun n : DVASection9FinalOrderNotificationIdentityFacts =>
      n.baseFacts.notificationEventIdentity) hSame
  have hNotificationOrder := congrArg
    (fun n : DVASection9FinalOrderNotificationIdentityFacts => n.protectionOrderIdentity)
    hSame
  have hOrder := h.1.2.2.1
  exact ⟨hEvidence.1, hEvidence.2.1.trans hEvent,
    (hEvidence.2.2.trans hNotificationOrder).trans hOrder⟩

theorem dva_s9_s6_prescribed_notification_rejects_detached_notification
    (f : DVASection9Section6NotificationPrescribedLifecycleFacts)
    (hDetached :
      f.prescribedNotificationFacts.notificationFacts ≠
        f.lifecycleFacts.section9DecisionFacts.notificationFacts) :
    ¬ DVASection9Section6NotificationPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2

theorem dva_s9_s6_prescribed_notification_rejects_wrong_event
    (f : DVASection9Section6NotificationPrescribedLifecycleFacts)
    (h : DVASection9Section6NotificationPrescribedLifecycleCompliant f)
    (hTriggered :
      f.lifecycleFacts.section9DecisionFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hWrong :
      f.prescribedNotificationFacts.prescribedMannerEvidence.eventIdentity ≠
        f.lifecycleFacts.section9DecisionFacts.notificationFacts.baseFacts.notificationEventIdentity) :
    False := by
  have hSame := h.2.2
  have hTriggeredPrescribed :
      f.prescribedNotificationFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent := by
    rw [hSame]
    exact hTriggered
  have hEvidence :=
    dva_s9_4_a_notification_requires_prescribed_manner_evidence
      f.prescribedNotificationFacts h.2.1 hTriggeredPrescribed
  have hEvent := congrArg
    (fun n : DVASection9FinalOrderNotificationIdentityFacts =>
      n.baseFacts.notificationEventIdentity) hSame
  exact hWrong (hEvidence.2.1.trans hEvent)

theorem dva_s9_s6_prescribed_notification_rejects_wrong_final_order
    (f : DVASection9Section6NotificationPrescribedLifecycleFacts)
    (h : DVASection9Section6NotificationPrescribedLifecycleCompliant f)
    (hTriggered :
      f.lifecycleFacts.section9DecisionFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hWrong :
      f.prescribedNotificationFacts.prescribedMannerEvidence.matterIdentity ≠
        f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity) :
    False := by
  have hSame := h.2.2
  have hTriggeredPrescribed :
      f.prescribedNotificationFacts.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent := by
    rw [hSame]
    exact hTriggered
  have hEvidence :=
    dva_s9_4_a_notification_requires_prescribed_manner_evidence
      f.prescribedNotificationFacts h.2.1 hTriggeredPrescribed
  have hNotificationOrder := congrArg
    (fun n : DVASection9FinalOrderNotificationIdentityFacts => n.protectionOrderIdentity)
    hSame
  have hOrder := h.1.2.2.1
  exact hWrong ((hEvidence.2.2.trans hNotificationOrder).trans hOrder)


end DomesticViolenceAct
