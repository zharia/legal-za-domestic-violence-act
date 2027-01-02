import DVAActOnly.MemberOfSAPS
import DVAActOnly.Court
import DVAActOnly.ClerkOfCourt
import DVAActOnly.Relationships
import DVAActOnly.Section8WarrantLifecycle

namespace DomesticViolenceAct

/-!
# DVA section 8(4)–(6): breach response, harm assessment and notice

This module models the police-member decision sequence and its statutory
evidentiary/notification consequences. The section 17(1)(a) offence and
prescribed forms remain opaque DVA cross-references.
-/

inductive DVASection8ContravenedTermKind
  | prohibition
  | condition
  | obligation
  | order
  deriving DecidableEq, Repr

structure DVASection8BreachAffidavitFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  /-- Identity of the s 8(4)(a) breach affidavit. -/
  affidavitIdentity : Nat := 0
  affidavitInPrescribedForm : Prop
  affidavitStatesRespondentContravenedProtectionOrderTerm : Prop
  contravenedTermKind : DVASection8ContravenedTermKind
  contravenedTermIdentity : Nat

/-- Section 8(4)(a): the complainant hands the warrant and prescribed-form
breach affidavit to a member of the South African Police Service. -/
structure DVASection8WarrantHandoverFacts where
  protectionOrderIdentity : Nat
  warrantIdentity : Nat
  warrantLifecycleFacts : DVASection8WarrantLifecycleFacts
  complainantIdentity : Nat
  respondentIdentity : Nat
  warrantHandedToSAPSMember : Prop
  memberIdentity : Nat
  memberIsSAPSMember : Prop
  affidavitHandedToMember : Prop
  affidavitFacts : DVASection8BreachAffidavitFacts

def DVASection8WarrantHandoverCompliant
    (f : DVASection8WarrantHandoverFacts) : Prop :=
  f.warrantHandedToSAPSMember →
    (f.memberIsSAPSMember ∧
      DVASection8WarrantLifecycleCompliant f.warrantLifecycleFacts ∧
      f.warrantLifecycleFacts.authorisationFacts.protectionOrderIdentity =
        f.protectionOrderIdentity ∧
      f.warrantLifecycleFacts.statusFacts.warrantIdentity =
        f.warrantIdentity ∧
      f.warrantLifecycleFacts.statusFacts.warrantIssued ∧
      f.warrantLifecycleFacts.statusFacts.warrantRemainsInForce ∧
      f.affidavitHandedToMember ∧
      f.affidavitFacts.protectionOrderIdentity = f.protectionOrderIdentity ∧
      f.affidavitFacts.complainantIdentity = f.complainantIdentity ∧
      f.affidavitFacts.respondentIdentity = f.respondentIdentity ∧
      f.affidavitFacts.affidavitInPrescribedForm ∧
      f.affidavitFacts.affidavitStatesRespondentContravenedProtectionOrderTerm ∧
      0 < f.affidavitFacts.affidavitIdentity)

/-- The person whose safety, health, wellbeing or property is assessed under
s 8(5)(a), or whose prior harm is assessed under s 8(5)(d), is the
complainant or a DVA-defined related person. -/
inductive DVASection8HarmSubjectRole
  | complainant
  | relatedPerson
  deriving DecidableEq, Repr

structure DVASection8HarmSubjectFacts where
  complainantIdentity : Nat
  subjectIdentity : Nat
  role : DVASection8HarmSubjectRole
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence


theorem dva_s8_4_a_handover_requires_positive_breach_affidavit_identity
    (f : DVASection8WarrantHandoverFacts)
    (h : DVASection8WarrantHandoverCompliant f)
    (hHanded : f.warrantHandedToSAPSMember) :
    0 < f.affidavitFacts.affidavitIdentity := by
  rcases h hHanded with
    ⟨_,_,_,_,_,_,_,_,_,_,_,_,hPositive⟩
  exact hPositive

