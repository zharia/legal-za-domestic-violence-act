import DVAActOnly.Definitions
import DVAActOnly.Section4AApplicationWindow
import DVAActOnly.Section4AIssuanceLifecycle
import DVAActOnly.Section4A8NoticeService
import DVAActOnly.Section4CaptureLifecycle
import DVAActOnly.Section4A10Execution
import DVAActOnly.Section4A11ExpiryReport

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for DVA s 4A

The ten s 4A form/manner/information use-sites are joined to their actual
application, notice, service, clerk-notification, captured-information,
execution and expiry-report identities. Statutory route/occurrence triggers
remain conditional. Prescribed forms, notice contents, report contents and
delegated instruments remain opaque.
-/

/-! ## s 4A(1)(b) — application form and manner on the in-force route -/

structure DVASection4AApplicationPrescribedLinkFacts where
  applicationFacts : DVASection4AApplicationWindowFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection4AApplicationPrescribedLinked
    (f : DVASection4AApplicationPrescribedLinkFacts) : Prop :=
  DVASection4AApplicationWindowQualifies f.applicationFacts ∧
  (f.applicationFacts.route = .whileInterimOrFinalOrderInForce →
    (DVASection1PrescribedUseEvidenceQualifies
        f.formEvidence .section4AApplicationForm
        f.applicationFacts.monitoringApplicationIdentity
        f.applicationFacts.monitoringApplicationIdentity ∧
      DVASection1PrescribedUseEvidenceQualifies
        f.mannerEvidence .section4AApplicationManner
        f.applicationFacts.monitoringApplicationIdentity
        f.applicationFacts.monitoringApplicationIdentity))

theorem dva_s4a_1_in_force_application_requires_prescribed_form_and_manner
    (f : DVASection4AApplicationPrescribedLinkFacts)
    (h : DVASection4AApplicationPrescribedLinked f)
    (hRoute : f.applicationFacts.route = .whileInterimOrFinalOrderInForce) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2 hRoute with ⟨hForm, hManner⟩
  exact ⟨hForm.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4a_1_application_rejects_wrong_form_use_site
    (f : DVASection4AApplicationPrescribedLinkFacts)
    (hRoute : f.applicationFacts.route = .whileInterimOrFinalOrderInForce)
    (hWrong : f.formEvidence.useSite ≠ .section4AApplicationForm) :
    ¬ DVASection4AApplicationPrescribedLinked f := by
  intro h
  exact hWrong (h.2 hRoute).1.1

theorem dva_s4a_1_application_rejects_wrong_form_event
    (f : DVASection4AApplicationPrescribedLinkFacts)
    (hRoute : f.applicationFacts.route = .whileInterimOrFinalOrderInForce)
    (hWrong : f.formEvidence.eventIdentity ≠
      f.applicationFacts.monitoringApplicationIdentity) :
    ¬ DVASection4AApplicationPrescribedLinked f := by
  intro h
  rcases h.2 hRoute with ⟨hForm, _⟩
  exact hWrong hForm.2.1

theorem dva_s4a_1_application_rejects_wrong_manner_matter
    (f : DVASection4AApplicationPrescribedLinkFacts)
    (hRoute : f.applicationFacts.route = .whileInterimOrFinalOrderInForce)
    (hWrong : f.mannerEvidence.matterIdentity ≠
      f.applicationFacts.monitoringApplicationIdentity) :
    ¬ DVASection4AApplicationPrescribedLinked f := by
  intro h
  rcases h.2 hRoute with ⟨_, hManner⟩
  exact hWrong hManner.2.2.1

theorem dva_s4a_1_other_application_routes_do_not_require_prescribed_form_or_manner
    (f : DVASection4AApplicationPrescribedLinkFacts)
    (hBase : DVASection4AApplicationWindowQualifies f.applicationFacts)
    (hOtherRoute :
      f.applicationFacts.route ≠ .whileInterimOrFinalOrderInForce) :
    DVASection4AApplicationPrescribedLinked f := by
  exact ⟨hBase, fun hRoute => False.elim (hOtherRoute hRoute)⟩

