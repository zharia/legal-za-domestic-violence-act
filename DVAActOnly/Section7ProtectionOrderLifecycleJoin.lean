import DVAActOnly.Section5CaptureLifecycle
import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section7ProhibitionRoutes
import DVAActOnly.Section7EmergencyMonetaryRelief
import DVAActOnly.Section7SharedResidenceHousingPayments
import DVAActOnly.Section7ElectronicCommunicationOrderTerm
import DVAActOnly.Section7AddressProtection
import DVAActOnly.Section7ChildSafeguards
import DVAActOnly.Section7OtherRemedies
import DVAActOnly.Section7SubstanceAbuseEnquiry
import DVAActOnly.Section7AdditionalConditions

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


/-- Common identity join for section 7 facts that name their protection order,
source section, court and parties explicitly. -/
def DVASection7ProtectionOrderIdentityContextMatchesLifecycle
    (orderIdentity : Nat)
    (source : DVASection7ProtectionOrderSource)
    (courtIdentity complainantIdentity respondentIdentity : Nat)
    (lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts) : Prop :=
  DVASection7ProtectionOrderLifecycleCompliant lifecycleFacts ∧
  orderIdentity = lifecycleFacts.protectionOrderIdentity ∧
  source = lifecycleFacts.protectionOrderSource ∧
  courtIdentity = lifecycleFacts.courtIdentity ∧
  complainantIdentity = lifecycleFacts.complainantIdentity ∧
  respondentIdentity = lifecycleFacts.respondentIdentity

structure DVASection7AdditionalConditionLifecycleFacts where
  conditionFacts : DVASection7_2AdditionalConditionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7AdditionalConditionLifecycleCompliant
    (f : DVASection7AdditionalConditionLifecycleFacts) : Prop :=
  DVASection7_2AdditionalConditionPermitted f.conditionFacts ∧
  DVASection7ProtectionOrderIdentityContextMatchesLifecycle
    f.conditionFacts.protectionOrderIdentity f.conditionFacts.protectionOrderSource
    f.conditionFacts.courtIdentity f.conditionFacts.complainantIdentity
    f.conditionFacts.respondentIdentity f.lifecycleFacts

structure DVASection7SharedResidenceProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1_CSharedResidenceProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7SharedResidenceProhibitionLifecycleCompliant
    (f : DVASection7SharedResidenceProhibitionLifecycleFacts) : Prop :=
  DVASection7_1_CSharedResidenceProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProtectionOrderIdentityContextMatchesLifecycle
    f.prohibitionFacts.protectionOrderIdentity f.prohibitionFacts.protectionOrderSource
    f.prohibitionFacts.courtIdentity f.prohibitionFacts.complainantIdentity
    f.prohibitionFacts.respondentIdentity f.lifecycleFacts

structure DVASection7HousingPaymentLifecycleFacts where
  paymentFacts : DVASection7_3HousingPaymentFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7HousingPaymentLifecycleCompliant
    (f : DVASection7HousingPaymentLifecycleFacts) : Prop :=
  DVASection7_3HousingPaymentPermitted f.paymentFacts ∧
  DVASection7SharedResidenceProhibitionLifecycleCompliant
    { prohibitionFacts := f.paymentFacts.prohibitionFacts
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7ProtectedPersonLifecycleFacts where
  protectedPersonFacts : DVASection7_5ProtectedPersonFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7ProtectedPersonLifecycleCompliant
    (f : DVASection7ProtectedPersonLifecycleFacts) : Prop :=
  DVASection7_5ProtectedPersonQualifies f.protectedPersonFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  f.protectedPersonFacts.protectionOrderIdentity =
    f.lifecycleFacts.protectionOrderIdentity ∧
  f.protectedPersonFacts.protectionOrderSource =
    f.lifecycleFacts.protectionOrderSource ∧
  f.protectedPersonFacts.complainantIdentity =
    f.lifecycleFacts.complainantIdentity

structure DVASection7ElectronicCommunicationTermLifecycleFacts where
  termFacts : DVASection7GAProtectionOrderTermFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7ElectronicCommunicationTermLifecycleCompliant
    (f : DVASection7ElectronicCommunicationTermLifecycleFacts) : Prop :=
  DVASection7GAProtectionOrderTermQualifies f.termFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.termFacts.context
      lifecycleFacts := f.lifecycleFacts }

theorem dva_s7_2_additional_condition_binds_same_protection_order_lifecycle
    (f : DVASection7AdditionalConditionLifecycleFacts)
    (h : DVASection7AdditionalConditionLifecycleCompliant f) :
    DVASection7ProtectionOrderIdentityContextMatchesLifecycle
      f.conditionFacts.protectionOrderIdentity f.conditionFacts.protectionOrderSource
      f.conditionFacts.courtIdentity f.conditionFacts.complainantIdentity
      f.conditionFacts.respondentIdentity f.lifecycleFacts :=
  h.2

