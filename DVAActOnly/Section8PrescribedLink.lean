import DVAActOnly.Section8WarrantLifecycle
import DVAActOnly.Section8BreachResponse
import DVAActOnly.Section8Section5LifecycleJoin
import DVAActOnly.Section8Section6LifecycleJoin
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# Section 1 “prescribed” → section 8 operational consumers

The four current s 8 prescribed-form uses are joined to warrant authorisation,
the further-warrant affidavit, the breach affidavit and the written notice.
The issue/handover/trigger conditions remain conditional, and prescribed
contents remain opaque.
-/

/-! ## s 8(1)(a) — warrant authorisation form -/

structure DVASection8WarrantAuthorisationPrescribedLinkFacts where
  authorisationFacts : DVASection8WarrantAuthorisationFacts
  formEvidence : DVASection1PrescribedUseEvidence

def DVASection8WarrantAuthorisationPrescribedLinked
    (f : DVASection8WarrantAuthorisationPrescribedLinkFacts) : Prop :=
  DVASection8WarrantAuthorisationCompliant f.authorisationFacts ∧
  (f.authorisationFacts.protectionOrderIssued →
    (f.authorisationFacts.warrantIssued →
      DVASection1PrescribedUseEvidenceQualifies f.formEvidence
        .section8WarrantAuthorisationForm
        (f.authorisationFacts.warrantIdentity.getD 0)
        f.authorisationFacts.protectionOrderIdentity))

theorem dva_s8_1_a_issued_warrant_requires_section1_prescribed_form
    (f : DVASection8WarrantAuthorisationPrescribedLinkFacts)
    (h : DVASection8WarrantAuthorisationPrescribedLinked f)
    (hOrder : f.authorisationFacts.protectionOrderIssued)
    (hWarrant : f.authorisationFacts.warrantIssued) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter := by
  exact ((h.2 hOrder) hWarrant).2.2.2.2

theorem dva_s8_1_a_warrant_form_rejects_wrong_warrant_event
    (f : DVASection8WarrantAuthorisationPrescribedLinkFacts)
    (hOrder : f.authorisationFacts.protectionOrderIssued)
    (hWarrant : f.authorisationFacts.warrantIssued)
    (hWrong : f.formEvidence.eventIdentity ≠
      f.authorisationFacts.warrantIdentity.getD 0) :
    ¬ DVASection8WarrantAuthorisationPrescribedLinked f := by
  intro h
  exact hWrong (((h.2 hOrder) hWarrant).2.1)

/-! ## s 8(3) — further-warrant affidavit form -/

structure DVASection8FurtherWarrantPrescribedLinkFacts where
  furtherWarrantFacts : DVASection8FurtherWarrantIdentityFacts
  affidavitEvidence : DVASection1PrescribedUseEvidence

def DVASection8FurtherWarrantPrescribedLinked
    (f : DVASection8FurtherWarrantPrescribedLinkFacts) : Prop :=
  DVASection8FurtherWarrantIdentityCompliant f.furtherWarrantFacts ∧
  (DVASection8FurtherWarrantTrigger f.furtherWarrantFacts →
    DVASection1PrescribedUseEvidenceQualifies f.affidavitEvidence
      .section8FurtherWarrantAffidavitForm
      f.furtherWarrantFacts.affidavitIdentity
      f.furtherWarrantFacts.protectionOrderIdentity)

theorem dva_s8_3_further_warrant_requires_section1_prescribed_affidavit_form
    (f : DVASection8FurtherWarrantPrescribedLinkFacts)
    (h : DVASection8FurtherWarrantPrescribedLinked f)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts) :
    DVASection1PrescribedQualifies f.affidavitEvidence.prescribedMatter := by
  exact (h.2 hTrigger).2.2.2.2

theorem dva_s8_3_affidavit_rejects_wrong_event
    (f : DVASection8FurtherWarrantPrescribedLinkFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts)
    (hWrong : f.affidavitEvidence.eventIdentity ≠
      f.furtherWarrantFacts.affidavitIdentity) :
    ¬ DVASection8FurtherWarrantPrescribedLinked f := by
  intro h
  exact hWrong (h.2 hTrigger).2.1

/-! ## s 8(4)(a) — breach affidavit form -/

