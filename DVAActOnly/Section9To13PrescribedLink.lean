import DVAActOnly.Section9WeaponSeizure
import DVAActOnly.Section10Variation
import DVAActOnly.Section13ServiceAndFees
import DVAActOnly.Section13AlternativeServiceExecution

namespace DomesticViolenceAct

/-!
# DVA sections 9, 10 and 13 — section 1 prescribed-use joins

Each prescribed-use evidence record is bound to the relevant operational
notification, application, notice or service document. The regulation's
contents and the prescribed procedure remain opaque.
-/

/-- Section 9(4)(a): the clerk's notification of a final s 6 order is
made in the prescribed manner, bound to that notification and order. -/
structure DVASection9FinalOrderNotificationPrescribedLinkFacts where
  notificationFacts : DVASection9FinalOrderNotificationIdentityFacts
  notificationEventIdentity : Nat
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection9FinalOrderNotificationPrescribedLinked
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts) : Prop :=
  DVASection9FinalOrderNotificationIdentityCompliant f.notificationFacts ∧
    (f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section9FinalOrderNotificationManner
        f.notificationEventIdentity
        f.notificationFacts.protectionOrderIdentity)

theorem dva_s9_4_a_notification_requires_prescribed_manner_evidence
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (hTriggered : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent) :
    f.prescribedMannerEvidence.useSite =
      .section9FinalOrderNotificationManner ∧
    f.prescribedMannerEvidence.eventIdentity = f.notificationEventIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.notificationFacts.protectionOrderIdentity :=
  have hEvidence := h.2 hTriggered
  exact ⟨hEvidence.1, hEvidence.2.1, hEvidence.2.2.1⟩

theorem dva_s9_4_a_rejects_wrong_notification_event
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (hTriggered : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent)
    (hWrong : f.prescribedMannerEvidence.eventIdentity ≠
      f.notificationEventIdentity) : False := by
  have hEvidence := h.2 hTriggered
  exact hWrong hEvidence.2.1

/-- Section 10(1)(a): prescribed manner for a variation/set-aside
application is bound to the application notice and existing s 6 order. -/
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
    (hApplied : f.applicationFacts.applicationMade) :
    f.prescribedMannerEvidence.useSite =
      .section10VariationApplicationManner ∧
    f.prescribedMannerEvidence.eventIdentity =
      f.applicationFacts.applicationNoticeIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.applicationFacts.protectionOrderIdentity :=
  have hEvidence := h.2 hApplied
  exact ⟨hEvidence.1, hEvidence.2.1, hEvidence.2.2.1⟩

theorem dva_s10_1_a_rejects_wrong_application_order
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.matterIdentity ≠
      f.applicationFacts.protectionOrderIdentity) : False :=
  hWrong h.2.2.2.1

/-- Section 10(3): the notice forwarded to both parties is the prescribed
notice for the same varied/set-aside protection order. -/
structure DVASection10OutcomeNoticePrescribedLinkFacts where
  noticeFacts : DVASection10ClerkNoticeIdentityFacts
  noticeEventIdentity : Nat
  prescribedNoticeEvidence : DVASection1PrescribedUseEvidence

def DVASection10OutcomeNoticePrescribedLinked
    (f : DVASection10OutcomeNoticePrescribedLinkFacts) : Prop :=
  DVASection10ClerkNoticeIdentityCompliant f.noticeFacts ∧
    (f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedNoticeEvidence
        .section10VariationOutcomeNotice
        f.noticeEventIdentity
        f.noticeFacts.noticeProtectionOrderIdentity)

theorem dva_s10_3_notice_requires_prescribed_notice_evidence
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (hVariedOrSetAside : f.noticeFacts.baseFacts.protectionOrderVariedOrSetAside) :
    f.prescribedNoticeEvidence.useSite = .section10VariationOutcomeNotice ∧
    f.prescribedNoticeEvidence.eventIdentity = f.noticeEventIdentity ∧
    f.prescribedNoticeEvidence.matterIdentity =
      f.noticeFacts.noticeProtectionOrderIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 13(1)(a): prescribed ordinary-service manner is attached to
the actual document and affected recipient. -/
structure DVASection13OrdinaryServicePrescribedLinkFacts where
  serviceFacts : DVASection13AffectedRecipientFacts
  serviceEventIdentity : Nat
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection13OrdinaryServicePrescribedLinked
    (f : DVASection13OrdinaryServicePrescribedLinkFacts) : Prop :=
  DVASection13AffectedRecipientCompliant f.serviceFacts ∧
    (f.serviceFacts.serviceFacts.serviceEffectedImmediately →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section13OrdinaryServiceManner
        f.serviceEventIdentity
        f.serviceFacts.serviceFacts.documentIdentity)

theorem dva_s13_1_a_service_requires_prescribed_manner_evidence
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (hServed : f.serviceFacts.serviceFacts.serviceEffectedImmediately) :
    f.prescribedMannerEvidence.useSite = .section13OrdinaryServiceManner ∧
    f.prescribedMannerEvidence.eventIdentity = f.serviceEventIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.serviceFacts.serviceFacts.documentIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩

/-- Section 13(1)(c): the court's inability-to-effect-service finding is
supported by prescribed-manner evidence for the attempted document service. -/
structure DVASection13AlternativeServicePrescribedLinkFacts where
  executionFacts : DVASection13AlternativeServiceExecutionFacts
  serviceAttemptEventIdentity : Nat
  prescribedMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection13AlternativeServicePrescribedLinked
    (f : DVASection13AlternativeServicePrescribedLinkFacts) : Prop :=
  DVASection13AlternativeServiceExecutionCompliant f.executionFacts ∧
    (f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder →
      DVASection1PrescribedUseEvidenceQualifies
        f.prescribedMannerEvidence
        .section13AlternativeServiceManner
        f.serviceAttemptEventIdentity
        f.executionFacts.documentIdentity)

theorem dva_s13_1_c_alternative_service_requires_prescribed_manner_evidence
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (hOrder : f.executionFacts.orderFacts.courtMadeAlternativeServiceOrder) :
    f.prescribedMannerEvidence.useSite = .section13AlternativeServiceManner ∧
    f.prescribedMannerEvidence.eventIdentity =
      f.serviceAttemptEventIdentity ∧
    f.prescribedMannerEvidence.matterIdentity =
      f.executionFacts.documentIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1⟩


/-! The following boundary theorems make the use-site, event and matter
identity contract explicit for each of the five newly inventoried
section 9/10/13 uses. They prevent a valid prescribed record for a
different statutory use or document from satisfying these links. -/

theorem dva_s9_4_a_rejects_wrong_notification_use_site
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.useSite ≠
      .section9FinalOrderNotificationManner) : False :=
  hWrong h.2.2.1

theorem dva_s9_4_a_rejects_wrong_notification_matter
    (f : DVASection9FinalOrderNotificationPrescribedLinkFacts)
    (h : DVASection9FinalOrderNotificationPrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.matterIdentity ≠
      f.notificationFacts.protectionOrderIdentity) : False :=
  hWrong h.2.2.2.2.1

theorem dva_s10_1_a_rejects_wrong_application_use_site
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.useSite ≠
      .section10VariationApplicationManner) : False :=
  hWrong h.2.2.1

theorem dva_s10_1_a_rejects_wrong_application_event
    (f : DVASection10ApplicationPrescribedLinkFacts)
    (h : DVASection10ApplicationPrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.eventIdentity ≠
      f.applicationFacts.applicationNoticeIdentity) : False :=
  hWrong h.2.2.2.1

theorem dva_s10_3_rejects_wrong_outcome_notice_use_site
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (hWrong : f.prescribedNoticeEvidence.useSite ≠
      .section10VariationOutcomeNotice) : False :=
  hWrong h.2.2.1

theorem dva_s10_3_rejects_wrong_outcome_notice_event
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (hWrong : f.prescribedNoticeEvidence.eventIdentity ≠
      f.noticeEventIdentity) : False :=
  hWrong h.2.2.2.1

theorem dva_s10_3_rejects_wrong_outcome_notice_matter
    (f : DVASection10OutcomeNoticePrescribedLinkFacts)
    (h : DVASection10OutcomeNoticePrescribedLinked f)
    (hWrong : f.prescribedNoticeEvidence.matterIdentity ≠
      f.noticeFacts.noticeProtectionOrderIdentity) : False :=
  hWrong h.2.2.2.2.1

theorem dva_s13_1_a_rejects_wrong_ordinary_service_use_site
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.useSite ≠
      .section13OrdinaryServiceManner) : False :=
  hWrong h.2.2.1

theorem dva_s13_1_a_rejects_wrong_ordinary_service_event
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.eventIdentity ≠
      f.serviceEventIdentity) : False :=
  hWrong h.2.2.2.1

theorem dva_s13_1_a_rejects_wrong_ordinary_service_document
    (f : DVASection13OrdinaryServicePrescribedLinkFacts)
    (h : DVASection13OrdinaryServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.matterIdentity ≠
      f.serviceFacts.serviceFacts.documentIdentity) : False :=
  hWrong h.2.2.2.2.1

theorem dva_s13_1_c_rejects_wrong_alternative_service_use_site
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.useSite ≠
      .section13AlternativeServiceManner) : False :=
  hWrong h.2.2.1

theorem dva_s13_1_c_rejects_wrong_alternative_service_event
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.eventIdentity ≠
      f.serviceAttemptEventIdentity) : False :=
  hWrong h.2.2.2.1

theorem dva_s13_1_c_rejects_wrong_alternative_service_document
    (f : DVASection13AlternativeServicePrescribedLinkFacts)
    (h : DVASection13AlternativeServicePrescribedLinked f)
    (hWrong : f.prescribedMannerEvidence.matterIdentity ≠
      f.executionFacts.documentIdentity) : False :=
  hWrong h.2.2.2.2.1

end DomesticViolenceAct