/-! ## s 4A(6)(b) — prescribed form of the issued monitoring notice -/

structure DVASection4AIssuedNoticePrescribedLinkFacts where
  issuanceFacts : DVASection4AIssuanceLifecycleFacts
  directionFacts : DVASection4A7DirectionFacts
  noticeFormEvidence : DVASection1PrescribedUseEvidence

def DVASection4AIssuedNoticePrescribedLinked
    (f : DVASection4AIssuedNoticePrescribedLinkFacts) : Prop :=
  DVASection4AIssuanceLifecycleLinked f.issuanceFacts ∧
  DVASection4A7DirectionCompliant f.directionFacts ∧
  f.directionFacts.residenceApplication =
    f.issuanceFacts.noticeThresholdFacts.applicationLink ∧
  f.directionFacts.noticeIdentity =
    f.issuanceFacts.noticeThresholdFacts.noticeIdentity ∧
  (f.directionFacts.noticeIssued ↔
    f.issuanceFacts.noticeThresholdFacts.noticeIssued) ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.noticeFormEvidence .section4ANoticeForm
    f.directionFacts.noticeIdentity f.directionFacts.noticeIdentity

theorem dva_s4a_6_issued_notice_requires_section1_prescribed_form
    (f : DVASection4AIssuedNoticePrescribedLinkFacts)
    (h : DVASection4AIssuedNoticePrescribedLinked f) :
    DVASection1PrescribedQualifies f.noticeFormEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, _, _, hEvidence⟩
  exact hEvidence.2.2.2.2

theorem dva_s4a_6_notice_form_rejects_wrong_use_site
    (f : DVASection4AIssuedNoticePrescribedLinkFacts)
    (hWrong : f.noticeFormEvidence.useSite ≠ .section4ANoticeForm) :
    ¬ DVASection4AIssuedNoticePrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hEvidence⟩
  exact hWrong hEvidence.1

theorem dva_s4a_6_notice_form_rejects_wrong_event
    (f : DVASection4AIssuedNoticePrescribedLinkFacts)
    (hWrong : f.noticeFormEvidence.eventIdentity ≠ f.directionFacts.noticeIdentity) :
    ¬ DVASection4AIssuedNoticePrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hEvidence⟩
  exact hWrong hEvidence.2.1

theorem dva_s4a_6_notice_form_rejects_wrong_matter
    (f : DVASection4AIssuedNoticePrescribedLinkFacts)
    (hWrong : f.noticeFormEvidence.matterIdentity ≠ f.directionFacts.noticeIdentity) :
    ¬ DVASection4AIssuedNoticePrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, hEvidence⟩
  exact hWrong hEvidence.2.2.1

/-! ## s 4A(8) — service on both recipients in prescribed manner -/

structure DVASection4ANoticeServicePrescribedLinkFacts where
  serviceFacts : DVASection4A8NoticeServiceFacts
  stationCommanderMannerEvidence : DVASection1PrescribedUseEvidence
  respondentMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection4ANoticeServicePrescribedLinked
    (f : DVASection4ANoticeServicePrescribedLinkFacts) : Prop :=
  DVASection4A8NoticeServiceCompliant f.serviceFacts ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.stationCommanderMannerEvidence .section4ANoticeServiceManner
    f.serviceFacts.stationCommanderServiceEventIdentity
    f.serviceFacts.noticeDocumentIdentity ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.respondentMannerEvidence .section4ANoticeServiceManner
    f.serviceFacts.respondentServiceEventIdentity
    f.serviceFacts.noticeDocumentIdentity

