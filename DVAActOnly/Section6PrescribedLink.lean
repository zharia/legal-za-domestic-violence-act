import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.ClerkConsumersSections5And6
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “prescribed” → section 6 operational consumers

Three final-order form routes, two return-date notification routes, final-order
service and police-station forwarding are joined to the current s 1 definition.
Each evidence record binds to the order, notification, service or forwarding
event and its statutory matter.
-/

/-! ## ss 6(1), 6(1A) and 6(4) — prescribed final-order form -/

structure DVASection6FinalOrderPrescribedLinkFacts where
  orderFacts : DVASection6FinalProtectionOrderFacts
  s1FormEvidence : DVASection1PrescribedUseEvidence
  s1AFormEvidence : DVASection1PrescribedUseEvidence
  s4FormEvidence : DVASection1PrescribedUseEvidence

def DVASection6FinalOrderPrescribedLinked
    (f : DVASection6FinalOrderPrescribedLinkFacts) : Prop :=
  DVASection6FinalProtectionOrderCompliant f.orderFacts ∧
  (f.orderFacts.route = .respondentAbsentAfterSection5_3 →
    (f.orderFacts.finalProtectionOrderIssued →
      DVASection1PrescribedUseEvidenceQualifies f.s1FormEvidence
        .section6FinalOrderFormS1
        f.orderFacts.finalOrderIdentity f.orderFacts.finalOrderIdentity)) ∧
  (f.orderFacts.route = .respondentAbsentAfterSection5_4 →
    (f.orderFacts.finalProtectionOrderIssued →
      DVASection1PrescribedUseEvidenceQualifies f.s1AFormEvidence
        .section6FinalOrderFormS1A
        f.orderFacts.finalOrderIdentity f.orderFacts.finalOrderIdentity)) ∧
  (f.orderFacts.route = .respondentAppearsAndOpposes →
    (f.orderFacts.finalProtectionOrderIssued →
      DVASection1PrescribedUseEvidenceQualifies f.s4FormEvidence
        .section6FinalOrderFormS4
        f.orderFacts.finalOrderIdentity f.orderFacts.finalOrderIdentity))