theorem dva_s8_4_a_handover_rejects_zero_breach_affidavit_identity
    (f : DVASection8WarrantHandoverFacts)
    (hHanded : f.warrantHandedToSAPSMember)
    (hZero : f.affidavitFacts.affidavitIdentity = 0) :
    ¬ DVASection8WarrantHandoverCompliant f := by
  intro h
  have hPositive :=
    dva_s8_4_a_handover_requires_positive_breach_affidavit_identity f h hHanded
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s8_4_a_warrant_handover_requires_prescribed_breach_affidavit
    (f : DVASection8WarrantHandoverFacts)
    (h : DVASection8WarrantHandoverCompliant f)
    (hHanded : f.warrantHandedToSAPSMember) :
    f.memberIsSAPSMember ∧
      f.affidavitHandedToMember ∧
      f.affidavitFacts.protectionOrderIdentity = f.protectionOrderIdentity ∧
      f.affidavitFacts.complainantIdentity = f.complainantIdentity ∧
      f.affidavitFacts.respondentIdentity = f.respondentIdentity ∧
      f.affidavitFacts.affidavitInPrescribedForm ∧
      f.affidavitFacts.affidavitStatesRespondentContravenedProtectionOrderTerm := by
  rcases h hHanded with
    ⟨hMember, _, _, _, _, _, hAffidavit, hOrder, hComplainant,
      hRespondent, hForm, hContravention, _hPositiveIdentity⟩
  exact ⟨hMember,hAffidavit,hOrder,hComplainant,hRespondent,
    hForm,hContravention⟩

def DVASection8HarmSubjectQualifies
    (f : DVASection8HarmSubjectFacts) : Prop :=
  match f.role with
  | .complainant =>
      f.subjectIdentity = f.complainantIdentity
  | .relatedPerson =>
      ∃ relatedFacts,
        f.relatedPersonEvidence = some relatedFacts ∧
        relatedFacts.complainantIdentity = f.complainantIdentity ∧
        relatedFacts.relatedPersonIdentity = f.subjectIdentity ∧
        DVASection1RelatedPersonEstablished relatedFacts

/-- Section 8(5): all four statutory factors must be taken into account.
The risk and prior-harm subjects are independently linked to the complainant
or a DVA-defined related person. -/
structure DVASection8HarmAssessmentFacts where
  memberIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  domesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence
  allegedBreachIdentity : Nat
  riskSubject : DVASection8HarmSubjectFacts
  riskToSafetyHealthWellbeingOrPropertyDamageConsidered : Prop
  seriousnessOfAllegedBreachConsidered : Prop
  lengthOfTimeSinceAllegedBreachConsidered : Prop
  priorHarmSubject : DVASection8HarmSubjectFacts
  natureAndExtentOfPriorHarmInDomesticRelationshipConsidered : Prop

def DVASection8HarmAssessmentComplete
    (f : DVASection8HarmAssessmentFacts) : Prop :=
  f.domesticRelationshipEvidence.complainantIdentity = f.complainantIdentity ∧
    f.domesticRelationshipEvidence.respondentIdentity = f.respondentIdentity ∧
    DVASection1DomesticRelationshipEstablished f.domesticRelationshipEvidence ∧
    f.riskSubject.complainantIdentity = f.complainantIdentity ∧
    DVASection8HarmSubjectQualifies f.riskSubject ∧
    f.riskToSafetyHealthWellbeingOrPropertyDamageConsidered ∧
    f.seriousnessOfAllegedBreachConsidered ∧
    f.lengthOfTimeSinceAllegedBreachConsidered ∧
    f.priorHarmSubject.complainantIdentity = f.complainantIdentity ∧
    DVASection8HarmSubjectQualifies f.priorHarmSubject ∧
    f.natureAndExtentOfPriorHarmInDomesticRelationshipConsidered

/-- Section 8(4)(c)–(d): a written notice must carry the prescribed
respondent and appearance particulars, the s 17(1)(a) charge, the member's
signed certificate, and the immediate duplicate-original forwarding
route. Production of that duplicate has its statutory prima facie effect. -/
structure DVASection8NoticeFacts where
  noticeIdentity : Nat
  noticeIssued : Prop
  memberIdentity : Nat
  respondentIdentity : Nat
  respondentNameSpecified : Prop
  respondentResidentialAddressSpecified : Prop
  respondentWorkAddressSpecified : Prop
  respondentOccupationOrStatusSpecified : Prop
  respondentParticularsIdentifySameRespondent : Prop
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  appearanceDateIdentity : Option Nat
  appearanceTimeIdentity : Option Nat
  chargeIsSection17_1_aOffence : Prop
  noticeIsWritten : Prop
  noticeInPrescribedForm : Prop
  noticeHandedImmediately : Prop
  certificateSignedByMember : Prop
  certificateMemberIdentity : Nat
  certificateStatesOriginalHandedToRespondent : Prop
  certificateStatesImportExplainedToRespondent : Prop
  originalNoticeHandedToRespondent : Prop
  importExplainedToRespondent : Prop
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  clerkCourtIdentity : Nat
  duplicateRefersToNoticeIdentity : Nat
  duplicateOriginalForwardedToClerkImmediately : Prop
  duplicateOriginalProducedInCourt : Prop
  duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent : Prop