structure DVASection8BreachAffidavitPrescribedLinkFacts where
  handoverFacts : DVASection8WarrantHandoverFacts
  affidavitEvidence : DVASection1PrescribedUseEvidence

def DVASection8BreachAffidavitPrescribedLinked
    (f : DVASection8BreachAffidavitPrescribedLinkFacts) : Prop :=
  DVASection8WarrantHandoverCompliant f.handoverFacts ∧
  (f.handoverFacts.warrantHandedToSAPSMember →
    DVASection1PrescribedUseEvidenceQualifies f.affidavitEvidence
      .section8BreachAffidavitForm
      f.handoverFacts.affidavitFacts.affidavitIdentity
      f.handoverFacts.protectionOrderIdentity)

theorem dva_s8_4_a_handover_requires_section1_prescribed_breach_affidavit
    (f : DVASection8BreachAffidavitPrescribedLinkFacts)
    (h : DVASection8BreachAffidavitPrescribedLinked f)
    (hHanded : f.handoverFacts.warrantHandedToSAPSMember) :
    DVASection1PrescribedQualifies f.affidavitEvidence.prescribedMatter := by
  exact (h.2 hHanded).2.2.2.2

theorem dva_s8_4_a_affidavit_rejects_wrong_protection_order_matter
    (f : DVASection8BreachAffidavitPrescribedLinkFacts)
    (hHanded : f.handoverFacts.warrantHandedToSAPSMember)
    (hWrong : f.affidavitEvidence.matterIdentity ≠
      f.handoverFacts.protectionOrderIdentity) :
    ¬ DVASection8BreachAffidavitPrescribedLinked f := by
  intro h
  exact hWrong (h.2 hHanded).2.2.1

/-! ## s 8(4)(c) — respondent written notice form -/

structure DVASection8NoticePrescribedLinkFacts where
  noticeFacts : DVASection8NoticeFacts
  formEvidence : DVASection1PrescribedUseEvidence

def DVASection8NoticePrescribedLinked
    (f : DVASection8NoticePrescribedLinkFacts) : Prop :=
  DVASection8NoticeCompliant f.noticeFacts ∧
  (f.noticeFacts.noticeIssued →
    DVASection1PrescribedUseEvidenceQualifies f.formEvidence
      .section8BreachNoticeForm
      f.noticeFacts.noticeIdentity
      f.noticeFacts.noticeIdentity)

theorem dva_s8_4_c_issued_written_notice_requires_section1_prescribed_form
    (f : DVASection8NoticePrescribedLinkFacts)
    (h : DVASection8NoticePrescribedLinked f)
    (hIssued : f.noticeFacts.noticeIssued) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter := by
  exact (h.2 hIssued).2.2.2.2

theorem dva_s8_4_c_notice_rejects_wrong_notice_event
    (f : DVASection8NoticePrescribedLinkFacts)
    (hIssued : f.noticeFacts.noticeIssued)
    (hWrong : f.formEvidence.eventIdentity ≠ f.noticeFacts.noticeIdentity) :
    ¬ DVASection8NoticePrescribedLinked f := by
  intro h
  exact hWrong (h.2 hIssued).2.1


/-! ## Cross-section warrant lifecycle → prescribed-form composition

The general s 8(1)(a) prescribed-use predicate and the s 5/s 6 lifecycle
joins were individually available, but the active composed lifecycle did
not require the prescribed-use evidence to belong to the exact authorisation
record in that lifecycle. These wrappers close that composition gap without
making the form condition unconditional: the underlying prescribed link
remains conditional on an order and warrant actually being issued.
-/

/-- Section 8 warrant authorisation prescribed-form evidence composed with
the section 5(2) interim-order lifecycle. -/
structure DVASection8Section5InterimOrderPrescribedLifecycleFacts where
  lifecycleFacts : DVASection8Section5InterimOrderLifecycleFacts
  prescribedLinkFacts : DVASection8WarrantAuthorisationPrescribedLinkFacts

def DVASection8Section5InterimOrderPrescribedLifecycleCompliant
    (f : DVASection8Section5InterimOrderPrescribedLifecycleFacts) : Prop :=
  DVASection8Section5InterimOrderLifecycleCompliant f.lifecycleFacts ∧
    DVASection8WarrantAuthorisationPrescribedLinked f.prescribedLinkFacts ∧
    f.prescribedLinkFacts.authorisationFacts =
      f.lifecycleFacts.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts

