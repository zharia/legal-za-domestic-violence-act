import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section8BreachResponse

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 8: final-order/warrant lifecycle join

The section 8 warrant authorisation must concern the same section 6 final
protection order and issuing court. If the warrant is handed to a SAPS member,
the respondent identity in the handover must also match the respondent in the
section 6 final-order service lifecycle.
-/

/-- End-to-end join from a section 6 final-order lifecycle to its section 8
warrant authorisation and conditional breach-response handover. -/
structure DVASection8Section6FinalOrderLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  section8BreachResponseFacts : DVASection8BreachResponseFacts

def DVASection8Section6FinalOrderLifecycleCompliant
    (f : DVASection8Section6FinalOrderLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection8WarrantLifecycleCompliant
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIssued ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
      .section6Final ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 ∧
    (f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember →
      (f.section8BreachResponseFacts.handoverFacts.protectionOrderIdentity =
          f.section6LifecycleFacts.finalOrderIdentity ∧
        f.section8BreachResponseFacts.handoverFacts.respondentIdentity =
          f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
        DVASection8BreachResponseCompliant f.section8BreachResponseFacts))

theorem dva_s8_s6_final_order_join_binds_same_order_court_and_section6_context
    (f : DVASection8Section6FinalOrderLifecycleFacts)
    (h : DVASection8Section6FinalOrderLifecycleCompliant f) :
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity =
        f.section6LifecycleFacts.courtIdentity ∧
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
        .section6Final ∧
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 := by
  rcases h with ⟨_, _, _, hOrder, hCourt, hSource, hContext, _⟩
  exact ⟨hOrder, hCourt, hSource, hContext⟩

theorem dva_s8_s6_final_order_join_binds_same_respondent_when_handed_over
    (f : DVASection8Section6FinalOrderLifecycleFacts)
    (h : DVASection8Section6FinalOrderLifecycleCompliant f)
    (hHanded : f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember) :
    f.section8BreachResponseFacts.handoverFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, hHandover⟩
  exact (hHandover hHanded).2.1

theorem dva_s8_s6_final_order_join_rejects_wrong_order_identity
    (f : DVASection8Section6FinalOrderLifecycleFacts)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection8Section6FinalOrderLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, hOrder, _, _, _, _⟩
  exact hWrong hOrder

theorem dva_s8_s6_final_order_join_rejects_wrong_issuing_court
    (f : DVASection8Section6FinalOrderLifecycleFacts)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity ≠
        f.section6LifecycleFacts.courtIdentity) :
    ¬ DVASection8Section6FinalOrderLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, hCourt, _, _, _⟩
  exact hWrong hCourt


theorem dva_s8_s6_final_order_join_rejects_wrong_respondent_when_handed_over
    (f : DVASection8Section6FinalOrderLifecycleFacts)
    (hHanded : f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.respondentIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection8Section6FinalOrderLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s8_s6_final_order_join_binds_same_respondent_when_handed_over
      f h hHanded
  exact hWrong hSame

end DomesticViolenceAct
