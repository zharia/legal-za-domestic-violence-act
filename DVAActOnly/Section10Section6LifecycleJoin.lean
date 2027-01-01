import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.Section10Variation
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 6 and 10: final-order variation application join

A section 10 variation or setting-aside application is directed at a final
protection order issued under section 6. This composition binds the application
to the actual s 6 final-order identity, issuing court, complainant and respondent.
-/

structure DVASection10Section6VariationApplicationLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  variationApplicationFacts : DVASection10VariationApplicationFacts

def DVASection10Section6VariationApplicationLifecycleCompliant
    (f : DVASection10Section6VariationApplicationLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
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
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  courtDecisionFacts : DVASection10CourtDecisionFacts

def DVASection10Section6CourtDecisionLifecycleCompliant
    (f : DVASection10Section6CourtDecisionLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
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

theorem dva_s10_s6_court_decision_uses_same_issuing_court
    (f : DVASection10Section6CourtDecisionLifecycleFacts)
    (h : DVASection10Section6CourtDecisionLifecycleCompliant f) :
    f.courtDecisionFacts.courtDecisionCourtIdentity =
      f.section6LifecycleFacts.courtIdentity := by
  have hDecisionCourt :=
    dva_s10_2_court_order_is_made_by_application_court
      f.courtDecisionFacts h.2.1 h.2.2.1
  exact hDecisionCourt.trans h.2.2.2.2.2.2.1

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

/-- Section 10(3) clerk notice for a varied/set-aside order, joined to the
same section 6 final-order lifecycle and both parties. -/
structure DVASection10Section6ClerkNoticeLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  clerkNoticeFacts : DVASection10ClerkNoticeIdentityFacts

def DVASection10Section6ClerkNoticeLifecycleCompliant
    (f : DVASection10Section6ClerkNoticeLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection10ClerkNoticeIdentityCompliant f.clerkNoticeFacts ∧
    f.clerkNoticeFacts.baseFacts.protectionOrderVariedOrSetAside ∧
    f.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.complainantIdentity =
      f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
    f.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity

theorem dva_s10_s6_clerk_notice_join_binds_same_order_court_and_parties
    (f : DVASection10Section6ClerkNoticeLifecycleFacts)
    (h : DVASection10Section6ClerkNoticeLifecycleCompliant f) :
    f.clerkNoticeFacts.clerkCourtIdentity =
        f.section6LifecycleFacts.courtIdentity ∧
      f.clerkNoticeFacts.noticeProtectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.clerkNoticeFacts.noticeComplainantIdentity =
        f.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.clerkNoticeFacts.noticeRespondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  rcases h with ⟨_, hNotice, hVaried, hOrder, hCourt, hComplainant, hRespondent⟩
  have hNoticeFields :=
    dva_s10_3_clerk_notice_is_for_same_order_and_both_parties
      f.clerkNoticeFacts hNotice hVaried
  rcases hNoticeFields with
    ⟨hClerkCourt, hNoticeOrder, hNoticeComplainant, hNoticeRespondent⟩
  exact ⟨hClerkCourt.trans hCourt, hNoticeOrder.trans hOrder,
    hNoticeComplainant.trans hComplainant,
    hNoticeRespondent.trans hRespondent⟩

theorem dva_s10_s6_clerk_notice_join_rejects_wrong_notice_order_identity
    (f : DVASection10Section6ClerkNoticeLifecycleFacts)
    (hWrong :
      f.clerkNoticeFacts.noticeProtectionOrderIdentity ≠
        f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection10Section6ClerkNoticeLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s10_s6_clerk_notice_join_binds_same_order_court_and_parties f h
  exact hWrong hSame.2.1

theorem dva_s10_s6_clerk_notice_join_rejects_wrong_notice_respondent_identity
    (f : DVASection10Section6ClerkNoticeLifecycleFacts)
    (hWrong :
      f.clerkNoticeFacts.noticeRespondentIdentity ≠
        f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection10Section6ClerkNoticeLifecycleCompliant f := by
  intro h
  have hSame :=
    dva_s10_s6_clerk_notice_join_binds_same_order_court_and_parties f h
  exact hWrong hSame.2.2.2




/-! ## U-225 — typed prescribed application evidence in s 10/s 6 compositions

The standalone prescribed-use consumer for s 10(1)(a) already bound evidence
to the application notice and target protection order. These wrappers ensure
that the very same application record is used by the s 6 lifecycle, the s 10
court-decision route and the s 10(3) clerk-notice route.
-/

/-- The s 10(1)(a) prescribed-manner evidence is attached to the same
application facts that are joined to the s 6 final-order lifecycle. -/
structure DVASection10Section6VariationApplicationPrescribedLifecycleFacts where
  lifecycleFacts : DVASection10Section6VariationApplicationLifecycleFacts
  prescribedApplicationFacts : DVASection10ApplicationPrescribedLinkFacts

def DVASection10Section6VariationApplicationPrescribedLifecycleCompliant
    (f : DVASection10Section6VariationApplicationPrescribedLifecycleFacts) : Prop :=
  DVASection10Section6VariationApplicationLifecycleCompliant f.lifecycleFacts ∧
    DVASection10ApplicationPrescribedLinked f.prescribedApplicationFacts ∧
    f.prescribedApplicationFacts.applicationFacts =
      f.lifecycleFacts.variationApplicationFacts

theorem dva_s10_s6_prescribed_application_uses_same_application_and_order
    (f : DVASection10Section6VariationApplicationPrescribedLifecycleFacts)
    (h : DVASection10Section6VariationApplicationPrescribedLifecycleCompliant f)
    (hApplication : f.lifecycleFacts.variationApplicationFacts.applicationMade) :
    f.prescribedApplicationFacts.prescribedMannerEvidence.useSite =
        .section10VariationApplicationManner ∧
      f.prescribedApplicationFacts.prescribedMannerEvidence.eventIdentity =
        f.lifecycleFacts.variationApplicationFacts.applicationNoticeIdentity ∧
      f.prescribedApplicationFacts.prescribedMannerEvidence.matterIdentity =
        f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity := by
  have hSame := h.2.2
  have hPrescribedApplication :
      f.prescribedApplicationFacts.applicationFacts.applicationMade := by
    rw [hSame]
    exact hApplication
  have hEvidence :=
    dva_s10_1_a_application_requires_prescribed_manner_evidence
      f.prescribedApplicationFacts h.2.1 hPrescribedApplication
  have hNotice := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.applicationNoticeIdentity)
    hSame
  have hPrescribedOrder := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.protectionOrderIdentity)
    hSame
  have hOrder := h.1.2.2.2.2.1
  exact ⟨hEvidence.1, hEvidence.2.1.trans hNotice,
    (hEvidence.2.2.trans hPrescribedOrder).trans hOrder⟩

theorem dva_s10_s6_prescribed_application_rejects_detached_application
    (f : DVASection10Section6VariationApplicationPrescribedLifecycleFacts)
    (hDetached :
      f.prescribedApplicationFacts.applicationFacts ≠
        f.lifecycleFacts.variationApplicationFacts) :
    ¬ DVASection10Section6VariationApplicationPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2

/-- Court-decision lifecycle with typed prescribed evidence for the same
s 10(1)(a) application that grounds the decision. -/
structure DVASection10Section6CourtDecisionPrescribedLifecycleFacts where
  lifecycleFacts : DVASection10Section6CourtDecisionLifecycleFacts
  prescribedApplicationFacts : DVASection10ApplicationPrescribedLinkFacts

def DVASection10Section6CourtDecisionPrescribedLifecycleCompliant
    (f : DVASection10Section6CourtDecisionPrescribedLifecycleFacts) : Prop :=
  DVASection10Section6CourtDecisionLifecycleCompliant f.lifecycleFacts ∧
    DVASection10ApplicationPrescribedLinked f.prescribedApplicationFacts ∧
    f.prescribedApplicationFacts.applicationFacts =
      f.lifecycleFacts.courtDecisionFacts.proceedingsFacts.applicationFacts

theorem dva_s10_s6_court_decision_prescribed_application_uses_same_application
    (f : DVASection10Section6CourtDecisionPrescribedLifecycleFacts)
    (h : DVASection10Section6CourtDecisionPrescribedLifecycleCompliant f)
    (hApplication :
      f.lifecycleFacts.courtDecisionFacts.proceedingsFacts.applicationFacts.applicationMade) :
    f.prescribedApplicationFacts.prescribedMannerEvidence.eventIdentity =
      f.lifecycleFacts.courtDecisionFacts.proceedingsFacts.applicationFacts.applicationNoticeIdentity ∧
    f.prescribedApplicationFacts.prescribedMannerEvidence.matterIdentity =
      f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity := by
  have hSame := h.2.2
  have hPrescribedApplication :
      f.prescribedApplicationFacts.applicationFacts.applicationMade := by
    rw [hSame]
    exact hApplication
  have hEvidence :=
    dva_s10_1_a_application_requires_prescribed_manner_evidence
      f.prescribedApplicationFacts h.2.1 hPrescribedApplication
  have hNotice := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.applicationNoticeIdentity)
    hSame
  have hPrescribedOrder := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.protectionOrderIdentity)
    hSame
  have hOrder := h.1.2.2.2.2.2.1
  exact ⟨hEvidence.2.1.trans hNotice,
    (hEvidence.2.2.trans hPrescribedOrder).trans hOrder⟩

theorem dva_s10_s6_court_decision_prescribed_application_rejects_detached_application
    (f : DVASection10Section6CourtDecisionPrescribedLifecycleFacts)
    (hDetached :
      f.prescribedApplicationFacts.applicationFacts ≠
        f.lifecycleFacts.courtDecisionFacts.proceedingsFacts.applicationFacts) :
    ¬ DVASection10Section6CourtDecisionPrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2

/-- Clerk-notice lifecycle with the original application prescribed-use
evidence still attached to the same application that produced the decision. -/
structure DVASection10Section6ClerkNoticePrescribedLifecycleFacts where
  lifecycleFacts : DVASection10Section6ClerkNoticeLifecycleFacts
  prescribedApplicationFacts : DVASection10ApplicationPrescribedLinkFacts
  prescribedOutcomeNoticeFacts : DVASection10OutcomeNoticePrescribedLinkFacts

def DVASection10Section6ClerkNoticePrescribedLifecycleCompliant
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts) : Prop :=
  DVASection10Section6ClerkNoticeLifecycleCompliant f.lifecycleFacts ∧
    DVASection10ApplicationPrescribedLinked f.prescribedApplicationFacts ∧
    f.prescribedApplicationFacts.applicationFacts =
      f.lifecycleFacts.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts ∧
    DVASection10OutcomeNoticePrescribedLinked f.prescribedOutcomeNoticeFacts ∧
    f.prescribedOutcomeNoticeFacts.noticeFacts = f.lifecycleFacts.clerkNoticeFacts