theorem dva_s8_s5_interim_lifecycle_preserves_same_authorisation_and_prescribed_link
    (f : DVASection8Section5InterimOrderPrescribedLifecycleFacts)
    (h : DVASection8Section5InterimOrderPrescribedLifecycleCompliant f) :
    DVASection8WarrantAuthorisationPrescribedLinked f.prescribedLinkFacts ∧
      f.prescribedLinkFacts.authorisationFacts =
        f.lifecycleFacts.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts :=
  ⟨h.2.1,h.2.2⟩

/-- Section 8 warrant authorisation prescribed-form evidence composed with
the section 6 final-order lifecycle. -/
structure DVASection8Section6FinalOrderPrescribedLifecycleFacts where
  lifecycleFacts : DVASection8Section6FinalOrderLifecycleFacts
  prescribedLinkFacts : DVASection8WarrantAuthorisationPrescribedLinkFacts

def DVASection8Section6FinalOrderPrescribedLifecycleCompliant
    (f : DVASection8Section6FinalOrderPrescribedLifecycleFacts) : Prop :=
  DVASection8Section6FinalOrderLifecycleCompliant f.lifecycleFacts ∧
    DVASection8WarrantAuthorisationPrescribedLinked f.prescribedLinkFacts ∧
    f.prescribedLinkFacts.authorisationFacts =
      f.lifecycleFacts.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts

theorem dva_s8_s6_final_lifecycle_preserves_same_authorisation_and_prescribed_link
    (f : DVASection8Section6FinalOrderPrescribedLifecycleFacts)
    (h : DVASection8Section6FinalOrderPrescribedLifecycleCompliant f) :
    DVASection8WarrantAuthorisationPrescribedLinked f.prescribedLinkFacts ∧
      f.prescribedLinkFacts.authorisationFacts =
        f.lifecycleFacts.section8BreachResponseFacts.handoverFacts.warrantLifecycleFacts.authorisationFacts :=
  ⟨h.2.1,h.2.2⟩


/-! ## s 8(4)(a)/(c) — breach-response prescribed forms in one handover lifecycle

The breach affidavit and written-notice prescribed-use predicates were
available independently of the breach-response predicate. This composition
binds both records to the exact handover/notice facts consumed by that
response, while retaining the separate statutory triggers.
-/

structure DVASection8BreachResponsePrescribedFacts where
  breachResponseFacts : DVASection8BreachResponseFacts
  affidavitLinkFacts : DVASection8BreachAffidavitPrescribedLinkFacts
  noticeLinkFacts : DVASection8NoticePrescribedLinkFacts

def DVASection8BreachResponsePrescribedCompliant
    (f : DVASection8BreachResponsePrescribedFacts) : Prop :=
  DVASection8BreachResponseCompliant f.breachResponseFacts ∧
    DVASection8BreachAffidavitPrescribedLinked f.affidavitLinkFacts ∧
    DVASection8NoticePrescribedLinked f.noticeLinkFacts ∧
    f.affidavitLinkFacts.handoverFacts = f.breachResponseFacts.handoverFacts ∧
    f.noticeLinkFacts.noticeFacts = f.breachResponseFacts.noticeFacts

theorem dva_s8_4_breach_response_uses_same_affidavit_and_notice_records
    (f : DVASection8BreachResponsePrescribedFacts)
    (h : DVASection8BreachResponsePrescribedCompliant f) :
    DVASection8BreachAffidavitPrescribedLinked f.affidavitLinkFacts ∧
      DVASection8NoticePrescribedLinked f.noticeLinkFacts ∧
      f.affidavitLinkFacts.handoverFacts = f.breachResponseFacts.handoverFacts ∧
      f.noticeLinkFacts.noticeFacts = f.breachResponseFacts.noticeFacts :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2⟩

/-- Complete prescribed-form composition for the section 5(2) interim-order
route, including s 8(1)(a), s 8(4)(a) and the conditional s 8(4)(c) notice. -/
structure DVASection8Section5InterimOrderFullPrescribedLifecycleFacts where
  lifecycleFacts : DVASection8Section5InterimOrderPrescribedLifecycleFacts
  breachResponseFacts : DVASection8BreachResponsePrescribedFacts

