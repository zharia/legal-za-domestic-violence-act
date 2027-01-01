import DVAActOnly.Section4AConsideration
import DVAActOnly.Section4AResidenceDefinitionLink

namespace DomesticViolenceAct

/-!
# DVA section 4A(6): issuance threshold composed with consideration

This bridge joins the application considered under subsection (5) to the
subsection (6) notice threshold. The threshold must concern the same joint-
residence application and the same court that considered it. Issuance remains
discretionary: the statutory findings are required when a notice is issued,
but satisfaction of the gateway does not itself compel issuance.
-/

structure DVASection4AIssuanceLifecycleFacts where
  considerationFacts : DVASection4ACourtConsiderationFacts
  noticeThresholdFacts : DVASection4AJointResidenceNoticeThresholdFacts

def DVASection4AIssuanceLifecycleLinked
    (f : DVASection4AIssuanceLifecycleFacts) : Prop :=
  DVASection4ACourtConsiderationCompliant f.considerationFacts ∧
  DVASection4AJointResidenceNoticeThresholdLinked f.noticeThresholdFacts ∧
  f.noticeThresholdFacts.applicationLink =
    f.considerationFacts.applicationWindow.residenceApplication ∧
  f.noticeThresholdFacts.courtFacts.courtIdentity =
    f.considerationFacts.considerationCourtIdentity

theorem dva_s4a_5_6_issuance_uses_same_considered_application_and_court
    (f : DVASection4AIssuanceLifecycleFacts)
    (h : DVASection4AIssuanceLifecycleLinked f) :
    f.noticeThresholdFacts.applicationLink =
        f.considerationFacts.applicationWindow.residenceApplication ∧
      f.noticeThresholdFacts.courtFacts.courtIdentity =
        f.considerationFacts.considerationCourtIdentity :=
  ⟨h.2.2.1,h.2.2.2⟩

theorem dva_s4a_6_issued_notice_requires_both_reasonable_grounds_after_consideration
    (f : DVASection4AIssuanceLifecycleFacts)
    (h : DVASection4AIssuanceLifecycleLinked f)
    (hIssued : f.noticeThresholdFacts.noticeIssued) :
    DVASection1CourtQualifies f.noticeThresholdFacts.courtFacts ∧
      f.noticeThresholdFacts.informationOnOathOrAffirmationInApplication ∧
      f.noticeThresholdFacts.reasonableGroundsForBelievingJointResidence ∧
      f.noticeThresholdFacts.reasonableGroundsToSuspectThreatToComplainantPersonalSafety :=
  dva_s4a_6_notice_issuance_requires_both_reasonable_grounds
    f.noticeThresholdFacts h.2.1 hIssued

/-- An issued notice remains supported by the same compliant
consideration and notice threshold when the discretionary additional-
evidence list is empty. This proves that additional evidence is not an
issuance precondition; the two statutory reasonable-grounds findings
remain required by the separate issuance theorem above. -/
theorem dva_s4a_6_issuance_does_not_require_additional_evidence
    (f : DVASection4AIssuanceLifecycleFacts)
    (h : DVASection4AIssuanceLifecycleLinked f)
    (hIssued : f.noticeThresholdFacts.noticeIssued) :
    DVASection4AIssuanceLifecycleLinked
        { f with considerationFacts :=
          { f.considerationFacts with additionalEvidence := [] } } ∧
      f.noticeThresholdFacts.noticeIssued := by
  refine ⟨?_, hIssued⟩
  exact ⟨dva_s4a_5_consideration_remains_compliant_without_additional_evidence
      f.considerationFacts h.1,
    h.2.1, h.2.2.1, h.2.2.2⟩

/-- A threshold packet for a different residence/application cannot be
substituted after the court has considered the original application. -/
example (consideration : DVASection4ACourtConsiderationFacts)
    (threshold : DVASection4AJointResidenceNoticeThresholdFacts)
    (hDifferent :
      threshold.applicationLink ≠
        consideration.applicationWindow.residenceApplication) :
    ¬ DVASection4AIssuanceLifecycleLinked
      { considerationFacts := consideration
        noticeThresholdFacts := threshold } := by
  intro h
  exact hDifferent h.2.2.1

end DomesticViolenceAct