theorem dva_s4a_8_both_service_events_require_section1_prescribed_manner
    (f : DVASection4ANoticeServicePrescribedLinkFacts)
    (h : DVASection4ANoticeServicePrescribedLinked f) :
    DVASection1PrescribedQualifies
        f.stationCommanderMannerEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies
        f.respondentMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hStation, hRespondent⟩
  exact ⟨hStation.2.2.2.2, hRespondent.2.2.2.2⟩

theorem dva_s4a_8_rejects_wrong_station_service_use_site
    (f : DVASection4ANoticeServicePrescribedLinkFacts)
    (hWrong : f.stationCommanderMannerEvidence.useSite ≠ .section4ANoticeServiceManner) :
    ¬ DVASection4ANoticeServicePrescribedLinked f := by
  intro h
  exact hWrong h.2.1.1

theorem dva_s4a_8_rejects_wrong_respondent_service_event
    (f : DVASection4ANoticeServicePrescribedLinkFacts)
    (hWrong : f.respondentMannerEvidence.eventIdentity ≠
      f.serviceFacts.respondentServiceEventIdentity) :
    ¬ DVASection4ANoticeServicePrescribedLinked f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s4a_8_rejects_wrong_station_service_event
    (f : DVASection4ANoticeServicePrescribedLinkFacts)
    (hWrong : f.stationCommanderMannerEvidence.eventIdentity ≠
      f.serviceFacts.stationCommanderServiceEventIdentity) :
    ¬ DVASection4ANoticeServicePrescribedLinked f := by
  intro h
  exact hWrong h.2.1.2.1

theorem dva_s4a_8_rejects_wrong_respondent_service_matter
    (f : DVASection4ANoticeServicePrescribedLinkFacts)
    (hWrong : f.respondentMannerEvidence.matterIdentity ≠
      f.serviceFacts.noticeDocumentIdentity) :
    ¬ DVASection4ANoticeServicePrescribedLinked f := by
  intro h
  exact hWrong h.2.2.2.2.1

/-! ## s 4A(9)(a) — clerk notification/forwarding form and manner -/

structure DVASection4AClerkNotificationPrescribedLinkFacts where
  notificationLink : DVASection4AClerkNotificationComplainantLinkFacts
  outcomeFormEvidence : DVASection1PrescribedUseEvidence
  outcomeMannerEvidence : DVASection1PrescribedUseEvidence
  serviceFormEvidence : DVASection1PrescribedUseEvidence
  serviceMannerEvidence : DVASection1PrescribedUseEvidence
  copyFormEvidence : DVASection1PrescribedUseEvidence
  copyMannerEvidence : DVASection1PrescribedUseEvidence

/-- Notification/forwarding event tokens use positive natural numbers;
zero is the record's default sentinel, not an event identity. The same
positive token may be used by more than one triggered duty: the Act does not
require these notification/forwarding acts to be distinct events. -/
def DVASection4AClerkNotificationEventIdentitiesPositive
    (f : DVASection4AClerkNotificationFacts) : Prop :=
  (f.applicationOutcomeKnown →
    0 < f.applicationOutcomeNotificationIdentity) ∧
  (f.noticeServedOnRespondentOrReturnReceived →
    0 < f.serviceNotificationIdentity) ∧
  (f.monitoringNoticeIssued →
    0 < f.certifiedCopyForwardIdentity)

