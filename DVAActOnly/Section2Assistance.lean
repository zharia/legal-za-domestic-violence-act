import DVAActOnly.MemberOfSAPS
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA s 2 — SAPS duty to assist and inform complainant

The model captures the statutory scene/report trigger, assistance required
by the circumstances, shelter and medical arrangements, and the conditional
notice/explanation duties. Prescribed notice content and manner remain
opaque inputs because their detailed specification is external to the Act.
-/

structure DVASection2AssistanceFacts where
  memberOfSAPSFact : DVASection1MemberOfSAPSFact
  incidentIdentity : Nat
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  atIncidentScene : Prop
  /-- The member responds as soon thereafter as is reasonably possible. This is an evidence proposition; no clock threshold is inferred. -/
  respondedAsSoonThereafterAsReasonablyPossible : Prop
  sceneResponseIncidentIdentity : Nat
  incidentReportedToMember : Prop
  reportedIncidentIdentity : Nat
  assistanceRequiredByCircumstances : Prop
  assistanceRendered : Prop
  assistanceOfficerIdentity : Nat
  assistanceRecipientIdentity : Nat
  shelterAssistanceRequired : Prop
  suitableShelterAssistanceRendered : Prop
  medicalTreatmentRequired : Prop
  medicalTreatmentArranged : Prop
  noticeReasonablyPossible : Prop
  /-- Identity of the s 2(b) notice carrying prescribed information. -/
  noticeIdentity : Nat := 0
  /-- Identity of the s 2(c) explanation event using the prescribed manner. -/
  explanationIdentity : Nat := 0
  noticeHandedToComplainant : Prop
  noticeContainsPrescribedInformation : Prop
  noticeOfficerIdentity : Nat
  noticeRecipientIdentity : Nat
  complainantChosenOfficialLanguage : Nat
  noticeLanguage : Nat
  noticeLanguageIsOfficial : Prop
  explanationReasonablyPossible : Prop
  noticeContentExplained : Prop
  remediesExplained : Prop
  criminalComplaintRightApplicable : Prop
  criminalComplaintRightExplained : Prop
  explanationInPrescribedManner : Prop
  explanationOfficerIdentity : Nat
  explanationRecipientIdentity : Nat

/-- The duty is triggered where a SAPS member attends the incident scene or
the incident is reported to that member. The timing condition separately
preserves the statutory “at the scene or as soon thereafter as is reasonably
possible” requirement. -/
def DVASection2AssistanceTrigger
    (f : DVASection2AssistanceFacts) : Prop :=
  f.atIncidentScene ∨ f.respondedAsSoonThereafterAsReasonablyPossible ∨ f.incidentReportedToMember

/-- DVA s 2 compliance. Assistance, shelter and medical duties are conditional
on what the circumstances require. Notice and explanation are each conditional
on reasonable possibility; the notice must use the complainant's chosen
official language, and explanation must cover the DVA remedies and applicable
criminal-complaint right. -/
def DVASection2AssistanceCompliant
    (f : DVASection2AssistanceFacts) : Prop :=
  DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  DVASection2AssistanceTrigger f ∧
  ((f.atIncidentScene ∨ f.respondedAsSoonThereafterAsReasonablyPossible) →
    f.sceneResponseIncidentIdentity = f.incidentIdentity) ∧
  (f.incidentReportedToMember →
    f.reportedIncidentIdentity = f.incidentIdentity) ∧
  (f.assistanceRequiredByCircumstances →
    f.assistanceRendered ∧
      f.assistanceOfficerIdentity = f.memberOfSAPSFact.personIdentity ∧
      f.assistanceRecipientIdentity = f.complainantIdentity) ∧
  (f.shelterAssistanceRequired →
    f.suitableShelterAssistanceRendered) ∧
  (f.medicalTreatmentRequired →
    f.medicalTreatmentArranged) ∧
  (f.noticeReasonablyPossible →
    f.noticeHandedToComplainant ∧
      f.noticeContainsPrescribedInformation ∧
      f.noticeOfficerIdentity = f.memberOfSAPSFact.personIdentity ∧
      f.noticeRecipientIdentity = f.complainantIdentity ∧
      f.noticeLanguage = f.complainantChosenOfficialLanguage ∧
      f.noticeLanguageIsOfficial ∧
      0 < f.noticeIdentity) ∧
  (f.explanationReasonablyPossible →
    f.noticeContentExplained ∧
      f.remediesExplained ∧
      (f.criminalComplaintRightApplicable →
        f.criminalComplaintRightExplained) ∧
      f.explanationInPrescribedManner ∧
      f.explanationOfficerIdentity = f.memberOfSAPSFact.personIdentity ∧
      f.explanationRecipientIdentity = f.complainantIdentity ∧
      0 < f.explanationIdentity)