def DVASection8NoticeCompliant
    (f : DVASection8NoticeFacts) : Prop :=
  f.noticeIssued →
    (0 < f.noticeIdentity ∧
      f.respondentNameSpecified ∧
      f.respondentResidentialAddressSpecified ∧
      f.respondentWorkAddressSpecified ∧
      f.respondentOccupationOrStatusSpecified ∧
      f.respondentParticularsIdentifySameRespondent ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.appearanceDateIdentity.isSome ∧
      f.appearanceTimeIdentity.isSome ∧
      f.chargeIsSection17_1_aOffence ∧
      f.noticeIsWritten ∧
      f.noticeInPrescribedForm ∧
      f.noticeHandedImmediately ∧
      f.certificateSignedByMember ∧
      f.certificateMemberIdentity = f.memberIdentity ∧
      f.certificateStatesOriginalHandedToRespondent ∧
      f.certificateStatesImportExplainedToRespondent ∧
      f.originalNoticeHandedToRespondent ∧
      f.importExplainedToRespondent ∧
      f.clerkFacts.personIdentity = f.clerkIdentity ∧
      DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkCourtIdentity = f.courtIdentity ∧
      f.duplicateRefersToNoticeIdentity = f.noticeIdentity ∧
      f.duplicateOriginalForwardedToClerkImmediately ∧
      (f.duplicateOriginalProducedInCourt →
        f.duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent))

/-- Section 8(6): when a warrant is handed to a member, the member must
inform the complainant of the simultaneous-charge right if applicable and
explain how to lay that charge. -/
structure DVASection8ComplainantChargeRightsFacts where
  memberIdentity : Nat
  complainantIdentity : Nat
  simultaneousChargeApplicable : Prop
  memberInformedComplainantOfSimultaneousChargeRight : Prop
  memberExplainedHowToLaySimultaneousCharge : Prop


theorem dva_s8_4_c_issued_notice_requires_positive_identity
    (f : DVASection8NoticeFacts)
    (h : DVASection8NoticeCompliant f)
    (hIssued : f.noticeIssued) :
    0 < f.noticeIdentity :=
  (h hIssued).1

theorem dva_s8_4_c_rejects_zero_notice_identity
    (f : DVASection8NoticeFacts)
    (hIssued : f.noticeIssued)
    (hZero : f.noticeIdentity = 0) :
    ¬ DVASection8NoticeCompliant f := by
  intro h
  have hPositive := dva_s8_4_c_issued_notice_requires_positive_identity f h hIssued
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s8_4_d_duplicate_original_has_prima_facie_effect
    (f : DVASection8NoticeFacts)
    (h : DVASection8NoticeCompliant f)
    (hIssued : f.noticeIssued)
    (hProduced : f.duplicateOriginalProducedInCourt) :
    f.duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent := by
  rcases h hIssued with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _,
      hPrimaFacie⟩
  exact hPrimaFacie hProduced

def DVASection8ComplainantChargeRightsCompliant
    (f : DVASection8ComplainantChargeRightsFacts) : Prop :=
  f.simultaneousChargeApplicable →
    (f.memberInformedComplainantOfSimultaneousChargeRight ∧
      f.memberExplainedHowToLaySimultaneousCharge)