theorem dva_s10_s6_clerk_notice_prescribed_application_uses_same_application
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (h : DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f)
    (hApplication :
      f.lifecycleFacts.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.applicationMade) :
    f.prescribedApplicationFacts.prescribedMannerEvidence.eventIdentity =
      f.lifecycleFacts.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts.applicationNoticeIdentity ∧
    f.prescribedApplicationFacts.prescribedMannerEvidence.matterIdentity =
      f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity := by
  have hSame := h.2.2.1
  have hPrescribedApplication :
      f.prescribedApplicationFacts.applicationFacts.applicationMade := by
    rw [hSame]
    exact hApplication
  have hEvidence :=
    dva_s10_1_a_application_requires_prescribed_manner_evidence
      f.prescribedApplicationFacts h.2.1 hPrescribedApplication
  have hNotice := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.applicationNoticeIdentity)
    hSame
  have hPrescribedOrder := congrArg
    (fun a : DVASection10VariationApplicationFacts => a.protectionOrderIdentity)
    hSame
  have hOrder := h.1.2.2.2.1
  exact ⟨hEvidence.2.1.trans hNotice,
    (hEvidence.2.2.trans hPrescribedOrder).trans hOrder⟩

theorem dva_s10_s6_clerk_notice_prescribed_application_rejects_detached_application
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (hDetached :
      f.prescribedApplicationFacts.applicationFacts ≠
        f.lifecycleFacts.clerkNoticeFacts.decisionFacts.proceedingsFacts.applicationFacts) :
    ¬ DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2.1


