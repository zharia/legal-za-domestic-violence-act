import DVAActOnly.Definitions
import DVAActOnly.Section2Assistance
import DVAActOnly.Section2AFunctionaryReporting
import DVAActOnly.Reporting
import DVAActOnly.Section3ArrestAssistance

namespace DomesticViolenceAct

/-!
# Section 1 “prescribed” consumers outside s 5B — first operational batch

This module joins the s 1 definition to the current operational records for
ss 2, 2A, 2B and 3. It does not import prescribed forms, notice schemas,
delegated instruments or external procedure. Each use is bound to the
identity of the actual notice, explanation, report or list record.
-/

/-- The first four sections' distinct prescribed-use sites. Later batches
extend this finite inventory as their source-first consumer audits close. -/
inductive DVASection1PrescribedConsumerUse
  | section2NoticeInformation
  | section2ExplanationManner
  | section2AReportForm
  | section2AReportManner
  | section2BReportForm
  | section2BReportManner
  | section3ShelterHealthList
  | section3NoticeInformation
  deriving DecidableEq, Repr

def dvaSection1PrescribedConsumerUses :
    List DVASection1PrescribedConsumerUse :=
  [ .section2NoticeInformation
  , .section2ExplanationManner
  , .section2AReportForm
  , .section2AReportManner
  , .section2BReportForm
  , .section2BReportManner
  , .section3ShelterHealthList
  , .section3NoticeInformation
  ]

theorem dva_s1_prescribed_cross_section_inventory_exact_length :
    dvaSection1PrescribedConsumerUses.length = 8 := by decide

theorem dva_s1_prescribed_cross_section_inventory_nodup :
    dvaSection1PrescribedConsumerUses.Nodup := by decide

theorem dva_s1_prescribed_cross_section_inventory_complete
    (useSite : DVASection1PrescribedConsumerUse) :
    useSite ∈ dvaSection1PrescribedConsumerUses := by
  cases useSite <;> decide

structure DVASection1PrescribedConsumerEvidence where
  useSite : DVASection1PrescribedConsumerUse
  eventIdentity : Nat
  matterIdentity : Nat
  prescribedMatter : DVASection1PrescribedEvidence

def DVASection1PrescribedConsumerEvidenceQualifies
    (evidence : DVASection1PrescribedConsumerEvidence)
    (expectedUse : DVASection1PrescribedConsumerUse)
    (expectedEventIdentity expectedMatterIdentity : Nat) : Prop :=
  evidence.useSite = expectedUse ∧
    evidence.eventIdentity = expectedEventIdentity ∧
    evidence.matterIdentity = expectedMatterIdentity ∧
    evidence.prescribedMatter.matterIdentity = expectedMatterIdentity ∧
    DVASection1PrescribedQualifies evidence.prescribedMatter

/-! ## Section 2 — prescribed notice information and explanation manner -/

structure DVASection2PrescribedLinkFacts where
  assistanceFacts : DVASection2AssistanceFacts
  noticeInformationEvidence : DVASection1PrescribedConsumerEvidence
  explanationMannerEvidence : DVASection1PrescribedConsumerEvidence

def DVASection2PrescribedLinked
    (facts : DVASection2PrescribedLinkFacts) : Prop :=
  DVASection2AssistanceCompliant facts.assistanceFacts ∧
  (facts.assistanceFacts.noticeReasonablyPossible →
    DVASection1PrescribedConsumerEvidenceQualifies
      facts.noticeInformationEvidence .section2NoticeInformation
      facts.assistanceFacts.noticeIdentity facts.assistanceFacts.noticeIdentity) ∧
  (facts.assistanceFacts.explanationReasonablyPossible →
    DVASection1PrescribedConsumerEvidenceQualifies
      facts.explanationMannerEvidence .section2ExplanationManner
      facts.assistanceFacts.explanationIdentity
      facts.assistanceFacts.explanationIdentity)