theorem dva_s2_assistance_requires_saps_member
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f) :
    DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact := h.1

theorem dva_s2_assistance_requires_scene_or_prompt_response_or_report_route
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f) :
    f.atIncidentScene ∨
      f.respondedAsSoonThereafterAsReasonablyPossible ∨
      f.incidentReportedToMember := h.2.2.2.1

theorem dva_s2_scene_or_prompt_response_binds_same_incident
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hSceneOrPrompt : f.atIncidentScene ∨
      f.respondedAsSoonThereafterAsReasonablyPossible) :
    f.sceneResponseIncidentIdentity = f.incidentIdentity :=
  h.2.2.2.2.1 hSceneOrPrompt

theorem dva_s2_assistance_is_not_excused_by_notice_impossibility
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hAssistanceRequired : f.assistanceRequiredByCircumstances)
    (hShelterRequired : f.shelterAssistanceRequired)
    (hMedicalRequired : f.medicalTreatmentRequired) :
    f.assistanceRendered ∧
      f.suitableShelterAssistanceRendered ∧
      f.medicalTreatmentArranged := by
  have hAssistance := h.2.2.2.2.2.2.1 hAssistanceRequired
  rcases hAssistance with ⟨hRendered, _, _⟩
  exact ⟨hRendered,
    h.2.2.2.2.2.2.2.1 hShelterRequired,
    h.2.2.2.2.2.2.2.2.1 hMedicalRequired⟩

theorem dva_s2_notice_conditionally_requires_chosen_official_language
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.noticeReasonablyPossible) :
    f.noticeHandedToComplainant ∧
      f.noticeContainsPrescribedInformation ∧
      f.noticeLanguage = f.complainantChosenOfficialLanguage ∧
      f.noticeLanguageIsOfficial := by
  rcases (h.2.2.2.2.2.2.2.2.2.1 hPossible) with
    ⟨hHanded, hContent, _, _, hLanguage, hOfficial, _⟩
  exact ⟨hHanded, hContent, hLanguage, hOfficial⟩

theorem dva_s2_explanation_conditionally_covers_remedies_and_complaint_right
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.explanationReasonablyPossible) :
    f.noticeContentExplained ∧
      f.remediesExplained ∧
      (f.criminalComplaintRightApplicable →
        f.criminalComplaintRightExplained) ∧
      f.explanationInPrescribedManner := by
  rcases (h.2.2.2.2.2.2.2.2.2.2 hPossible) with
    ⟨hContent, hRemedies, hCriminal, hManner, _, _, _⟩
  exact ⟨hContent, hRemedies, hCriminal, hManner⟩

theorem dva_s2_notice_binds_same_saps_member_and_complainant
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.noticeReasonablyPossible) :
    f.noticeOfficerIdentity = f.memberOfSAPSFact.personIdentity ∧
      f.noticeRecipientIdentity = f.complainantIdentity := by
  rcases (h.2.2.2.2.2.2.2.2.2.1 hPossible) with
    ⟨_, _, hOfficer, hRecipient, _, _, _⟩
  exact ⟨hOfficer, hRecipient⟩