/-- The prescribed s 10(3) notice belongs to the same varied/set-aside
outcome, notice event and s 6 final order as the clerk-notice lifecycle. -/
theorem dva_s10_s6_clerk_notice_prescribed_outcome_uses_same_notice_and_order
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (h : DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f)
    (hVaried :
      f.lifecycleFacts.clerkNoticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    f.prescribedOutcomeNoticeFacts.prescribedNoticeEvidence.useSite =
        .section10VariationOutcomeNotice ∧
      f.prescribedOutcomeNoticeFacts.prescribedNoticeEvidence.eventIdentity =
        f.lifecycleFacts.clerkNoticeFacts.baseFacts.noticeIdentity ∧
      f.prescribedOutcomeNoticeFacts.prescribedNoticeEvidence.matterIdentity =
        f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity := by
  have hSameNotice := h.2.2.2.2
  have hVariedNotice :
      f.prescribedOutcomeNoticeFacts.noticeFacts.baseFacts.protectionOrderVariedOrSetAside := by
    rw [hSameNotice]
    exact hVaried
  have hEvidence :=
    dva_s10_3_notice_requires_prescribed_notice_evidence
      f.prescribedOutcomeNoticeFacts h.2.2.2.1 hVariedNotice
  have hNoticeEvent := congrArg
    (fun n : DVASection10ClerkNoticeIdentityFacts => n.baseFacts.noticeIdentity)
    hSameNotice
  have hNoticeOrder := congrArg
    (fun n : DVASection10ClerkNoticeIdentityFacts => n.noticeProtectionOrderIdentity)
    hSameNotice
  have hLifecycleOrder :=
    dva_s10_s6_clerk_notice_join_binds_same_order_court_and_parties
      f.lifecycleFacts h.1
  exact ⟨hEvidence.1, hEvidence.2.1.trans hNoticeEvent,
    (hEvidence.2.2.trans hNoticeOrder).trans hLifecycleOrder.2.1⟩

theorem dva_s10_s6_clerk_notice_prescribed_outcome_rejects_detached_notice
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (hDetached :
      f.prescribedOutcomeNoticeFacts.noticeFacts ≠
        f.lifecycleFacts.clerkNoticeFacts) :
    ¬ DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f := by
  intro h
  exact hDetached h.2.2.2.2

theorem dva_s10_s6_clerk_notice_prescribed_outcome_rejects_wrong_notice_event
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (h : DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f)
    (hVaried :
      f.lifecycleFacts.clerkNoticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      f.prescribedOutcomeNoticeFacts.prescribedNoticeEvidence.eventIdentity ≠
        f.lifecycleFacts.clerkNoticeFacts.baseFacts.noticeIdentity) :
    False := by
  have hSameNotice := h.2.2.2.2
  have hVariedNotice :
      f.prescribedOutcomeNoticeFacts.noticeFacts.baseFacts.protectionOrderVariedOrSetAside := by
    rw [hSameNotice]
    exact hVaried
  have hEvidence :=
    dva_s10_3_notice_requires_prescribed_notice_evidence
      f.prescribedOutcomeNoticeFacts h.2.2.2.1 hVariedNotice
  have hNoticeEvent := congrArg
    (fun n : DVASection10ClerkNoticeIdentityFacts => n.baseFacts.noticeIdentity)
    hSameNotice
  exact hWrong (hEvidence.2.1.trans hNoticeEvent)

theorem dva_s10_s6_clerk_notice_prescribed_outcome_rejects_wrong_order
    (f : DVASection10Section6ClerkNoticePrescribedLifecycleFacts)
    (h : DVASection10Section6ClerkNoticePrescribedLifecycleCompliant f)
    (hVaried :
      f.lifecycleFacts.clerkNoticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hWrong :
      f.prescribedOutcomeNoticeFacts.prescribedNoticeEvidence.matterIdentity ≠
        f.lifecycleFacts.section6LifecycleFacts.finalOrderIdentity) :
    False := by
  have hSameNotice := h.2.2.2.2
  have hVariedNotice :
      f.prescribedOutcomeNoticeFacts.noticeFacts.baseFacts.protectionOrderVariedOrSetAside := by
    rw [hSameNotice]
    exact hVaried
  have hEvidence :=
    dva_s10_3_notice_requires_prescribed_notice_evidence
      f.prescribedOutcomeNoticeFacts h.2.2.2.1 hVariedNotice
  have hNoticeOrder := congrArg
    (fun n : DVASection10ClerkNoticeIdentityFacts => n.noticeProtectionOrderIdentity)
    hSameNotice
  have hLifecycleOrder :=
    dva_s10_s6_clerk_notice_join_binds_same_order_court_and_parties
      f.lifecycleFacts h.1
  exact hWrong ((hEvidence.2.2.trans hNoticeOrder).trans hLifecycleOrder.2.1)

end DomesticViolenceAct
