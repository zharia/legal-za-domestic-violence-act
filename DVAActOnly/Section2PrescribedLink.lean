import DVAActOnly.Definitions
import DVAActOnly.Section2Assistance

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for DVA s 2(1)(b)–(c)

The prescribed notice information and prescribed explanation manner are
bound to their distinct operational notice/explanation identities. Both
requirements remain conditional on reasonable possibility, as in s 2.
-/

structure DVASection2PrescribedLinkFacts where
  assistanceFacts : DVASection2AssistanceFacts
  noticeInformationEvidence : DVASection1PrescribedUseEvidence
  explanationMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection2PrescribedLinked
    (f : DVASection2PrescribedLinkFacts) : Prop :=
  DVASection2AssistanceCompliant f.assistanceFacts ∧
  (f.assistanceFacts.noticeReasonablyPossible →
    DVASection1PrescribedUseEvidenceQualifies
      f.noticeInformationEvidence .section2NoticeInformation
      f.assistanceFacts.noticeIdentity
      f.assistanceFacts.noticeIdentity) ∧
  (f.assistanceFacts.explanationReasonablyPossible →
    DVASection1PrescribedUseEvidenceQualifies
      f.explanationMannerEvidence .section2ExplanationManner
      f.assistanceFacts.explanationIdentity
      f.assistanceFacts.explanationIdentity)

theorem dva_s2_notice_information_requires_section1_prescribed_evidence
    (f : DVASection2PrescribedLinkFacts)
    (h : DVASection2PrescribedLinked f)
    (hPossible : f.assistanceFacts.noticeReasonablyPossible) :
    DVASection1PrescribedQualifies
      f.noticeInformationEvidence.prescribedMatter := by
  rcases h with ⟨_, hNotice, _⟩
  exact (hNotice hPossible).2.2.2.2.2

theorem dva_s2_explanation_manner_requires_section1_prescribed_evidence
    (f : DVASection2PrescribedLinkFacts)
    (h : DVASection2PrescribedLinked f)
    (hPossible : f.assistanceFacts.explanationReasonablyPossible) :
    DVASection1PrescribedQualifies
      f.explanationMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, _, hExplanation⟩
  exact (hExplanation hPossible).2.2.2.2.2

theorem dva_s2_notice_information_rejects_wrong_notice_event
    (f : DVASection2PrescribedLinkFacts)
    (hPossible : f.assistanceFacts.noticeReasonablyPossible)
    (hWrong :
      f.noticeInformationEvidence.eventIdentity ≠
        f.assistanceFacts.noticeIdentity) :
    ¬ DVASection2PrescribedLinked f := by
  intro h
  rcases h with ⟨_, hNotice, _⟩
  exact hWrong (hNotice hPossible).2.1

theorem dva_s2_notice_information_rejects_wrong_notice_matter
    (f : DVASection2PrescribedLinkFacts)
    (hPossible : f.assistanceFacts.noticeReasonablyPossible)
    (hWrong :
      f.noticeInformationEvidence.matterIdentity ≠
        f.assistanceFacts.noticeIdentity) :
    ¬ DVASection2PrescribedLinked f := by
  intro h
  rcases h with ⟨_, hNotice, _⟩
  exact hWrong (hNotice hPossible).2.2.1

theorem dva_s2_explanation_rejects_wrong_explanation_event
    (f : DVASection2PrescribedLinkFacts)
    (hPossible : f.assistanceFacts.explanationReasonablyPossible)
    (hWrong :
      f.explanationMannerEvidence.eventIdentity ≠
        f.assistanceFacts.explanationIdentity) :
    ¬ DVASection2PrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hExplanation⟩
  exact hWrong (hExplanation hPossible).2.1

theorem dva_s2_explanation_rejects_wrong_explanation_matter
    (f : DVASection2PrescribedLinkFacts)
    (hPossible : f.assistanceFacts.explanationReasonablyPossible)
    (hWrong :
      f.explanationMannerEvidence.matterIdentity ≠
        f.assistanceFacts.explanationIdentity) :
    ¬ DVASection2PrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hExplanation⟩
  exact hWrong (hExplanation hPossible).2.2.1

theorem dva_s2_impossible_notice_and_explanation_do_not_require_prescribed_evidence
    (f : DVASection2PrescribedLinkFacts)
    (hBase : DVASection2AssistanceCompliant f.assistanceFacts)
    (hNoticeImpossible : ¬ f.assistanceFacts.noticeReasonablyPossible)
    (hExplanationImpossible :
      ¬ f.assistanceFacts.explanationReasonablyPossible) :
    DVASection2PrescribedLinked f := by
  exact ⟨hBase,
    fun hPossible => False.elim (hNoticeImpossible hPossible),
    fun hPossible => False.elim (hExplanationImpossible hPossible)⟩

end DomesticViolenceAct