theorem dva_s2_explanation_binds_same_saps_member_and_complainant
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.explanationReasonablyPossible) :
    f.explanationOfficerIdentity = f.memberOfSAPSFact.personIdentity ∧
      f.explanationRecipientIdentity = f.complainantIdentity := by
  rcases (h.2.2.2.2.2.2.2.2.2.2 hPossible) with
    ⟨_, _, _, _, hOfficer, hRecipient, _⟩
  exact ⟨hOfficer, hRecipient⟩


theorem dva_s2_notice_when_possible_requires_positive_identity
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.noticeReasonablyPossible) :
    0 < f.noticeIdentity := by
  rcases h.2.2.2.2.2.2.2.2.2.1 hPossible with
    ⟨_, _, _, _, _, _, hPositive⟩
  exact hPositive

theorem dva_s2_explanation_when_possible_requires_positive_identity
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f)
    (hPossible : f.explanationReasonablyPossible) :
    0 < f.explanationIdentity := by
  rcases h.2.2.2.2.2.2.2.2.2.2 hPossible with
    ⟨_, _, _, _, _, _, hPositive⟩
  exact hPositive

theorem dva_s2_rejects_zero_notice_identity_when_notice_possible
    (f : DVASection2AssistanceFacts)
    (hPossible : f.noticeReasonablyPossible)
    (hZero : f.noticeIdentity = 0) :
    ¬ DVASection2AssistanceCompliant f := by
  intro h
  have hPositive :=
    dva_s2_notice_when_possible_requires_positive_identity f h hPossible
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s2_rejects_zero_explanation_identity_when_explanation_possible
    (f : DVASection2AssistanceFacts)
    (hPossible : f.explanationReasonablyPossible)
    (hZero : f.explanationIdentity = 0) :
    ¬ DVASection2AssistanceCompliant f := by
  intro h
  have hPositive :=
    dva_s2_explanation_when_possible_requires_positive_identity f h hPossible
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s2_requires_dva_defined_complainant
    (f : DVASection2AssistanceFacts)
    (h : DVASection2AssistanceCompliant f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  ⟨h.2.1, h.2.2.1⟩

theorem dva_s2_rejects_non_complainant
    (f : DVASection2AssistanceFacts)
    (hNotComplainant :
      ¬ DVASection1ComplainantQualifies f.complainantEvidence) :
    ¬ DVASection2AssistanceCompliant f := by
  intro h
  exact hNotComplainant h.2.1

theorem dva_s2_rejects_non_saps_actor
    (f : DVASection2AssistanceFacts)
    (hNotSAPS : ¬ DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact) :
    ¬ DVASection2AssistanceCompliant f := by
  intro h
  exact hNotSAPS h.1

theorem dva_s2_rejects_no_scene_no_prompt_response_and_no_report
    (f : DVASection2AssistanceFacts)
    (hNoScene : ¬ f.atIncidentScene)
    (hNoPromptResponse : ¬ f.respondedAsSoonThereafterAsReasonablyPossible)
    (hNoReport : ¬ f.incidentReportedToMember) :
    ¬ DVASection2AssistanceCompliant f := by
  intro h
  rcases h.2.2.2.1 with hScene | hPrompt | hReport
  · exact hNoScene hScene
  · exact hNoPromptResponse hPrompt
  · exact hNoReport hReport

private def s2ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 20
    respondentIdentity := 30
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 20
      respondentIdentity := 30
      route := .marriedUnderLawCustomOrReligion
      marriedUnderLawCustomOrReligion := True
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := False
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 20
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 20
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

private theorem s2ComplainantEvidenceQualifies :
    DVASection1ComplainantQualifies s2ComplainantEvidence := by
  simp [s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies]

private def s2ReportOnlyFixture : DVASection2AssistanceFacts :=
  { memberOfSAPSFact := {
      personIdentity := 1
      qualifiesAsMemberUnderReferencedDefinition := True }
    incidentIdentity := 10
    complainantIdentity := 20
    complainantEvidence := s2ComplainantEvidence
    atIncidentScene := False
    respondedAsSoonThereafterAsReasonablyPossible := False
    sceneResponseIncidentIdentity := 0
    incidentReportedToMember := True
    reportedIncidentIdentity := 10
    assistanceRequiredByCircumstances := True
    assistanceRendered := True
    assistanceOfficerIdentity := 1
    assistanceRecipientIdentity := 20
    shelterAssistanceRequired := False
    suitableShelterAssistanceRendered := False
    medicalTreatmentRequired := False
    medicalTreatmentArranged := False
    noticeReasonablyPossible := False
    noticeHandedToComplainant := False
    noticeContainsPrescribedInformation := False
    noticeOfficerIdentity := 0
    noticeRecipientIdentity := 0
    complainantChosenOfficialLanguage := 1
    noticeLanguage := 0
    noticeLanguageIsOfficial := False
    explanationReasonablyPossible := False
    noticeContentExplained := False
    remediesExplained := False
    criminalComplaintRightApplicable := False
    criminalComplaintRightExplained := False
    explanationInPrescribedManner := False
    explanationOfficerIdentity := 0
    explanationRecipientIdentity := 0 }


private def s2NoticeExplanationFixture : DVASection2AssistanceFacts :=
  { s2ReportOnlyFixture with
    noticeIdentity := 31
    noticeReasonablyPossible := True
    noticeHandedToComplainant := True
    noticeContainsPrescribedInformation := True
    noticeOfficerIdentity := 1
    noticeRecipientIdentity := 20
    noticeLanguage := 1
    noticeLanguageIsOfficial := True
    explanationIdentity := 32
    explanationReasonablyPossible := True
    noticeContentExplained := True
    remediesExplained := True
    criminalComplaintRightApplicable := True
    criminalComplaintRightExplained := True
    explanationInPrescribedManner := True
    explanationOfficerIdentity := 1
    explanationRecipientIdentity := 20 }

example : DVASection2AssistanceCompliant s2NoticeExplanationFixture := by
  simp [DVASection2AssistanceCompliant,DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies,DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s2ReportOnlyFixture,
    s2NoticeExplanationFixture]

example : ¬ DVASection2AssistanceCompliant
    { s2NoticeExplanationFixture with noticeIdentity := 0 } := by
  simp [DVASection2AssistanceCompliant,DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies,DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s2ReportOnlyFixture,
    s2NoticeExplanationFixture]

example : ¬ DVASection2AssistanceCompliant
    { s2NoticeExplanationFixture with explanationIdentity := 0 } := by
  simp [DVASection2AssistanceCompliant,DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies,DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence,DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s2ReportOnlyFixture,
    s2NoticeExplanationFixture]

example : ¬ DVASection2AssistanceCompliant
    { s2ReportOnlyFixture with complainantIdentity := 99 } := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity, s2ComplainantEvidence, s2ComplainantEvidenceQualifies,
    s2ReportOnlyFixture]