def DVASection8Section5InterimOrderFullPrescribedLifecycleCompliant
    (f : DVASection8Section5InterimOrderFullPrescribedLifecycleFacts) : Prop :=
  DVASection8Section5InterimOrderPrescribedLifecycleCompliant f.lifecycleFacts ∧
    DVASection8BreachResponsePrescribedCompliant f.breachResponseFacts ∧
    f.breachResponseFacts.breachResponseFacts =
      f.lifecycleFacts.lifecycleFacts.section8BreachResponseFacts

theorem dva_s8_s5_full_lifecycle_preserves_breach_response_prescribed_links
    (f : DVASection8Section5InterimOrderFullPrescribedLifecycleFacts)
    (h : DVASection8Section5InterimOrderFullPrescribedLifecycleCompliant f) :
    DVASection8BreachResponsePrescribedCompliant f.breachResponseFacts ∧
      f.breachResponseFacts.breachResponseFacts =
        f.lifecycleFacts.lifecycleFacts.section8BreachResponseFacts :=
  ⟨h.2.1,h.2.2⟩

/-- Complete prescribed-form composition for the section 6 final-order
route, including s 8(1)(a), s 8(4)(a) and the conditional s 8(4)(c) notice. -/
structure DVASection8Section6FinalOrderFullPrescribedLifecycleFacts where
  lifecycleFacts : DVASection8Section6FinalOrderPrescribedLifecycleFacts
  breachResponseFacts : DVASection8BreachResponsePrescribedFacts

def DVASection8Section6FinalOrderFullPrescribedLifecycleCompliant
    (f : DVASection8Section6FinalOrderFullPrescribedLifecycleFacts) : Prop :=
  DVASection8Section6FinalOrderPrescribedLifecycleCompliant f.lifecycleFacts ∧
    DVASection8BreachResponsePrescribedCompliant f.breachResponseFacts ∧
    f.breachResponseFacts.breachResponseFacts =
      f.lifecycleFacts.lifecycleFacts.section8BreachResponseFacts

theorem dva_s8_s6_full_lifecycle_preserves_breach_response_prescribed_links
    (f : DVASection8Section6FinalOrderFullPrescribedLifecycleFacts)
    (h : DVASection8Section6FinalOrderFullPrescribedLifecycleCompliant f) :
    DVASection8BreachResponsePrescribedCompliant f.breachResponseFacts ∧
      f.breachResponseFacts.breachResponseFacts =
        f.lifecycleFacts.lifecycleFacts.section8BreachResponseFacts :=
  ⟨h.2.1,h.2.2⟩



/-! ## s 8(3) — prescribed affidavit bound to the prior-warrant lifecycle -/

structure DVASection8FurtherWarrantPrescribedExistingLifecycleFacts where
  lifecycleFacts : DVASection8FurtherWarrantExistingLifecycleFacts
  prescribedLinkFacts : DVASection8FurtherWarrantPrescribedLinkFacts

def DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant
    (f : DVASection8FurtherWarrantPrescribedExistingLifecycleFacts) : Prop :=
  DVASection8FurtherWarrantExistingLifecycleCompliant f.lifecycleFacts ∧
    DVASection8FurtherWarrantPrescribedLinked f.prescribedLinkFacts ∧
    f.prescribedLinkFacts.furtherWarrantFacts =
      f.lifecycleFacts.furtherWarrantFacts

theorem dva_s8_3_prescribed_affidavit_uses_same_existing_warrant_lifecycle_facts
    (f : DVASection8FurtherWarrantPrescribedExistingLifecycleFacts)
    (h : DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant f) :
    DVASection8FurtherWarrantPrescribedLinked f.prescribedLinkFacts ∧
      f.prescribedLinkFacts.furtherWarrantFacts =
        f.lifecycleFacts.furtherWarrantFacts :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s8_3_prescribed_affidavit_rejects_detached_further_warrant_facts
    (f : DVASection8FurtherWarrantPrescribedExistingLifecycleFacts)
    (hWrong :
      f.prescribedLinkFacts.furtherWarrantFacts ≠
        f.lifecycleFacts.furtherWarrantFacts) :
    ¬ DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2



/-! ## s 8(3) — further-warrant prior lifecycle joined to the source order route -/

