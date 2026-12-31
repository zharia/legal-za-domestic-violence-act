import DVAActOnly.Definitions
import DVAActOnly.Section2AFunctionaryReporting
import DVAActOnly.Reporting

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for ss 2A(1)(a) and 2B(2)

The reports' existing report/reporter identities are used as the anchors.
Typed evidence is required only when the statutory report event is triggered
or made. Prescribed form and manner contents remain opaque under the DVA-only
source boundary.
-/

structure DVASection2AReportPrescribedLinkFacts where
  reportingLink : DVASection2AReportingComplianceLink
  reportFormEvidence : DVASection1PrescribedUseEvidence
  reportMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection2AReportPrescribedLinked
    (f : DVASection2AReportPrescribedLinkFacts) : Prop :=
  DVASection2AFullCompliance f.reportingLink ∧
  (DVASection2AReportingTrigger f.reportingLink.reportingFacts →
    DVASection1PrescribedUseEvidenceQualifies
      f.reportFormEvidence .section2AReportForm
      f.reportingLink.procedureFacts.reportIdentity
      f.reportingLink.procedureFacts.reportIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies
      f.reportMannerEvidence .section2AReportManner
      f.reportingLink.procedureFacts.reportIdentity
      f.reportingLink.procedureFacts.reportIdentity)

theorem dva_s2a_report_form_and_manner_require_section1_prescribed_evidence
    (f : DVASection2AReportPrescribedLinkFacts)
    (h : DVASection2AReportPrescribedLinked f)
    (hTrigger : DVASection2AReportingTrigger f.reportingLink.reportingFacts) :
    DVASection1PrescribedQualifies f.reportFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.reportMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence hTrigger with ⟨hForm, hManner⟩
  exact ⟨hForm.2.2.2.2.2, hManner.2.2.2.2.2⟩