/-- Sections 8(4)(b)–(c): the member's harm assessment determines the
mandatory immediate-arrest or immediate-notice branch. The two grounds
states are mutually exclusive and exhaustive. -/
structure DVASection8BreachResponseFacts where
  handoverFacts : DVASection8WarrantHandoverFacts
  harmAssessmentFacts : DVASection8HarmAssessmentFacts
  reasonableGroundsToSuspectHarm : Prop
  insufficientGroundsForArrest : Prop
  immediateArrestOccurred : Prop
  arrestedRespondentIdentity : Nat
  arrestIsForSection17_1_aOffence : Prop
  noticeFacts : DVASection8NoticeFacts
  chargeRightsFacts : DVASection8ComplainantChargeRightsFacts

def DVASection8BreachResponseCompliant
    (f : DVASection8BreachResponseFacts) : Prop :=
  f.handoverFacts.warrantHandedToSAPSMember →
    (DVASection8WarrantHandoverCompliant f.handoverFacts ∧
      DVASection8HarmAssessmentComplete f.harmAssessmentFacts ∧
      f.harmAssessmentFacts.memberIdentity = f.handoverFacts.memberIdentity ∧
      f.harmAssessmentFacts.complainantIdentity = f.handoverFacts.complainantIdentity ∧
      f.harmAssessmentFacts.respondentIdentity = f.handoverFacts.respondentIdentity ∧
      f.harmAssessmentFacts.allegedBreachIdentity =
        f.handoverFacts.affidavitFacts.contravenedTermIdentity ∧
      (f.reasonableGroundsToSuspectHarm ↔
        ¬ f.insufficientGroundsForArrest) ∧
      (f.reasonableGroundsToSuspectHarm →
        (f.immediateArrestOccurred ∧
          f.arrestedRespondentIdentity =
            f.handoverFacts.respondentIdentity ∧
          f.arrestIsForSection17_1_aOffence)) ∧
      (f.insufficientGroundsForArrest →
        (f.noticeFacts.noticeIssued ∧
          DVASection8NoticeCompliant f.noticeFacts ∧
          f.noticeFacts.memberIdentity = f.handoverFacts.memberIdentity ∧
          f.noticeFacts.respondentIdentity =
            f.handoverFacts.respondentIdentity ∧
          f.noticeFacts.courtIdentity =
            f.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity)) ∧
      f.chargeRightsFacts.memberIdentity = f.handoverFacts.memberIdentity ∧
      f.chargeRightsFacts.complainantIdentity =
        f.handoverFacts.complainantIdentity ∧
      DVASection8ComplainantChargeRightsCompliant f.chargeRightsFacts)

theorem dva_s8_5_requires_all_four_harm_factors_to_be_considered
    (f : DVASection8HarmAssessmentFacts)
    (h : DVASection8HarmAssessmentComplete f) :
    f.riskToSafetyHealthWellbeingOrPropertyDamageConsidered ∧
      f.seriousnessOfAllegedBreachConsidered ∧
      f.lengthOfTimeSinceAllegedBreachConsidered ∧
      f.natureAndExtentOfPriorHarmInDomesticRelationshipConsidered := by
  rcases h with ⟨_, _, _, _, _, hRisk, hSeriousness, hTime, _, _, hPrior⟩
  exact ⟨hRisk,hSeriousness,hTime,hPrior⟩

theorem dva_s8_4_b_reasonable_grounds_require_immediate_arrest
    (f : DVASection8BreachResponseFacts)
    (h : DVASection8BreachResponseCompliant f)
    (hHandover : f.handoverFacts.warrantHandedToSAPSMember)
    (hGrounds : f.reasonableGroundsToSuspectHarm) :
    f.immediateArrestOccurred ∧
      f.arrestedRespondentIdentity = f.handoverFacts.respondentIdentity ∧
      f.arrestIsForSection17_1_aOffence := by
  rcases h hHandover with
    ⟨_, _, _, _, _, _, _, hArrest, _, _, _, _⟩
  exact hArrest hGrounds

theorem dva_s8_4_c_insufficient_grounds_require_immediate_notice
    (f : DVASection8BreachResponseFacts)
    (h : DVASection8BreachResponseCompliant f)
    (hHandover : f.handoverFacts.warrantHandedToSAPSMember)
    (hInsufficient : f.insufficientGroundsForArrest) :
    f.noticeFacts.noticeIssued ∧
      DVASection8NoticeCompliant f.noticeFacts ∧
      f.noticeFacts.memberIdentity = f.handoverFacts.memberIdentity ∧
      f.noticeFacts.respondentIdentity =
        f.handoverFacts.respondentIdentity ∧
      f.noticeFacts.courtIdentity =
        f.handoverFacts.warrantLifecycleFacts.authorisationFacts.courtIdentity := by
  rcases h hHandover with
    ⟨_, _, _, _, _, _, _, _, hNotice, _, _, _⟩
  exact hNotice hInsufficient

