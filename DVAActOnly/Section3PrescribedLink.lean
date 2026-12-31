import DVAActOnly.Definitions
import DVAActOnly.Section3ArrestAssistance

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for DVA s 3(3)(b)(i)–(ii)

The prescribed shelter/public-health list and prescribed notice information
are bound to their distinct operational identities. The list is required
only through the statutory no-order OR no-pending-application gateway.
Notice-information evidence is additionally conditional on reasonable
possibility of handing the notice. Paragraph (iii) contains no “prescribed”
requirement and is deliberately not added to this inventory.
-/

structure DVASection3PrescribedLinkFacts where
  assistanceFacts : DVASection3AssistanceFacts
  prescribedListEvidence : DVASection1PrescribedUseEvidence
  noticeInformationEvidence : DVASection1PrescribedUseEvidence

def DVASection3PrescribedLinked
    (f : DVASection3PrescribedLinkFacts) : Prop :=
  DVASection3AssistanceCompliant f.assistanceFacts ∧
  (DVASection3NoOrderOrNoPendingApplication f.assistanceFacts →
    (DVASection1PrescribedUseEvidenceQualifies
        f.prescribedListEvidence .section3ShelterHealthList
        f.assistanceFacts.prescribedListIdentity
        f.assistanceFacts.prescribedListIdentity ∧
      (f.assistanceFacts.reasonablyPossibleToHandNotice →
        DVASection1PrescribedUseEvidenceQualifies
          f.noticeInformationEvidence .section3NoticeInformation
          f.assistanceFacts.noticeIdentity
          f.assistanceFacts.noticeIdentity)))

theorem dva_s3_prescribed_list_and_notice_require_section1_definition
    (f : DVASection3PrescribedLinkFacts)
    (h : DVASection3PrescribedLinked f)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hNoticePossible : f.assistanceFacts.reasonablyPossibleToHandNotice) :
    DVASection1PrescribedQualifies f.prescribedListEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.noticeInformationEvidence.prescribedMatter := by
  rcases h.2 hGateway with ⟨hList, hNotice⟩
  rcases hNotice hNoticePossible with ⟨_, _, _, _, hNoticePrescribed⟩
  rcases hList with ⟨_, _, _, _, hListPrescribed⟩
  exact ⟨hListPrescribed, hNoticePrescribed⟩

theorem dva_s3_prescribed_list_rejects_wrong_event
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hWrong : f.prescribedListEvidence.eventIdentity ≠
      f.assistanceFacts.prescribedListIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h.2 hGateway with ⟨hList, _⟩
  exact hWrong hList.2.2.1

theorem dva_s3_prescribed_list_rejects_wrong_matter
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hWrong : f.prescribedListEvidence.matterIdentity ≠
      f.assistanceFacts.prescribedListIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h.2 hGateway with ⟨hList, _⟩
  exact hWrong hList.2.2.1

theorem dva_s3_notice_rejects_wrong_event
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hNoticePossible : f.assistanceFacts.reasonablyPossibleToHandNotice)
    (hWrong : f.noticeInformationEvidence.eventIdentity ≠
      f.assistanceFacts.noticeIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h.2 hGateway with ⟨_, hNotice⟩
  exact hWrong (hNotice hNoticePossible).2.2.1

theorem dva_s3_notice_rejects_wrong_matter
    (f : DVASection3PrescribedLinkFacts)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f.assistanceFacts)
    (hNoticePossible : f.assistanceFacts.reasonablyPossibleToHandNotice)
    (hWrong : f.noticeInformationEvidence.matterIdentity ≠
      f.assistanceFacts.noticeIdentity) :
    ¬ DVASection3PrescribedLinked f := by
  intro h
  rcases h.2 hGateway with ⟨_, hNotice⟩
  exact hWrong (hNotice hNoticePossible).2.2.1

theorem dva_s3_no_order_or_application_gateway_does_not_require_prescribed_evidence
    (f : DVASection3PrescribedLinkFacts)
    (hBase : DVASection3AssistanceCompliant f.assistanceFacts)
    (hNoGateway :
      ¬ DVASection3NoOrderOrNoPendingApplication f.assistanceFacts) :
    DVASection3PrescribedLinked f := by
  exact ⟨hBase, fun hGateway => False.elim (hNoGateway hGateway)⟩

end DomesticViolenceAct