example : DVASection2AssistanceCompliant s2ReportOnlyFixture := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies, s2ReportOnlyFixture]

example : DVASection2AssistanceCompliant
    { s2ReportOnlyFixture with
      atIncidentScene := True
      sceneResponseIncidentIdentity := 10
      incidentReportedToMember := False } := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies, s2ReportOnlyFixture]

example : DVASection2AssistanceCompliant
    { s2ReportOnlyFixture with
      atIncidentScene := False
      respondedAsSoonThereafterAsReasonablyPossible := True
      sceneResponseIncidentIdentity := 10
      incidentReportedToMember := False } := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies, s2ReportOnlyFixture]

example : ¬ DVASection2AssistanceCompliant
    { s2ReportOnlyFixture with
      atIncidentScene := True
      sceneResponseIncidentIdentity := 11
      incidentReportedToMember := False } := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies, s2ReportOnlyFixture]


example : ¬ DVASection2AssistanceCompliant
    { s2ReportOnlyFixture with reportedIncidentIdentity := 11 } := by
  simp [DVASection2AssistanceCompliant, DVASection2AssistanceTrigger,
    DVASection1MemberOfSAPSQualifies, DVASection1ComplainantPersonIdentity,
    s2ComplainantEvidence, DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies, s2ReportOnlyFixture]

end DomesticViolenceAct