theorem dva_s8_6_warrant_handover_triggers_charge_rights_explanation
    (f : DVASection8BreachResponseFacts)
    (h : DVASection8BreachResponseCompliant f)
    (hHandover : f.handoverFacts.warrantHandedToSAPSMember)
    (hApplicable : f.chargeRightsFacts.simultaneousChargeApplicable) :
    f.chargeRightsFacts.memberInformedComplainantOfSimultaneousChargeRight ∧
      f.chargeRightsFacts.memberExplainedHowToLaySimultaneousCharge := by
  rcases h hHandover with
    ⟨_, _, _, _, _, _, _, _, _, _, _, hChargeRights⟩
  exact hChargeRights hApplicable

private def s8BreachCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s8WarrantLifecycle : DVASection8WarrantLifecycleFacts :=
  { authorisationFacts :=
      { protectionOrderIdentity := 10
        protectionOrderDefinitionFacts := {
          orderIdentity := 10
          issueSource := .section6Final
          termUsedInSection6 := True }
        courtIdentity := 1
        courtFacts := s8BreachCourtFacts
        protectionOrderIssued := True
        warrantIssueAuthorisationOrderMade := True
        warrantExecutionSuspensionOrderMade := True
        warrantIssued := True
        warrantIdentity := some 20
        warrantInPrescribedForm := True
        section7TermsComplied := False
        warrantExecutionSuspended := False }
    statusFacts :=
      { protectionOrderIdentity := 10
        warrantIdentity := 20
        warrantIssued := True
        protectionOrderSetAside := False
        warrantExecuted := False
        warrantCancelledAfterExecution := False
        warrantRemainsInForce := True } }

private def s8RelatedPersonEvidence : DVASection1RelatedPersonEvidence :=
  { complainantIdentity := 2
    relatedPersonIdentity := 4
    familyMemberOfComplainant := True
    memberOfComplainantHousehold := False
    closeRelationshipAssessment := none }

private def s8HarmSubjectRelatedPerson : DVASection8HarmSubjectFacts :=
  { complainantIdentity := 2
    subjectIdentity := 4
    role := .relatedPerson
    relatedPersonEvidence := some s8RelatedPersonEvidence }

private def s8HarmSubjectComplainant : DVASection8HarmSubjectFacts :=
  { complainantIdentity := 2
    subjectIdentity := 2
    role := .complainant
    relatedPersonEvidence := none }

private def s8DomesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 2
    respondentIdentity := 3
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s8HarmAssessment : DVASection8HarmAssessmentFacts :=
  { memberIdentity := 50
    complainantIdentity := 2
    respondentIdentity := 3
    domesticRelationshipEvidence := s8DomesticRelationshipEvidence
    allegedBreachIdentity := 70
    riskSubject := s8HarmSubjectRelatedPerson
    riskToSafetyHealthWellbeingOrPropertyDamageConsidered := True
    seriousnessOfAllegedBreachConsidered := True
    lengthOfTimeSinceAllegedBreachConsidered := True
    priorHarmSubject := s8HarmSubjectComplainant
    natureAndExtentOfPriorHarmInDomesticRelationshipConsidered := True }

private def s8BreachAffidavit : DVASection8BreachAffidavitFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 2
    respondentIdentity := 3
    affidavitIdentity := 75
    affidavitInPrescribedForm := True
    affidavitStatesRespondentContravenedProtectionOrderTerm := True
    contravenedTermKind := .prohibition
    contravenedTermIdentity := 70 }

private def s8WarrantHandover : DVASection8WarrantHandoverFacts :=
  { protectionOrderIdentity := 10
    warrantIdentity := 20
    warrantLifecycleFacts := s8WarrantLifecycle
    complainantIdentity := 2
    respondentIdentity := 3
    warrantHandedToSAPSMember := True
    memberIdentity := 50
    memberIsSAPSMember := True
    affidavitHandedToMember := True
    affidavitFacts := s8BreachAffidavit }

