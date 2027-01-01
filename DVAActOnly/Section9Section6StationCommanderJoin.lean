import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section9WeaponSeizure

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

end DomesticViolenceAct
