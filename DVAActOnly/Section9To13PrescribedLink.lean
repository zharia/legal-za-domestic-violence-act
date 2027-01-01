import DVAActOnly.Section9WeaponSeizure
import DVAActOnly.Section10Variation
import DVAActOnly.Section13ServiceAndFees
import DVAActOnly.Section13AlternativeServiceExecution

namespace DomesticViolenceAct

/-!
# DVA sections 9, 10 and 13 — section 1 prescribed-use joins

Every join composes the existing operative predicate with typed section 1
evidence. Evidence is required only when the relevant statutory event occurs.
Regulation contents and prescribed procedures remain opaque.
-/

structure DVASection9FinalOrderNotificationPrescribedLinkFacts where
  notificationFacts : DVASection9FinalOrderNotificationIdentityFacts
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection9FinalOrderNotificationPrescribedLinked
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts) : Prop :=
  DVASection9FinalOrderNotificationIdentityCompliant f.notificationFacts ∧
    (f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section9FinalOrderNotificationManner
        f.notificationFacts.baseFacts.notificationEventIdentity
        f.notificationFacts.protectionOrderIdentity)

theorem dva_s9_4_a_notification_requires_prescribed_manner_evidence
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (hTriggered : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent) :
    f.prescribedMannerEvidence.useSite = .section9FinalOrderNotificationManner ∧
    f.prescribedMannerEvidence.eventIdentity = f.notificationFacts.baseFacts.notificationEventIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.notificationFacts.protectionOrderIdentity := by
  have he := h.2 hTriggered
  exact ⟨he.1, he.2.1, he.2.2.1⟩

theorem dva_s9_4_a_rejects_wrong_notification_event
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (ht : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hw : f.prescribedMannerEvidence.eventIdentity ≠ f.notificationFacts.baseFacts.notificationEventIdentity) :
    False := by
  have he := h.2 ht
  exact hw he.2.1

