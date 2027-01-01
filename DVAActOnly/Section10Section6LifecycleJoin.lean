import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section10Variation

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 10: final-order variation application join

A section 10 variation or setting-aside application is directed at a final
protection order issued under section 6. This composition binds the application
to the actual s 6 final-order identity, issuing court, complainant and respondent.
-/

structure DVASection10Section6VariationApplicationLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  variationApplicationFacts : DVASection10VariationApplicationFacts

def DVASection10Section6VariationApplicationLifecycleCompliant
    (f : DVASection10Section6VariationApplicationLifecycleFacts) : Prop :=
  DVASection6FinalOrderCaptureLifecycleCompliant f.section6LifecycleFacts ∧
    DVASection10VariationApplicationCompliant f.variationApplicationFacts ∧
    f.variationApplicationFacts.applicationMade ∧
    f.variationApplicationFacts.protectionOrderIssuedUnderSection6 ∧
    f.variationApplicationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.variationApplicationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.variationApplicationFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
    f.variationApplicationFacts.complainantIdentity =
      f.section6LifecycleFacts.serviceFacts.complainantIdentity

theorem dva_s10_s6_join_binds_same_order_court_complainant_and_respondent
    (f : DVASection10Section6VariationApplicationLifecycleFacts)
    (h : DVASection10Section6VariationApplicationLifecycleCompliant f) :
    f.variationApplicationFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.variationApplicationFacts.courtIdentity =
        f.section6LifecycleFacts.courtIdentity ∧
      f.variationApplicationFacts.complainantIdentity =
        f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.variationApplicationFacts.respondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  rcases h with ⟨_, _, _, _, hOrder, hCourt, hRespondent, hComplainant⟩
  exact ⟨hOrder, hCourt, hComplainant, hRespondent⟩

theorem dva_s10_s6_join_rejects_wrong_order_identity
    (f : DVASection10Section6VariationApplicationLifecycleFacts)
    (hWrong :
      f.variationApplicationFacts.protectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection10Section6VariationApplicationLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, hOrder, _, _, _⟩
  exact hWrong hOrder

theorem dva_s10_s6_join_rejects_wrong_issuing_court
    (f : DVASection10Section6VariationApplicationLifecycleFacts)
    (hWrong :
      f.variationApplicationFacts.courtIdentity ≠
        f.section6LifecycleFacts.courtIdentity) :
    ¬ DVASection10Section6VariationApplicationLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hCourt, _, _⟩
  exact hWrong hCourt

theorem dva_s10_s6_join_rejects_wrong_respondent
    (f : DVASection10Section6VariationApplicationLifecycleFacts)
    (hWrong :
      f.variationApplicationFacts.respondentIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection10Section6VariationApplicationLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, hRespondent, _⟩
  exact hWrong hRespondent

theorem dva_s10_s6_join_rejects_wrong_complainant
    (f : DVASection10Section6VariationApplicationLifecycleFacts)
    (hWrong :
      f.variationApplicationFacts.complainantIdentity ≠
        f.section6LifecycleFacts.serviceFacts.complainantIdentity) :
    ¬ DVASection10Section6VariationApplicationLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hComplainant⟩
  exact hWrong hComplainant

/-- Full s 10 court-decision route joined to the same s 6 final order. -/
structure DVASection10Section6CourtDecisionLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  courtDecisionFacts : DVASection10CourtDecisionFacts

def DVASection10Section6CourtDecisionLifecycleCompliant
    (f : DVASection10Section6CourtDecisionLifecycleFacts) : Prop :=
  DVASection6FinalOrderCaptureLifecycleCompliant f.section6LifecycleFacts ∧
    DVASection10CourtDecisionCompliant f.courtDecisionFacts ∧
    f.courtDecisionFacts.courtOrderIssued ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.applicationMade ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.protectionOrderIssuedUnderSection6 ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.complainantIdentity =
      f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
    f.courtDecisionFacts.courtOrderProtectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity

theorem dva_s10_s6_court_decision_join_binds_same_order_court_and_parties
    (f : DVASection10Section6CourtDecisionLifecycleFacts)
    (h : DVASection10Section6CourtDecisionLifecycleCompliant f) :
    f.courtDecisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.courtDecisionFacts.proceedingsFacts.applicationFacts.courtIdentity =
        f.section6LifecycleFacts.courtIdentity ∧
      f.courtDecisionFacts.proceedingsFacts.applicationFacts.complainantIdentity =
        f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.courtDecisionFacts.proceedingsFacts.applicationFacts.respondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
      f.courtDecisionFacts.courtOrderProtectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity := by
  rcases h with ⟨_, _, _, _, _, hOrder, hCourt, hRespondent, hComplainant, hCourtOrder⟩
  exact ⟨hOrder, hCourt, hComplainant, hRespondent, hCourtOrder⟩

theorem dva_s10_s6_court_decision_join_rejects_wrong_court_order_identity
    (f : DVASection10Section6CourtDecisionLifecycleFacts)
    (hWrong :
      f.courtDecisionFacts.courtOrderProtectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection10Section6CourtDecisionLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hCourtOrder⟩
  exact hWrong hCourtOrder

theorem dva_s10_s6_court_decision_join_rejects_wrong_application_order_identity
    (f : DVASection10Section6CourtDecisionLifecycleFacts)
    (hWrong :
      f.courtDecisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection10Section6CourtDecisionLifecycleCompliant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hOrder, _, _, _, _⟩
  exact hWrong hOrder

end DomesticViolenceAct
