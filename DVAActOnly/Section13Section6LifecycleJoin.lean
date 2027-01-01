import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section13SharedResidenceEndToEnd

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 13: final-order service document join

The s 13 shared-residence document groups expressly include the s 6(5)(a)
respondent-side original order and the s 6(5)(b) complainant-side certified
order copy/original warrant. This composition binds the s 13 service document
to the corresponding document identity in the s 6 final-order lifecycle.
-/

structure DVASection13Section6FinalOrderServiceLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  section13ServiceFacts : DVASection13SharedResidenceEndToEndFacts

def DVASection13Section6FinalOrderServiceLifecycleCompliant
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection13SharedResidenceEndToEndCompliant f.section13ServiceFacts ∧
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection = .section6FinalOrder ∧
    (match f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup with
     | .documentsUnderSection5_3aOr5_4Or6_5a =>
         (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
            f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.respondentIdentity)
     | .documentsUnderSection5_7cOr6_5b =>
         ((f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
            f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.complainantIdentity))

theorem dva_s13_s6_join_requires_section6_document_source
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection = .section6FinalOrder :=
  h.2.2.1

theorem dva_s13_s6_join_rejects_section5_document_source
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentSourceSection ≠ .section6FinalOrder) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  exact hWrong (dva_s13_s6_join_requires_section6_document_source f h)

theorem dva_s13_s6_shared_residence_document_group_binds_same_s6_document_and_party
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f) :
    match f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup with
    | .documentsUnderSection5_3aOr5_4Or6_5a =>
        (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
            f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.respondentIdentity)
    | .documentsUnderSection5_7cOr6_5b =>
        ((f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
            f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
              f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
          f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
            f.section6LifecycleFacts.serviceFacts.complainantIdentity) :=
  h.2.2.2

theorem dva_s13_s6_respondent_document_route_uses_same_final_order
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a) :
    f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.respondentServiceOrderIdentity ∧
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  have hRoute := h.2.2.2
  simp [hGroup] at hRoute
  exact hRoute

theorem dva_s13_s6_complainant_document_route_uses_same_order_or_warrant
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (h : DVASection13Section6FinalOrderServiceLifecycleCompliant f)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b) :
    (f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceOrderIdentity ∨
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity =
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) ∧
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity =
        f.section6LifecycleFacts.serviceFacts.complainantIdentity := by
  have hRoute := h.2.2.2
  simp [hGroup] at hRoute
  exact hRoute

theorem dva_s13_s6_join_rejects_wrong_respondent_order_document
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.respondentServiceOrderIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame := dva_s13_s6_respondent_document_route_uses_same_final_order f h hGroup
  exact hWrong hSame.1

theorem dva_s13_s6_join_rejects_wrong_respondent_recipient_identity
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_3aOr5_4Or6_5a)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_respondent_document_route_uses_same_final_order f h hGroup
  exact hWrong hSame.2

theorem dva_s13_s6_join_rejects_wrong_complainant_recipient_identity
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b)
    (hWrong :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.recipientIdentity ≠
        f.section6LifecycleFacts.serviceFacts.complainantIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_complainant_document_route_uses_same_order_or_warrant f h hGroup
  exact hWrong hSame.2

theorem dva_s13_s6_join_rejects_wrong_complainant_order_or_warrant_document
    (f : DVASection13Section6FinalOrderServiceLifecycleFacts)
    (hGroup :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentGroup =
        .documentsUnderSection5_7cOr6_5b)
    (hWrongOrder :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceOrderIdentity)
    (hWrongWarrant :
      f.section13ServiceFacts.sharedResidenceFacts.serviceFacts.documentIdentity ≠
        f.section6LifecycleFacts.complainantServiceWarrantIdentity) :
    ¬ DVASection13Section6FinalOrderServiceLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s13_s6_complainant_document_route_uses_same_order_or_warrant f h hGroup
  rcases hSame.1 with hOrder | hWarrant
  · exact hWrongOrder hOrder
  · exact hWrongWarrant hWarrant

end DomesticViolenceAct