theorem dva_s7_1_c_shared_residence_prohibition_binds_same_order_lifecycle
    (f : DVASection7SharedResidenceProhibitionLifecycleFacts)
    (h : DVASection7SharedResidenceProhibitionLifecycleCompliant f) :
    DVASection7ProtectionOrderIdentityContextMatchesLifecycle
      f.prohibitionFacts.protectionOrderIdentity f.prohibitionFacts.protectionOrderSource
      f.prohibitionFacts.courtIdentity f.prohibitionFacts.complainantIdentity
      f.prohibitionFacts.respondentIdentity f.lifecycleFacts :=
  h.2

theorem dva_s7_3_housing_payment_binds_same_order_lifecycle
    (f : DVASection7HousingPaymentLifecycleFacts)
    (h : DVASection7HousingPaymentLifecycleCompliant f) :
    DVASection7SharedResidenceProhibitionLifecycleCompliant
      { prohibitionFacts := f.paymentFacts.prohibitionFacts
        lifecycleFacts := f.lifecycleFacts } :=
  h.2

theorem dva_s7_5_protected_person_binds_same_order_source_and_complainant
    (f : DVASection7ProtectedPersonLifecycleFacts)
    (h : DVASection7ProtectedPersonLifecycleCompliant f) :
    f.protectedPersonFacts.protectionOrderIdentity =
      f.lifecycleFacts.protectionOrderIdentity ∧
    f.protectedPersonFacts.protectionOrderSource =
      f.lifecycleFacts.protectionOrderSource ∧
    f.protectedPersonFacts.complainantIdentity =
      f.lifecycleFacts.complainantIdentity :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

theorem dva_s7_1_ga_term_binds_same_order_lifecycle
    (f : DVASection7ElectronicCommunicationTermLifecycleFacts)
    (h : DVASection7ElectronicCommunicationTermLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.termFacts.context
        lifecycleFacts := f.lifecycleFacts } :=
  h.2


structure DVASection7_1AProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1AProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1AProhibitionLifecycleCompliant
    (f : DVASection7_1AProhibitionLifecycleFacts) : Prop :=
  DVASection7_1AProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1BProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1BProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1BProhibitionLifecycleCompliant
    (f : DVASection7_1BProhibitionLifecycleFacts) : Prop :=
  DVASection7_1BProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1DProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1DSpecifiedPartProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1DProhibitionLifecycleCompliant
    (f : DVASection7_1DProhibitionLifecycleFacts) : Prop :=
  DVASection7_1DSpecifiedPartProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1EProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1EComplainantResidenceProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1EProhibitionLifecycleCompliant
    (f : DVASection7_1EProhibitionLifecycleFacts) : Prop :=
  DVASection7_1EComplainantResidenceProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1FProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1FPlaceProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1FProhibitionLifecycleCompliant
    (f : DVASection7_1FProhibitionLifecycleFacts) : Prop :=
  DVASection7_1FPlaceProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1GProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1GPreventionProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1GProhibitionLifecycleCompliant
    (f : DVASection7_1GProhibitionLifecycleFacts) : Prop :=
  DVASection7_1GPreventionProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

structure DVASection7_1HProhibitionLifecycleFacts where
  prohibitionFacts : DVASection7_1HOtherSpecifiedActProhibitionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_1HProhibitionLifecycleCompliant
    (f : DVASection7_1HProhibitionLifecycleFacts) : Prop :=
  DVASection7_1HOtherSpecifiedActProhibitionPermitted f.prohibitionFacts ∧
  DVASection7ProhibitionContextLifecycleCompliant
    { context := f.prohibitionFacts.context
      lifecycleFacts := f.lifecycleFacts }