/-- The s 8(3) prior warrant on the section 5(2) branch must belong to the
same interim order, court and parties as the s 5 lifecycle. -/
structure DVASection8Section5FurtherWarrantLifecycleFacts where
  section5LifecycleFacts : DVASection8Section5InterimOrderLifecycleFacts
  furtherWarrantFacts : DVASection8FurtherWarrantExistingLifecycleFacts

def DVASection8Section5FurtherWarrantLifecycleCompliant
    (f : DVASection8Section5FurtherWarrantLifecycleFacts) : Prop :=
  DVASection8FurtherWarrantExistingLifecycleCompliant f.furtherWarrantFacts ∧
    (DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts →
      (DVASection8Section5InterimOrderLifecycleCompliant f.section5LifecycleFacts ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderIdentity ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.courtIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationCourtIdentity ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
          .section5Interim ∧
        ¬ f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 ∧
        f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderCourtIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationCourtIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.complainantIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationComplainantIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.respondentIdentity =
          f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationRespondentIdentity))

theorem dva_s8_s5_further_warrant_uses_same_interim_order_and_parties
    (f : DVASection8Section5FurtherWarrantLifecycleFacts)
    (h : DVASection8Section5FurtherWarrantLifecycleCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts) :
    f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity =
        f.section5LifecycleFacts.section5LifecycleFacts.orderIdentity ∧
      f.furtherWarrantFacts.furtherWarrantFacts.complainantIdentity =
        f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.furtherWarrantFacts.furtherWarrantFacts.respondentIdentity =
        f.section5LifecycleFacts.section5LifecycleFacts.orderFacts.applicationRespondentIdentity := by
  rcases h.2 hTrigger with ⟨_, _, _, _, _, hOrder, _, hComplainant, hRespondent⟩
  exact ⟨hOrder,hComplainant,hRespondent⟩

theorem dva_s8_s5_further_warrant_rejects_different_interim_order
    (f : DVASection8Section5FurtherWarrantLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts)
    (hWrong :
      f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity ≠
        f.section5LifecycleFacts.section5LifecycleFacts.orderIdentity) :
    ¬ DVASection8Section5FurtherWarrantLifecycleCompliant f := by
  intro h
  exact hWrong
    (dva_s8_s5_further_warrant_uses_same_interim_order_and_parties
      f h hTrigger).1

/-- The s 8(3) prior warrant on the section 6 branch must belong to the
same final order, court and parties as the s 6 lifecycle. -/
structure DVASection8Section6FurtherWarrantLifecycleFacts where
  section6LifecycleFacts : DVASection8Section6FinalOrderLifecycleFacts
  furtherWarrantFacts : DVASection8FurtherWarrantExistingLifecycleFacts

def DVASection8Section6FurtherWarrantLifecycleCompliant
    (f : DVASection8Section6FurtherWarrantLifecycleFacts) : Prop :=
  DVASection8FurtherWarrantExistingLifecycleCompliant f.furtherWarrantFacts ∧
    (DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts →
      (DVASection8Section6FinalOrderLifecycleCompliant f.section6LifecycleFacts ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.finalOrderIdentity ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.courtIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.courtIdentity ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.issueSource =
          .section6Final ∧
        f.furtherWarrantFacts.existingWarrantLifecycleFacts.authorisationFacts.protectionOrderDefinitionFacts.termUsedInSection6 ∧
        f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.finalOrderIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderCourtIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.courtIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.complainantIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
        f.furtherWarrantFacts.furtherWarrantFacts.respondentIdentity =
          f.section6LifecycleFacts.section6LifecycleFacts.serviceFacts.respondentIdentity))

theorem dva_s8_s6_further_warrant_uses_same_final_order_and_parties
    (f : DVASection8Section6FurtherWarrantLifecycleFacts)
    (h : DVASection8Section6FurtherWarrantLifecycleCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts) :
    f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.section6LifecycleFacts.finalOrderIdentity ∧
      f.furtherWarrantFacts.furtherWarrantFacts.complainantIdentity =
        f.section6LifecycleFacts.section6LifecycleFacts.serviceFacts.complainantIdentity ∧
      f.furtherWarrantFacts.furtherWarrantFacts.respondentIdentity =
        f.section6LifecycleFacts.section6LifecycleFacts.serviceFacts.respondentIdentity := by
  rcases h.2 hTrigger with ⟨_, _, _, _, _, hOrder, _, hComplainant, hRespondent⟩
  exact ⟨hOrder,hComplainant,hRespondent⟩

