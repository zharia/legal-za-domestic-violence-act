import DVAActOnly.Section5CaptureLifecycle
import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section7ProhibitionRoutes
import DVAActOnly.Section7EmergencyMonetaryRelief

namespace DomesticViolenceAct

/-!
# Section 7 protection-order terms joined to the actual section 5/6 order lifecycle

Section 7 terms are imposed within a section 5 interim or section 6 final
protection order. This module provides a shared source-sensitive order
lifecycle link and uses it to bind the s 7(4) emergency monetary-relief order
to the same protection order, court and parties.
-/

structure DVASection7ProtectionOrderLifecycleFacts where
  protectionOrderSource : DVASection7ProtectionOrderSource
  protectionOrderIdentity : Nat
  courtIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  section5LifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  section5OrderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts
  section5NotificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts
  section5RespondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts
  section5EffectFacts : DVASection5InterimOrderEffectFacts
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts

def DVASection7ProtectionOrderLifecycleCompliant
    (f : DVASection7ProtectionOrderLifecycleFacts) : Prop :=
  match f.protectionOrderSource with
  | .section5 =>
      DVASection5InterimOrderFullPrescribedLifecycleCompliant
        f.section5LifecycleFacts f.section5OrderPrescribedLinkFacts
        f.section5NotificationPrescribedLinkFacts
        f.section5RespondentServicePrescribedLinkFacts f.section5EffectFacts ∧
      f.protectionOrderIdentity = f.section5LifecycleFacts.orderIdentity ∧
      f.courtIdentity = f.section5LifecycleFacts.orderFacts.applicationCourtIdentity ∧
      f.complainantIdentity =
        f.section5LifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.respondentIdentity =
        f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity
  | .section6 =>
      DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
        f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
        f.section6ForwardingPrescribedLinkFacts
        f.section6FinalOrderPrescribedLinkFacts ∧
      f.protectionOrderIdentity = f.section6LifecycleFacts.finalOrderIdentity ∧
      f.courtIdentity = f.section6LifecycleFacts.courtIdentity ∧
      f.complainantIdentity = f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.respondentIdentity = f.section6LifecycleFacts.serviceFacts.respondentIdentity

structure DVASection7ProhibitionContextLifecycleFacts where
  context : DVASection7_1ProhibitionContextFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7ProhibitionContextLifecycleCompliant
    (f : DVASection7ProhibitionContextLifecycleFacts) : Prop :=
  DVASection7_1ProhibitionContextQualifies f.context ∧
  f.context.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
  f.context.protectionOrderSource = f.lifecycleFacts.protectionOrderSource ∧
  f.context.courtIdentity = f.lifecycleFacts.courtIdentity ∧
  f.context.complainantIdentity = f.lifecycleFacts.complainantIdentity ∧
  f.context.respondentIdentity = f.lifecycleFacts.respondentIdentity ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts

theorem dva_s7_context_lifecycle_binds_same_order_court_and_parties
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (h : DVASection7ProhibitionContextLifecycleCompliant f) :
    f.context.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
    f.context.protectionOrderSource = f.lifecycleFacts.protectionOrderSource ∧
    f.context.courtIdentity = f.lifecycleFacts.courtIdentity ∧
    f.context.complainantIdentity = f.lifecycleFacts.complainantIdentity ∧
    f.context.respondentIdentity = f.lifecycleFacts.respondentIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem dva_s7_context_lifecycle_rejects_wrong_order
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (hWrong :
      f.context.protectionOrderIdentity ≠ f.lifecycleFacts.protectionOrderIdentity) :
    ¬ DVASection7ProhibitionContextLifecycleCompliant f := by
  intro h
  exact hWrong h.2.1

theorem dva_s7_context_lifecycle_rejects_wrong_source
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (hWrong :
      f.context.protectionOrderSource ≠ f.lifecycleFacts.protectionOrderSource) :
    ¬ DVASection7ProhibitionContextLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s7_context_lifecycle_rejects_wrong_court
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (hWrong :
      f.context.courtIdentity ≠ f.lifecycleFacts.courtIdentity) :
    ¬ DVASection7ProhibitionContextLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s7_context_lifecycle_rejects_wrong_complainant
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (hWrong :
      f.context.complainantIdentity ≠ f.lifecycleFacts.complainantIdentity) :
    ¬ DVASection7ProhibitionContextLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

theorem dva_s7_context_lifecycle_rejects_wrong_respondent
    (f : DVASection7ProhibitionContextLifecycleFacts)
    (hWrong :
      f.context.respondentIdentity ≠ f.lifecycleFacts.respondentIdentity) :
    ¬ DVASection7ProhibitionContextLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2.1

structure DVASection7EmergencyMonetaryReliefLifecycleFacts where
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts
  reliefFacts : DVASection7EmergencyMonetaryReliefOrderFacts

def DVASection7EmergencyMonetaryReliefLifecycleCompliant
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts) : Prop :=
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  DVASection7EmergencyMonetaryReliefOrderIssued f.reliefFacts ∧
  f.reliefFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
  f.reliefFacts.courtIdentity = f.lifecycleFacts.courtIdentity ∧
  f.reliefFacts.complainantIdentity = f.lifecycleFacts.complainantIdentity ∧
  f.reliefFacts.respondentIdentity = f.lifecycleFacts.respondentIdentity

theorem dva_s7_4_emergency_relief_binds_same_protection_order_and_parties
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts)
    (h : DVASection7EmergencyMonetaryReliefLifecycleCompliant f) :
    f.reliefFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
    f.reliefFacts.courtIdentity = f.lifecycleFacts.courtIdentity ∧
    f.reliefFacts.complainantIdentity = f.lifecycleFacts.complainantIdentity ∧
    f.reliefFacts.respondentIdentity = f.lifecycleFacts.respondentIdentity :=
  ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

theorem dva_s7_4_emergency_relief_rejects_wrong_protection_order
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts)
    (hWrong :
      f.reliefFacts.protectionOrderIdentity ≠ f.lifecycleFacts.protectionOrderIdentity) :
    ¬ DVASection7EmergencyMonetaryReliefLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s7_4_emergency_relief_rejects_wrong_court
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts)
    (hWrong : f.reliefFacts.courtIdentity ≠ f.lifecycleFacts.courtIdentity) :
    ¬ DVASection7EmergencyMonetaryReliefLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s7_4_emergency_relief_rejects_wrong_complainant
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts)
    (hWrong :
      f.reliefFacts.complainantIdentity ≠ f.lifecycleFacts.complainantIdentity) :
    ¬ DVASection7EmergencyMonetaryReliefLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

theorem dva_s7_4_emergency_relief_rejects_wrong_respondent
    (f : DVASection7EmergencyMonetaryReliefLifecycleFacts)
    (hWrong :
      f.reliefFacts.respondentIdentity ≠ f.lifecycleFacts.respondentIdentity) :
    ¬ DVASection7EmergencyMonetaryReliefLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.2

end DomesticViolenceAct
