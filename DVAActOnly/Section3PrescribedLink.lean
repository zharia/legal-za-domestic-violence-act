import DVAActOnly.Definitions
import DVAActOnly.Section3ArrestAssistance

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for DVA s 3(3)(b)(i)–(iii)

The prescribed shelter/public-health list, prescribed notice information and
prescribed explanation manner are bound to distinct operational identities.
The list is required only through the statutory no-order OR no-pending-
application gateway. Notice and explanation evidence is additionally
conditional on reasonable possibility.
-/

structure DVASection3PrescribedLinkFacts where
  assistanceFacts : DVASection3AssistanceFacts
  prescribedListEvidence : DVASection1PrescribedUseEvidence
  noticeInformationEvidence : DVASection1PrescribedUseEvidence
  explanationMannerEvidence : DVASection1PrescribedUseEvidence

def DVASection3PrescribedLinked
    (f : DVASection3PrescribedLinkFacts) : Prop :=
  DVASection3AssistanceCompliant f.assistanceFacts ∧
  (DVASection3NoOrderOrNoPendingApplication f.assistanceFacts →
    DVASection1PrescribedUseEvidenceQualifies
      f.prescribedListEvidence
      f.assistanceFacts.prescribedListIdentity
      f.assistanceFacts.prescribedListIdentity ∧
    (f.assistanceFacts.reasonablyPossibleToHandNotice →
      DVASection1PrescribedUseEvidenceQualifies
        f.noticeInformationEvidence
        f.assistanceFacts.noticeIdentity
        f.assistanceFacts.noticeIdentity) ∧
    (f.assistanceFacts.reasonablyPossibleToExplainNotice →
      DVASection1PrescribedUseEvidenceQualifies
        f.explanationMannerEvidence
        f.assistanceFacts.explanationIdentity
        f.assistanceFacts.explanationIdentity))

theorem dva_s3_3_prescribed_list_requires_section1_prescribed_evidence
    (f : DVASection3PrescribedLinkFacts)
    (h : DVASection3PrescribedLinked f)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts) :
    DVASection1PrescribedQualifies
      f.prescribedListEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  exact (hEvidence hGateway).1.2.2.2

theorem dva_s3_3_notice_information_requires_section1_prescribed_evidence
    (f : DVASection3PrescribedLinkFacts)
    (h : DVASection3PrescribedLinked f)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hPossible : f.assistanceFacts.reasonablyPossibleToHandNotice) :
    DVASection1PrescribedQualifies
      f.noticeInformationEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  exact ((hEvidence hGateway).2.1 hPossible).2.2.2

theorem dva_s3_3_explanation_manner_requires_section1_prescribed_evidence
    (f : DVASection3PrescribedLinkFacts)
    (h : DVASection3PrescribedLinked f)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hPossible : f.assistanceFacts.reasonablyPossibleToExplainNotice) :
    DVASection1PrescribedQualifies
      f.explanationMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  exact ((hEvidence hGateway).2.2 hPossible).2.2.2

theorem dva_s3_3_prescribed_list_rejects_wrong_list_event
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hWrong :
      f.prescribedListEvidence.eventIdentity ≠
        f.assistanceFacts.prescribedListIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  exact hWrong ((hEvidence hGateway).1).1

theorem dva_s3_3_notice_rejects_wrong_notice_matter
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hPossible : f.assistanceFacts.reasonablyPossibleToHandNotice)
    (hWrong :
      f.noticeInformationEvidence.matterIdentity ≠
        f.assistanceFacts.noticeIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  exact hWrong (((hEvidence hGateway).2.1 hPossible)).2.1

theorem dva_s3_3_explanation_rejects_wrong_explanation_event
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hPossible : f.assistanceFacts.reasonablyPossibleToExplainNotice)
    (hWrong :
      f.explanationMannerEvidence.eventIdentity ≠
        f.assistanceFacts.explanationIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  exact hWrong (((hEvidence hGateway).2.2 hPossible)).1

end DomesticViolenceAct