theorem dva_s8_s6_further_warrant_rejects_different_final_order
    (f : DVASection8Section6FurtherWarrantLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts.furtherWarrantFacts)
    (hWrong :
      f.furtherWarrantFacts.furtherWarrantFacts.protectionOrderIdentity ≠
        f.section6LifecycleFacts.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection8Section6FurtherWarrantLifecycleCompliant f := by
  intro h
  exact hWrong
    (dva_s8_s6_further_warrant_uses_same_final_order_and_parties
      f h hTrigger).1



/-! ## s 8(3) — source-specific prior-warrant route plus prescribed affidavit -/

/-- Full s 8(3) prescribed-affidavit composition on the s 5(2) interim-order
route. -/
structure DVASection8Section5FurtherWarrantPrescribedLifecycleFacts where
  sourceLifecycleFacts : DVASection8Section5FurtherWarrantLifecycleFacts
  prescribedLifecycleFacts : DVASection8FurtherWarrantPrescribedExistingLifecycleFacts

def DVASection8Section5FurtherWarrantPrescribedLifecycleCompliant
    (f : DVASection8Section5FurtherWarrantPrescribedLifecycleFacts) : Prop :=
  DVASection8Section5FurtherWarrantLifecycleCompliant f.sourceLifecycleFacts ∧
    DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant
      f.prescribedLifecycleFacts ∧
    f.prescribedLifecycleFacts.lifecycleFacts =
      f.sourceLifecycleFacts.furtherWarrantFacts

theorem dva_s8_s5_further_warrant_prescribed_lifecycle_uses_same_source_facts
    (f : DVASection8Section5FurtherWarrantPrescribedLifecycleFacts)
    (h : DVASection8Section5FurtherWarrantPrescribedLifecycleCompliant f) :
    DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant
      f.prescribedLifecycleFacts ∧
      f.prescribedLifecycleFacts.lifecycleFacts =
        f.sourceLifecycleFacts.furtherWarrantFacts :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s8_s5_further_warrant_prescribed_lifecycle_rejects_detached_prior_warrant
    (f : DVASection8Section5FurtherWarrantPrescribedLifecycleFacts)
    (hWrong :
      f.prescribedLifecycleFacts.lifecycleFacts ≠
        f.sourceLifecycleFacts.furtherWarrantFacts) :
    ¬ DVASection8Section5FurtherWarrantPrescribedLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2

/-- Full s 8(3) prescribed-affidavit composition on the s 6 final-order
route. -/
structure DVASection8Section6FurtherWarrantPrescribedLifecycleFacts where
  sourceLifecycleFacts : DVASection8Section6FurtherWarrantLifecycleFacts
  prescribedLifecycleFacts : DVASection8FurtherWarrantPrescribedExistingLifecycleFacts

def DVASection8Section6FurtherWarrantPrescribedLifecycleCompliant
    (f : DVASection8Section6FurtherWarrantPrescribedLifecycleFacts) : Prop :=
  DVASection8Section6FurtherWarrantLifecycleCompliant f.sourceLifecycleFacts ∧
    DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant
      f.prescribedLifecycleFacts ∧
    f.prescribedLifecycleFacts.lifecycleFacts =
      f.sourceLifecycleFacts.furtherWarrantFacts

theorem dva_s8_s6_further_warrant_prescribed_lifecycle_uses_same_source_facts
    (f : DVASection8Section6FurtherWarrantPrescribedLifecycleFacts)
    (h : DVASection8Section6FurtherWarrantPrescribedLifecycleCompliant f) :
    DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant
      f.prescribedLifecycleFacts ∧
      f.prescribedLifecycleFacts.lifecycleFacts =
        f.sourceLifecycleFacts.furtherWarrantFacts :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s8_s6_further_warrant_prescribed_lifecycle_rejects_detached_prior_warrant
    (f : DVASection8Section6FurtherWarrantPrescribedLifecycleFacts)
    (hWrong :
      f.prescribedLifecycleFacts.lifecycleFacts ≠
        f.sourceLifecycleFacts.furtherWarrantFacts) :
    ¬ DVASection8Section6FurtherWarrantPrescribedLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2


end DomesticViolenceAct
