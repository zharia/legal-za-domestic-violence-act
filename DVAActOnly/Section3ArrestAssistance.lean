import DVAActOnly.PeaceOfficer
import DVAActOnly.MemberOfSAPS
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA s 3 — warrantless arrest and assistance to complainant

This module formalises only the DVA conditions in s 3(1)–(3). It does not
formalise the CPA's wider arrest, detention or warrantless-entry regimes.
Reasonable suspicion, reasonable grounds, offence classification and the
existence of a DVA s 1 act are evidence inputs. Identity fields bind those
inputs to the same peace officer, respondent, act and complainant.
-/

structure DVASection3ArrestFacts where
  peaceOfficerFacts : DVASection1PeaceOfficerFacts
  incidentIdentity : Nat
  respondentIdentity : Nat
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  attendsSceneOfIncident : Prop
  incidentIsDomesticViolence : Prop
  suspectedActIdentity : Nat
  suspicionAssessmentOfficerIdentity : Nat
  suspicionAssessmentSubjectIdentity : Nat
  suspicionAssessmentActIdentity : Nat
  reasonableSuspicionOfAct : Prop
  actContemplatedInDVASection1 : Prop
  actConstitutesOffenceUnderAnyLaw : Prop
  respondentAtScene : Prop
  beliefAssessmentOfficerIdentity : Nat
  beliefAssessmentSubjectIdentity : Nat
  beliefAssessmentActIdentity : Nat
  reasonableGroundsToBelieveAct : Prop
  actContainsElementOfViolenceAgainstComplainant : Prop
  violenceAssessmentComplainantIdentity : Nat

/-- DVA s 3(1): a qualifying peace officer who attends a domestic-violence
incident may arrest without warrant a respondent reasonably suspected of
committing a DVA s 1 act that constitutes an offence under law. Respondent
presence at the scene is not an additional s 3(1) condition. -/
def DVASection3MayArrestWithoutWarrant
    (f : DVASection3ArrestFacts) : Prop :=
  DVASection1PeaceOfficerQualifies f.peaceOfficerFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  f.attendsSceneOfIncident ∧
  f.incidentIsDomesticViolence ∧
  f.reasonableSuspicionOfAct ∧
  f.suspicionAssessmentOfficerIdentity = f.peaceOfficerFacts.personIdentity ∧
  f.suspicionAssessmentSubjectIdentity = f.respondentIdentity ∧
  f.suspicionAssessmentActIdentity = f.suspectedActIdentity ∧
  f.actContemplatedInDVASection1 ∧
  f.actConstitutesOffenceUnderAnyLaw

/-- DVA s 3(2): a qualifying peace officer must arrest without warrant a
respondent at the scene where the officer has reasonable grounds to believe
that the respondent committed a DVA s 1 act constituting an offence with an
element of violence against the complainant. -/
def DVASection3MustArrestWithoutWarrant
    (f : DVASection3ArrestFacts) : Prop :=
  DVASection1PeaceOfficerQualifies f.peaceOfficerFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  f.attendsSceneOfIncident ∧
  f.incidentIsDomesticViolence ∧
  f.respondentAtScene ∧
  f.reasonableGroundsToBelieveAct ∧
  f.beliefAssessmentOfficerIdentity = f.peaceOfficerFacts.personIdentity ∧
  f.beliefAssessmentSubjectIdentity = f.respondentIdentity ∧
  f.beliefAssessmentActIdentity = f.suspectedActIdentity ∧
  f.actContemplatedInDVASection1 ∧
  f.actConstitutesOffenceUnderAnyLaw ∧
  f.actContainsElementOfViolenceAgainstComplainant ∧
  f.violenceAssessmentComplainantIdentity = f.complainantIdentity

/-- The officer contemplated in s 3(1) or (2) is one for whom either statutory
arrest route is satisfied. The two thresholds remain distinct. -/
def DVASection3ArrestRouteAvailable
    (f : DVASection3ArrestFacts) : Prop :=
  DVASection3MayArrestWithoutWarrant f ∨
    DVASection3MustArrestWithoutWarrant f

