import DVAActOnly.Section5CaptureLifecycle
import DVAActOnly.Section8BreachResponse

namespace DomesticViolenceAct

/-!
# DVA sections 5 and 8: interim-order/warrant lifecycle join

The section 8 warrant authorisation must concern the same s 5(2) interim
protection order and issuing court. If the warrant is handed to a SAPS member,
the respondent identity in the handover must also match the respondent in the
s 5 interim-order application/issuance record.
-/

/-- End-to-end join from a s 5(2) interim-order capture/notification lifecycle
to its s 8 warrant authorisation and conditional breach-response handover. -/
structure DVASection8Section5InterimOrderLifecycleFacts where
  section5LifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  section8BreachResponseFacts : DVASection8BreachResponseFacts

def DVASection8Section5InterimOrderLifecycleCompliant
    (f : DVASection8Section5InterimOrderLifecycleFacts) : Prop :=
  DVASection5InterimOrderCaptureNotificationLinked f.section5LifecycleFacts ∧
    DVASection8WarrantLifecycleCompliant
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIssued ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
      f.section5LifecycleFacts.orderIdentity ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity =
      f.section5LifecycleFacts.orderFacts.applicationCourtIdentity ∧
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
      .section5Interim ∧
    ¬ f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 ∧
    (f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember →
      (f.section8BreachResponseFacts.handoverFacts.protectionOrderIdentity =
          f.section5LifecycleFacts.orderIdentity ∧
        f.section8BreachResponseFacts.handoverFacts.respondentIdentity =
          f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity ∧
        DVASection8BreachResponseCompliant f.section8BreachResponseFacts))

theorem dva_s8_s5_interim_order_join_binds_same_order_court_and_s5_context
    (f : DVASection8Section5InterimOrderLifecycleFacts)
    (h : DVASection8Section5InterimOrderLifecycleCompliant f) :
    f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
        f.section5LifecycleFacts.orderIdentity ∧
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity =
        f.section5LifecycleFacts.orderFacts.applicationCourtIdentity ∧
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
        .section5Interim ∧
      ¬ f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 := by
  rcases h with ⟨_, _, _, hOrder, hCourt, hSource, hContext, _⟩
  exact ⟨hOrder, hCourt, hSource, hContext⟩

theorem dva_s8_s5_interim_order_join_binds_same_respondent_when_handed_over
    (f : DVASection8Section5InterimOrderLifecycleFacts)
    (h : DVASection8Section5InterimOrderLifecycleCompliant f)
    (hHanded : f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember) :
    f.section8BreachResponseFacts.handoverFacts.respondentIdentity =
      f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, hHandover⟩
  exact (hHandover hHanded).2.1

theorem dva_s8_s5_interim_order_join_rejects_wrong_order_identity
    (f : DVASection8Section5InterimOrderLifecycleFacts)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity ≠
        f.section5LifecycleFacts.orderIdentity) :
    ¬ DVASection8Section5InterimOrderLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, hOrder, _, _, _, _⟩
  exact hWrong hOrder

theorem dva_s8_s5_interim_order_join_rejects_wrong_issuing_court
    (f : DVASection8Section5InterimOrderLifecycleFacts)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity ≠
        f.section5LifecycleFacts.orderFacts.applicationCourtIdentity) :
    ¬ DVASection8Section5InterimOrderLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, hCourt, _, _, _⟩
  exact hWrong hCourt

theorem dva_s8_s5_interim_order_join_rejects_wrong_respondent_when_handed_over
    (f : DVASection8Section5InterimOrderLifecycleFacts)
    (hHanded : f.section8BreachResponseFacts.handoverFacts.warrantHandedToSAPSMember)
    (hWrong :
      f.section8BreachResponseFacts.handoverFacts.respondentIdentity ≠
        f.section5LifecycleFacts.orderFacts.applicationRespondentIdentity) :
    ¬ DVASection8Section5InterimOrderLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s8_s5_interim_order_join_binds_same_respondent_when_handed_over
      f h hHanded
  exact hWrong hSame

end DomesticViolenceAct