private def s8ClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 30
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s8Notice : DVASection8NoticeFacts :=
  { noticeIdentity := 80
    noticeIssued := True
    memberIdentity := 50
    respondentIdentity := 3
    respondentNameSpecified := True
    respondentResidentialAddressSpecified := True
    respondentWorkAddressSpecified := True
    respondentOccupationOrStatusSpecified := True
    respondentParticularsIdentifySameRespondent := True
    courtIdentity := 1
    courtFacts := s8BreachCourtFacts
    appearanceDateIdentity := some 100
    appearanceTimeIdentity := some 101
    chargeIsSection17_1_aOffence := True
    noticeIsWritten := True
    noticeInPrescribedForm := True
    noticeHandedImmediately := True
    certificateSignedByMember := True
    certificateMemberIdentity := 50
    certificateStatesOriginalHandedToRespondent := True
    certificateStatesImportExplainedToRespondent := True
    originalNoticeHandedToRespondent := True
    importExplainedToRespondent := True
    clerkIdentity := 30
    clerkFacts := s8ClerkFacts
    clerkCourtIdentity := 1
    duplicateRefersToNoticeIdentity := 80
    duplicateOriginalForwardedToClerkImmediately := True
    duplicateOriginalProducedInCourt := False
    duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent := False }

private def s8ChargeRights : DVASection8ComplainantChargeRightsFacts :=
  { memberIdentity := 50
    complainantIdentity := 2
    simultaneousChargeApplicable := True
    memberInformedComplainantOfSimultaneousChargeRight := True
    memberExplainedHowToLaySimultaneousCharge := True }

private def s8ArrestResponse : DVASection8BreachResponseFacts :=
  { handoverFacts := s8WarrantHandover
    harmAssessmentFacts := s8HarmAssessment
    reasonableGroundsToSuspectHarm := True
    insufficientGroundsForArrest := False
    immediateArrestOccurred := True
    arrestedRespondentIdentity := 3
    arrestIsForSection17_1_aOffence := True
    noticeFacts := { s8Notice with noticeIssued := False }
    chargeRightsFacts := s8ChargeRights }

private def s8NoticeResponse : DVASection8BreachResponseFacts :=
  { handoverFacts := s8WarrantHandover
    harmAssessmentFacts := s8HarmAssessment
    reasonableGroundsToSuspectHarm := False
    insufficientGroundsForArrest := True
    immediateArrestOccurred := False
    arrestedRespondentIdentity := 0
    arrestIsForSection17_1_aOffence := False
    noticeFacts := s8Notice
    chargeRightsFacts := s8ChargeRights }

example : DVASection8BreachResponseCompliant s8ArrestResponse := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]