def DVASection4AClerkNotificationPrescribedLinked
    (f : DVASection4AClerkNotificationPrescribedLinkFacts) : Prop :=
  DVASection4AClerkNotificationComplainantLinked f.notificationLink ∧
  (f.notificationLink.notificationFacts.applicationOutcomeKnown →
    (DVASection1PrescribedUseEvidenceQualifies
        f.outcomeFormEvidence .section4AClerkNotificationForm
        f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity
        f.notificationLink.captureLifecycle.applicationIdentity ∧
      DVASection1PrescribedUseEvidenceQualifies
        f.outcomeMannerEvidence .section4AClerkNotificationManner
        f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity
        f.notificationLink.captureLifecycle.applicationIdentity)) ∧
  (f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived →
    ∃ returnIdentity,
      f.notificationLink.serviceReturnIdentity = some returnIdentity ∧
      DVASection1PrescribedUseEvidenceQualifies
        f.serviceFormEvidence .section4AClerkNotificationForm
        f.notificationLink.notificationFacts.serviceNotificationIdentity
        returnIdentity ∧
      DVASection1PrescribedUseEvidenceQualifies
        f.serviceMannerEvidence .section4AClerkNotificationManner
        f.notificationLink.notificationFacts.serviceNotificationIdentity
        returnIdentity) ∧
  (f.notificationLink.notificationFacts.monitoringNoticeIssued →
    (DVASection1PrescribedUseEvidenceQualifies
        f.copyFormEvidence .section4AClerkNotificationForm
        f.notificationLink.notificationFacts.certifiedCopyForwardIdentity
        f.notificationLink.notificationNoticeIdentity ∧
      DVASection1PrescribedUseEvidenceQualifies
        f.copyMannerEvidence .section4AClerkNotificationManner
        f.notificationLink.notificationFacts.certifiedCopyForwardIdentity
        f.notificationLink.notificationNoticeIdentity)) ∧
  (f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived →
    f.notificationLink.notificationFacts.monitoringNoticeIssued) ∧
  DVASection4AClerkNotificationEventIdentitiesPositive
    f.notificationLink.notificationFacts

theorem dva_s4a_9_a_outcome_notification_event_has_positive_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hOutcome : f.notificationLink.notificationFacts.applicationOutcomeKnown) :
    0 < f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity :=
  (h.2.2.2.2.2).1 hOutcome

theorem dva_s4a_9_a_service_notification_event_has_positive_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hService : f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived) :
    0 < f.notificationLink.notificationFacts.serviceNotificationIdentity :=
  (h.2.2.2.2.2).2.1 hService

theorem dva_s4a_9_a_copy_forward_event_has_positive_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hNotice : f.notificationLink.notificationFacts.monitoringNoticeIssued) :
    0 < f.notificationLink.notificationFacts.certifiedCopyForwardIdentity :=
  (h.2.2.2.2.2).2.2 hNotice

theorem dva_s4a_9_a_rejects_zero_outcome_notification_event_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hOutcome : f.notificationLink.notificationFacts.applicationOutcomeKnown)
    (hZero : f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity = 0) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  have hPositive :=
    dva_s4a_9_a_outcome_notification_event_has_positive_identity f h hOutcome
  exact Nat.lt_irrefl 0 (by simpa [hZero] using hPositive)

theorem dva_s4a_9_a_rejects_zero_service_notification_event_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hService : f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived)
    (hZero : f.notificationLink.notificationFacts.serviceNotificationIdentity = 0) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  have hPositive :=
    dva_s4a_9_a_service_notification_event_has_positive_identity f h hService
  exact Nat.lt_irrefl 0 (by simpa [hZero] using hPositive)

theorem dva_s4a_9_a_rejects_zero_copy_forward_event_identity
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hNotice : f.notificationLink.notificationFacts.monitoringNoticeIssued)
    (hZero : f.notificationLink.notificationFacts.certifiedCopyForwardIdentity = 0) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  have hPositive :=
    dva_s4a_9_a_copy_forward_event_has_positive_identity f h hNotice
  exact Nat.lt_irrefl 0 (by simpa [hZero] using hPositive)