theorem dva_s2a_report_form_rejects_wrong_report_event
    (f : DVASection2AReportPrescribedLinkFacts)
    (hTrigger : DVASection2AReportingTrigger f.reportingLink.reportingFacts)
    (hWrong :
      f.reportFormEvidence.eventIdentity ≠
        f.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2AReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence hTrigger with ⟨hForm, _⟩
  exact hWrong hForm.2.1

theorem dva_s2a_report_manner_rejects_wrong_report_matter
    (f : DVASection2AReportPrescribedLinkFacts)
    (hTrigger : DVASection2AReportingTrigger f.reportingLink.reportingFacts)
    (hWrong :
      f.reportMannerEvidence.matterIdentity ≠
        f.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2AReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence hTrigger with ⟨_, hManner⟩
  exact hWrong hManner.2.2.1

theorem dva_s2a_report_form_rejects_wrong_report_matter
    (f : DVASection2AReportPrescribedLinkFacts)
    (hTrigger : DVASection2AReportingTrigger f.reportingLink.reportingFacts)
    (hWrong :
      f.reportFormEvidence.matterIdentity ≠
        f.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2AReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence hTrigger with ⟨hForm, _⟩
  exact hWrong hForm.2.2.1

theorem dva_s2a_report_manner_rejects_wrong_report_event
    (f : DVASection2AReportPrescribedLinkFacts)
    (hTrigger : DVASection2AReportingTrigger f.reportingLink.reportingFacts)
    (hWrong :
      f.reportMannerEvidence.eventIdentity ≠
        f.reportingLink.procedureFacts.reportIdentity) :
    ¬ DVASection2AReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence hTrigger with ⟨_, hManner⟩
  exact hWrong hManner.2.1

theorem dva_s2a_no_reporting_trigger_does_not_require_prescribed_evidence
    (f : DVASection2AReportPrescribedLinkFacts)
    (hBase : DVASection2AFullCompliance f.reportingLink)
    (hNoTrigger :
      ¬ DVASection2AReportingTrigger f.reportingLink.reportingFacts) :
    DVASection2AReportPrescribedLinked f := by
  exact ⟨hBase, fun hTrigger => False.elim (hNoTrigger hTrigger)⟩

structure DVASection2BReportPrescribedLinkFacts where
  failureFacts : DVASection2BFailureFacts
  procedureFacts : DVASection2BReportProcedureFacts
  reportFormEvidence : DVASection1PrescribedUseEvidence
  reportMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection2BReportPrescribedLinked
    (f : DVASection2BReportPrescribedLinkFacts) : Prop :=
  f.failureFacts.reportIdentity = f.procedureFacts.reportIdentity ∧
  f.failureFacts.reporterIdentity = f.procedureFacts.reporterIdentity ∧
  DVASection2BReportProcedureCompliant f.procedureFacts ∧
  (f.procedureFacts.reportMade →
    DVASection1PrescribedUseEvidenceQualifies
      f.reportFormEvidence .section2BReportForm
      f.procedureFacts.reportIdentity
      f.procedureFacts.reportIdentity ∧
    DVASection1PrescribedUseEvidenceQualifies
      f.reportMannerEvidence .section2BReportManner
      f.procedureFacts.reportIdentity
      f.procedureFacts.reportIdentity)

theorem dva_s2b_report_form_and_manner_require_section1_prescribed_evidence
    (f : DVASection2BReportPrescribedLinkFacts)
    (h : DVASection2BReportPrescribedLinked f)
    (hReport : f.procedureFacts.reportMade) :
    DVASection1PrescribedQualifies f.reportFormEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.reportMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, hEvidence⟩
  rcases hEvidence hReport with ⟨hForm, hManner⟩
  exact ⟨hForm.2.2.2.2.2, hManner.2.2.2.2.2⟩

theorem dva_s2b_report_form_rejects_wrong_report_event
    (f : DVASection2BReportPrescribedLinkFacts)
    (hReport : f.procedureFacts.reportMade)
    (hWrong :
      f.reportFormEvidence.eventIdentity ≠ f.procedureFacts.reportIdentity) :
    ¬ DVASection2BReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hEvidence⟩
  rcases hEvidence hReport with ⟨hForm, _⟩
  exact hWrong hForm.2.1

theorem dva_s2b_report_manner_rejects_wrong_report_matter
    (f : DVASection2BReportPrescribedLinkFacts)
    (hReport : f.procedureFacts.reportMade)
    (hWrong :
      f.reportMannerEvidence.matterIdentity ≠ f.procedureFacts.reportIdentity) :
    ¬ DVASection2BReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hEvidence⟩
  rcases hEvidence hReport with ⟨_, hManner⟩
  exact hWrong hManner.2.2.1

theorem dva_s2b_report_form_rejects_wrong_report_matter
    (f : DVASection2BReportPrescribedLinkFacts)
    (hReport : f.procedureFacts.reportMade)
    (hWrong :
      f.reportFormEvidence.matterIdentity ≠ f.procedureFacts.reportIdentity) :
    ¬ DVASection2BReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hEvidence⟩
  rcases hEvidence hReport with ⟨hForm, _⟩
  exact hWrong hForm.2.2.1

theorem dva_s2b_report_manner_rejects_wrong_report_event
    (f : DVASection2BReportPrescribedLinkFacts)
    (hReport : f.procedureFacts.reportMade)
    (hWrong :
      f.reportMannerEvidence.eventIdentity ≠ f.procedureFacts.reportIdentity) :
    ¬ DVASection2BReportPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hEvidence⟩
  rcases hEvidence hReport with ⟨_, hManner⟩
  exact hWrong hManner.2.1

theorem dva_s2b_no_report_made_does_not_require_prescribed_evidence
    (f : DVASection2BReportPrescribedLinkFacts)
    (hFailureReportIdentity :
      f.failureFacts.reportIdentity = f.procedureFacts.reportIdentity)
    (hReporterIdentity :
      f.failureFacts.reporterIdentity = f.procedureFacts.reporterIdentity)
    (hBase : DVASection2BReportProcedureCompliant f.procedureFacts)
    (hNotMade : ¬ f.procedureFacts.reportMade) :
    DVASection2BReportPrescribedLinked f := by
  exact ⟨hFailureReportIdentity, hReporterIdentity, hBase,
    fun hReport => False.elim (hNotMade hReport)⟩

end DomesticViolenceAct