theorem dva_s6_1_final_order_requires_section1_prescribed_form
    (f : DVASection6FinalOrderPrescribedLinkFacts)
    (h : DVASection6FinalOrderPrescribedLinked f)
    (hRoute : f.orderFacts.route = .respondentAbsentAfterSection5_3)
    (hIssued : f.orderFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies f.s1FormEvidence.prescribedMatter := by
  exact ((h.2.1 hRoute) hIssued).2.2.2.2

theorem dva_s6_1A_final_order_requires_section1_prescribed_form
    (f : DVASection6FinalOrderPrescribedLinkFacts)
    (h : DVASection6FinalOrderPrescribedLinked f)
    (hRoute : f.orderFacts.route = .respondentAbsentAfterSection5_4)
    (hIssued : f.orderFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies f.s1AFormEvidence.prescribedMatter := by
  exact ((h.2.2.1 hRoute) hIssued).2.2.2.2

theorem dva_s6_4_opposed_final_order_requires_section1_prescribed_form
    (f : DVASection6FinalOrderPrescribedLinkFacts)
    (h : DVASection6FinalOrderPrescribedLinked f)
    (hRoute : f.orderFacts.route = .respondentAppearsAndOpposes)
    (hIssued : f.orderFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies f.s4FormEvidence.prescribedMatter := by
  exact ((h.2.2.2 hRoute) hIssued).2.2.2.2

/-! ## s 6(2A)(a) — extended-date notification -/

structure DVASection6ExtendedDateNotificationPrescribedLinkFacts where
  notificationFacts : DVASection6ClerkReturnDateNotificationFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection6ExtendedDateNotificationPrescribedLinked
    (f : DVASection6ExtendedDateNotificationPrescribedLinkFacts) : Prop :=
  DVASection6_2AClerkReturnDateNotificationSatisfied f.notificationFacts ∧
  ((f.notificationFacts.respondentAppeared ∧
      ¬ f.notificationFacts.complainantAppeared) →
    (DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section6ExtendedDateNotificationForm
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.extendedDateIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section6ExtendedDateNotificationManner
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.extendedDateIdentity)) ∧
  ((¬ f.notificationFacts.respondentAppeared ∧
      ¬ f.notificationFacts.complainantAppeared) →
    (DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section6ExtendedDateNotificationForm
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.extendedDateIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section6ExtendedDateNotificationManner
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.extendedDateIdentity))

theorem dva_s6_2A_extended_date_notification_requires_prescribed_form_and_manner
    (f : DVASection6ExtendedDateNotificationPrescribedLinkFacts)
    (h : DVASection6ExtendedDateNotificationPrescribedLinked f)
    (hRespondentOnly :
      f.notificationFacts.respondentAppeared ∧
        ¬ f.notificationFacts.complainantAppeared) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2.1 hRespondentOnly with ⟨hForm,hManner⟩
  exact ⟨hForm.2.2.2.2,hManner.2.2.2.2⟩

theorem dva_s6_2A_no_absence_route_requires_no_notification_evidence
    (f : DVASection6ExtendedDateNotificationPrescribedLinkFacts)
    (hBase : DVASection6_2AClerkReturnDateNotificationSatisfied f.notificationFacts)
    (hNoRoute :
      ¬ (f.notificationFacts.respondentAppeared ∧
        ¬ f.notificationFacts.complainantAppeared))
    (hNoRouteBoth :
      ¬ (¬ f.notificationFacts.respondentAppeared ∧
        ¬ f.notificationFacts.complainantAppeared)) :
    DVASection6ExtendedDateNotificationPrescribedLinked f := by
  exact ⟨hBase,
    fun hRoute => False.elim (hNoRoute hRoute),
    fun hRoute => False.elim (hNoRouteBoth hRoute)⟩

/-! ## s 6(2B)(b) — new return-date notification -/

structure DVASection6NewReturnDateNotificationPrescribedLinkFacts where
  notificationFacts : DVASection6ClerkNewReturnDateNotificationFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection6NewReturnDateNotificationPrescribedLinked
    (f : DVASection6NewReturnDateNotificationPrescribedLinkFacts) : Prop :=
  DVASection6_2BClerkNewReturnDateNotificationSatisfied f.notificationFacts ∧
  (f.notificationFacts.newReturnDateSetForOralEvidence →
    (DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section6NewReturnDateNotificationForm
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.newReturnDateIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section6NewReturnDateNotificationManner
      f.notificationFacts.notificationEventIdentity
      f.notificationFacts.newReturnDateIdentity))

theorem dva_s6_2B_new_return_date_notification_requires_prescribed_form_and_manner
    (f : DVASection6NewReturnDateNotificationPrescribedLinkFacts)
    (h : DVASection6NewReturnDateNotificationPrescribedLinked f)
    (hSet : f.notificationFacts.newReturnDateSetForOralEvidence) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hSet with ⟨hForm,hManner⟩
  exact ⟨hForm.2.2.2.2,hManner.2.2.2.2⟩

/-! ## s 6(5) — service of final order in prescribed manner -/

structure DVASection6FinalOrderServicePrescribedLinkFacts where
  serviceFacts : DVASection6FinalOrderServiceFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection6FinalOrderServicePrescribedLinked
    (f : DVASection6FinalOrderServicePrescribedLinkFacts) : Prop :=
  DVASection6FinalOrderServiceDutySatisfied f.serviceFacts ∧
  (f.serviceFacts.finalProtectionOrderIssued →
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section6FinalOrderServiceManner
      f.serviceFacts.serviceEventIdentity
      f.serviceFacts.finalOrderIdentity)

theorem dva_s6_5_final_order_service_requires_section1_prescribed_manner
    (f : DVASection6FinalOrderServicePrescribedLinkFacts)
    (h : DVASection6FinalOrderServicePrescribedLinked f)
    (hIssued : f.serviceFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hIssued with ⟨_, _, _, _, _, _, _, _, hPrescribed⟩
  exact hPrescribed

/-! ## s 6(6)(a) — immediate forwarding to chosen police station -/

structure DVASection6PoliceForwardingPrescribedLinkFacts where
  forwardingFacts : DVASection6PoliceForwardingFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection6PoliceForwardingPrescribedLinked
    (f : DVASection6PoliceForwardingPrescribedLinkFacts) : Prop :=
  DVASection6PoliceForwardingDutySatisfied f.forwardingFacts ∧
  (f.forwardingFacts.finalProtectionOrderIssued →
    DVASection1PrescribedUseEvidenceQualifies f.mannerEvidence
      .section6PoliceForwardingManner
      f.forwardingFacts.forwardingEventIdentity
      f.forwardingFacts.finalOrderIdentity)

theorem dva_s6_6_a_forwarding_requires_section1_prescribed_manner
    (f : DVASection6PoliceForwardingPrescribedLinkFacts)
    (h : DVASection6PoliceForwardingPrescribedLinked f)
    (hIssued : f.forwardingFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hIssued with ⟨_, _, _, hPrescribed⟩
  exact hPrescribed

end DomesticViolenceAct