theorem dva_s4a_9_a_outcome_notification_requires_prescribed_form_and_manner
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hOutcome : f.notificationLink.notificationFacts.applicationOutcomeKnown) :
    DVASection1PrescribedQualifies f.outcomeFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.outcomeMannerEvidence.prescribedMatter := by
  rcases h.2.1 hOutcome with ⟨hForm, hManner⟩
  exact ⟨hForm.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4a_9_a_service_notification_requires_prescribed_form_and_manner
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hService : f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived) :
    ∃ returnIdentity,
      f.notificationLink.serviceReturnIdentity = some returnIdentity ∧
      DVASection1PrescribedQualifies f.serviceFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.serviceMannerEvidence.prescribedMatter := by
  rcases h.2.2.1 hService with ⟨returnIdentity, hReturn, hForm, hManner⟩
  exact ⟨returnIdentity, hReturn, hForm.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4a_9_a_copy_forward_requires_prescribed_form_and_manner
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (hIssued : f.notificationLink.notificationFacts.monitoringNoticeIssued) :
    DVASection1PrescribedQualifies f.copyFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.copyMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, hCopyEvidence, _⟩
  rcases hCopyEvidence hIssued with ⟨hForm, hManner⟩
  exact ⟨hForm.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4a_9_a_rejects_wrong_outcome_form_use_site
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hOutcome : f.notificationLink.notificationFacts.applicationOutcomeKnown)
    (hWrong : f.outcomeFormEvidence.useSite ≠ .section4AClerkNotificationForm) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  exact hWrong ((h.2.1 hOutcome).1).1

theorem dva_s4a_9_a_rejects_wrong_outcome_notification_event
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hOutcome : f.notificationLink.notificationFacts.applicationOutcomeKnown)
    (hWrong : f.outcomeFormEvidence.eventIdentity ≠
      f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  exact hWrong (h.2.1 hOutcome).1.2.1

theorem dva_s4a_9_a_rejects_wrong_service_return_matter
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hService : f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived)
    (hWrong : ∀ returnIdentity,
      f.notificationLink.serviceReturnIdentity = some returnIdentity →
      f.serviceFormEvidence.matterIdentity ≠ returnIdentity) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  rcases h.2.2.1 hService with ⟨returnIdentity, hReturn, hForm, _⟩
  exact hWrong returnIdentity hReturn hForm.2.2.1

theorem dva_s4a_9_a_rejects_service_notification_without_issued_notice
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hService : f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived)
    (hNoNotice : ¬ f.notificationLink.notificationFacts.monitoringNoticeIssued) :
    ¬ DVASection4AClerkNotificationPrescribedLinked f := by
  intro h
  exact hNoNotice (h.2.2.2.2.1 hService)

/-- Section 4A(9)(a) imposes three notification/forwarding duties but
does not require them to occur in distinct events. If one event satisfies
multiple triggered duties and each prescribed-use record is bound to it,
event identity equality does not defeat compliance. -/
theorem dva_s4a_9_a_same_event_identity_is_not_excluded
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (h : DVASection4AClerkNotificationPrescribedLinked f)
    (_hOutcomeServiceSame :
      f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity =
        f.notificationLink.notificationFacts.serviceNotificationIdentity)
    (_hOutcomeCopySame :
      f.notificationLink.notificationFacts.applicationOutcomeNotificationIdentity =
        f.notificationLink.notificationFacts.certifiedCopyForwardIdentity)
    (_hServiceCopySame :
      f.notificationLink.notificationFacts.serviceNotificationIdentity =
        f.notificationLink.notificationFacts.certifiedCopyForwardIdentity) :
    DVASection4AClerkNotificationPrescribedLinked f :=
  h

theorem dva_s4a_9_a_no_notification_trigger_requires_no_prescribed_evidence
    (f : DVASection4AClerkNotificationPrescribedLinkFacts)
    (hBase : DVASection4AClerkNotificationComplainantLinked f.notificationLink)
    (hNoOutcome : ¬ f.notificationLink.notificationFacts.applicationOutcomeKnown)
    (hNoNotice : ¬ f.notificationLink.notificationFacts.monitoringNoticeIssued)
    (hNoService :
      ¬ f.notificationLink.notificationFacts.noticeServedOnRespondentOrReturnReceived) :
    DVASection4AClerkNotificationPrescribedLinked f := by
  exact ⟨hBase,
    fun hOutcome => False.elim (hNoOutcome hOutcome),
    fun hService => False.elim (hNoService hService),
    fun hNotice => False.elim (hNoNotice hNotice),
    fun hService => False.elim (hNoService hService),
    ⟨fun hOutcome => False.elim (hNoOutcome hOutcome),
      fun hService => False.elim (hNoService hService),
      fun hNotice => False.elim (hNoNotice hNotice)⟩⟩

