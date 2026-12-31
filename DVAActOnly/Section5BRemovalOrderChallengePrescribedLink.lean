import DVAActOnly.Section5BRemovalOrderLink
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(6)(b)–(d) provider challenge prescribed-use joins

Challenge applications, additional-evidence records and outcome notices have
separate identities in the operational facts. Evidence is conditional for
additional evidence and provider outcome notices on their respective
statutory triggers.
-/

structure DVASection5BRemovalOrderChallengeApplicationPrescribedLinkFacts where
  challengeFacts : DVASection5BRemovalOrderChallengeFacts
  challengeMannerEvidence : DVASection5BPrescribedUseEvidence
  challengeAffidavitEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BRemovalOrderChallengeApplicationPrescribedLinked
    (f : DVASection5BRemovalOrderChallengeApplicationPrescribedLinkFacts) : Prop :=
  DVASection5BRemovalOrderChallengeApplicationQualifies f.challengeFacts ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.challengeMannerEvidence .providerChallengeManner
    f.challengeFacts.challengeApplicationIdentity
    f.challengeFacts.challengeApplicationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.challengeAffidavitEvidence .providerChallengeAffidavitForm
    f.challengeFacts.challengeApplicationIdentity
    f.challengeFacts.challengeApplicationIdentity

theorem dva_s5b6b_provider_challenge_requires_prescribed_manner_and_affidavit
    (f : DVASection5BRemovalOrderChallengeApplicationPrescribedLinkFacts)
    (h : DVASection5BRemovalOrderChallengeApplicationPrescribedLinked f) :
    DVASection1PrescribedQualifies f.challengeMannerEvidence.prescribedMatter ∧
    DVASection1PrescribedQualifies f.challengeAffidavitEvidence.prescribedMatter := by
  rcases h with ⟨_, hManner, hAffidavit⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  rcases hAffidavit with ⟨_, _, _, _, hAffidavitPrescribed⟩
  exact ⟨hMannerPrescribed, hAffidavitPrescribed⟩

theorem dva_s5b6b_provider_challenge_rejects_wrong_application_event
    (f : DVASection5BRemovalOrderChallengeApplicationPrescribedLinkFacts)
    (hWrong :
      f.challengeMannerEvidence.eventIdentity ≠
        f.challengeFacts.challengeApplicationIdentity) :
    ¬ DVASection5BRemovalOrderChallengeApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hManner, _⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b6b_provider_challenge_rejects_wrong_application_matter
    (f : DVASection5BRemovalOrderChallengeApplicationPrescribedLinkFacts)
    (hWrong :
      f.challengeMannerEvidence.matterIdentity ≠
        f.challengeFacts.challengeApplicationIdentity) :
    ¬ DVASection5BRemovalOrderChallengeApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hManner, _⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

structure DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts where
  decisionFacts : DVASection5BRemovalOrderChallengeDecisionFacts
  challengeMannerEvidence : DVASection5BPrescribedUseEvidence
  challengeAffidavitEvidence : DVASection5BPrescribedUseEvidence
  additionalEvidenceManner : DVASection5BPrescribedUseEvidence
  additionalEvidenceRequestAffidavitForm : DVASection5BPrescribedUseEvidence
  outcomeNoticeForm : DVASection5BPrescribedUseEvidence
  outcomeNoticeManner : DVASection5BPrescribedUseEvidence