theorem dva_s2_notice_information_requires_section1_prescribed_definition
    (facts : DVASection2PrescribedLinkFacts)
    (h : DVASection2PrescribedLinked facts)
    (hPossible : facts.assistanceFacts.noticeReasonablyPossible) :
    DVASection1PrescribedQualifies
      facts.noticeInformationEvidence.prescribedMatter := by
  rcases h.2.1 hPossible with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s2_explanation_requires_section1_prescribed_manner
    (facts : DVASection2PrescribedLinkFacts)
    (h : DVASection2PrescribedLinked facts)
    (hPossible : facts.assistanceFacts.explanationReasonablyPossible) :
    DVASection1PrescribedQualifies
      facts.explanationMannerEvidence.prescribedMatter := by
  rcases h.2.2 hPossible with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s2_notice_rejects_wrong_event
    (facts : DVASection2PrescribedLinkFacts)
    (hPossible : facts.assistanceFacts.noticeReasonablyPossible)
    (hWrong : facts.noticeInformationEvidence.eventIdentity ≠
      facts.assistanceFacts.noticeIdentity) :
    ¬ DVASection2PrescribedLinked facts := by
  intro h
  rcases h.2.1 hPossible with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2_explanation_rejects_wrong_event
    (facts : DVASection2PrescribedLinkFacts)
    (hPossible : facts.assistanceFacts.explanationReasonablyPossible)
    (hWrong : facts.explanationMannerEvidence.eventIdentity ≠
      facts.assistanceFacts.explanationIdentity) :
    ¬ DVASection2PrescribedLinked facts := by
  intro h
  rcases h.2.2 hPossible with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2_notice_rejects_wrong_matter
    (facts : DVASection2PrescribedLinkFacts)
    (hPossible : facts.assistanceFacts.noticeReasonablyPossible)
    (hWrong : facts.noticeInformationEvidence.matterIdentity ≠
      facts.assistanceFacts.noticeIdentity) :
    ¬ DVASection2PrescribedLinked facts := by
  intro h
  rcases h.2.1 hPossible with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2_explanation_rejects_wrong_matter
    (facts : DVASection2PrescribedLinkFacts)
    (hPossible : facts.assistanceFacts.explanationReasonablyPossible)
    (hWrong : facts.explanationMannerEvidence.matterIdentity ≠
      facts.assistanceFacts.explanationIdentity) :
    ¬ DVASection2PrescribedLinked facts := by
  intro h
  rcases h.2.2 hPossible with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2_notice_and_explanation_skip_prescribed_evidence_when_impossible
    (facts : DVASection2PrescribedLinkFacts)
    (hBase : DVASection2AssistanceCompliant facts.assistanceFacts)
    (hNoticeImpossible : ¬ facts.assistanceFacts.noticeReasonablyPossible)
    (hExplanationImpossible :
      ¬ facts.assistanceFacts.explanationReasonablyPossible) :
    DVASection2PrescribedLinked facts := by
  exact ⟨hBase,
    fun hPossible => False.elim (hNoticeImpossible hPossible),
    fun hPossible => False.elim (hExplanationImpossible hPossible)⟩

/-! ## Section 2A — report form and submission manner -/

structure DVASection2APrescribedLinkFacts where
  reportingLink : DVASection2AReportingComplianceLink
  reportFormEvidence : DVASection1PrescribedConsumerEvidence
  reportMannerEvidence : DVASection1PrescribedConsumerEvidence

def DVASection2APrescribedLinked
    (facts : DVASection2APrescribedLinkFacts) : Prop :=
  DVASection2AFullCompliance facts.reportingLink ∧
  (DVASection2AReportingTrigger facts.reportingLink.reportingFacts →
    (DVASection1PrescribedConsumerEvidenceQualifies
        facts.reportFormEvidence .section2AReportForm
        facts.reportingLink.procedureFacts.reportIdentity
        facts.reportingLink.procedureFacts.reportIdentity ∧
      DVASection1PrescribedConsumerEvidenceQualifies
        facts.reportMannerEvidence .section2AReportManner
        facts.reportingLink.procedureFacts.reportIdentity
        facts.reportingLink.procedureFacts.reportIdentity))

theorem dva_s2a_report_requires_section1_prescribed_form_and_manner
    (facts : DVASection2APrescribedLinkFacts)
    (h : DVASection2APrescribedLinked facts)
    (hTrigger :
      DVASection2AReportingTrigger facts.reportingLink.reportingFacts) :
    DVASection1PrescribedQualifies facts.reportFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies facts.reportMannerEvidence.prescribedMatter := by
  rcases h.2 hTrigger with ⟨hForm, hManner⟩
  rcases hForm with ⟨_, _, _, _, hFormPrescribed⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  exact ⟨hFormPrescribed, hMannerPrescribed⟩

