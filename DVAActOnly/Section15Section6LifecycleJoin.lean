import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section15Costs

namespace DomesticViolenceAct

/-!
# Section 15(2) mandatory costs joined to the actual section 6 final-order lifecycle

The mandatory costs trigger is not an unbound boolean: it is tied to the same
fully compliant section 6 final order, court and respondent whose issuance,
prescribed form, service, forwarding and capture are established by the
section 6 lifecycle.
-/

structure DVASection15MandatoryCostsSection6LifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  costsFacts : DVASection15MandatoryCostsFacts

def DVASection15MandatoryCostsSection6LifecycleCompliant
    (f : DVASection15MandatoryCostsSection6LifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts
    f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts
    f.section6FinalOrderPrescribedLinkFacts ∧
  DVASection15MandatoryCostsOrderQualifies f.costsFacts ∧
  f.costsFacts.finalProtectionOrderIssuedUnderSection6 =
    f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued ∧
  f.costsFacts.finalProtectionOrderIdentity =
    f.section6LifecycleFacts.finalOrderIdentity ∧
  f.costsFacts.finalProtectionOrderCourtIdentity =
    f.section6LifecycleFacts.courtIdentity ∧
  f.costsFacts.respondentIdentity =
    f.section6LifecycleFacts.serviceFacts.respondentIdentity

theorem dva_s15_s6_mandatory_costs_require_same_issued_order
    (f : DVASection15MandatoryCostsSection6LifecycleFacts)
    (h : DVASection15MandatoryCostsSection6LifecycleCompliant f) :
    f.costsFacts.finalProtectionOrderIssuedUnderSection6 =
      f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued ∧
    f.costsFacts.finalProtectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity :=
  ⟨h.2.2.1, h.2.2.2.1⟩

theorem dva_s15_s6_mandatory_costs_bind_same_final_order_court_and_respondent
    (f : DVASection15MandatoryCostsSection6LifecycleFacts)
    (h : DVASection15MandatoryCostsSection6LifecycleCompliant f) :
    f.costsFacts.finalProtectionOrderIdentity = f.section6LifecycleFacts.finalOrderIdentity ∧
      f.costsFacts.finalProtectionOrderCourtIdentity = f.section6LifecycleFacts.courtIdentity ∧
      f.costsFacts.respondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem dva_s15_s6_mandatory_costs_reject_wrong_final_order
    (f : DVASection15MandatoryCostsSection6LifecycleFacts)
    (hWrong :
      f.costsFacts.finalProtectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection15MandatoryCostsSection6LifecycleCompliant f := by
  intro h
  exact hWrong (h.2.2.2.1)

theorem dva_s15_s6_mandatory_costs_reject_wrong_issuing_court
    (f : DVASection15MandatoryCostsSection6LifecycleFacts)
    (hWrong :
      f.costsFacts.finalProtectionOrderCourtIdentity ≠
        f.section6LifecycleFacts.courtIdentity) :
    ¬ DVASection15MandatoryCostsSection6LifecycleCompliant f := by
  intro h
  exact hWrong (h.2.2.2.2.1)

theorem dva_s15_s6_mandatory_costs_reject_wrong_respondent
    (f : DVASection15MandatoryCostsSection6LifecycleFacts)
    (hWrong :
      f.costsFacts.respondentIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection15MandatoryCostsSection6LifecycleCompliant f := by
  intro h
  exact hWrong (h.2.2.2.2.2)

end DomesticViolenceAct