/-! ## s 4A(9)(b) — capture other prescribed information -/

structure DVASection4AOtherPrescribedInformationLinkFacts where
  captureLifecycle : DVASection4ACaptureLifecycleFacts
  prescribedInformationEvidence : List DVASection1PrescribedUseEvidence

def DVASection4AOtherPrescribedInformationLinked
    (f : DVASection4AOtherPrescribedInformationLinkFacts) : Prop :=
  DVASection4ACaptureLifecycleCompliant f.captureLifecycle ∧
  f.prescribedInformationEvidence.map (fun e => e.useSite) =
    List.replicate f.captureLifecycle.otherPrescribedInformationIdentities.length
      .section4AOtherPrescribedInformation ∧
  f.prescribedInformationEvidence.map (fun e => e.eventIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  f.prescribedInformationEvidence.map (fun e => e.matterIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  f.prescribedInformationEvidence.map
      (fun e => e.prescribedMatter.matterIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  (∀ evidence ∈ f.prescribedInformationEvidence,
    DVASection1PrescribedQualifies evidence.prescribedMatter)

theorem dva_s4a_9_b_other_prescribed_information_requires_section1_definition
    (f : DVASection4AOtherPrescribedInformationLinkFacts)
    (h : DVASection4AOtherPrescribedInformationLinked f) :
    ∀ evidence ∈ f.prescribedInformationEvidence,
      DVASection1PrescribedQualifies evidence.prescribedMatter :=
  h.2.2.2.2.2

theorem dva_s4a_9_b_rejects_wrong_other_information_use_site_list
    (f : DVASection4AOtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map (fun e => e.useSite) ≠
      List.replicate f.captureLifecycle.otherPrescribedInformationIdentities.length
        .section4AOtherPrescribedInformation) :
    ¬ DVASection4AOtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.1

theorem dva_s4a_9_b_rejects_wrong_other_information_matter_list
    (f : DVASection4AOtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map (fun e => e.matterIdentity) ≠
      f.captureLifecycle.otherPrescribedInformationIdentities) :
    ¬ DVASection4AOtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s4a_9_b_no_other_prescribed_information_requires_no_evidence
    (f : DVASection4AOtherPrescribedInformationLinkFacts)
    (hBase : DVASection4ACaptureLifecycleCompliant f.captureLifecycle)
    (hNone : f.captureLifecycle.otherPrescribedInformationIdentities = [])
    (hNoEvidence : f.prescribedInformationEvidence = []) :
    DVASection4AOtherPrescribedInformationLinked f := by
  simp [DVASection4AOtherPrescribedInformationLinked, hBase,
    hNone, hNoEvidence]

theorem dva_s4a_9_b_rejects_wrong_other_information_event_list
    (f : DVASection4AOtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map
      (fun e => e.eventIdentity) ≠
        f.captureLifecycle.otherPrescribedInformationIdentities) :
    ¬ DVASection4AOtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.2.1

/-! ## s 4A(10) — execution in prescribed manner -/

structure DVASection4AExecutionPrescribedLinkFacts where
  executionFacts : DVASection4A10ExecutionFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection4AExecutionPrescribedLinked
    (f : DVASection4AExecutionPrescribedLinkFacts) : Prop :=
  DVASection4A10ExecutionCompliant f.executionFacts ∧
  f.executionFacts.executionEventIdentity =
    f.executionFacts.executedAction.actionIdentity ∧
  (f.executionFacts.executionOccurs →
    DVASection1PrescribedUseEvidenceQualifies
      f.mannerEvidence .section4AExecutionManner
      f.executionFacts.executionEventIdentity
      f.executionFacts.noticeIdentity)

theorem dva_s4a_10_execution_requires_section1_prescribed_manner
    (f : DVASection4AExecutionPrescribedLinkFacts)
    (h : DVASection4AExecutionPrescribedLinked f)
    (hExecuted : f.executionFacts.executionOccurs) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  exact (h.2.2 hExecuted).2.2.2.2

theorem dva_s4a_10_execution_rejects_wrong_use_site
    (f : DVASection4AExecutionPrescribedLinkFacts)
    (hExecuted : f.executionFacts.executionOccurs)
    (hWrong : f.mannerEvidence.useSite ≠ .section4AExecutionManner) :
    ¬ DVASection4AExecutionPrescribedLinked f := by
  intro h
  exact hWrong (h.2.2 hExecuted).1

theorem dva_s4a_10_execution_rejects_wrong_matter
    (f : DVASection4AExecutionPrescribedLinkFacts)
    (hExecuted : f.executionFacts.executionOccurs)
    (hWrong : f.mannerEvidence.matterIdentity ≠ f.executionFacts.noticeIdentity) :
    ¬ DVASection4AExecutionPrescribedLinked f := by
  intro h
  exact hWrong (h.2.2 hExecuted).2.2.1

theorem dva_s4a_10_execution_rejects_wrong_event
    (f : DVASection4AExecutionPrescribedLinkFacts)
    (hExecuted : f.executionFacts.executionOccurs)
    (hWrong : f.mannerEvidence.eventIdentity ≠
      f.executionFacts.executionEventIdentity) :
    ¬ DVASection4AExecutionPrescribedLinked f := by
  intro h
  exact hWrong (h.2.2 hExecuted).2.1

theorem dva_s4a_10_no_execution_does_not_require_prescribed_manner_evidence
    (f : DVASection4AExecutionPrescribedLinkFacts)
    (hBase : DVASection4A10ExecutionCompliant f.executionFacts)
    (hIdentity :
      f.executionFacts.executionEventIdentity =
        f.executionFacts.executedAction.actionIdentity)
    (hNoExecution : ¬ f.executionFacts.executionOccurs) :
    DVASection4AExecutionPrescribedLinked f := by
  exact ⟨hBase, hIdentity,
    fun hExecuted => False.elim (hNoExecution hExecuted)⟩

/-! ## s 4A(11) — prescribed expiry-report information and filing manner -/

structure DVASection4AExpiryReportPrescribedLinkFacts where
  reportFacts : DVASection4A11ExpiryReportFacts
  informationEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection4AExpiryReportPrescribedLinked
    (f : DVASection4AExpiryReportPrescribedLinkFacts) : Prop :=
  DVASection4A11ExpiryReportCompliant f.reportFacts ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.informationEvidence .section4AExpiryReportInformation
    f.reportFacts.reportIdentity f.reportFacts.reportIdentity ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.mannerEvidence .section4AExpiryReportManner
    f.reportFacts.reportIdentity f.reportFacts.reportIdentity

theorem dva_s4a_11_expiry_report_requires_section1_prescribed_information_and_manner
    (f : DVASection4AExpiryReportPrescribedLinkFacts)
    (h : DVASection4AExpiryReportPrescribedLinked f) :
    DVASection1PrescribedQualifies f.informationEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hInformation, hManner⟩
  exact ⟨hInformation.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4a_11_expiry_report_rejects_wrong_information_use_site
    (f : DVASection4AExpiryReportPrescribedLinkFacts)
    (hWrong : f.informationEvidence.useSite ≠ .section4AExpiryReportInformation) :
    ¬ DVASection4AExpiryReportPrescribedLinked f := by
  intro h
  exact hWrong h.2.1.1

theorem dva_s4a_11_expiry_report_rejects_wrong_manner_event
    (f : DVASection4AExpiryReportPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.eventIdentity ≠ f.reportFacts.reportIdentity) :
    ¬ DVASection4AExpiryReportPrescribedLinked f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s4a_11_expiry_report_rejects_wrong_report_information_event
    (f : DVASection4AExpiryReportPrescribedLinkFacts)
    (hWrong : f.informationEvidence.eventIdentity ≠ f.reportFacts.reportIdentity) :
    ¬ DVASection4AExpiryReportPrescribedLinked f := by
  intro h
  exact hWrong h.2.1.2.1

theorem dva_s4a_11_expiry_report_rejects_wrong_report_manner_matter
    (f : DVASection4AExpiryReportPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.matterIdentity ≠ f.reportFacts.reportIdentity) :
    ¬ DVASection4AExpiryReportPrescribedLinked f := by
  intro h
  exact hWrong h.2.2.2.2.1


example : DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := False
      complainantNotifiedOfApplicationOutcome := False
      monitoringNoticeIssued := False
      noticeServedOnRespondentOrReturnReceived := False
      complainantNotifiedOfNoticeService := False
      certifiedCopyOfNoticeForwardedToComplainant := False
      notificationsAndForwardingInPrescribedFormAndManner := False
      applicationOutcomeNotificationIdentity := 0
      serviceNotificationIdentity := 0
      certifiedCopyForwardIdentity := 0 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]

end DomesticViolenceActexample : DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := True
      monitoringNoticeIssued := True
      noticeServedOnRespondentOrReturnReceived := True
      complainantNotifiedOfNoticeService := True
      certifiedCopyOfNoticeForwardedToComplainant := True
      notificationsAndForwardingInPrescribedFormAndManner := True
      applicationOutcomeNotificationIdentity := 1
      serviceNotificationIdentity := 1
      certifiedCopyForwardIdentity := 1 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]

example : ¬ DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := True
      monitoringNoticeIssued := True
      noticeServedOnRespondentOrReturnReceived := True
      complainantNotifiedOfNoticeService := True
      certifiedCopyOfNoticeForwardedToComplainant := True
      notificationsAndForwardingInPrescribedFormAndManner := True
      applicationOutcomeNotificationIdentity := 0
      serviceNotificationIdentity := 1
      certifiedCopyForwardIdentity := 1 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]