theorem dva_s2a_report_rejects_wrong_form_event
    (facts : DVASection2APrescribedLinkFacts)
    (hTrigger :
      DVASection2AReportingTrigger facts.reportingLink.reportingFacts)
    (hWrong : facts.reportFormEvidence.eventIdentity ≠
      facts.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2APrescribedLinked facts := by
  intro h
  rcases h.2 hTrigger with ⟨hForm, _⟩
  rcases hForm with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2a_report_rejects_wrong_manner_event
    (facts : DVASection2APrescribedLinkFacts)
    (hTrigger :
      DVASection2AReportingTrigger facts.reportingLink.reportingFacts)
    (hWrong : facts.reportMannerEvidence.eventIdentity ≠
      facts.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2APrescribedLinked facts := by
  intro h
  rcases h.2 hTrigger with ⟨_, hManner⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2a_report_rejects_wrong_form_matter
    (facts : DVASection2APrescribedLinkFacts)
    (hTrigger :
      DVASection2AReportingTrigger facts.reportingLink.reportingFacts)
    (hWrong : facts.reportFormEvidence.matterIdentity ≠
      facts.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2APrescribedLinked facts := by
  intro h
  rcases h.2 hTrigger with ⟨hForm, _⟩
  rcases hForm with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2a_report_rejects_wrong_manner_matter
    (facts : DVASection2APrescribedLinkFacts)
    (hTrigger :
      DVASection2AReportingTrigger facts.reportingLink.reportingFacts)
    (hWrong : facts.reportMannerEvidence.matterIdentity ≠
      facts.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2APrescribedLinked facts := by
  intro h
  rcases h.2 hTrigger with ⟨_, hManner⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2a_no_report_trigger_does_not_require_prescribed_evidence
    (facts : DVASection2APrescribedLinkFacts)
    (hBase : DVASection2AFullCompliance facts.reportingLink)
    (hNoTrigger :
      ¬ DVASection2AReportingTrigger facts.reportingLink.reportingFacts) :
    DVASection2APrescribedLinked facts := by
  exact ⟨hBase, fun hTrigger => False.elim (hNoTrigger hTrigger)⟩

/-! ## Section 2B — report form and submission manner -/

structure DVASection2BPrescribedLinkFacts where
  reportFacts : DVASection2BReportProcedureFacts
  reportFormEvidence : DVASection1PrescribedConsumerEvidence
  reportMannerEvidence : DVASection1PrescribedConsumerEvidence

def DVASection2BPrescribedLinked
    (facts : DVASection2BPrescribedLinkFacts) : Prop :=
  DVASection2BReportProcedureCompliant facts.reportFacts ∧
  (facts.reportFacts.reportMade →
    (DVASection1PrescribedConsumerEvidenceQualifies
        facts.reportFormEvidence .section2BReportForm
        facts.reportFacts.reportIdentity facts.reportFacts.reportIdentity ∧
      DVASection1PrescribedConsumerEvidenceQualifies
        facts.reportMannerEvidence .section2BReportManner
        facts.reportFacts.reportIdentity facts.reportFacts.reportIdentity))

theorem dva_s2b_report_requires_section1_prescribed_form_and_manner
    (facts : DVASection2BPrescribedLinkFacts)
    (h : DVASection2BPrescribedLinked facts)
    (hReport : facts.reportFacts.reportMade) :
    DVASection1PrescribedQualifies facts.reportFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies facts.reportMannerEvidence.prescribedMatter := by
  rcases h.2 hReport with ⟨hForm, hManner⟩
  rcases hForm with ⟨_, _, _, _, hFormPrescribed⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  exact ⟨hFormPrescribed, hMannerPrescribed⟩

theorem dva_s2b_report_rejects_wrong_form_event
    (facts : DVASection2BPrescribedLinkFacts)
    (hReport : facts.reportFacts.reportMade)
    (hWrong : facts.reportFormEvidence.eventIdentity ≠
      facts.reportFacts.reportIdentity) :
    ¬ DVASection2BPrescribedLinked facts := by
  intro h
  rcases h.2 hReport with ⟨hForm, _⟩
  rcases hForm with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2b_report_rejects_wrong_manner_event
    (facts : DVASection2BPrescribedLinkFacts)
    (hReport : facts.reportFacts.reportMade)
    (hWrong : facts.reportMannerEvidence.eventIdentity ≠
      facts.reportFacts.reportIdentity) :
    ¬ DVASection2BPrescribedLinked facts := by
  intro h
  rcases h.2 hReport with ⟨_, hManner⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s2b_report_rejects_wrong_form_matter
    (facts : DVASection2BPrescribedLinkFacts)
    (hReport : facts.reportFacts.reportMade)
    (hWrong : facts.reportFormEvidence.matterIdentity ≠
      facts.reportFacts.reportIdentity) :
    ¬ DVASection2BPrescribedLinked facts := by
  intro h
  rcases h.2 hReport with ⟨hForm, _⟩
  rcases hForm with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2b_report_rejects_wrong_manner_matter
    (facts : DVASection2BPrescribedLinkFacts)
    (hReport : facts.reportFacts.reportMade)
    (hWrong : facts.reportMannerEvidence.matterIdentity ≠
      facts.reportFacts.reportIdentity) :
    ¬ DVASection2BPrescribedLinked facts := by
  intro h
  rcases h.2 hReport with ⟨_, hManner⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s2b_no_report_made_does_not_require_prescribed_evidence
    (facts : DVASection2BPrescribedLinkFacts)
    (hBase : DVASection2BReportProcedureCompliant facts.reportFacts)
    (hNotMade : ¬ facts.reportFacts.reportMade) :
    DVASection2BPrescribedLinked facts := by
  exact ⟨hBase, fun hReport => False.elim (hNotMade hReport)⟩

/-! ## Section 3 — prescribed shelter/health list and notice information -/

structure DVASection3PrescribedLinkFacts where
  assistanceFacts : DVASection3AssistanceFacts
  prescribedListEvidence : DVASection1PrescribedConsumerEvidence
  noticeInformationEvidence : DVASection1PrescribedConsumerEvidence

def DVASection3PrescribedLinked
    (facts : DVASection3PrescribedLinkFacts) : Prop :=
  DVASection3AssistanceCompliant facts.assistanceFacts ∧
  (DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts →
    (DVASection1PrescribedConsumerEvidenceQualifies
        facts.prescribedListEvidence .section3ShelterHealthList
        facts.assistanceFacts.prescribedListIdentity
        facts.assistanceFacts.prescribedListIdentity ∧
      (facts.assistanceFacts.reasonablyPossibleToHandNotice →
        DVASection1PrescribedConsumerEvidenceQualifies
          facts.noticeInformationEvidence .section3NoticeInformation
          facts.assistanceFacts.noticeIdentity
          facts.assistanceFacts.noticeIdentity)))

theorem dva_s3_prescribed_list_and_notice_require_section1_definition
    (facts : DVASection3PrescribedLinkFacts)
    (h : DVASection3PrescribedLinked facts)
    (hGateway :
      DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts)
    (hNoticePossible : facts.assistanceFacts.reasonablyPossibleToHandNotice) :
    DVASection1PrescribedQualifies facts.prescribedListEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies facts.noticeInformationEvidence.prescribedMatter := by
  rcases h.2 hGateway with ⟨hList, hNotice⟩
  rcases hNotice hNoticePossible with ⟨_, _, _, _, hNoticePrescribed⟩
  rcases hList with ⟨_, _, _, _, hListPrescribed⟩
  exact ⟨hListPrescribed, hNoticePrescribed⟩

theorem dva_s3_prescribed_list_rejects_wrong_event
    (facts : DVASection3PrescribedLinkFacts)
    (hGateway :
      DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts)
    (hWrong : facts.prescribedListEvidence.eventIdentity ≠
      facts.assistanceFacts.prescribedListIdentity) :
    ¬ DVASection3PrescribedLinked facts := by
  intro h
  rcases h.2 hGateway with ⟨hList, _⟩
  rcases hList with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s3_prescribed_list_rejects_wrong_matter
    (facts : DVASection3PrescribedLinkFacts)
    (hGateway :
      DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts)
    (hWrong : facts.prescribedListEvidence.matterIdentity ≠
      facts.assistanceFacts.prescribedListIdentity) :
    ¬ DVASection3PrescribedLinked facts := by
  intro h
  rcases h.2 hGateway with ⟨hList, _⟩
  rcases hList with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s3_notice_rejects_wrong_event
    (facts : DVASection3PrescribedLinkFacts)
    (hGateway :
      DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts)
    (hNoticePossible : facts.assistanceFacts.reasonablyPossibleToHandNotice)
    (hWrong : facts.noticeInformationEvidence.eventIdentity ≠
      facts.assistanceFacts.noticeIdentity) :
    ¬ DVASection3PrescribedLinked facts := by
  intro h
  rcases h.2 hGateway with ⟨_, hNotice⟩
  rcases hNotice hNoticePossible with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s3_notice_rejects_wrong_matter
    (facts : DVASection3PrescribedLinkFacts)
    (hGateway :
      DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts)
    (hNoticePossible : facts.assistanceFacts.reasonablyPossibleToHandNotice)
    (hWrong : facts.noticeInformationEvidence.matterIdentity ≠
      facts.assistanceFacts.noticeIdentity) :
    ¬ DVASection3PrescribedLinked facts := by
  intro h
  rcases h.2 hGateway with ⟨_, hNotice⟩
  rcases hNotice hNoticePossible with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s3_no_order_and_no_pending_application_does_not_require_prescribed_evidence
    (facts : DVASection3PrescribedLinkFacts)
    (hBase : DVASection3AssistanceCompliant facts.assistanceFacts)
    (hNoGateway :
      ¬ DVASection3NoOrderOrNoPendingApplication facts.assistanceFacts) :
    DVASection3PrescribedLinked facts := by
  exact ⟨hBase, fun hGateway => False.elim (hNoGateway hGateway)⟩

end DomesticViolenceAct