def DVASection5BRemovalOrderChallengeDecisionPrescribedLinked
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts) : Prop :=
  DVASection5BRemovalOrderChallengeDecisionCompliant f.decisionFacts ∧
  DVASection5BRemovalOrderChallengeApplicationPrescribedLinked
    { challengeFacts := f.decisionFacts.challengeFacts
      challengeMannerEvidence := f.challengeMannerEvidence
      challengeAffidavitEvidence := f.challengeAffidavitEvidence } ∧
  (f.decisionFacts.additionalEvidenceRequested →
    DVASection5BPrescribedUseEvidenceQualifies
      f.additionalEvidenceManner .challengeAdditionalEvidenceManner
      f.decisionFacts.additionalEvidenceRequestIdentity
      f.decisionFacts.additionalEvidenceRequestIdentity ∧
    DVASection5BPrescribedUseEvidenceQualifies
      f.additionalEvidenceRequestAffidavitForm .challengeAdditionalEvidenceAffidavitForm
      f.decisionFacts.additionalEvidenceRequestIdentity
      f.decisionFacts.additionalEvidenceRequestIdentity) ∧
  (f.decisionFacts.courtIssuedVariationOrSetAsideOrder →
    DVASection5BPrescribedUseEvidenceQualifies
      f.outcomeNoticeForm .challengeOutcomeNoticeForm
      f.decisionFacts.outcomeNoticeIdentity
      f.decisionFacts.outcomeNoticeIdentity ∧
    DVASection5BPrescribedUseEvidenceQualifies
      f.outcomeNoticeManner .challengeOutcomeNoticeManner
      f.decisionFacts.outcomeNoticeIdentity
      f.decisionFacts.outcomeNoticeIdentity)

theorem dva_s5b6c_challenge_additional_evidence_requires_prescribed_manner_and_affidavit
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (h : DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f)
    (hRequested : f.decisionFacts.additionalEvidenceRequested) :
    DVASection1PrescribedQualifies f.additionalEvidenceManner.prescribedMatter ∧
    DVASection1PrescribedQualifies f.additionalEvidenceRequestAffidavitForm.prescribedMatter := by
  rcases h with ⟨_, _, hAdditional, _⟩
  rcases hAdditional hRequested with ⟨hManner, hAffidavit⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  rcases hAffidavit with ⟨_, _, _, _, hAffidavitPrescribed⟩
  exact ⟨hMannerPrescribed, hAffidavitPrescribed⟩

theorem dva_s5b6d_challenge_outcome_notice_requires_prescribed_form_and_manner
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (h : DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f)
    (hOrder : f.decisionFacts.courtIssuedVariationOrSetAsideOrder) :
    DVASection1PrescribedQualifies f.outcomeNoticeForm.prescribedMatter ∧
    DVASection1PrescribedQualifies f.outcomeNoticeManner.prescribedMatter := by
  rcases h with ⟨_, _, _, hNotice⟩
  rcases hNotice hOrder with ⟨hForm, hManner⟩
  rcases hForm with ⟨_, _, _, _, hFormPrescribed⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  exact ⟨hFormPrescribed, hMannerPrescribed⟩

theorem dva_s5b6c_challenge_rejects_wrong_additional_evidence_event
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (hRequested : f.decisionFacts.additionalEvidenceRequested)
    (hWrong :
      f.additionalEvidenceManner.eventIdentity ≠
        f.decisionFacts.additionalEvidenceRequestIdentity) :
    ¬ DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hAdditional, _⟩
  rcases hAdditional hRequested with ⟨hManner, _⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b6c_challenge_rejects_wrong_additional_evidence_matter
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (hRequested : f.decisionFacts.additionalEvidenceRequested)
    (hWrong :
      f.additionalEvidenceManner.matterIdentity ≠
        f.decisionFacts.additionalEvidenceRequestIdentity) :
    ¬ DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hAdditional, _⟩
  rcases hAdditional hRequested with ⟨hManner, _⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b6d_challenge_rejects_wrong_outcome_notice_event
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (hOrder : f.decisionFacts.courtIssuedVariationOrSetAsideOrder)
    (hWrong :
      f.outcomeNoticeManner.eventIdentity ≠
        f.decisionFacts.outcomeNoticeIdentity) :
    ¬ DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hNotice⟩
  rcases hNotice hOrder with ⟨_, hManner⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b6d_challenge_rejects_wrong_outcome_notice_matter
    (f : DVASection5BRemovalOrderChallengeDecisionPrescribedLinkFacts)
    (hOrder : f.decisionFacts.courtIssuedVariationOrSetAsideOrder)
    (hWrong :
      f.outcomeNoticeManner.matterIdentity ≠
        f.decisionFacts.outcomeNoticeIdentity) :
    ¬ DVASection5BRemovalOrderChallengeDecisionPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hNotice⟩
  rcases hNotice hOrder with ⟨_, hManner⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