example : ¬ DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := True
      monitoringNoticeIssued := True
      noticeServedOnRespondentOrReturnReceived := True
      complainantNotifiedOfNoticeService := True
      certifiedCopyOfNoticeForwardedToComplainant := True
      notificationsAndForwardingInPrescribedFormAndManner := True
      applicationOutcomeNotificationIdentity := 1
      serviceNotificationIdentity := 0
      certifiedCopyForwardIdentity := 1 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]

example : ¬ DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := True
      complainantNotifiedOfApplicationOutcome := True
      monitoringNoticeIssued := True
      noticeServedOnRespondentOrReturnReceived := True
      complainantNotifiedOfNoticeService := True
      certifiedCopyOfNoticeForwardedToComplainant := True
      notificationsAndForwardingInPrescribedFormAndManner := True
      applicationOutcomeNotificationIdentity := 1
      serviceNotificationIdentity := 1
      certifiedCopyForwardIdentity := 0 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]

example : DVASection4AClerkNotificationEventIdentitiesPositive
    { clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantIdentity := 90
      applicationOutcomeKnown := False
      complainantNotifiedOfApplicationOutcome := False
      monitoringNoticeIssued := False
      noticeServedOnRespondentOrReturnReceived := False
      complainantNotifiedOfNoticeService := False
      certifiedCopyOfNoticeForwardedToComplainant := False
      notificationsAndForwardingInPrescribedFormAndManner := False
      applicationOutcomeNotificationIdentity := 0
      serviceNotificationIdentity := 0
      certifiedCopyForwardIdentity := 0 } := by
  simp [DVASection4AClerkNotificationEventIdentitiesPositive]