theorem dva_s9_4_a_rejects_wrong_notification_matter
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (ht : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hw : f.prescribedMannerEvidence.matterIdentity ≠
      f.notificationFacts.protectionOrderIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.2.1

structure DVASection10ApplicationPrescribedLinkFacts where
  applicationFacts : DVASection10VariationApplicationFacts
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection10ApplicationPrescribedLinked
    (f : DVASection10ApplicationPrescribedLinkFacts) : Prop :=
  DVASection10VariationApplicationCompliant f.applicationFacts ∧
    (f.applicationFacts.applicationMade →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section10VariationApplicationManner
        f.applicationFacts.applicationNoticeIdentity
        f.applicationFacts.protectionOrderIdentity)

theorem dva_s10_1_a_application_requires_prescribed_manner_evidence
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (ht : f.applicationFacts.applicationMade) :
    f.prescribedMannerEvidence.useSite = .section10VariationApplicationManner ∧
    f.prescribedMannerEvidence.eventIdentity =
      f.applicationFacts.applicationNoticeIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.applicationFacts.protectionOrderIdentity := by
  have he := h.2 ht
  exact ⟨he.1, he.2.1, he.2.2.1⟩

theorem dva_s10_1_a_rejects_wrong_application_order
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (ht : f.applicationFacts.applicationMade)
    (hw : f.prescribedMannerEvidence.matterIdentity ≠
      f.applicationFacts.protectionOrderIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.2.1

structure DVASection10OutcomeNoticePrescribedLinkFacts where
  noticeFacts : DVASection10ClerkNoticeIdentityFacts
  prescribedNoticeEvidence : DVASection1PrescribedUseEvidence

def DVASection10OutcomeNoticePrescribedLinked
    (f : DVASection10OutcomeNoticePrescribedLinkFacts) : Prop :=
  DVASection10ClerkNoticeIdentityCompliant f.noticeFacts ∧
    (f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedNoticeEvidence
        .section10VariationOutcomeNotice
        f.noticeFacts.baseFacts.noticeIdentity
        f.noticeFacts.noticeProtectionOrderIdentity)

theorem dva_s10_3_notice_requires_prescribed_notice_evidence
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (ht : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    f.prescribedNoticeEvidence.useSite = .section10VariationOutcomeNotice ∧
    f.prescribedNoticeEvidence.eventIdentity = f.noticeFacts.baseFacts.noticeIdentity ∧
    f.prescribedNoticeEvidence.matterIdentity =
      f.noticeFacts.noticeProtectionOrderIdentity := by
  have he := h.2 ht
  exact ⟨he.1, he.2.1, he.2.2.1⟩

theorem dva_s10_3_rejects_wrong_outcome_notice_event
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (ht : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hw : f.prescribedNoticeEvidence.eventIdentity ≠ f.noticeFacts.baseFacts.noticeIdentity) :
    False := by
  have he := h.2 ht
  exact hw he.2.1

theorem dva_s10_3_rejects_wrong_outcome_notice_matter
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (ht : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hw : f.prescribedNoticeEvidence.matterIdentity ≠
      f.noticeFacts.noticeProtectionOrderIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.2.1

structure DVASection13OrdinaryServicePrescribedLinkFacts where
  serviceFacts : DVASection13AffectedRecipientFacts
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection13OrdinaryServicePrescribedLinked
    (f : DVASection13OrdinaryServicePrescribedLinkFacts) : Prop :=
  DVASection13AffectedRecipientCompliant f.serviceFacts ∧
    (f.serviceFacts.serviceFacts.serviceEffectedImmediately →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section13OrdinaryServiceManner
        f.serviceFacts.serviceFacts.serviceEventIdentity
        f.serviceFacts.serviceFacts.documentIdentity)

theorem dva_s13_1_a_service_requires_prescribed_manner_evidence
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (ht : f.serviceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedMannerEvidence.useSite = .section13OrdinaryServiceManner ∧
    f.prescribedMannerEvidence.eventIdentity = f.serviceFacts.serviceFacts.serviceEventIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.serviceFacts.serviceFacts.documentIdentity := by
  have he := h.2 ht
  exact ⟨he.1, he.2.1, he.2.2.1⟩

theorem dva_s13_1_a_rejects_wrong_ordinary_service_document
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (ht : f.serviceFacts.serviceFacts.serviceEffectedImmediately)
    (hw : f.prescribedMannerEvidence.matterIdentity ≠
      f.serviceFacts.serviceFacts.documentIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.2.1

structure DVASection13AlternativeServicePrescribedLinkFacts where
  executionFacts : DVASection13AlternativeServiceExecutionFacts
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection13AlternativeServicePrescribedLinked
    (f : DVASection13AlternativeServicePrescribedLinkFacts) : Prop :=
  DVASection13AlternativeServiceExecutionCompliant f.executionFacts ∧
    (f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section13AlternativeServiceManner
        f.executionFacts.orderFacts.alternativeServiceOrderIdentity
        f.executionFacts.documentIdentity)

theorem dva_s13_1_c_alternative_service_requires_prescribed_manner_evidence
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (ht : f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder) :
    f.prescribedMannerEvidence.useSite = .section13AlternativeServiceManner ∧
    f.prescribedMannerEvidence.eventIdentity = f.executionFacts.orderFacts.alternativeServiceOrderIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.executionFacts.documentIdentity := by
  have he := h.2 ht
  exact ⟨he.1, he.2.1, he.2.2.1⟩

theorem dva_s13_1_c_rejects_wrong_alternative_service_document
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (ht : f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder)
    (hw : f.prescribedMannerEvidence.matterIdentity ≠
      f.executionFacts.documentIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.2.1


/-! Cross-use-site and event-substitution regressions for all five
prescribed consumers. Each proof is conditional on the statutory trigger,
so evidence is not demanded for an event that did not occur. -/

theorem dva_s9_4_a_rejects_wrong_notification_use_site
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (ht : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hw : f.prescribedMannerEvidence.useSite ≠
      .section9FinalOrderNotificationManner) : False := by
  have he := h.2 ht
  exact hw he.1

theorem dva_s10_1_a_rejects_wrong_application_use_site
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (ht : f.applicationFacts.applicationMade)
    (hw : f.prescribedMannerEvidence.useSite ≠
      .section10VariationApplicationManner) : False := by
  have he := h.2 ht
  exact hw he.1

theorem dva_s10_1_a_rejects_wrong_application_event
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (ht : f.applicationFacts.applicationMade)
    (hw : f.prescribedMannerEvidence.eventIdentity ≠
      f.applicationFacts.applicationNoticeIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.1

theorem dva_s10_3_rejects_wrong_outcome_notice_use_site
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (ht : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside)
    (hw : f.prescribedNoticeEvidence.useSite ≠
      .section10VariationOutcomeNotice) : False := by
  have he := h.2 ht
  exact hw he.1

theorem dva_s13_1_a_rejects_wrong_ordinary_service_use_site
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (ht : f.serviceFacts.serviceFacts.serviceEffectedImmediately)
    (hw : f.prescribedMannerEvidence.useSite ≠
      .section13OrdinaryServiceManner) : False := by
  have he := h.2 ht
  exact hw he.1

theorem dva_s13_1_a_rejects_wrong_ordinary_service_event
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (ht : f.serviceFacts.serviceFacts.serviceEffectedImmediately)
    (hw : f.prescribedMannerEvidence.eventIdentity ≠
      f.serviceFacts.serviceFacts.serviceEventIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.1

theorem dva_s13_1_c_rejects_wrong_alternative_service_use_site
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (ht : f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder)
    (hw : f.prescribedMannerEvidence.useSite ≠
      .section13AlternativeServiceManner) : False := by
  have he := h.2 ht
  exact hw he.1

theorem dva_s13_1_c_rejects_wrong_alternative_service_order_event
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (ht : f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder)
    (hw : f.prescribedMannerEvidence.eventIdentity ≠
      f.executionFacts.orderFacts.alternativeServiceOrderIdentity) : False := by
  have he := h.2 ht
  exact hw he.2.1

private def s13PrescribedOrderCourt : DVASection1CourtFacts :=
  { courtIdentity := 130
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s13PrescribedOrderExecution : DVASection13AlternativeServiceExecutionFacts :=
  { orderFacts :=
      { alternativeServiceOrderIdentity := 130
        courtFacts := s13PrescribedOrderCourt
        courtSatisfiedPrescribedServiceCannotBeEffected := True
        courtMadeAlternativeServiceOrder := True
        orderSpecifiesAlternativeFormOrManner := True }
    documentIdentity := 31
    serviceAttemptEventIdentity := 0
    personAffectedIdentity := 21
    servedPersonIdentity := none
    orderDocumentIdentity := 31
    orderAffectedPersonIdentity := 21
    alternativeServiceWasEffected := False
    alternativeServiceMatchesOrderSpecification := False }

private def s13PrescribedOrderEvidence : DVASection1PrescribedUseEvidence :=
  { useSite := .section13AlternativeServiceManner
    eventIdentity := 130
    matterIdentity := 31
    prescribedMatter :=
      { matterIdentity := 31
        providedForBySection19Regulation := True } }

private def s13PrescribedOrderLink : DVASection13AlternativeServicePrescribedLinkFacts :=
  { executionFacts := s13PrescribedOrderExecution
    prescribedMannerEvidence := s13PrescribedOrderEvidence }

example : DVASection13AlternativeServicePrescribedLinked
    s13PrescribedOrderLink := by
  simp [DVASection13AlternativeServicePrescribedLinked,
    DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s13PrescribedOrderLink,s13PrescribedOrderExecution,
    s13PrescribedOrderEvidence,s13PrescribedOrderCourt]

example : ¬ DVASection13AlternativeServicePrescribedLinked
    { s13PrescribedOrderLink with
      prescribedMannerEvidence :=
        { s13PrescribedOrderEvidence with eventIdentity := 132 } } := by
  simp [DVASection13AlternativeServicePrescribedLinked,
    DVASection13AlternativeServiceExecutionCompliant,
    DVASection13AlternativeServiceOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s13PrescribedOrderLink,s13PrescribedOrderExecution,
    s13PrescribedOrderEvidence,s13PrescribedOrderCourt]


end DomesticViolenceAct