theorem dva_s3_1_requires_DVA_defined_complainant
    (f : DVASection3ArrestFacts)
    (h : DVASection3MayArrestWithoutWarrant f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  ⟨h.2.1,h.2.2.1⟩

theorem dva_s3_2_requires_DVA_defined_complainant
    (f : DVASection3ArrestFacts)
    (h : DVASection3MustArrestWithoutWarrant f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  ⟨h.2.1,h.2.2.1⟩

theorem dva_s3_1_rejects_unqualified_complainant
    (f : DVASection3ArrestFacts)
    (hNotComplainant :
      ¬ DVASection1ComplainantQualifies f.complainantEvidence) :
    ¬ DVASection3MayArrestWithoutWarrant f := by
  intro h
  exact hNotComplainant h.2.1

theorem dva_s3_2_rejects_unqualified_complainant
    (f : DVASection3ArrestFacts)
    (hNotComplainant :
      ¬ DVASection1ComplainantQualifies f.complainantEvidence) :
    ¬ DVASection3MustArrestWithoutWarrant f := by
  intro h
  exact hNotComplainant h.2.1

theorem dva_s3_1_may_arrest_does_not_require_respondent_at_scene
    (f : DVASection3ArrestFacts)
    (h : DVASection3MayArrestWithoutWarrant f)
    (hRespondentAbsent : ¬ f.respondentAtScene) :
    DVASection3MayArrestWithoutWarrant f ∧ ¬ f.respondentAtScene := by
  exact ⟨h, hRespondentAbsent⟩

theorem dva_s3_1_rejects_non_offence
    (f : DVASection3ArrestFacts)
    (hNoOffence : ¬ f.actConstitutesOffenceUnderAnyLaw) :
    ¬ DVASection3MayArrestWithoutWarrant f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hOffence⟩
  exact hNoOffence hOffence

theorem dva_s3_1_binds_suspicion_to_same_officer_respondent_and_act
    (f : DVASection3ArrestFacts)
    (h : DVASection3MayArrestWithoutWarrant f) :
    f.suspicionAssessmentOfficerIdentity = f.peaceOfficerFacts.personIdentity ∧
      f.suspicionAssessmentSubjectIdentity = f.respondentIdentity ∧
      f.suspicionAssessmentActIdentity = f.suspectedActIdentity := by
  rcases h with ⟨_, _, _, _, _, _, hOfficer, hRespondent, hAct, _, _⟩
  exact ⟨hOfficer, hRespondent, hAct⟩

theorem dva_s3_2_must_arrest_requires_respondent_at_scene
    (f : DVASection3ArrestFacts)
    (h : DVASection3MustArrestWithoutWarrant f) :
    f.respondentAtScene := by
  rcases h with ⟨_, _, _, _, _, hAtScene, _, _, _, _, _, _, _, _⟩
  exact hAtScene

theorem dva_s3_2_must_arrest_requires_violence_element
    (f : DVASection3ArrestFacts)
    (h : DVASection3MustArrestWithoutWarrant f) :
    f.actContainsElementOfViolenceAgainstComplainant := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hViolence, _⟩
  exact hViolence

theorem dva_s3_2_binds_belief_to_same_officer_respondent_act_and_complainant
    (f : DVASection3ArrestFacts)
    (h : DVASection3MustArrestWithoutWarrant f) :
    f.beliefAssessmentOfficerIdentity = f.peaceOfficerFacts.personIdentity ∧
      f.beliefAssessmentSubjectIdentity = f.respondentIdentity ∧
      f.beliefAssessmentActIdentity = f.suspectedActIdentity ∧
      f.violenceAssessmentComplainantIdentity = f.complainantIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, hOfficer, hRespondent, hAct, _, _, _, hComplainant⟩
  exact ⟨hOfficer, hRespondent, hAct, hComplainant⟩

theorem dva_s3_2_rejects_absent_violence_element
    (f : DVASection3ArrestFacts)
    (hNoViolence : ¬ f.actContainsElementOfViolenceAgainstComplainant) :
    ¬ DVASection3MustArrestWithoutWarrant f := by
  intro h
  exact hNoViolence (dva_s3_2_must_arrest_requires_violence_element f h)

/-! ## s 3(3) — assistance by a non-SAPS peace officer -/

structure DVASection3AssistanceFacts where
  arrestFacts : DVASection3ArrestFacts
  /-- Evidence that the responding peace officer is not a SAPS member. -/
  memberOfSAPSFact : DVASection1MemberOfSAPSFact
  /-- The distinct SAPS member whose assistance the non-SAPS peace officer uses. -/
  assistingMemberOfSAPSFact : DVASection1MemberOfSAPSFact
  assistanceIncidentIdentity : Nat
  respondsToIncident : Prop
  medicalAttentionNecessary : Prop
  medicalArrangementsMade : Prop
  protectionOrderIssuedAgainstRespondent : Prop
  pendingApplicationAgainstRespondent : Prop
  prescribedListIncludesNamesAndContactParticulars : Prop
  prescribedListIncludesAccessibleShelters : Prop
  prescribedListIncludesPublicHealthEstablishments : Prop
  /-- Identity of the prescribed shelter/public-health list provided. -/
  prescribedListIdentity : Nat := 0
  reasonablyPossibleToHandNotice : Prop
  noticeHanded : Prop
  /-- Identity of the s 3(3)(b)(ii) notice carrying prescribed information. -/
  noticeIdentity : Nat := 0
  complainantChosenOfficialLanguage : Nat
  noticeLanguage : Nat
  noticeLanguageIsOfficial : Prop
  reasonablyPossibleToExplainNotice : Prop
  noticeExplainedDVARemedies : Prop
  noticeExplainedCriminalComplaintRightIfApplicable : Prop
  /-- The notice carries the information prescribed for s 3(3)(b)(ii). -/
  noticeContainsPrescribedInformation : Prop
  furtherSection18BAssistanceProvided : Prop

/-- The literal s 3(3)(b) gateway is disjunctive: no protection order has been
issued OR no application is pending against the respondent. -/
def DVASection3NoOrderOrNoPendingApplication
    (f : DVASection3AssistanceFacts) : Prop :=
  ¬ f.protectionOrderIssuedAgainstRespondent ∨
    ¬ f.pendingApplicationAgainstRespondent

/-- DVA s 3(3): a non-SAPS peace officer responding to a domestic-violence
incident must provide the listed assistance. This is a separate assistance
duty; it does not import the s 3(1) reasonable-suspicion or s 3(2)
reasonable-grounds arrest thresholds. Medical arrangements are conditional
on necessity. The shelter/health list and notice steps apply through the
literal disjunctive order/application gateway; handing and explaining the
notice are each conditional on reasonable possibility. Further s 18B
assistance remains an explicit required input. -/
def DVASection3AssistanceCompliant
    (f : DVASection3AssistanceFacts) : Prop :=
  DVASection1PeaceOfficerQualifies f.arrestFacts.peaceOfficerFacts ∧
  f.arrestFacts.incidentIsDomesticViolence ∧
  f.respondsToIncident ∧
  f.assistanceIncidentIdentity = f.arrestFacts.incidentIdentity ∧
  f.memberOfSAPSFact.personIdentity =
    f.arrestFacts.peaceOfficerFacts.personIdentity ∧
  ¬ DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact ∧
  DVASection1MemberOfSAPSQualifies f.assistingMemberOfSAPSFact ∧
  f.assistingMemberOfSAPSFact.personIdentity ≠
    f.arrestFacts.peaceOfficerFacts.personIdentity ∧
  (f.medicalAttentionNecessary → f.medicalArrangementsMade) ∧
  (DVASection3NoOrderOrNoPendingApplication f →
    f.prescribedListIncludesNamesAndContactParticulars ∧
      f.prescribedListIncludesAccessibleShelters ∧
      f.prescribedListIncludesPublicHealthEstablishments ∧
      (f.reasonablyPossibleToHandNotice →
        f.noticeHanded ∧
           f.noticeContainsPrescribedInformation ∧
          f.noticeLanguage = f.complainantChosenOfficialLanguage ∧
          f.noticeLanguageIsOfficial) ∧
      (f.reasonablyPossibleToExplainNotice →
        f.noticeExplainedDVARemedies ∧
          f.noticeExplainedCriminalComplaintRightIfApplicable)) ∧
  f.furtherSection18BAssistanceProvided

/-- A non-SAPS peace officer may have the s 3(3) assistance duty even
where neither s 3(1) nor s 3(2) arrest threshold is met. -/
def s3AssistanceWithoutArrestThresholdFacts
    (complainant : DVASection1ComplainantEvidence) : DVASection3AssistanceFacts :=
  { arrestFacts := {
      peaceOfficerFacts := {
        personIdentity := 1
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      incidentIdentity := 10
      respondentIdentity := 2
      complainantIdentity := 3
      complainantEvidence := complainant
      attendsSceneOfIncident := True
      incidentIsDomesticViolence := True
      suspectedActIdentity := 20
      suspicionAssessmentOfficerIdentity := 1
      suspicionAssessmentSubjectIdentity := 2
      suspicionAssessmentActIdentity := 20
      reasonableSuspicionOfAct := False
      actContemplatedInDVASection1 := True
      actConstitutesOffenceUnderAnyLaw := False
      respondentAtScene := False
      beliefAssessmentOfficerIdentity := 1
      beliefAssessmentSubjectIdentity := 2
      beliefAssessmentActIdentity := 20
      reasonableGroundsToBelieveAct := False
      actContainsElementOfViolenceAgainstComplainant := False
      violenceAssessmentComplainantIdentity := 3 }
    memberOfSAPSFact := {
      personIdentity := 1
      qualifiesAsMemberUnderReferencedDefinition := False }
    assistingMemberOfSAPSFact := {
      personIdentity := 2
      qualifiesAsMemberUnderReferencedDefinition := True }
    assistanceIncidentIdentity := 10
    respondsToIncident := True
    medicalAttentionNecessary := False
    medicalArrangementsMade := False
    protectionOrderIssuedAgainstRespondent := False
    pendingApplicationAgainstRespondent := False
    prescribedListIncludesNamesAndContactParticulars := True
    prescribedListIncludesAccessibleShelters := True
    prescribedListIncludesPublicHealthEstablishments := True
    prescribedListIdentity := 77
    reasonablyPossibleToHandNotice := False
    noticeHanded := False
    noticeIdentity := 88
    complainantChosenOfficialLanguage := 1
    noticeLanguage := 1
    noticeLanguageIsOfficial := True
    reasonablyPossibleToExplainNotice := False
    noticeExplainedDVARemedies := False
    noticeExplainedCriminalComplaintRightIfApplicable := False
    noticeContainsPrescribedInformation := False
    furtherSection18BAssistanceProvided := True }

example (complainant : DVASection1ComplainantEvidence) :
    DVASection3AssistanceCompliant
        (s3AssistanceWithoutArrestThresholdFacts complainant) ∧
      ¬ DVASection3ArrestRouteAvailable
        (s3AssistanceWithoutArrestThresholdFacts complainant).arrestFacts := by
  constructor
  · simp [DVASection3AssistanceCompliant, DVASection3NoOrderOrNoPendingApplication,
      s3AssistanceWithoutArrestThresholdFacts, DVASection1PeaceOfficerQualifies,
      DVASection1MemberOfSAPSQualifies]
  · simp [DVASection3ArrestRouteAvailable, DVASection3MayArrestWithoutWarrant,
      DVASection3MustArrestWithoutWarrant,
      s3AssistanceWithoutArrestThresholdFacts,
      DVASection1PeaceOfficerQualifies]

theorem dva_s3_3_requires_non_saps_peace_officer
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f) :
    ¬ DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact := by
  rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
    hAssisting, hDistinct, hMedical, hGateway, hFurther⟩
  exact hNotSAPS

theorem dva_s3_3_requires_distinct_qualifying_assisting_saps_member
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f) :
    DVASection1MemberOfSAPSQualifies f.assistingMemberOfSAPSFact ∧
      f.assistingMemberOfSAPSFact.personIdentity ≠
        f.arrestFacts.peaceOfficerFacts.personIdentity :=
  by
    rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
      hAssisting, hDistinct, hMedical, hGateway, hFurther⟩
    exact ⟨hAssisting, hDistinct⟩

theorem dva_s3_3_binds_assistance_to_same_incident_and_non_saps_actor
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f) :
    f.assistanceIncidentIdentity = f.arrestFacts.incidentIdentity ∧
      f.memberOfSAPSFact.personIdentity =
        f.arrestFacts.peaceOfficerFacts.personIdentity ∧
      ¬ DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact := by
  rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
    hAssisting, hDistinct, hMedical, hGateway, hFurther⟩
  exact ⟨hIncident, hActor, hNotSAPS⟩

