import DVAActOnly.Section5BProviderDuties
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(3)(b)–(4) prescribed application and decision joins

The wrapper retains the existing operational application/decision predicates
and requires section 1 "prescribed" evidence for each form/manner use.
Evidence is anchored to the application identity already carried by the
operational application record. The application identity is the common
transaction anchor for its associated decision, additional evidence and
outcome notice; no unsupported independent notice identity is invented.
Regulation and prescribed-form contents remain opaque.
-/

structure DVASection5BProviderApplicationPrescribedLinkFacts where
  applicationFacts : DVASection5BProviderApplicationFacts
  applicationMannerEvidence : DVASection5BPrescribedUseEvidence
  applicationAffidavitEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BProviderApplicationPrescribedLinked
    (f : DVASection5BProviderApplicationPrescribedLinkFacts) : Prop :=
  DVASection5BProviderApplicationQualifies f.applicationFacts ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.applicationMannerEvidence .providerApplicationManner
    f.applicationFacts.applicationIdentity
    f.applicationFacts.applicationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.applicationAffidavitEvidence .providerApplicationAffidavitForm
    f.applicationFacts.applicationIdentity
    f.applicationFacts.applicationIdentity

theorem dva_s5b3_provider_application_requires_section1_prescribed_manner
    (f : DVASection5BProviderApplicationPrescribedLinkFacts)
    (h : DVASection5BProviderApplicationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.applicationMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hManner, _⟩
  rcases hManner with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b3_provider_application_requires_section1_prescribed_affidavit_form
    (f : DVASection5BProviderApplicationPrescribedLinkFacts)
    (h : DVASection5BProviderApplicationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.applicationAffidavitEvidence.prescribedMatter := by
  rcases h with ⟨_, _, hAffidavit⟩
  rcases hAffidavit with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b3_provider_application_rejects_wrong_manner_event
    (f : DVASection5BProviderApplicationPrescribedLinkFacts)
    (hWrong :
      f.applicationMannerEvidence.eventIdentity ≠
        f.applicationFacts.applicationIdentity) :
    ¬ DVASection5BProviderApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hManner, _⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b3_provider_application_rejects_wrong_matter
    (f : DVASection5BProviderApplicationPrescribedLinkFacts)
    (hWrong :
      f.applicationMannerEvidence.matterIdentity ≠
        f.applicationFacts.applicationIdentity) :
    ¬ DVASection5BProviderApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hManner, _⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

structure DVASection5BProviderApplicationDecisionPrescribedLinkFacts where
  decisionFacts : DVASection5BProviderApplicationDecisionFacts
  additionalEvidenceManner : DVASection5BPrescribedUseEvidence
  outcomeNoticeForm : DVASection5BPrescribedUseEvidence
  outcomeNoticeManner : DVASection5BPrescribedUseEvidence

def DVASection5BProviderApplicationDecisionPrescribedLinked
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts) : Prop :=
  DVASection5BProviderApplicationDecisionCompliant f.decisionFacts ∧
  (f.decisionFacts.additionalEvidenceRequested →
    DVASection5BPrescribedUseEvidenceQualifies
      f.additionalEvidenceManner .providerApplicationAdditionalEvidenceManner
      f.decisionFacts.applicationFacts.applicationIdentity
      f.decisionFacts.applicationFacts.applicationIdentity) ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.outcomeNoticeForm .providerApplicationOutcomeNoticeForm
    f.decisionFacts.applicationFacts.applicationIdentity
    f.decisionFacts.applicationFacts.applicationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.outcomeNoticeManner .providerApplicationOutcomeNoticeManner
    f.decisionFacts.applicationFacts.applicationIdentity
    f.decisionFacts.applicationFacts.applicationIdentity

theorem dva_s5b4_application_additional_evidence_request_requires_prescribed_manner
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts)
    (h : DVASection5BProviderApplicationDecisionPrescribedLinked f)
    (hRequested : f.decisionFacts.additionalEvidenceRequested) :
    DVASection1PrescribedQualifies
      f.additionalEvidenceManner.prescribedMatter := by
  rcases h with ⟨_, hConditional, _, _⟩
  rcases hConditional hRequested with hManner
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  exact hMannerPrescribed

/-- The affidavit requirement in s 5B(4)(b) is an affidavit requirement,
not a prescribed-form requirement. The operational decision predicate
retains it conditionally when additional evidence is requested. -/
theorem dva_s5b4_additional_evidence_remains_by_affidavit
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts)
    (h : DVASection5BProviderApplicationDecisionPrescribedLinked f)
    (hRequested : f.decisionFacts.additionalEvidenceRequested) :
    f.decisionFacts.additionalEvidenceProvidedByAffidavit := by
  rcases h with ⟨hDecision, _, _, _⟩
  exact (dva_s5b_provider_application_additional_evidence_is_conditional_affidavit
    f.decisionFacts hDecision hRequested).2

theorem dva_s5b4_application_outcome_notice_requires_prescribed_form_and_manner
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts)
    (h : DVASection5BProviderApplicationDecisionPrescribedLinked f) :
    DVASection1PrescribedQualifies f.outcomeNoticeForm.prescribedMatter ∧
    DVASection1PrescribedQualifies f.outcomeNoticeManner.prescribedMatter := by
  rcases h with ⟨_, _, hForm, hManner⟩
  rcases hForm with ⟨_, _, _, _, hFormPrescribed⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  exact ⟨hFormPrescribed, hMannerPrescribed⟩

theorem dva_s5b4_application_decision_rejects_wrong_outcome_notice_event
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts)
    (hWrong :
      f.outcomeNoticeManner.eventIdentity ≠
        f.decisionFacts.applicationFacts.applicationIdentity) :
    ¬ DVASection5BProviderApplicationDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hManner⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b4_application_decision_rejects_wrong_outcome_notice_matter
    (f : DVASection5BProviderApplicationDecisionPrescribedLinkFacts)
    (hWrong :
      f.outcomeNoticeManner.matterIdentity ≠
        f.decisionFacts.applicationFacts.applicationIdentity) :
    ¬ DVASection5BProviderApplicationDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hManner⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