example : DVASection8BreachResponseCompliant s8NoticeResponse := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with immediateArrestOccurred := False } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8NoticeResponse with
      noticeFacts :=
        { s8Notice with
          duplicateOriginalProducedInCourt := True
          duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8NoticeResponse with
      chargeRightsFacts :=
        { s8ChargeRights with
          memberExplainedHowToLaySimultaneousCharge := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]


example : DVASection8NoticeCompliant
    { s8Notice with
      duplicateOriginalProducedInCourt := True
      duplicateOriginalProductionIsPrimaFacieProofOriginalHandedToRespondent := True } := by
  simp [DVASection8NoticeCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    DVASection1ClerkOfCourtQualifies,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts]


example : ¬ DVASection8NoticeCompliant
    { s8Notice with respondentParticularsIdentifySameRespondent := False } := by
  simp [DVASection8NoticeCompliant,s8Notice]



example : ¬ DVASection8BreachResponseCompliant
    { s8NoticeResponse with
      noticeFacts := { s8Notice with noticeIssued := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8NoticeResponse with
      noticeFacts :=
        { s8Notice with duplicateOriginalForwardedToClerkImmediately := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]


example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with
      harmAssessmentFacts :=
        { s8HarmAssessment with
          riskToSafetyHealthWellbeingOrPropertyDamageConsidered := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with
      harmAssessmentFacts :=
        { s8HarmAssessment with seriousnessOfAllegedBreachConsidered := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with
      harmAssessmentFacts :=
        { s8HarmAssessment with lengthOfTimeSinceAllegedBreachConsidered := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]

example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with
      harmAssessmentFacts :=
        { s8HarmAssessment with
          natureAndExtentOfPriorHarmInDomesticRelationshipConsidered := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,s8ChargeRights]


example : DVASection8BreachResponseCompliant
    { s8NoticeResponse with
      chargeRightsFacts :=
        { s8ChargeRights with
          simultaneousChargeApplicable := False
          memberInformedComplainantOfSimultaneousChargeRight := False
          memberExplainedHowToLaySimultaneousCharge := False } } := by
  simp [DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,
    DVASection8NoticeCompliant,
    DVASection8ComplainantChargeRightsCompliant,
    DVASection1RelatedPersonEstablished,
    DVASection1ClerkOfCourtQualifies,
    s8NoticeResponse,s8WarrantHandover,s8BreachAffidavit,
    s8HarmAssessment,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence,
    s8Notice,s8BreachCourtFacts,s8ClerkFacts,s8ChargeRights]

/-!
# DVA section 1 "member of SAPS" — section 8(4)–(6) operative consumer link

When the complainant hands the warrant to a police-service member under
s 8(4)(a), the member must satisfy the DVA's section 1 definition. The same
member identity is already carried through the s 8(5) harm assessment,
conditional notice and s 8(6) complainant-charge-rights explanation. This
bridge binds that operative actor to the DVA definition without importing
the referenced Police Service Act's membership rules.
-/

structure DVASection8BreachResponseMemberDefinitionLinkFacts where
  responseFacts : DVASection8BreachResponseFacts
  memberFacts : DVASection1MemberOfSAPSFact

def DVASection8BreachResponseMemberDefinitionLinked
    (f : DVASection8BreachResponseMemberDefinitionLinkFacts) : Prop :=
  DVASection8BreachResponseCompliant f.responseFacts ∧
  (f.responseFacts.handoverFacts.warrantHandedToSAPSMember →
    (f.memberFacts.personIdentity =
        f.responseFacts.handoverFacts.memberIdentity ∧
      DVASection1MemberOfSAPSQualifies f.memberFacts ∧
      f.responseFacts.handoverFacts.memberIsSAPSMember =
        DVASection1MemberOfSAPSQualifies f.memberFacts))

theorem dva_s8_4_a_handover_member_is_DVA_defined_member
    (f : DVASection8BreachResponseMemberDefinitionLinkFacts)
    (h : DVASection8BreachResponseMemberDefinitionLinked f)
    (hHanded : f.responseFacts.handoverFacts.warrantHandedToSAPSMember) :
    f.memberFacts.personIdentity =
        f.responseFacts.handoverFacts.memberIdentity ∧
    DVASection1MemberOfSAPSQualifies f.memberFacts ∧
    f.responseFacts.handoverFacts.memberIsSAPSMember :=
  by
    rcases h.2 hHanded with ⟨hIdentity,hQualified,hMemberEquality⟩
    exact ⟨hIdentity,hQualified,by rw [hMemberEquality]; exact hQualified⟩

theorem dva_s8_5_6_same_member_identity_flows_through_response
    (f : DVASection8BreachResponseMemberDefinitionLinkFacts)
    (h : DVASection8BreachResponseMemberDefinitionLinked f)
    (hHanded : f.responseFacts.handoverFacts.warrantHandedToSAPSMember) :
    f.responseFacts.harmAssessmentFacts.memberIdentity =
        f.memberFacts.personIdentity ∧
    f.responseFacts.chargeRightsFacts.memberIdentity =
        f.memberFacts.personIdentity ∧
    (f.responseFacts.insufficientGroundsForArrest →
      f.responseFacts.noticeFacts.memberIdentity =
        f.memberFacts.personIdentity) := by
  have hResponse := h.1 hHanded
  rcases hResponse with
    ⟨_,_,hHarmMember,_,_,_,_,_,hNotice,hChargeMember,_,_⟩
  have hMember := (h.2 hHanded).1
  exact ⟨hHarmMember.trans hMember.symm,
    hChargeMember.trans hMember.symm,
    fun hInsufficient =>
      (hNotice hInsufficient).2.2.1.trans hMember.symm⟩

private def s8BreachResponseMemberLinkFixture :
    DVASection8BreachResponseMemberDefinitionLinkFacts :=
  { responseFacts := s8ArrestResponse
    memberFacts := {
      personIdentity := 50
      qualifiesAsMemberUnderReferencedDefinition := True } }

example : DVASection8BreachResponseMemberDefinitionLinked
    s8BreachResponseMemberLinkFixture := by
  simp [DVASection8BreachResponseMemberDefinitionLinked,
    DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1MemberOfSAPSQualifies,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8BreachResponseMemberLinkFixture,s8ArrestResponse,
    s8WarrantHandover,s8BreachAffidavit,s8WarrantLifecycle,
    s8BreachCourtFacts,s8HarmAssessment,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ChargeRights,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence]

example : ¬ DVASection8BreachResponseMemberDefinitionLinked
    { s8BreachResponseMemberLinkFixture with
      memberFacts := {
        personIdentity := 51
        qualifiesAsMemberUnderReferencedDefinition := True } } := by
  simp [DVASection8BreachResponseMemberDefinitionLinked,
    DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1MemberOfSAPSQualifies,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8BreachResponseMemberLinkFixture,s8ArrestResponse,
    s8WarrantHandover,s8BreachAffidavit,s8WarrantLifecycle,
    s8BreachCourtFacts,s8HarmAssessment,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ChargeRights,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence]

example : ¬ DVASection8BreachResponseMemberDefinitionLinked
    { s8BreachResponseMemberLinkFixture with
      memberFacts := {
        personIdentity := 50
        qualifiesAsMemberUnderReferencedDefinition := False } } := by
  simp [DVASection8BreachResponseMemberDefinitionLinked,
    DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1MemberOfSAPSQualifies,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8BreachResponseMemberLinkFixture,s8ArrestResponse,
    s8WarrantHandover,s8BreachAffidavit,s8WarrantLifecycle,
    s8BreachCourtFacts,s8HarmAssessment,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ChargeRights,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence]

example : DVASection8BreachResponseMemberDefinitionLinked
    { responseFacts := { s8ArrestResponse with
        handoverFacts := { s8WarrantHandover with
          warrantHandedToSAPSMember := False } }
      memberFacts := {
        personIdentity := 999
        qualifiesAsMemberUnderReferencedDefinition := False } } := by
  simp [DVASection8BreachResponseMemberDefinitionLinked,
    DVASection8BreachResponseCompliant,
    DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1MemberOfSAPSQualifies,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8ArrestResponse,s8WarrantHandover,s8BreachAffidavit,
    s8WarrantLifecycle,s8BreachCourtFacts,s8HarmAssessment,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,DVASection8HarmSubjectQualifies,
    DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,
    s8ChargeRights,s8HarmSubjectRelatedPerson,
    s8HarmSubjectComplainant,s8RelatedPersonEvidence]

example : ¬ DVASection8HarmAssessmentComplete
    { s8HarmAssessment with respondentIdentity := 99 } := by
  simp [DVASection8HarmAssessmentComplete,DVASection8HarmSubjectQualifies,
    DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s8HarmAssessment,s8DomesticRelationshipEvidence,
    s8HarmSubjectRelatedPerson,s8HarmSubjectComplainant,s8RelatedPersonEvidence]

example : ¬ DVASection8BreachResponseCompliant
    { s8ArrestResponse with
      harmAssessmentFacts :=
        { s8HarmAssessment with respondentIdentity := 99 } } := by
  simp [DVASection8BreachResponseCompliant,DVASection8WarrantHandoverCompliant,
    DVASection8WarrantLifecycleCompliant,DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,s8WarrantLifecycle,s8BreachCourtFacts,
    DVASection8HarmAssessmentComplete,DVASection1DomesticRelationshipEstablished,s8DomesticRelationshipEvidence,
    DVASection8HarmSubjectQualifies,DVASection1RelatedPersonEstablished,
    DVASection8ComplainantChargeRightsCompliant,s8ArrestResponse,
    s8WarrantHandover,s8BreachAffidavit,s8HarmAssessment,
    s8HarmSubjectRelatedPerson,s8HarmSubjectComplainant,
    s8RelatedPersonEvidence,s8DomesticRelationshipEvidence,s8ChargeRights]

end DomesticViolenceAct