theorem dva_s7_1a_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1AProhibitionLifecycleFacts)
    (h : DVASection7_1AProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1b_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1BProhibitionLifecycleFacts)
    (h : DVASection7_1BProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1d_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1DProhibitionLifecycleFacts)
    (h : DVASection7_1DProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1e_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1EProhibitionLifecycleFacts)
    (h : DVASection7_1EProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1f_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1FProhibitionLifecycleFacts)
    (h : DVASection7_1FProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1g_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1GProhibitionLifecycleFacts)
    (h : DVASection7_1GProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2

theorem dva_s7_1h_route_binds_same_protection_order_lifecycle
    (f : DVASection7_1HProhibitionLifecycleFacts)
    (h : DVASection7_1HProhibitionLifecycleCompliant f) :
    DVASection7ProhibitionContextLifecycleCompliant
      { context := f.prohibitionFacts.context
        lifecycleFacts := f.lifecycleFacts } := h.2


structure DVASection7AddressProtectionLifecycleFacts where
  addressProtectionFacts : DVASection7_5AddressProtectionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7AddressProtectionLifecycleCompliant
    (f : DVASection7AddressProtectionLifecycleFacts) : Prop :=
  DVASection7_5AddressProtectionCompliant f.addressProtectionFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  f.addressProtectionFacts.omissionFacts.protectedPerson.protectionOrderIdentity =
    f.lifecycleFacts.protectionOrderIdentity ∧
  f.addressProtectionFacts.omissionFacts.protectedPerson.protectionOrderSource =
    f.lifecycleFacts.protectionOrderSource ∧
  f.addressProtectionFacts.omissionFacts.protectedPerson.complainantIdentity =
    f.lifecycleFacts.complainantIdentity ∧
  (f.addressProtectionFacts.safetyDirectionFacts.directionIssued →
    (f.addressProtectionFacts.safetyDirectionFacts.protectionOrderIdentity =
        f.lifecycleFacts.protectionOrderIdentity ∧
     f.addressProtectionFacts.safetyDirectionFacts.courtIdentity =
        f.lifecycleFacts.courtIdentity ∧
     f.addressProtectionFacts.safetyDirectionFacts.complainantIdentity =
        f.lifecycleFacts.complainantIdentity))

structure DVASection7ChildAddressLifecycleFacts where
  childAddressFacts : DVASection7ChildAddressNonDisclosureFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7ChildAddressLifecycleCompliant
    (f : DVASection7ChildAddressLifecycleFacts) : Prop :=
  DVASection7ChildAddressNonDisclosureCompliant f.childAddressFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  f.childAddressFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
  f.childAddressFacts.orderComplainantIdentity = f.lifecycleFacts.complainantIdentity

structure DVASection7ChildContactLifecycleFacts where
  childContactFacts : DVASection7ChildContactPowerFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7ChildContactLifecycleCompliant
    (f : DVASection7ChildContactLifecycleFacts) : Prop :=
  DVASection7ChildContactPowerQualifies f.childContactFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  f.childContactFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
  f.childContactFacts.courtIdentity = f.lifecycleFacts.courtIdentity ∧
  f.childContactFacts.respondentIdentity = f.lifecycleFacts.respondentIdentity

theorem dva_s7_child_contact_binds_same_order_court_and_respondent
    (f : DVASection7ChildContactLifecycleFacts)
    (h : DVASection7ChildContactLifecycleCompliant f) :
    f.childContactFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
    f.childContactFacts.courtIdentity = f.lifecycleFacts.courtIdentity ∧
    f.childContactFacts.respondentIdentity = f.lifecycleFacts.respondentIdentity :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

theorem dva_s7_child_address_binds_same_order_and_complainant
    (f : DVASection7ChildAddressLifecycleFacts)
    (h : DVASection7ChildAddressLifecycleCompliant f) :
    f.childAddressFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
    f.childAddressFacts.orderComplainantIdentity = f.lifecycleFacts.complainantIdentity :=
  ⟨h.2.2.1,h.2.2.2⟩


structure DVASection7LimitedPeriodLifecycleFacts where
  limitedPeriodFacts : DVASection7_7LimitedPeriodFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7LimitedPeriodLifecycleCompliant
    (f : DVASection7LimitedPeriodLifecycleFacts) : Prop :=
  DVASection7_7LimitedPeriodDutySatisfied f.limitedPeriodFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  ((f.limitedPeriodFacts.provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw ∧
      f.limitedPeriodFacts.furtherDealingIsInInterestsOfJustice) →
    (f.limitedPeriodFacts.protectionOrderIdentity =
        f.lifecycleFacts.protectionOrderIdentity ∧
     f.limitedPeriodFacts.courtIdentity = f.lifecycleFacts.courtIdentity))

theorem dva_s7_7_limited_period_binds_same_order_and_court
    (f : DVASection7LimitedPeriodLifecycleFacts)
    (h : DVASection7LimitedPeriodLifecycleCompliant f)
    (hOpinion :
      f.limitedPeriodFacts.provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw ∧
      f.limitedPeriodFacts.furtherDealingIsInInterestsOfJustice) :
    f.limitedPeriodFacts.protectionOrderIdentity =
      f.lifecycleFacts.protectionOrderIdentity ∧
    f.limitedPeriodFacts.courtIdentity = f.lifecycleFacts.courtIdentity :=
  h.2.2 hOpinion

theorem dva_s7_7_limited_period_rejects_wrong_order
    (f : DVASection7LimitedPeriodLifecycleFacts)
    (hOpinion :
      f.limitedPeriodFacts.provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw ∧
      f.limitedPeriodFacts.furtherDealingIsInInterestsOfJustice)
    (hWrong :
      f.limitedPeriodFacts.protectionOrderIdentity ≠
        f.lifecycleFacts.protectionOrderIdentity) :
    ¬ DVASection7LimitedPeriodLifecycleCompliant f := by
  intro h
  exact hWrong (dva_s7_7_limited_period_binds_same_order_and_court f h hOpinion).1


/-- The s 7(4A) appearance order is made on evidence from the section 6
hearing and must concern the same final order, issuing/hearing court and
respondent represented by the section 6 lifecycle. The separately specified
magistrates' court under paragraph (a) is not conflated with the hearing court. -/
def DVASection7_4AAppearanceOrderMatchesLifecycle
    (appearance : DVASection7_4AAppearanceOrderFacts)
    (lifecycle : DVASection7ProtectionOrderLifecycleFacts) : Prop :=
  lifecycle.protectionOrderSource = .section6 ∧
  appearance.protectionOrderIdentity = lifecycle.protectionOrderIdentity ∧
  appearance.hearingCourtIdentity = lifecycle.courtIdentity ∧
  appearance.respondentIdentity = lifecycle.respondentIdentity

structure DVASection7_4AAppearanceOrderLifecycleFacts where
  appearanceFacts : DVASection7_4AAppearanceOrderFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_4AAppearanceOrderLifecycleCompliant
    (f : DVASection7_4AAppearanceOrderLifecycleFacts) : Prop :=
  DVASection7_4AAppearanceOrderCompliant f.appearanceFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  (f.appearanceFacts.appearanceOrderIssued →
    DVASection7_4AAppearanceOrderMatchesLifecycle
      f.appearanceFacts f.lifecycleFacts)

structure DVASection7_4AWarrantLifecycleFacts where
  warrantFacts : DVASection7_4AWarrantFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_4AWarrantLifecycleCompliant
    (f : DVASection7_4AWarrantLifecycleFacts) : Prop :=
  DVASection7_4AWarrantCompliant f.warrantFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  (f.warrantFacts.warrantIssued →
    DVASection7_4AAppearanceOrderMatchesLifecycle
      f.warrantFacts.appearanceOrderFacts f.lifecycleFacts)

structure DVASection7_4AReportLifecycleFacts where
  reportFacts : DVASection7_4AReportFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_4AReportLifecycleCompliant
    (f : DVASection7_4AReportLifecycleFacts) : Prop :=
  DVASection7_4AReportDutySatisfied f.reportFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  (f.reportFacts.appearanceOrderFacts.appearanceOrderIssued →
    DVASection7_4AAppearanceOrderMatchesLifecycle
      f.reportFacts.appearanceOrderFacts f.lifecycleFacts)

structure DVASection7_4AContextualApplicationLifecycleFacts where
  applicationFacts : DVASection7_4AContextualApplicationFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_4AContextualApplicationLifecycleCompliant
    (f : DVASection7_4AContextualApplicationLifecycleFacts) : Prop :=
  DVASection7_4AContextualApplicationSatisfied f.applicationFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  (f.applicationFacts.respondentAppearsPursuantToParagraphAOrder →
    (DVASection7_4AAppearanceOrderMatchesLifecycle
      f.applicationFacts.appearanceOrderFacts f.lifecycleFacts ∧
     DVASection7_4AAppearanceOrderMatchesLifecycle
      f.applicationFacts.reportFacts.appearanceOrderFacts f.lifecycleFacts))

structure DVASection7_4ARecordProductionLifecycleFacts where
  recordProductionFacts : DVASection7_4ARecordProductionFacts
  lifecycleFacts : DVASection7ProtectionOrderLifecycleFacts

def DVASection7_4ARecordProductionLifecycleCompliant
    (f : DVASection7_4ARecordProductionLifecycleFacts) : Prop :=
  DVASection7_4ARecordProductionCompliant f.recordProductionFacts ∧
  DVASection7ProtectionOrderLifecycleCompliant f.lifecycleFacts ∧
  (f.recordProductionFacts.recordProducedAsEvidenceAtEnquiry →
    DVASection7_4AAppearanceOrderMatchesLifecycle
      f.recordProductionFacts.appearanceOrderFacts f.lifecycleFacts)

theorem dva_s7_4a_appearance_order_binds_same_s6_order_court_and_respondent
    (f : DVASection7_4AAppearanceOrderLifecycleFacts)
    (h : DVASection7_4AAppearanceOrderLifecycleCompliant f) :
    f.appearanceFacts.protectionOrderIdentity = f.lifecycleFacts.protectionOrderIdentity ∧
    f.appearanceFacts.hearingCourtIdentity = f.lifecycleFacts.courtIdentity ∧
    f.appearanceFacts.respondentIdentity = f.lifecycleFacts.respondentIdentity :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2⟩

end DomesticViolenceAct