theorem dva_s3_3_medical_arrangements_when_necessary
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f)
    (hNecessary : f.medicalAttentionNecessary) :
    f.medicalArrangementsMade := by
  rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
    hAssisting, hDistinct, hMedical, hGateway, hFurther⟩
  exact hMedical hNecessary

theorem dva_s3_3_disjunctive_gateway_requires_list_and_conditional_notice
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f)
    (hGateway : DVASection3NoOrderOrNoPendingApplication f) :
    f.prescribedListIncludesNamesAndContactParticulars ∧
      f.prescribedListIncludesAccessibleShelters ∧
      f.prescribedListIncludesPublicHealthEstablishments ∧
      (f.reasonablyPossibleToHandNotice →
        f.noticeHanded ∧
          f.noticeContainsPrescribedInformation ∧
          f.noticeLanguage = f.complainantChosenOfficialLanguage ∧
          f.noticeLanguageIsOfficial) ∧
      (f.reasonablyPossibleToExplainNotice →
        f.noticeExplainedDVARemedies ∧
          f.noticeExplainedCriminalComplaintRightIfApplicable) := by
  rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
    hAssisting, hDistinct, hMedical, hGatewayObligations, hFurther⟩
  exact hGatewayObligations hGateway

theorem dva_s3_3_gateway_false_when_order_and_application_both_exist
    (f : DVASection3AssistanceFacts)
    (hOrder : f.protectionOrderIssuedAgainstRespondent)
    (hPending : f.pendingApplicationAgainstRespondent) :
    ¬ DVASection3NoOrderOrNoPendingApplication f := by
  intro hGateway
  rcases hGateway with hNoOrder | hNoPending
  · exact hNoOrder hOrder
  · exact hNoPending hPending

theorem dva_s3_3_requires_further_section18b_assistance
    (f : DVASection3AssistanceFacts)
    (h : DVASection3AssistanceCompliant f) :
    f.furtherSection18BAssistanceProvided := by
  rcases h with ⟨hOfficer, hDomesticViolence, hResponds, hIncident, hActor, hNotSAPS,
    hAssisting, hDistinct, hMedical, hGateway, hFurther⟩
  exact hFurther

theorem dva_s3_3_rejects_saps_member
    (f : DVASection3AssistanceFacts)
    (hMember : DVASection1MemberOfSAPSQualifies f.memberOfSAPSFact) :
    ¬ DVASection3AssistanceCompliant f := by
  intro h
  exact (dva_s3_3_requires_non_saps_peace_officer f h) hMember

end DomesticViolenceAct
