import DVAActOnly.Court
import DVAActOnly.ProtectionOrder
import DVAActOnly.ClerkOfCourt
import DVAActOnly.RespondentDomesticViolenceEvidenceLink
import DVAActOnly.IntegratedElectronicRepository
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA sections 5 and 6: interim and final protection order thresholds

These links consume the DVA section 1 respondent and domestic-violence
definitions. They do not import the content of any external statute named in
the Act, nor prescribed forms or procedural instruments.
-/

structure DVASection5ApplicationConsiderationFacts where
  applicationReceived : Prop
  courtFacts : DVASection1CourtFacts
  consideringCourtIdentity : Nat
  courtConsideredAsSoonAsReasonablyPossible : Prop

def DVASection5ApplicationConsiderationDutySatisfied
    (f : DVASection5ApplicationConsiderationFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  f.consideringCourtIdentity = f.courtFacts.courtIdentity ∧
  (f.applicationReceived →
    f.courtConsideredAsSoonAsReasonablyPossible)

theorem dva_s5_1_consideration_requires_same_qualified_DVA_court
    (f : DVASection5ApplicationConsiderationFacts)
    (h : DVASection5ApplicationConsiderationDutySatisfied f) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.consideringCourtIdentity = f.courtFacts.courtIdentity :=
  ⟨h.1,h.2.1⟩


theorem dva_s5_1_rejects_different_considering_court_identity
    (f : DVASection5ApplicationConsiderationFacts)
    (hMismatch : f.consideringCourtIdentity ≠ f.courtFacts.courtIdentity) :
    ¬ DVASection5ApplicationConsiderationDutySatisfied f := by
  intro h
  exact hMismatch
    (dva_s5_1_consideration_requires_same_qualified_DVA_court f h).2

example : DVASection5ApplicationConsiderationDutySatisfied
    { applicationReceived := True
      courtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      consideringCourtIdentity := 1
      courtConsideredAsSoonAsReasonablyPossible := True } := by
  simp [DVASection5ApplicationConsiderationDutySatisfied,DVASection1CourtQualifies]

example : ¬ DVASection5ApplicationConsiderationDutySatisfied
    { applicationReceived := True
      courtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      consideringCourtIdentity := 1
      courtConsideredAsSoonAsReasonablyPossible := False } := by
  simp [DVASection5ApplicationConsiderationDutySatisfied,DVASection1CourtQualifies]

structure DVASection5InterimProtectionOrderFacts where
  applicationSubmittedUnderSection4_1_b : Prop
  applicationComplainantIdentity : Nat
  applicationRespondentIdentity : Nat
  respondentNoticeGiven : Prop
  respondentDomesticViolenceEvidenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts
  courtSatisfiedPrimaFacieEvidenceOfDomesticViolence : Prop
  complainantSufferingOrMaySufferHarmAsResult : Prop
  issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm : Prop
  applicationCourtFacts : DVASection1CourtFacts
  applicationCourtIdentity : Nat
  interimProtectionOrderIssued : Prop
  /-- Identity of the s 5(2) interim protection order. -/
  interimOrderIdentity : Nat := 0
  /-- Whether the issued interim order uses the prescribed form. -/
  interimProtectionOrderInPrescribedForm : Prop := False

def DVASection5InterimProtectionOrderDutyApplies
    (f : DVASection5InterimProtectionOrderFacts) : Prop :=
  f.applicationSubmittedUnderSection4_1_b ∧
  f.applicationComplainantIdentity =
    DVASection1ComplainantPersonIdentity f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
  f.applicationRespondentIdentity =
    f.respondentDomesticViolenceEvidenceLink.respondentFacts.respondentIdentity ∧
  DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    f.respondentDomesticViolenceEvidenceLink ∧
  f.courtSatisfiedPrimaFacieEvidenceOfDomesticViolence ∧
  f.complainantSufferingOrMaySufferHarmAsResult ∧
  f.issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm ∧
  DVASection1CourtQualifies f.applicationCourtFacts ∧
  f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity

def DVASection5InterimProtectionOrderCompliant
    (f : DVASection5InterimProtectionOrderFacts) : Prop :=
  DVASection5InterimProtectionOrderDutyApplies f →
    (f.interimProtectionOrderIssued ∧
      f.interimProtectionOrderInPrescribedForm ∧
      0 < f.interimOrderIdentity)


def DVASection5InterimOrderIssuanceCompliant
    (f : DVASection5InterimProtectionOrderFacts) : Prop :=
  DVASection5InterimProtectionOrderDutyApplies f ∧
  f.interimProtectionOrderIssued ∧
  f.interimProtectionOrderInPrescribedForm ∧
  0 < f.interimOrderIdentity

theorem dva_s5_2_issuance_compliance_requires_form_and_positive_order_identity
    (f : DVASection5InterimProtectionOrderFacts)
    (h : DVASection5InterimOrderIssuanceCompliant f) :
    f.interimProtectionOrderIssued ∧
      f.interimProtectionOrderInPrescribedForm ∧
      0 < f.interimOrderIdentity :=
  ⟨h.2.1,h.2.2.1,h.2.2.2⟩

theorem dva_s5_2_rejects_zero_interim_order_identity
    (f : DVASection5InterimProtectionOrderFacts)
    (hZero : f.interimOrderIdentity = 0) :
    ¬ DVASection5InterimOrderIssuanceCompliant f := by
  intro h
  have hPositive :=
    (dva_s5_2_issuance_compliance_requires_form_and_positive_order_identity f h).2.2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_2_interim_order_binds_defined_complainant_and_application
    (f : DVASection5InterimProtectionOrderFacts)
    (h : DVASection5InterimProtectionOrderDutyApplies f) :
    DVASection1ComplainantQualifies
      f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
    f.applicationComplainantIdentity =
      DVASection1ComplainantPersonIdentity
        f.respondentDomesticViolenceEvidenceLink.complainantEvidence :=
  ⟨(dva_s1_respondent_typed_link_requires_DVA_complainant_definition
      f.respondentDomesticViolenceEvidenceLink h.2.2.2.1).1,
    h.2.1⟩

theorem dva_s5_2_interim_order_duty_requires_DVA_respondent_and_domestic_violence
    (f : DVASection5InterimProtectionOrderFacts)
    (h : DVASection5InterimProtectionOrderDutyApplies f) :
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
      f.respondentDomesticViolenceEvidenceLink :=
  h.2.2.2.1

theorem dva_s5_2_interim_order_duty_requires_harm_and_immediate_necessity
    (f : DVASection5InterimProtectionOrderFacts)
    (h : DVASection5InterimProtectionOrderDutyApplies f) :
    f.complainantSufferingOrMaySufferHarmAsResult ∧
    f.issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm :=
  ⟨h.2.2.2.2.2.1,h.2.2.2.2.2.2.1⟩

theorem dva_s5_2_interim_order_requires_same_qualified_DVA_court
    (f : DVASection5InterimProtectionOrderFacts)
    (h : DVASection5InterimProtectionOrderDutyApplies f) :
    DVASection1CourtQualifies f.applicationCourtFacts ∧
      f.applicationCourtIdentity = f.applicationCourtFacts.courtIdentity :=
  ⟨h.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2⟩


theorem dva_s5_2_rejects_nonqualifying_DVA_court
    (f : DVASection5InterimProtectionOrderFacts)
    (hNotCourt : ¬ DVASection1CourtQualifies f.applicationCourtFacts) :
    ¬ DVASection5InterimProtectionOrderDutyApplies f := by
  intro h
  exact hNotCourt (dva_s5_2_interim_order_requires_same_qualified_DVA_court f h).1


theorem dva_s5_2_rejects_application_decision_court_identity_mismatch
    (f : DVASection5InterimProtectionOrderFacts)
    (hMismatch : f.applicationCourtIdentity ≠ f.applicationCourtFacts.courtIdentity) :
    ¬ DVASection5InterimProtectionOrderDutyApplies f := by
  intro h
  exact hMismatch
    (dva_s5_2_interim_order_requires_same_qualified_DVA_court f h).2

theorem dva_s5_2_compliance_issues_order_when_duty_applies
    (f : DVASection5InterimProtectionOrderFacts)
    (hDuty : DVASection5InterimProtectionOrderDutyApplies f)
    (hCompliant : DVASection5InterimProtectionOrderCompliant f) :
    f.interimProtectionOrderIssued ∧
      f.interimProtectionOrderInPrescribedForm ∧
      0 < f.interimOrderIdentity :=
  hCompliant hDuty

/-!
# DVA section 5(6): interim protection order effect upon service

An interim protection order takes effect when the respondent is served with
notice of its existence and content. The model binds issuance, the order
served, and the respondent served, and makes effectiveness equivalent to
issuance plus service of both existence and content on the respondent. The
effective date is the service date.
-/

structure DVASection5InterimOrderEffectFacts where
  orderFacts : DVASection5InterimProtectionOrderFacts
  orderIdentity : Nat
  issuedOrderIdentity : Nat
  servedOrderIdentity : Nat
  servedRespondentIdentity : Nat
  orderIssued : Prop
  noticeOfExistenceAndContentServedOnRespondent : Prop
  serviceDateYYYYMMDD : Nat
  effectiveDateYYYYMMDD : Nat
  orderEffective : Prop

def DVASection5InterimOrderEffectQualifies
    (f : DVASection5InterimOrderEffectFacts) : Prop :=
  (DVASection5InterimOrderIssuanceCompliant f.orderFacts ∧
    f.orderFacts.interimOrderIdentity = f.orderIdentity) ∧
  f.orderFacts.interimProtectionOrderIssued ∧
  f.orderIssued ∧
  f.issuedOrderIdentity = f.orderIdentity ∧
  f.servedOrderIdentity = f.orderIdentity ∧
  f.servedRespondentIdentity =
    f.orderFacts.applicationRespondentIdentity ∧
  (f.orderEffective ↔
    (f.orderIssued ∧
      f.noticeOfExistenceAndContentServedOnRespondent ∧
      f.effectiveDateYYYYMMDD = f.serviceDateYYYYMMDD))


theorem dva_s5_6_effect_uses_same_compliant_s5_2_order_identity
    (f : DVASection5InterimOrderEffectFacts)
    (h : DVASection5InterimOrderEffectQualifies f) :
    f.orderFacts.interimOrderIdentity = f.orderIdentity ∧
      f.orderFacts.interimProtectionOrderInPrescribedForm ∧
      0 < f.orderFacts.interimOrderIdentity := by
  have hIssuance :=
    dva_s5_2_issuance_compliance_requires_form_and_positive_order_identity
      f.orderFacts h.1.1
  exact ⟨h.1.2,hIssuance.2.1,hIssuance.2.2⟩


theorem dva_s5_6_effect_rejects_different_s5_2_order_identity
    (f : DVASection5InterimOrderEffectFacts)
    (hMismatch : f.orderFacts.interimOrderIdentity ≠ f.orderIdentity) :
    ¬ DVASection5InterimOrderEffectQualifies f := by
  intro h
  exact hMismatch h.1.2

theorem dva_s5_6_effective_order_is_same_issued_order_and_respondent
    (f : DVASection5InterimOrderEffectFacts)
    (h : DVASection5InterimOrderEffectQualifies f) :
    f.issuedOrderIdentity = f.orderIdentity ∧
    f.servedOrderIdentity = f.orderIdentity ∧
    f.servedRespondentIdentity =
      f.orderFacts.applicationRespondentIdentity :=
  ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1⟩

theorem dva_s5_6_order_effect_requires_service_of_existence_and_content
    (f : DVASection5InterimOrderEffectFacts)
    (h : DVASection5InterimOrderEffectQualifies f)
    (hEffective : f.orderEffective) :
    f.noticeOfExistenceAndContentServedOnRespondent ∧
    f.effectiveDateYYYYMMDD = f.serviceDateYYYYMMDD := by
  exact (h.2.2.2.2.2.2.mp hEffective).2

theorem dva_s5_6_unserved_interim_order_is_not_effective
    (f : DVASection5InterimOrderEffectFacts)
    (h : DVASection5InterimOrderEffectQualifies f)
    (hNotServed :
      ¬ f.noticeOfExistenceAndContentServedOnRespondent) :
    ¬ f.orderEffective := by
  intro hEffective
  exact hNotServed
    (dva_s5_6_order_effect_requires_service_of_existence_and_content
      f h hEffective).1

inductive DVASection6FinalProtectionOrderRoute
  | respondentAbsentAfterSection5_3
  | respondentAbsentAfterSection5_4
  | respondentAppearsAndOpposes
  deriving DecidableEq, Repr

structure DVASection6FinalProtectionOrderFacts where
  route : DVASection6FinalProtectionOrderRoute
  applicationComplainantIdentity : Nat
  applicationRespondentIdentity : Nat
  /-- Court that issues this final protection order. -/
  courtIdentity : Nat := 0
  respondentDomesticViolenceEvidenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts
  properServiceEffected : Prop
  applicationContainsPrimaFacieEvidenceOfDomesticViolence : Prop
  previousEvidenceUnderSection5_1Considered : Prop
  furtherAffidavitsOrOralEvidenceAsDirectedConsidered : Prop
  furtherEvidenceDirected : Prop
  furtherEvidenceAdduced : Prop
  hearingCompleted : Prop
  courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred : Prop
  finalProtectionOrderIssued : Prop
  /-- Identity of the s 6 final protection order. -/
  finalOrderIdentity : Nat := 0
  /-- Sections 6(1), 6(1A) and 6(4) require the prescribed order form. -/
  finalProtectionOrderInPrescribedForm : Prop

def DVASection6FinalProtectionOrderDutyApplies
    (f : DVASection6FinalProtectionOrderFacts) : Prop :=
  f.applicationComplainantIdentity =
    DVASection1ComplainantPersonIdentity f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
  f.applicationRespondentIdentity =
    f.respondentDomesticViolenceEvidenceLink.respondentFacts.respondentIdentity ∧
  DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    f.respondentDomesticViolenceEvidenceLink ∧
  match f.route with
  | .respondentAbsentAfterSection5_3 =>
      f.properServiceEffected ∧
      f.applicationContainsPrimaFacieEvidenceOfDomesticViolence
  | .respondentAbsentAfterSection5_4 =>
      f.properServiceEffected ∧
      f.previousEvidenceUnderSection5_1Considered ∧
      (f.furtherEvidenceAdduced →
        (f.furtherEvidenceDirected ∧
          f.furtherAffidavitsOrOralEvidenceAsDirectedConsidered)) ∧
      f.hearingCompleted ∧
      f.courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred
  | .respondentAppearsAndOpposes =>
      f.previousEvidenceUnderSection5_1Considered ∧
      (f.furtherEvidenceAdduced →
        (f.furtherEvidenceDirected ∧
          f.furtherAffidavitsOrOralEvidenceAsDirectedConsidered)) ∧
      f.hearingCompleted ∧
      f.courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred

def DVASection6FinalProtectionOrderCompliant
    (f : DVASection6FinalProtectionOrderFacts) : Prop :=
  DVASection6FinalProtectionOrderDutyApplies f →
    f.finalProtectionOrderIssued ∧ f.finalProtectionOrderInPrescribedForm

theorem dva_s6_final_order_binds_defined_complainant_and_application
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f) :
    DVASection1ComplainantQualifies
      f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
    f.applicationComplainantIdentity =
      DVASection1ComplainantPersonIdentity
        f.respondentDomesticViolenceEvidenceLink.complainantEvidence :=
  ⟨(dva_s1_respondent_typed_link_requires_DVA_complainant_definition
      f.respondentDomesticViolenceEvidenceLink h.2.2.1).1,
    h.1⟩

theorem dva_s6_final_order_duty_requires_same_DVA_respondent_and_domestic_violence
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f) :
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
      f.respondentDomesticViolenceEvidenceLink :=
  h.2.2.1

theorem dva_s6_1_a_absent_respondent_route_requires_proper_service_and_prima_facie_evidence
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAbsentAfterSection5_3) :
    f.properServiceEffected ∧
      f.applicationContainsPrimaFacieEvidenceOfDomesticViolence := by
  simpa [DVASection6FinalProtectionOrderDutyApplies,hRoute] using h.2.2.2

theorem dva_s6_1A_absent_respondent_route_requires_hearing
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAbsentAfterSection5_4) :
    f.hearingCompleted := by
  simp [DVASection6FinalProtectionOrderDutyApplies, hRoute] at h
  rcases h with ⟨_, _, _, _, _, _, hHearing, _⟩
  exact hHearing

theorem dva_s6_1A_rejects_absent_respondent_route_without_hearing
    (f : DVASection6FinalProtectionOrderFacts)
    (hRoute : f.route = .respondentAbsentAfterSection5_4)
    (hNoHearing : ¬ f.hearingCompleted) :
    ¬ DVASection6FinalProtectionOrderDutyApplies f := by
  intro hDuty
  exact hNoHearing
    (dva_s6_1A_absent_respondent_route_requires_hearing f hDuty hRoute)

theorem dva_s6_1_a_absent_respondent_after_section5_4_requires_balance_of_probabilities
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAbsentAfterSection5_4) :
    f.courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := by
  simp [DVASection6FinalProtectionOrderDutyApplies,hRoute] at h
  rcases h with ⟨_, _, _, _, _, _, _, hBalance⟩
  exact hBalance

theorem dva_s6_4_hearing_route_requires_balance_of_probabilities
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAppearsAndOpposes) :
    f.courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := by
  simp [DVASection6FinalProtectionOrderDutyApplies,hRoute] at h
  exact h.2.2.2.2.2.2

theorem dva_s6_1A_further_evidence_if_adduced_requires_direction_and_consideration
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAbsentAfterSection5_4)
    (hAdduced : f.furtherEvidenceAdduced) :
    f.furtherEvidenceDirected ∧
      f.furtherAffidavitsOrOralEvidenceAsDirectedConsidered := by
  simp [DVASection6FinalProtectionOrderDutyApplies, hRoute] at h
  rcases h with ⟨_, _, _, _, _, hConditionalEvidence, _, _⟩
  exact hConditionalEvidence hAdduced

theorem dva_s6_2_further_evidence_if_adduced_requires_direction_and_consideration
    (f : DVASection6FinalProtectionOrderFacts)
    (h : DVASection6FinalProtectionOrderDutyApplies f)
    (hRoute : f.route = .respondentAppearsAndOpposes)
    (hAdduced : f.furtherEvidenceAdduced) :
    f.furtherEvidenceDirected ∧
      f.furtherAffidavitsOrOralEvidenceAsDirectedConsidered := by
  simp [DVASection6FinalProtectionOrderDutyApplies, hRoute] at h
  rcases h with ⟨_, _, _, _, hConditionalEvidence, _, _⟩
  exact hConditionalEvidence hAdduced

theorem dva_s6_compliance_issues_final_order_when_duty_applies
    (f : DVASection6FinalProtectionOrderFacts)
    (hDuty : DVASection6FinalProtectionOrderDutyApplies f)
    (hCompliant : DVASection6FinalProtectionOrderCompliant f) :
    f.finalProtectionOrderIssued :=
  (hCompliant hDuty).1

theorem dva_s6_compliance_requires_prescribed_form
    (f : DVASection6FinalProtectionOrderFacts)
    (hDuty : DVASection6FinalProtectionOrderDutyApplies f)
    (hCompliant : DVASection6FinalProtectionOrderCompliant f) :
    f.finalProtectionOrderIssued ∧ f.finalProtectionOrderInPrescribedForm :=
  hCompliant hDuty

theorem dva_s6_compliance_rejects_order_outside_prescribed_form
    (f : DVASection6FinalProtectionOrderFacts)
    (hDuty : DVASection6FinalProtectionOrderDutyApplies f)
    (hNotPrescribedForm : ¬ f.finalProtectionOrderInPrescribedForm) :
    ¬ DVASection6FinalProtectionOrderCompliant f := by
  intro hCompliant
  exact hNotPrescribedForm
    (dva_s6_compliance_requires_prescribed_form f hDuty hCompliant).2

inductive DVASection6Section5_3NoShowRoute
  | respondentAppearsComplainantAbsent
  | bothAbsent
  deriving DecidableEq, Repr

structure DVASection6Section5_3NoShowFacts where
  route : DVASection6Section5_3NoShowRoute
  interimProtectionOrderInForce : Prop
  interimProtectionOrderExtended : Prop
  returnDateExtended : Prop
  complainantNotifiedOfExtendedDate : Prop
  respondentNotifiedOfExtendedDate : Prop
  notificationInPrescribedFormAndManner : Prop

def DVASection6Section5_3NoShowDutySatisfied
    (f : DVASection6Section5_3NoShowFacts) : Prop :=
  f.interimProtectionOrderInForce ∧
  f.interimProtectionOrderExtended ∧
  f.returnDateExtended ∧
  f.complainantNotifiedOfExtendedDate ∧
  (match f.route with
   | .respondentAppearsComplainantAbsent => True
   | .bothAbsent => f.respondentNotifiedOfExtendedDate) ∧
  f.notificationInPrescribedFormAndManner

theorem dva_s6_2_a_both_absent_requires_respondent_notification
    (f : DVASection6Section5_3NoShowFacts)
    (h : DVASection6Section5_3NoShowDutySatisfied f)
    (hRoute : f.route = .bothAbsent) :
    f.respondentNotifiedOfExtendedDate := by
  simpa [DVASection6Section5_3NoShowDutySatisfied,hRoute] using h.2.2.2.2.1

structure DVASection6ExtendedDateDischargeFacts where
  complainantAbsentOnExtendedDate : Prop
  courtDischargesInterimProtectionOrder : Prop

def DVASection6ExtendedDateDischargePermitted
    (f : DVASection6ExtendedDateDischargeFacts) : Prop :=
  f.complainantAbsentOnExtendedDate ∧
  f.courtDischargesInterimProtectionOrder

inductive DVASection6Section5_4NoShowRoute
  | respondentAppearsComplainantAbsent
  | bothAbsent
  deriving DecidableEq, Repr

inductive DVASection6Section5_4NoShowDecision
  | setNewReturnDateForOralEvidence
  | dischargeMatter
  deriving DecidableEq, Repr

structure DVASection6Section5_4NoShowFacts where
  route : DVASection6Section5_4NoShowRoute
  previousSection5_1EvidenceConsidered : Prop
  decision : DVASection6Section5_4NoShowDecision
  newReturnDateSet : Prop
  oralEvidenceHearingSet : Prop
  matterDischarged : Prop
  complainantNotifiedOfExtendedDate : Prop
  respondentNotifiedOfExtendedDate : Prop
  notificationInPrescribedFormAndManner : Prop

def DVASection6Section5_4NoShowRouteQualifies
    (f : DVASection6Section5_4NoShowFacts) : Prop :=
  f.previousSection5_1EvidenceConsidered ∧
  match f.decision with
  | .setNewReturnDateForOralEvidence =>
      f.newReturnDateSet ∧
      f.oralEvidenceHearingSet ∧
      f.complainantNotifiedOfExtendedDate ∧
      f.respondentNotifiedOfExtendedDate ∧
      f.notificationInPrescribedFormAndManner
  | .dischargeMatter => f.matterDischarged

/-- U-299 preserves two candidate constructions of the phrase
"a witness who is in a domestic relationship with the respondent":
the section 1 defined-term reading, or an ordinary relational reading.
Neither is declared settled law. -/
inductive DVASection6DomesticRelationshipWitnessInterpretation
  | section1DefinedTerm
  | ordinaryRelationalMeaning
  deriving DecidableEq, Repr

def dvaSection6DomesticRelationshipWitnessInterpretations :
    List DVASection6DomesticRelationshipWitnessInterpretation :=
  [ .section1DefinedTerm, .ordinaryRelationalMeaning ]

/-- Ordinary-meaning witness evidence is kept opaque, but its witness and
respondent identities are explicit and must join the s 6 proceeding. -/
structure DVASection6OrdinaryDomesticRelationshipWitnessEvidence where
  witnessIdentity : Nat
  respondentIdentity : Nat
  relationshipEstablished : Prop

theorem dva_s6_3_b_witness_interpretations_are_two :
    dvaSection6DomesticRelationshipWitnessInterpretations.length = 2 := by decide

theorem dva_s6_3_b_witness_interpretations_are_nodup :
    dvaSection6DomesticRelationshipWitnessInterpretations.Nodup := by decide

inductive DVASection6CrossExaminationRestrictionInitiator
  | courtOwnAccord
  | complainantRequest
  | domesticRelationshipWitnessRequest
      (witnessRelationshipFacts : DVASection1DomesticRelationshipEvidence)
  | ordinaryDomesticRelationshipWitnessRequest
      (witnessFacts : DVASection6OrdinaryDomesticRelationshipWitnessEvidence)

inductive DVASection6FinalOrderServiceActor
  | clerkOfCourt
  | sheriff
  | peaceOfficerIdentifiedByCourt
  deriving DecidableEq, Repr

/-- Section 6(5) permits each recipient-specific service act to be
effected by an authorised actor. This record lets the complainant-side
service use its own actor evidence; absence of an override retains the
single-actor arrangement for compatibility and for the same-actor reading. -/
structure DVASection6ComplainantServiceActorEvidence where
  route : DVASection6FinalOrderServiceActor
  actorIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts
  sheriffFacts : Option DVASection1SheriffQualificationFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts
  identifiedByCourt : Prop
  identifyingCourtIdentity : Nat := 0

def DVASection6ComplainantServiceActorEvidenceQualifies
    (f : DVASection6ComplainantServiceActorEvidence)
    (serviceCourtIdentity : Nat) : Prop :=
  match f.route with
  | .clerkOfCourt =>
      ∃ clerkFacts,
        f.clerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.actorIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts
  | .sheriff =>
      f.clerkFacts = none ∧
      ∃ sheriffFacts,
        f.sheriffFacts = some sheriffFacts ∧
        sheriffFacts.personIdentity = f.actorIdentity ∧
        DVASection1SheriffQualifies sheriffFacts
  | .peaceOfficerIdentifiedByCourt =>
      f.clerkFacts = none ∧
      f.identifiedByCourt ∧
      f.identifyingCourtIdentity = serviceCourtIdentity ∧
      ∃ peaceOfficerFacts,
        f.peaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts

structure DVASection6FinalOrderServiceFacts where
  finalProtectionOrderIssued : Prop
  protectionOrderDefinitionLinkFacts : DVASection6ProtectionOrderDefinitionLinkFacts
  serviceActor : DVASection6FinalOrderServiceActor
  serviceActorIdentity : Nat
  serviceActorClerkFacts : Option DVASection1ClerkOfCourtFacts
  serviceActorSheriffFacts : Option DVASection1SheriffQualificationFacts
  serviceActorPeaceOfficerFacts : Option DVASection1PeaceOfficerFacts
  serviceActorIdentifiedByCourt : Prop
  /-- Court identity governing the s 6(5) service direction. -/
  courtIdentity : Nat := 0
  /-- Court that identified a peace officer for service. -/
  serviceActorIdentifyingCourtIdentity : Nat := 0
  /-- Optional actor for s 6(5)(b) service on the complainant.
      When absent, the respondent-side actor is also used for this service. -/
  complainantServiceActorOverride :
    Option DVASection6ComplainantServiceActorEvidence := none
  respondentIdentity : Nat
  complainantIdentity : Nat
  respondentServiceRecipientIdentity : Nat
  complainantServiceRecipientIdentity : Nat
  originalOrderServedOnRespondent : Prop
  originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible : Prop
  certifiedCopyServedOnComplainant : Prop
  originalWarrantServedOnComplainant : Prop
  serviceInPrescribedManner : Prop
  /-- Identity of the s 6(5) final-order service event. -/
  serviceEventIdentity : Nat := 0
  /-- Identity of the final order served. -/
  finalOrderIdentity : Nat := 0

def DVASection6FinalOrderServiceActorQualifies
    (f : DVASection6FinalOrderServiceFacts) : Prop :=
  match f.serviceActor with
  | .clerkOfCourt =>
      ∃ clerkFacts,
        f.serviceActorClerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.serviceActorIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts
  | .sheriff =>
      f.serviceActorClerkFacts = none ∧
      ∃ sheriffFacts,
        f.serviceActorSheriffFacts = some sheriffFacts ∧
        sheriffFacts.personIdentity = f.serviceActorIdentity ∧
        DVASection1SheriffQualifies sheriffFacts
  | .peaceOfficerIdentifiedByCourt =>
      f.serviceActorClerkFacts = none ∧
      f.serviceActorIdentifiedByCourt ∧
      f.serviceActorIdentifyingCourtIdentity = f.courtIdentity ∧
      ∃ peaceOfficerFacts,
        f.serviceActorPeaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.serviceActorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts

/-- If complainant-side service has its own actor record, that actor
must independently satisfy a DVA-defined authorised class and the
peace-officer same-court identification constraint. Otherwise the actor
used for respondent-side service is also used for complainant-side service. -/
def DVASection6ComplainantServiceActorQualifies
    (f : DVASection6FinalOrderServiceFacts) : Prop :=
  match f.complainantServiceActorOverride with
  | none => DVASection6FinalOrderServiceActorQualifies f
  | some actorEvidence =>
      DVASection6ComplainantServiceActorEvidenceQualifies
        actorEvidence f.courtIdentity

theorem dva_s6_5_sheriff_route_requires_same_DVA_defined_sheriff
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceActorQualifies f)
    (hRoute : f.serviceActor = .sheriff) :
    ∃ sheriffFacts,
      f.serviceActorSheriffFacts = some sheriffFacts ∧
        sheriffFacts.personIdentity = f.serviceActorIdentity ∧
        DVASection1SheriffQualifies sheriffFacts := by
  have h' :
      f.serviceActorClerkFacts = none ∧
        (∃ sheriffFacts,
          f.serviceActorSheriffFacts = some sheriffFacts ∧
          sheriffFacts.personIdentity = f.serviceActorIdentity ∧
          DVASection1SheriffQualifies sheriffFacts) := by
    simpa [DVASection6FinalOrderServiceActorQualifies,hRoute] using h
  exact h'.2

theorem dva_s6_5_peace_officer_route_requires_same_DVA_defined_peace_officer
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceActorQualifies f)
    (hRoute : f.serviceActor = .peaceOfficerIdentifiedByCourt) :
    f.serviceActorIdentifyingCourtIdentity = f.courtIdentity ∧
      ∃ peaceOfficerFacts,
        f.serviceActorPeaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.serviceActorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts := by
  have h' :
      f.serviceActorClerkFacts = none ∧
        f.serviceActorIdentifiedByCourt ∧
        f.serviceActorIdentifyingCourtIdentity = f.courtIdentity ∧
        (∃ peaceOfficerFacts,
          f.serviceActorPeaceOfficerFacts = some peaceOfficerFacts ∧
          peaceOfficerFacts.personIdentity = f.serviceActorIdentity ∧
          DVASection1PeaceOfficerQualifies peaceOfficerFacts) := by
    simpa [DVASection6FinalOrderServiceActorQualifies,hRoute] using h
  exact ⟨h'.2.2.1,h'.2.2.2⟩

theorem dva_s6_5_rejects_sheriff_identity_mismatch
    (f : DVASection6FinalOrderServiceFacts)
    (hRoute : f.serviceActor = .sheriff)
    (hWrong : ∀ sheriffFacts,
      f.serviceActorSheriffFacts = some sheriffFacts →
      sheriffFacts.personIdentity ≠ f.serviceActorIdentity) :
    ¬ DVASection6FinalOrderServiceActorQualifies f := by
  intro h
  rcases dva_s6_5_sheriff_route_requires_same_DVA_defined_sheriff f h hRoute with
    ⟨sheriffFacts,hSome,hIdentity,_⟩
  exact hWrong sheriffFacts hSome hIdentity

theorem dva_s6_5_rejects_peace_officer_identity_mismatch
    (f : DVASection6FinalOrderServiceFacts)
    (hRoute : f.serviceActor = .peaceOfficerIdentifiedByCourt)
    (hWrong : ∀ peaceOfficerFacts,
      f.serviceActorPeaceOfficerFacts = some peaceOfficerFacts →
      peaceOfficerFacts.personIdentity ≠ f.serviceActorIdentity) :
    ¬ DVASection6FinalOrderServiceActorQualifies f := by
  intro h
  rcases (dva_s6_5_peace_officer_route_requires_same_DVA_defined_peace_officer
    f h hRoute).2 with ⟨peaceOfficerFacts,hSome,hIdentity,_⟩
  exact hWrong peaceOfficerFacts hSome hIdentity


def DVASection6FinalOrderServiceDutySatisfied
    (f : DVASection6FinalOrderServiceFacts) : Prop :=
  f.finalProtectionOrderIssued →
    (DVASection6ProtectionOrderDefinitionLinked
        f.protectionOrderDefinitionLinkFacts ∧
      f.respondentServiceRecipientIdentity = f.respondentIdentity ∧
      f.complainantServiceRecipientIdentity = f.complainantIdentity ∧
      (DVASection6FinalOrderServiceActorQualifies f ∧
        DVASection6ComplainantServiceActorQualifies f) ∧
      f.originalOrderServedOnRespondent ∧
      f.originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible ∧
      f.certifiedCopyServedOnComplainant ∧
      f.originalWarrantServedOnComplainant ∧
      f.serviceInPrescribedManner)

theorem dva_s6_5_complainant_service_actor_override_is_qualified
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued)
    (actorEvidence : DVASection6ComplainantServiceActorEvidence)
    (hOverride : f.complainantServiceActorOverride = some actorEvidence) :
    DVASection6ComplainantServiceActorEvidenceQualifies
      actorEvidence f.courtIdentity := by
  have hActors := (h hIssued).2.2.2.1
  simpa [DVASection6ComplainantServiceActorQualifies,hOverride]
    using hActors.2

theorem dva_s6_5_complainant_side_peace_officer_is_identified_by_same_court
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued)
    (actorEvidence : DVASection6ComplainantServiceActorEvidence)
    (hOverride : f.complainantServiceActorOverride = some actorEvidence)
    (hRoute : actorEvidence.route = .peaceOfficerIdentifiedByCourt) :
    actorEvidence.identifyingCourtIdentity = f.courtIdentity := by
  have hQualified :=
    dva_s6_5_complainant_service_actor_override_is_qualified
      f h hIssued actorEvidence hOverride
  have hPeace :
      actorEvidence.clerkFacts = none ∧
        actorEvidence.identifiedByCourt ∧
        actorEvidence.identifyingCourtIdentity = f.courtIdentity ∧
        (∃ peaceOfficerFacts,
          actorEvidence.peaceOfficerFacts = some peaceOfficerFacts ∧
          peaceOfficerFacts.personIdentity = actorEvidence.actorIdentity ∧
          DVASection1PeaceOfficerQualifies peaceOfficerFacts) := by
    simpa [DVASection6ComplainantServiceActorEvidenceQualifies,hRoute]
      using hQualified
  exact hPeace.2.2.1

theorem dva_s6_5_final_order_service_requires_respondent_service_and_time
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    f.originalOrderServedOnRespondent ∧
      f.originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := by
  rcases h hIssued with ⟨_,_,_,_,hServed,hTime,_,_,_⟩
  exact ⟨hServed,hTime⟩

theorem dva_s6_5_final_order_service_binds_both_recipient_identities
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    f.respondentServiceRecipientIdentity = f.respondentIdentity ∧
      f.complainantServiceRecipientIdentity = f.complainantIdentity := by
  rcases h hIssued with ⟨_,hRespondent,hComplainant,_,_,_,_,_,_⟩
  exact ⟨hRespondent,hComplainant⟩

theorem dva_s6_5_service_actor_is_DVA_qualified_clerk_when_clerk_route
    (f : DVASection6FinalOrderServiceFacts)
    (h : DVASection6FinalOrderServiceDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued)
    (hClerk : f.serviceActor = .clerkOfCourt) :
    ∃ clerkFacts,
      f.serviceActorClerkFacts = some clerkFacts ∧
      clerkFacts.personIdentity = f.serviceActorIdentity ∧
      DVASection1ClerkOfCourtQualifies clerkFacts := by
  have hActor := (h hIssued).2.2.2.1.1
  simpa [DVASection6FinalOrderServiceActorQualifies,hClerk] using hActor

structure DVASection6PoliceForwardingFacts where
  finalProtectionOrderIssued : Prop
  complainantChosenPoliceStationIdentity : Nat
  forwardedToPoliceStationIdentity : Nat
  certifiedOrderAndWarrantForwardedByClerk : Prop
  /-- Identity of the clerk who performed the s 6(6)(a) forwarding. -/
  forwardingClerkIdentity : Nat := 0
  forwardedImmediately : Prop
  forwardingInPrescribedManner : Prop
  /-- Identity of the s 6(6)(a) forwarding event. -/
  forwardingEventIdentity : Nat := 0
  /-- Identity of the final order/warrant matter forwarded. -/
  finalOrderIdentity : Nat := 0

def DVASection6PoliceForwardingDutySatisfied
    (f : DVASection6PoliceForwardingFacts) : Prop :=
  f.finalProtectionOrderIssued →
    (0 < f.forwardingClerkIdentity ∧
      f.complainantChosenPoliceStationIdentity =
        f.forwardedToPoliceStationIdentity ∧
      f.certifiedOrderAndWarrantForwardedByClerk ∧
      f.forwardedImmediately ∧
      f.forwardingInPrescribedManner)

theorem dva_s6_6_a_forwarding_uses_complainant_chosen_police_station
    (f : DVASection6PoliceForwardingFacts)
    (h : DVASection6PoliceForwardingDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    f.complainantChosenPoliceStationIdentity =
      f.forwardedToPoliceStationIdentity :=
  (h hIssued).2.1


theorem dva_s6_6_a_forwarding_requires_positive_clerk_identity
    (f : DVASection6PoliceForwardingFacts)
    (h : DVASection6PoliceForwardingDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    0 < f.forwardingClerkIdentity :=
  (h hIssued).1

structure DVASection6RepositoryCaptureFacts where
  finalProtectionOrderIssued : Prop
  integratedRepositoryFacts : DVASection1IntegratedElectronicRepositoryFacts
  finalProtectionOrderCaptured : Prop
  section8_1_aWarrantCaptured : Prop
  returnOfServiceOriginalOrderOnRespondentCaptured : Prop
  returnOfServiceCopyAndWarrantOnComplainantCaptured : Prop

def DVASection6RepositoryCaptureDutySatisfied
    (f : DVASection6RepositoryCaptureFacts) : Prop :=
  f.finalProtectionOrderIssued →
    (DVASection1IntegratedElectronicRepositoryQualifies
      f.integratedRepositoryFacts ∧
      f.finalProtectionOrderCaptured ∧
      f.section8_1_aWarrantCaptured ∧
      f.returnOfServiceOriginalOrderOnRespondentCaptured ∧
      f.returnOfServiceCopyAndWarrantOnComplainantCaptured)

theorem dva_s6_6_b_repository_capture_requires_all_four_records
    (f : DVASection6RepositoryCaptureFacts)
    (h : DVASection6RepositoryCaptureDutySatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    f.finalProtectionOrderCaptured ∧
      f.section8_1_aWarrantCaptured ∧
      f.returnOfServiceOriginalOrderOnRespondentCaptured ∧
      f.returnOfServiceCopyAndWarrantOnComplainantCaptured :=
  (h hIssued).2

structure DVASection6FinalOrderEffectFacts where
  finalProtectionOrderIssued : Prop
  subjectToSection5C3cAndSection7_7b : Prop
  existenceAndContentServedOnRespondent : Prop
  serviceTime : Nat
  effectiveFromTime : Nat
  orderSetAside : Prop
  orderRemainsInForce : Prop
  appealNoted : Prop
  executionAutomaticallySuspendedUponAppeal : Prop

def DVASection6FinalOrderEffectQualifies
    (f : DVASection6FinalOrderEffectFacts) : Prop :=
  f.finalProtectionOrderIssued ∧
  f.subjectToSection5C3cAndSection7_7b ∧
  f.existenceAndContentServedOnRespondent ∧
  f.effectiveFromTime = f.serviceTime ∧
  (f.orderRemainsInForce ↔ ¬ f.orderSetAside) ∧
  (f.appealNoted → ¬ f.executionAutomaticallySuspendedUponAppeal)

theorem dva_s6_7_final_order_effective_from_service_time
    (f : DVASection6FinalOrderEffectFacts)
    (h : DVASection6FinalOrderEffectQualifies f) :
    f.effectiveFromTime = f.serviceTime :=
  h.2.2.2.1

theorem dva_s6_7_appeal_does_not_automatically_suspend_execution
    (f : DVASection6FinalOrderEffectFacts)
    (h : DVASection6FinalOrderEffectQualifies f)
    (hAppeal : f.appealNoted) :
    ¬ f.executionAutomaticallySuspendedUponAppeal :=
  h.2.2.2.2.2 hAppeal

theorem dva_s6_7_order_ceases_to_remain_in_force_after_set_aside
    (f : DVASection6FinalOrderEffectFacts)
    (h : DVASection6FinalOrderEffectQualifies f)
    (hSetAside : f.orderSetAside) :
    ¬ f.orderRemainsInForce := by
  intro hInForce
  exact ((h.2.2.2.2.1).mp hInForce) hSetAside

structure DVASection6CrossExaminationRestrictionFacts where
  complainantIdentity : Nat
  respondentIdentity : Nat
  requestingPartyIdentity : Option Nat
  externalSections51A51CApply : Prop
  initiator : DVASection6CrossExaminationRestrictionInitiator
  respondentHasLegalRepresentative : Prop
  interestsOfJustice : Prop
  courtOrdersRestriction : Prop
  respondentDirectCrossExaminationPermitted : Prop
  respondentMustPutQuestionsToCourt : Prop
  courtRepeatsQuestionAccurately : Prop

def DVASection6CrossExaminationRestrictionPermittedUnder
    (interpretation : DVASection6DomesticRelationshipWitnessInterpretation)
    (f : DVASection6CrossExaminationRestrictionFacts) : Prop :=
  ¬ f.externalSections51A51CApply ∧
  ¬ f.respondentHasLegalRepresentative ∧
  f.interestsOfJustice ∧
  match f.initiator with
  | .courtOwnAccord => f.requestingPartyIdentity = none
  | .complainantRequest =>
      f.requestingPartyIdentity = some f.complainantIdentity
  | .domesticRelationshipWitnessRequest witnessRelationshipFacts =>
      match interpretation with
      | .section1DefinedTerm =>
          f.requestingPartyIdentity = some witnessRelationshipFacts.complainantIdentity ∧
          witnessRelationshipFacts.respondentIdentity = f.respondentIdentity ∧
          DVASection1DomesticRelationshipEstablished witnessRelationshipFacts
      | .ordinaryRelationalMeaning => False
  | .ordinaryDomesticRelationshipWitnessRequest witnessFacts =>
      match interpretation with
      | .section1DefinedTerm => False
      | .ordinaryRelationalMeaning =>
          f.requestingPartyIdentity = some witnessFacts.witnessIdentity ∧
          witnessFacts.respondentIdentity = f.respondentIdentity ∧
          witnessFacts.relationshipEstablished

/-- Compatibility alias: the existing section 1 defined-term construction
remains the provisional default pending qualified interpretation of U-299. -/
def DVASection6CrossExaminationRestrictionPermitted
    (f : DVASection6CrossExaminationRestrictionFacts) : Prop :=
  DVASection6CrossExaminationRestrictionPermittedUnder
    .section1DefinedTerm f

theorem dva_s6_3_b_witness_default_preserves_defined_term_reading
    (f : DVASection6CrossExaminationRestrictionFacts) :
    DVASection6CrossExaminationRestrictionPermitted f =
      DVASection6CrossExaminationRestrictionPermittedUnder
        .section1DefinedTerm f := rfl

theorem dva_s6_3_b_ordinary_witness_requires_same_requester_and_respondent_identity
    (f : DVASection6CrossExaminationRestrictionFacts)
    (witnessFacts : DVASection6OrdinaryDomesticRelationshipWitnessEvidence)
    (hInitiator : f.initiator =
      .ordinaryDomesticRelationshipWitnessRequest witnessFacts)
    (h : DVASection6CrossExaminationRestrictionPermittedUnder
      .ordinaryRelationalMeaning f) :
    f.requestingPartyIdentity = some witnessFacts.witnessIdentity ∧
      witnessFacts.respondentIdentity = f.respondentIdentity ∧
      witnessFacts.relationshipEstablished := by
  rcases h with ⟨_,_,_,hBranch⟩
  rw [hInitiator] at hBranch
  simpa [DVASection6CrossExaminationRestrictionPermittedUnder] using hBranch

def DVASection6CrossExaminationRestrictionCompliant
    (f : DVASection6CrossExaminationRestrictionFacts) : Prop :=
  DVASection6CrossExaminationRestrictionPermitted f →
    (f.courtOrdersRestriction →
      (¬ f.respondentDirectCrossExaminationPermitted ∧
        f.respondentMustPutQuestionsToCourt ∧
        f.courtRepeatsQuestionAccurately))

theorem dva_s6_3_b_restriction_requires_unrepresented_respondent_and_interests_of_justice
    (f : DVASection6CrossExaminationRestrictionFacts)
    (h : DVASection6CrossExaminationRestrictionPermitted f) :
    ¬ f.respondentHasLegalRepresentative ∧ f.interestsOfJustice :=
  ⟨h.2.1,h.2.2.1⟩

theorem dva_s6_3_b_ordered_restriction_requires_questions_via_court
    (f : DVASection6CrossExaminationRestrictionFacts)
    (hPermitted : DVASection6CrossExaminationRestrictionPermitted f)
    (hCompliant : DVASection6CrossExaminationRestrictionCompliant f)
    (hOrdered : f.courtOrdersRestriction) :
    ¬ f.respondentDirectCrossExaminationPermitted ∧
      f.respondentMustPutQuestionsToCourt ∧
      f.courtRepeatsQuestionAccurately :=
  hCompliant hPermitted hOrdered

private def s6DomesticRelationshipWitnessFacts :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 30
    respondentIdentity := 10
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

example : DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator := .domesticRelationshipWitnessRequest s6DomesticRelationshipWitnessFacts
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder,
    s6DomesticRelationshipWitnessFacts,
    DVASection1DomesticRelationshipEstablished]

example : ¬ DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 11
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator := .domesticRelationshipWitnessRequest s6DomesticRelationshipWitnessFacts
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder,
    s6DomesticRelationshipWitnessFacts,
    DVASection1DomesticRelationshipEstablished]

example : DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 20
      externalSections51A51CApply := False
      initiator := .complainantRequest
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 21
      externalSections51A51CApply := False
      initiator := .complainantRequest
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 31
      externalSections51A51CApply := False
      initiator := .domesticRelationshipWitnessRequest s6DomesticRelationshipWitnessFacts
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder,
    s6DomesticRelationshipWitnessFacts,
    DVASection1DomesticRelationshipEstablished]

example : DVASection6CrossExaminationRestrictionCompliant
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := none
      externalSections51A51CApply := False
      initiator := .courtOwnAccord
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionCompliant,
    DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 20
      externalSections51A51CApply := False
      initiator := .complainantRequest
      respondentHasLegalRepresentative := True
      interestsOfJustice := True
      courtOrdersRestriction := False
      respondentDirectCrossExaminationPermitted := True
      respondentMustPutQuestionsToCourt := False
      courtRepeatsQuestionAccurately := False } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermitted
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := none
      externalSections51A51CApply := True
      initiator := .courtOwnAccord
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermitted,
    DVASection6CrossExaminationRestrictionPermittedUnder]

structure DVASection6NoDisputePaperDecisionFacts where
  respondentAppearsAndOpposesApplication : Prop
  noDisputeOfFact : Prop
  courtDecidesMatterOnPapers : Prop

def DVASection6NoDisputePaperDecisionRouteQualifies
    (f : DVASection6NoDisputePaperDecisionFacts) : Prop :=
  f.respondentAppearsAndOpposesApplication ∧
  f.noDisputeOfFact ∧
  f.courtDecidesMatterOnPapers

example : DVASection6NoDisputePaperDecisionRouteQualifies
    { respondentAppearsAndOpposesApplication := True
      noDisputeOfFact := True
      courtDecidesMatterOnPapers := True } := by
  simp [DVASection6NoDisputePaperDecisionRouteQualifies]

example : ¬ DVASection6NoDisputePaperDecisionRouteQualifies
    { respondentAppearsAndOpposesApplication := True
      noDisputeOfFact := False
      courtDecidesMatterOnPapers := True } := by
  simp [DVASection6NoDisputePaperDecisionRouteQualifies]

structure DVASection6DisputedFactExtensionFacts where
  hearingIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  respondentAppearsAndOpposesApplication : Prop
  disputeOfFactExists : Prop
  interimProtectionOrderInForce : Prop
  interimProtectionOrderExtended : Prop

def DVASection6DisputedFactExtensionDutyApplies
    (f : DVASection6DisputedFactExtensionFacts) : Prop :=
  f.respondentAppearsAndOpposesApplication ∧
  f.disputeOfFactExists ∧
  f.interimProtectionOrderInForce

def DVASection6DisputedFactExtensionCompliant
    (f : DVASection6DisputedFactExtensionFacts) : Prop :=
  DVASection6DisputedFactExtensionDutyApplies f →
    f.interimProtectionOrderExtended

theorem dva_s6_2_c_dispute_of_fact_requires_extension
    (f : DVASection6DisputedFactExtensionFacts)
    (hDuty : DVASection6DisputedFactExtensionDutyApplies f)
    (hCompliant : DVASection6DisputedFactExtensionCompliant f) :
    f.interimProtectionOrderExtended :=
  hCompliant hDuty

example : DVASection6DisputedFactExtensionCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True } := by
  simp [DVASection6DisputedFactExtensionCompliant,
    DVASection6DisputedFactExtensionDutyApplies]

example : ¬ DVASection6DisputedFactExtensionCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := False } := by
  simp [DVASection6DisputedFactExtensionCompliant,
    DVASection6DisputedFactExtensionDutyApplies]

/-!
# DVA section 6(2)(c)(i): disputed-fact adjournment

An adjournment is discretionary and may be made on application by either
the complainant or the respondent. If the court does adjourn, the application
must be by the relevant party, a new time/date and appropriate terms and
conditions must be set, and the adjournment must afford that party an
opportunity to adduce further evidence.
-/

inductive DVASection6AdjournmentApplicant
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure DVASection6DisputedFactAdjournmentFacts where
  hearingIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  applicationBy : Option DVASection6AdjournmentApplicant
  applicationPartyIdentity : Option Nat
  respondentAppearsAndOpposesApplication : Prop
  disputeOfFactExists : Prop
  courtAdjournsProceedings : Prop
  adjournedToDateIdentity : Option Nat
  termsAndConditionsSet : Prop
  partyGivenOpportunityToAdduceFurtherEvidence : Prop

def DVASection6AdjournmentApplicationMatchesParty
    (f : DVASection6DisputedFactAdjournmentFacts) : Prop :=
  match f.applicationBy with
  | none => False
  | some .complainant =>
      f.applicationPartyIdentity = some f.complainantIdentity
  | some .respondent =>
      f.applicationPartyIdentity = some f.respondentIdentity

def DVASection6DisputedFactAdjournmentPermitted
    (f : DVASection6DisputedFactAdjournmentFacts) : Prop :=
  f.respondentAppearsAndOpposesApplication ∧
  f.disputeOfFactExists ∧
  DVASection6AdjournmentApplicationMatchesParty f

def DVASection6DisputedFactAdjournmentCompliant
    (f : DVASection6DisputedFactAdjournmentFacts) : Prop :=
  f.courtAdjournsProceedings →
    (DVASection6DisputedFactAdjournmentPermitted f ∧
      ∃ dateIdentity,
        f.adjournedToDateIdentity = some dateIdentity ∧
        f.termsAndConditionsSet ∧
        f.partyGivenOpportunityToAdduceFurtherEvidence)

theorem dva_s6_2_c_i_adjournment_requires_valid_party_application_and_further_evidence_opportunity
    (f : DVASection6DisputedFactAdjournmentFacts)
    (h : DVASection6DisputedFactAdjournmentCompliant f)
    (hAdjourned : f.courtAdjournsProceedings) :
    DVASection6DisputedFactAdjournmentPermitted f ∧
      ∃ dateIdentity,
        f.adjournedToDateIdentity = some dateIdentity ∧
        f.termsAndConditionsSet ∧
        f.partyGivenOpportunityToAdduceFurtherEvidence :=
  h hAdjourned

example : DVASection6DisputedFactAdjournmentPermitted
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .complainant
      applicationPartyIdentity := some 20
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True } := by
  simp [DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

example : DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .complainant
      applicationPartyIdentity := some 20
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True } := by
  simp [DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

example : DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .respondent
      applicationPartyIdentity := some 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := False
      adjournedToDateIdentity := none
      termsAndConditionsSet := False
      partyGivenOpportunityToAdduceFurtherEvidence := False } := by
  simp [DVASection6DisputedFactAdjournmentCompliant]

example : ¬ DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .complainant
      applicationPartyIdentity := some 21
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True } := by
  simp [DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

example : ¬ DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := none
      applicationPartyIdentity := none
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True } := by
  simp [DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

example : ¬ DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .respondent
      applicationPartyIdentity := some 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := none
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True } := by
  simp [DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

example : ¬ DVASection6DisputedFactAdjournmentCompliant
    { hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .respondent
      applicationPartyIdentity := some 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := False } := by
  simp [DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty]

/-!
# DVA section 6(2)(c): adjournment and interim-order extension share one hearing

The discretionary adjournment under paragraph (i) and mandatory extension
under paragraph (ii) are kept as distinct duties, but are joined to the same
opposed hearing, complainant, respondent and disputed-fact state.
-/

structure DVASection6DisputedFactHearingLifecycleFacts where
  adjournmentFacts : DVASection6DisputedFactAdjournmentFacts
  extensionFacts : DVASection6DisputedFactExtensionFacts

def DVASection6DisputedFactHearingLifecycleCompliant
    (f : DVASection6DisputedFactHearingLifecycleFacts) : Prop :=
  DVASection6DisputedFactAdjournmentCompliant f.adjournmentFacts ∧
  DVASection6DisputedFactExtensionCompliant f.extensionFacts ∧
  f.adjournmentFacts.hearingIdentity = f.extensionFacts.hearingIdentity ∧
  f.adjournmentFacts.complainantIdentity = f.extensionFacts.complainantIdentity ∧
  f.adjournmentFacts.respondentIdentity = f.extensionFacts.respondentIdentity ∧
  f.adjournmentFacts.respondentAppearsAndOpposesApplication =
    f.extensionFacts.respondentAppearsAndOpposesApplication ∧
  f.adjournmentFacts.disputeOfFactExists =
    f.extensionFacts.disputeOfFactExists

theorem dva_s6_2_c_i_ii_same_disputed_fact_hearing_and_parties
    (f : DVASection6DisputedFactHearingLifecycleFacts)
    (h : DVASection6DisputedFactHearingLifecycleCompliant f) :
    f.adjournmentFacts.hearingIdentity = f.extensionFacts.hearingIdentity ∧
    f.adjournmentFacts.complainantIdentity = f.extensionFacts.complainantIdentity ∧
    f.adjournmentFacts.respondentIdentity = f.extensionFacts.respondentIdentity ∧
    f.adjournmentFacts.disputeOfFactExists =
      f.extensionFacts.disputeOfFactExists :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.2⟩

theorem dva_s6_2_c_ii_linked_hearing_requires_interim_order_extension
    (f : DVASection6DisputedFactHearingLifecycleFacts)
    (h : DVASection6DisputedFactHearingLifecycleCompliant f)
    (hDuty :
      DVASection6DisputedFactExtensionDutyApplies f.extensionFacts) :
    f.extensionFacts.interimProtectionOrderExtended :=
  h.2.1 hDuty

private def s6DisputedFactHearingLifecycleFixture :
    DVASection6DisputedFactHearingLifecycleFacts :=
  { adjournmentFacts := {
      hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      applicationBy := some .complainant
      applicationPartyIdentity := some 20
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      courtAdjournsProceedings := True
      adjournedToDateIdentity := some 701
      termsAndConditionsSet := True
      partyGivenOpportunityToAdduceFurtherEvidence := True }
    extensionFacts := {
      hearingIdentity := 700
      complainantIdentity := 20
      respondentIdentity := 10
      respondentAppearsAndOpposesApplication := True
      disputeOfFactExists := True
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True } }

example : DVASection6DisputedFactHearingLifecycleCompliant
    s6DisputedFactHearingLifecycleFixture := by
  simp [DVASection6DisputedFactHearingLifecycleCompliant,
    DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty,
    DVASection6DisputedFactExtensionCompliant,
    DVASection6DisputedFactExtensionDutyApplies,
    s6DisputedFactHearingLifecycleFixture]

example : ¬ DVASection6DisputedFactHearingLifecycleCompliant
    { s6DisputedFactHearingLifecycleFixture with
      extensionFacts := {
        s6DisputedFactHearingLifecycleFixture.extensionFacts with
        hearingIdentity := 702 } } := by
  simp [DVASection6DisputedFactHearingLifecycleCompliant,
    DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty,
    DVASection6DisputedFactExtensionCompliant,
    DVASection6DisputedFactExtensionDutyApplies,
    s6DisputedFactHearingLifecycleFixture]

example : ¬ DVASection6DisputedFactHearingLifecycleCompliant
    { s6DisputedFactHearingLifecycleFixture with
      extensionFacts := {
        s6DisputedFactHearingLifecycleFixture.extensionFacts with
        respondentIdentity := 11 } } := by
  simp [DVASection6DisputedFactHearingLifecycleCompliant,
    DVASection6DisputedFactAdjournmentCompliant,
    DVASection6DisputedFactAdjournmentPermitted,
    DVASection6AdjournmentApplicationMatchesParty,
    DVASection6DisputedFactExtensionCompliant,
    DVASection6DisputedFactExtensionDutyApplies,
    s6DisputedFactHearingLifecycleFixture]

private def s5s6DomesticRelationshipEvidence :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 20
    respondentIdentity := 10
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s5s6RespondentFacts : DVASection1RespondentFacts :=
  { respondentIdentity := 10
    complainantIdentity := 20
    domesticRelationshipEvidence := s5s6DomesticRelationshipEvidence
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s5s6DomesticViolenceFacts : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .coerciveBehaviour
    evidence := .coerciveBehaviour
      { mechanism := .compelComplainantToAbstainFromLawfulAct
        complainantIdentity := 20
        complainantWasCompelledOrForced := True
        complainantHasLawfulRightToDoAct := True } }

private def s5s6ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 20
    respondentIdentity := 10
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s5s6DomesticRelationshipEvidence
    domesticViolenceFacts := s5s6DomesticViolenceFacts }

private def s5s6RespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6DomesticViolenceFacts }

private def s5s6ChildInCareComplainantEvidence :
    DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 21
    childAgeInYears := 12
    primaryComplainantFacts := {
      personIdentity := 20
      respondentIdentity := 10
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := s5s6DomesticRelationshipEvidence
      domesticViolenceFacts := s5s6DomesticViolenceFacts }
    childInCareOfPrimaryComplainant := True }

private def s5s6ChildInCareRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ChildInCareComplainantEvidence
    domesticViolenceFacts := s5s6DomesticViolenceFacts }

private theorem s5s6DomesticViolenceQualifies :
    DVASection1DomesticViolenceQualifies s5s6DomesticViolenceFacts := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    s5s6DomesticViolenceFacts,DVASection1CoerciveBehaviourQualifies]


/- Economic abuse's open-ended "includes" route is carried through the
section 1 umbrella and respondent link into the s 5(2) interim-order
prima-facie evidence gateway. -/
private def s5s6EconomicOpenRouteDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .economicAbuse
    evidence := .economicAbuse
      (.otherIncluded {
        complainantIdentity := 20
        otherConductFallsWithinEconomicAbuseMeaning := True }) }

private def s5s6EconomicOpenRouteRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6EconomicOpenRouteDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 21
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ChildInCareRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1Child,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s5s6ChildInCareRespondentDomesticViolenceLink,
    s5s6ChildInCareComplainantEvidence,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ChildInCareRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1Child,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s5s6ChildInCareRespondentDomesticViolenceLink,
    s5s6ChildInCareComplainantEvidence,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts]

example : DVASection6FinalProtectionOrderDutyApplies
    { route := .respondentAbsentAfterSection5_4
      applicationComplainantIdentity := 21
      applicationRespondentIdentity := 10
      respondentDomesticViolenceEvidenceLink :=
        s5s6ChildInCareRespondentDomesticViolenceLink
      properServiceEffected := True
      applicationContainsPrimaFacieEvidenceOfDomesticViolence := False
      previousEvidenceUnderSection5_1Considered := True
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := True
      furtherEvidenceDirected := True
      furtherEvidenceAdduced := True
      hearingCompleted := True
      courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := True
      finalProtectionOrderIssued := False
      finalProtectionOrderInPrescribedForm := True } := by
  simp [DVASection6FinalProtectionOrderDutyApplies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1Child,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s5s6ChildInCareRespondentDomesticViolenceLink,
    s5s6ChildInCareComplainantEvidence,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts]

example : ¬ DVASection6FinalProtectionOrderDutyApplies
    { route := .respondentAbsentAfterSection5_4
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentDomesticViolenceEvidenceLink :=
        s5s6ChildInCareRespondentDomesticViolenceLink
      properServiceEffected := True
      applicationContainsPrimaFacieEvidenceOfDomesticViolence := False
      previousEvidenceUnderSection5_1Considered := True
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := True
      furtherEvidenceDirected := True
      furtherEvidenceAdduced := True
      hearingCompleted := True
      courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := True
      finalProtectionOrderIssued := False
      finalProtectionOrderInPrescribedForm := True } := by
  simp [DVASection6FinalProtectionOrderDutyApplies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1Child,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s5s6ChildInCareRespondentDomesticViolenceLink,
    s5s6ChildInCareComplainantEvidence,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts]

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6EconomicOpenRouteRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6EconomicOpenRouteRespondentDomesticViolenceLink,
    s5s6EconomicOpenRouteDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1EconomicAbuseQualifies]


/- Physical abuse's non-exhaustive "includes" route is also carried through
the s 1 umbrella and respondent link into the s 5(2) interim-order gateway. -/
private def s5s6PhysicalAbuseOpenRouteDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 20
      mechanism := .otherIncluded
      directedAtComplainant := False
      substanceClass := none
      substanceAdministrationWithoutConsent := False
      otherConductFallsWithinPhysicalAbuseMeaning := True } }

private def s5s6PhysicalAbuseOpenRouteRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6PhysicalAbuseOpenRouteDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6PhysicalAbuseOpenRouteRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6PhysicalAbuseOpenRouteRespondentDomesticViolenceLink,
    s5s6PhysicalAbuseOpenRouteDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies]


/- Related-person abuse's four-route predicate is carried through the
section 1 umbrella and respondent link into the s 5(2) interim-order
prima-facie evidence gateway. -/
private def s5s6RelatedPersonAbuseDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .relatedPersonAbuse
    evidence := .relatedPersonAbuse {
      route := .threatenComplainantWithViolenceToOrDamageOfRelatedPersonProperty
        True True False
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      relatedPersonIdentity := 30
      relatedPersonEvidence := {
        complainantIdentity := 20
        relatedPersonIdentity := 30
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none }
      actionsCanInCircumstancesBeRegardedAsCausingHarmToComplainant := True } }

private def s5s6RelatedPersonAbuseRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6RelatedPersonAbuseDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6RelatedPersonAbuseRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RelatedPersonAbuseRespondentDomesticViolenceLink,
    s5s6RelatedPersonAbuseDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1RelatedPersonAbuseQualifies,
    DVASection1RelatedPersonAbuseIdentityLinked,
    DVASection1RelatedPersonAbuseRouteQualifies,
    DVASection1RelatedPersonEstablished]


/- Child exposure is a distinct section 1 form: the child must be under 18,
exposure intentionally caused, and the underlying domestic-violence event
must be the same respondent/complainant event. This fixture carries it into
the s 5(2) interim-order evidence gateway. -/
private def s5s6ChildExposureDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .exposingChildToDomesticViolence
    evidence := .exposingChildToDomesticViolence {
      respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      childIdentity := 30
      childAgeInYears := 12
      underlyingDomesticViolenceEvent := {
        eventIdentity := 40
        respondentIdentity := 10
        actorIdentity := 10
        complainantIdentity := 20
        form := .physicalAbuse
        qualifiesAsDomesticViolenceUnderDVA := True }
      exposureEvidence := {
        childIdentity := 30
        underlyingDomesticViolenceEventIdentity := 40
        mode := .seeDomesticViolence
        intentionallyCaused := True } } }

private def s5s6ChildExposureRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6ChildExposureDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ChildExposureRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6ChildExposureRespondentDomesticViolenceLink,
    s5s6ChildExposureDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ChildExposureQualifies,
    DVASection1ChildExposureUnderlyingEventLinked,
    DVASection1RespondentAttributionQualifies,
    DVASection1Child]


/- Damage to property is a distinct section 1 form. The actual-damage and
threat routes retain the four complainant-property nexuses and flow through
the section 1 umbrella into the s 5(2) interim-order gateway. -/
private def s5s6DamageToPropertyDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .damageToProperty
    evidence := .damageToProperty {
      mechanism := .threatToDamageOrDestroy
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      propertyIdentity := 30
      propertyEvidence := {
        complainantIdentity := 20
        propertyIdentity := 30
        nexusKind := .vestedInterestOfComplainant
        nexusEstablished := True }
      threatToDamageOrDestroyMade := True } }

private def s5s6DamageToPropertyRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6DamageToPropertyDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6DamageToPropertyRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6DamageToPropertyRespondentDomesticViolenceLink,
    s5s6DamageToPropertyDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1DamageToPropertyQualifies,
    DVASection1DamageToPropertyEvidenceLinked,
    DVASection1PropertyNexusEvidence.Qualifies]


/- Emotional/verbal/psychological abuse requires conduct towards the
complainant that causes mental or psychological harm. The eight illustrations
are inclusive, not mandatory gateways. -/
private def s5s6EmotionalAbuseDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .emotionalVerbalPsychologicalAbuse
    evidence := .emotionalVerbalPsychologicalAbuse {
      complainantIdentity := 20
      conductKind := .degrading
      conductTowardsComplainant := True
      causesMentalOrPsychologicalHarm := True
      illustrativeEvidence := none } }

private def s5s6EmotionalAbuseRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6EmotionalAbuseDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6EmotionalAbuseRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6EmotionalAbuseRespondentDomesticViolenceLink,
    s5s6EmotionalAbuseDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1EmotionalAbuseQualifies]

private def s5s6ControllingBehaviourFacts :
    DVASection1ControllingBehaviourFacts :=
  { respondentIdentity := 10
    actorIdentity := 10
    complainantIdentity := 20
    behaviourTowardsComplainant := True
    effects := [.makesComplainantDependentOnRespondent]
    expressIllustrationsPresent := [] }

private def s5s6ControllingDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .controllingBehaviour
    evidence := .controllingBehaviour s5s6ControllingBehaviourFacts }

private def s5s6ControllingRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6ControllingDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := s5s6ControllingRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6ControllingRespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6ControllingDomesticViolenceFacts,
    s5s6ControllingBehaviourFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ControllingBehaviourQualifies]

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := True
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection5InterimProtectionOrderCompliant
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6FinalProtectionOrderDutyApplies
    { route := .respondentAbsentAfterSection5_3
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      properServiceEffected := True
      applicationContainsPrimaFacieEvidenceOfDomesticViolence := True
      previousEvidenceUnderSection5_1Considered := False
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := False
      furtherEvidenceDirected := False
      furtherEvidenceAdduced := False
      hearingCompleted := False
      courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := False
      finalProtectionOrderIssued := False
      finalProtectionOrderInPrescribedForm := True } := by
  simp [DVASection6FinalProtectionOrderDutyApplies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6FinalProtectionOrderDutyApplies
    { route := .respondentAbsentAfterSection5_4
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      properServiceEffected := True
      applicationContainsPrimaFacieEvidenceOfDomesticViolence := False
      previousEvidenceUnderSection5_1Considered := True
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := True
      furtherEvidenceDirected := True
      furtherEvidenceAdduced := True
      hearingCompleted := True
      courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := True
      finalProtectionOrderIssued := False
      finalProtectionOrderInPrescribedForm := True } := by
  simp [DVASection6FinalProtectionOrderDutyApplies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6FinalProtectionOrderDutyApplies
    { route := .respondentAppearsAndOpposes
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      properServiceEffected := False
      applicationContainsPrimaFacieEvidenceOfDomesticViolence := False
      previousEvidenceUnderSection5_1Considered := True
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := True
      furtherEvidenceDirected := True
      furtherEvidenceAdduced := True
      hearingCompleted := True
      courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := True
      finalProtectionOrderIssued := False
      finalProtectionOrderInPrescribedForm := True } := by
  simp [DVASection6FinalProtectionOrderDutyApplies,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6Section5_3NoShowDutySatisfied
    { route := .respondentAppearsComplainantAbsent
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True
      returnDateExtended := True
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := False
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6Section5_3NoShowDutySatisfied]

example : DVASection6Section5_3NoShowDutySatisfied
    { route := .bothAbsent
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True
      returnDateExtended := True
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := True
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6Section5_3NoShowDutySatisfied]

example : ¬ DVASection6Section5_3NoShowDutySatisfied
    { route := .bothAbsent
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True
      returnDateExtended := True
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := False
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6Section5_3NoShowDutySatisfied]

example : DVASection6ExtendedDateDischargePermitted
    { complainantAbsentOnExtendedDate := True
      courtDischargesInterimProtectionOrder := True } := by
  simp [DVASection6ExtendedDateDischargePermitted]

example : ¬ DVASection6ExtendedDateDischargePermitted
    { complainantAbsentOnExtendedDate := False
      courtDischargesInterimProtectionOrder := True } := by
  simp [DVASection6ExtendedDateDischargePermitted]

example : DVASection6Section5_4NoShowRouteQualifies
    { route := .bothAbsent
      previousSection5_1EvidenceConsidered := True
      decision := .setNewReturnDateForOralEvidence
      newReturnDateSet := True
      oralEvidenceHearingSet := True
      matterDischarged := False
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := True
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6Section5_4NoShowRouteQualifies]

example : DVASection6Section5_4NoShowRouteQualifies
    { route := .respondentAppearsComplainantAbsent
      previousSection5_1EvidenceConsidered := True
      decision := .dischargeMatter
      newReturnDateSet := False
      oralEvidenceHearingSet := False
      matterDischarged := True
      complainantNotifiedOfExtendedDate := False
      respondentNotifiedOfExtendedDate := False
      notificationInPrescribedFormAndManner := False } := by
  simp [DVASection6Section5_4NoShowRouteQualifies]

example : ¬ DVASection6Section5_4NoShowRouteQualifies
    { route := .bothAbsent
      previousSection5_1EvidenceConsidered := False
      decision := .dischargeMatter
      newReturnDateSet := False
      oralEvidenceHearingSet := False
      matterDischarged := True
      complainantNotifiedOfExtendedDate := False
      respondentNotifiedOfExtendedDate := False
      notificationInPrescribedFormAndManner := False } := by
  simp [DVASection6Section5_4NoShowRouteQualifies]

example : DVASection6FinalOrderServiceDutySatisfied
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .peaceOfficerIdentifiedByCourt
      serviceActorIdentity := 50
      serviceActorClerkFacts := none
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := some {
        personIdentity := 50
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      serviceActorIdentifiedByCourt := True
      complainantServiceActorOverride := some {
        route := .sheriff
        actorIdentity := 51
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 51
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none
        identifiedByCourt := False }
      respondentIdentity := 10
      complainantIdentity := 20
      respondentServiceRecipientIdentity := 10
      complainantServiceRecipientIdentity := 20
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection6FinalOrderServiceDutySatisfied
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .clerkOfCourt
      serviceActorIdentity := 10
      serviceActorClerkFacts := some {
        personIdentity := 10
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False
      respondentIdentity := 10
      complainantIdentity := 20
      respondentServiceRecipientIdentity := 10
      complainantServiceRecipientIdentity := 20
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := False
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies]

example : DVASection6FinalOrderServiceActorQualifies
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .clerkOfCourt
      serviceActorIdentity := 10
      serviceActorClerkFacts := some {
        personIdentity := 10
        role := .assistantClerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False
      respondentIdentity := 20
      complainantIdentity := 30
      respondentServiceRecipientIdentity := 20
      complainantServiceRecipientIdentity := 30
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies]

example : DVASection6FinalOrderServiceActorQualifies
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .sheriff
      serviceActorIdentity := 40
      serviceActorClerkFacts := none
      serviceActorSheriffFacts := some {
        personIdentity := 40
        appointedUnderSheriffsActSection2 := True
        actingSheriffAppointedUnderSection5 := False }
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False
      respondentIdentity := 20
      complainantIdentity := 30
      respondentServiceRecipientIdentity := 20
      complainantServiceRecipientIdentity := 30
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceActorQualifies,
    DVASection1SheriffQualifies,DVASection1PeaceOfficerQualifies]

example : ¬ DVASection6FinalOrderServiceActorQualifies
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .clerkOfCourt
      serviceActorIdentity := 10
      serviceActorClerkFacts := none
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False
      respondentIdentity := 20
      complainantIdentity := 30
      respondentServiceRecipientIdentity := 20
      complainantServiceRecipientIdentity := 30
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection6FinalOrderServiceActorQualifies
    { finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 600
        definitionFacts := {
          orderIdentity := 600
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .peaceOfficerIdentifiedByCourt
      serviceActorIdentity := 50
      serviceActorClerkFacts := none
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False
      respondentIdentity := 20
      complainantIdentity := 30
      respondentServiceRecipientIdentity := 20
      complainantServiceRecipientIdentity := 30
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True } := by
  simp [DVASection6FinalOrderServiceActorQualifies]

example : ¬ DVASection6ComplainantServiceActorEvidenceQualifies
    { route := .sheriff
      actorIdentity := 51
      clerkFacts := none
      sheriffFacts := some {
        personIdentity := 52
        appointedUnderSheriffsActSection2 := True
        actingSheriffAppointedUnderSection5 := False }
      peaceOfficerFacts := none
      identifiedByCourt := False } 70 := by
  simp [DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies]

example : ¬ DVASection6ComplainantServiceActorEvidenceQualifies
    { route := .peaceOfficerIdentifiedByCourt
      actorIdentity := 51
      clerkFacts := none
      sheriffFacts := none
      peaceOfficerFacts := some {
        personIdentity := 51
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      identifiedByCourt := True
      identifyingCourtIdentity := 71 } 70 := by
  simp [DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1PeaceOfficerQualifies]

example : DVASection6PoliceForwardingDutySatisfied
    { finalProtectionOrderIssued := True
      complainantChosenPoliceStationIdentity := 30
      forwardedToPoliceStationIdentity := 30
      certifiedOrderAndWarrantForwardedByClerk := True
      forwardingClerkIdentity := 31
      forwardedImmediately := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection6PoliceForwardingDutySatisfied]


example : ¬ DVASection6PoliceForwardingDutySatisfied
    { finalProtectionOrderIssued := True
      complainantChosenPoliceStationIdentity := 30
      forwardedToPoliceStationIdentity := 30
      certifiedOrderAndWarrantForwardedByClerk := True
      forwardingClerkIdentity := 0
      forwardedImmediately := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection6PoliceForwardingDutySatisfied]

example : ¬ DVASection6PoliceForwardingDutySatisfied
    { finalProtectionOrderIssued := True
      complainantChosenPoliceStationIdentity := 30
      forwardedToPoliceStationIdentity := 31
      certifiedOrderAndWarrantForwardedByClerk := True
      forwardingClerkIdentity := 31
      forwardedImmediately := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection6PoliceForwardingDutySatisfied]

example : DVASection6RepositoryCaptureDutySatisfied
    { finalProtectionOrderIssued := True
      integratedRepositoryFacts :=
        { repositoryIdentity := 1
          establishedInTermsOfDVASection6A := True
          establishedForDomesticViolenceProtectionOrders := True }
      finalProtectionOrderCaptured := True
      section8_1_aWarrantCaptured := True
      returnOfServiceOriginalOrderOnRespondentCaptured := True
      returnOfServiceCopyAndWarrantOnComplainantCaptured := True } := by
  simp [DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection6RepositoryCaptureDutySatisfied
    { finalProtectionOrderIssued := True
      integratedRepositoryFacts :=
        { repositoryIdentity := 1
          establishedInTermsOfDVASection6A := True
          establishedForDomesticViolenceProtectionOrders := True }
      finalProtectionOrderCaptured := True
      section8_1_aWarrantCaptured := True
      returnOfServiceOriginalOrderOnRespondentCaptured := False
      returnOfServiceCopyAndWarrantOnComplainantCaptured := True } := by
  simp [DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection6RepositoryCaptureDutySatisfied
    { finalProtectionOrderIssued := True
      integratedRepositoryFacts :=
        { repositoryIdentity := 2
          establishedInTermsOfDVASection6A := False
          establishedForDomesticViolenceProtectionOrders := True }
      finalProtectionOrderCaptured := True
      section8_1_aWarrantCaptured := True
      returnOfServiceOriginalOrderOnRespondentCaptured := True
      returnOfServiceCopyAndWarrantOnComplainantCaptured := True } := by
  simp [DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection6FinalOrderEffectQualifies
    { finalProtectionOrderIssued := True
      subjectToSection5C3cAndSection7_7b := True
      existenceAndContentServedOnRespondent := True
      serviceTime := 100
      effectiveFromTime := 100
      orderSetAside := False
      orderRemainsInForce := True
      appealNoted := True
      executionAutomaticallySuspendedUponAppeal := False } := by
  simp [DVASection6FinalOrderEffectQualifies]

example : ¬ DVASection6FinalOrderEffectQualifies
    { finalProtectionOrderIssued := True
      subjectToSection5C3cAndSection7_7b := True
      existenceAndContentServedOnRespondent := True
      serviceTime := 100
      effectiveFromTime := 101
      orderSetAside := False
      orderRemainsInForce := True
      appealNoted := True
      executionAutomaticallySuspendedUponAppeal := False } := by
  simp [DVASection6FinalOrderEffectQualifies]

example : ¬ DVASection6FinalOrderEffectQualifies
    { finalProtectionOrderIssued := True
      subjectToSection5C3cAndSection7_7b := True
      existenceAndContentServedOnRespondent := True
      serviceTime := 100
      effectiveFromTime := 100
      orderSetAside := False
      orderRemainsInForce := True
      appealNoted := True
      executionAutomaticallySuspendedUponAppeal := True } := by
  simp [DVASection6FinalOrderEffectQualifies]



private def s5InterimOrderEffectFixture :
    DVASection5InterimOrderEffectFacts :=
  { orderFacts := {
      applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 70
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 70
      interimProtectionOrderIssued := True
      interimOrderIdentity := 500
      interimProtectionOrderInPrescribedForm := True }
    orderIdentity := 500
    issuedOrderIdentity := 500
    servedOrderIdentity := 500
    servedRespondentIdentity := 10
    orderIssued := True
    noticeOfExistenceAndContentServedOnRespondent := True
    serviceDateYYYYMMDD := 20261228
    effectiveDateYYYYMMDD := 20261228
    orderEffective := True }


example : DVASection5InterimProtectionOrderCompliant
    s5InterimOrderEffectFixture.orderFacts := by
  simp [DVASection5InterimProtectionOrderCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,DVASection1PhysicalAbuseQualifies]

example : ¬ DVASection5InterimProtectionOrderCompliant
    { s5InterimOrderEffectFixture.orderFacts with
      interimProtectionOrderInPrescribedForm := False } := by
  intro hCompliant
  have hDuty : DVASection5InterimProtectionOrderDutyApplies
      { s5InterimOrderEffectFixture.orderFacts with
        interimProtectionOrderInPrescribedForm := False } := by
    simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
      s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
      s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
      s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
      DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
      s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
      DVASection1RespondentComplainantDefinitionLinkQualifies,
      DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
      DVASection1ComplainantPersonIdentity,DVASection1ComplainantPrimaryPersonIdentity,
      DVASection1ComplainantPrimaryRespondentIdentity,
      DVASection1ComplainantPrimaryRelationshipEvidence,
      DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
      DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,
      DVASection1DomesticViolenceEvidenceForm,
      DVASection1DomesticViolenceEvidenceComplainantIdentity,
      DVASection1DomesticViolenceEvidenceActorIdentity,
      DVASection1DomesticViolenceEvidenceQualifies,
      DVASection1CoerciveBehaviourQualifies,DVASection1PhysicalAbuseQualifies]
  exact (hCompliant hDuty).2.1


example : DVASection5InterimOrderEffectQualifies
    s5InterimOrderEffectFixture := by
  simp [DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection5InterimOrderEffectQualifies
    { s5InterimOrderEffectFixture with
      servedOrderIdentity := 501 } := by
  simp [DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection5InterimOrderEffectQualifies
    { s5InterimOrderEffectFixture with
      noticeOfExistenceAndContentServedOnRespondent := False } := by
  simp [DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection5InterimOrderEffectQualifies
    { s5InterimOrderEffectFixture with
      noticeOfExistenceAndContentServedOnRespondent := False
      orderEffective := False } := by
  simp [DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]



/-!
# DVA section 5(9): interim order remains in force until set aside

This provision is composed with the s 5(6) service-effect rule. The same
issued order becomes effective only on service of notice of its existence
and content, and remains in force until that order is set aside by a
competent court. The court's competence is retained as an opaque statutory
qualification; no external court-law test is imported.
-/

structure DVASection5InterimOrderDurationFacts where
  effectFacts : DVASection5InterimOrderEffectFacts
  setAsideOrderIdentity : Nat
  setAsideByCompetentCourt : Prop
  orderInForce : Prop

def DVASection5InterimOrderDurationQualifies
    (f : DVASection5InterimOrderDurationFacts) : Prop :=
  DVASection5InterimOrderEffectQualifies f.effectFacts ∧
  f.setAsideOrderIdentity = f.effectFacts.orderIdentity ∧
  (f.orderInForce ↔
    (f.effectFacts.orderEffective ∧ ¬ f.setAsideByCompetentCourt))

theorem dva_s5_9_same_interim_order_remains_in_force_until_competent_set_aside
    (f : DVASection5InterimOrderDurationFacts)
    (h : DVASection5InterimOrderDurationQualifies f) :
    f.setAsideOrderIdentity = f.effectFacts.orderIdentity :=
  h.2.1

theorem dva_s5_9_effective_unset_aside_order_remains_in_force
    (f : DVASection5InterimOrderDurationFacts)
    (h : DVASection5InterimOrderDurationQualifies f)
    (hEffective : f.effectFacts.orderEffective)
    (hNotSetAside : ¬ f.setAsideByCompetentCourt) :
    f.orderInForce :=
  (h.2.2).mpr ⟨hEffective,hNotSetAside⟩

theorem dva_s5_9_competent_set_aside_ends_interim_order_force
    (f : DVASection5InterimOrderDurationFacts)
    (h : DVASection5InterimOrderDurationQualifies f)
    (hSetAside : f.setAsideByCompetentCourt) :
    ¬ f.orderInForce := by
  intro hInForce
  exact ((h.2.2).mp hInForce).2 hSetAside

private def s5InterimOrderDurationFixture :
    DVASection5InterimOrderDurationFacts :=
  { effectFacts := s5InterimOrderEffectFixture
    setAsideOrderIdentity := 500
    setAsideByCompetentCourt := False
    orderInForce := True }

example : DVASection5InterimOrderDurationQualifies
    s5InterimOrderDurationFixture := by
  simp [DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderDurationFixture,s5InterimOrderEffectFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection5InterimOrderDurationQualifies
    { s5InterimOrderDurationFixture with
      setAsideOrderIdentity := 501 } := by
  simp [DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderDurationFixture,s5InterimOrderEffectFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection5InterimOrderDurationQualifies
    { s5InterimOrderDurationFixture with
      setAsideByCompetentCourt := True } := by
  simp [DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderDurationFixture,s5InterimOrderEffectFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection5InterimOrderDurationQualifies
    { s5InterimOrderDurationFixture with
      setAsideByCompetentCourt := True
      orderInForce := False } := by
  simp [DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    s5InterimOrderDurationFixture,s5InterimOrderEffectFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]


/-!
# DVA section 6(2A)(a) — interim-order extension linked to the same live order

The s 5(3) non-appearance route requires extension of the interim protection
order and return date. This link binds that extension to the same s 5(2)
order, its s 5(6) service-effect status and s 5(9) duration state, and to
the complainant/respondent identities carried by the application. It does
not import prescribed notice content or procedure.
-/

structure DVASection6Section5_3NoShowLifecycleFacts where
  interimOrderDurationFacts : DVASection5InterimOrderDurationFacts
  noShowFacts : DVASection6Section5_3NoShowFacts
  interimOrderIdentity : Nat
  extendedInterimOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat

def DVASection6Section5_3NoShowLifecycleCompliant
    (f : DVASection6Section5_3NoShowLifecycleFacts) : Prop :=
  DVASection5InterimOrderDurationQualifies f.interimOrderDurationFacts ∧
  DVASection6Section5_3NoShowDutySatisfied f.noShowFacts ∧
  f.noShowFacts.interimProtectionOrderInForce =
    f.interimOrderDurationFacts.orderInForce ∧
  f.interimOrderDurationFacts.effectFacts.orderFacts.applicationComplainantIdentity =
    f.complainantIdentity ∧
  f.interimOrderDurationFacts.effectFacts.orderFacts.applicationRespondentIdentity =
    f.respondentIdentity ∧
  f.interimOrderDurationFacts.effectFacts.orderIdentity =
    f.interimOrderIdentity ∧
  f.extendedInterimOrderIdentity = f.interimOrderIdentity

theorem dva_s6_2_a_extends_same_s5_interim_order_for_same_parties
    (f : DVASection6Section5_3NoShowLifecycleFacts)
    (h : DVASection6Section5_3NoShowLifecycleCompliant f) :
    f.interimOrderDurationFacts.effectFacts.orderIdentity =
      f.interimOrderIdentity ∧
    f.extendedInterimOrderIdentity = f.interimOrderIdentity ∧
    f.interimOrderDurationFacts.effectFacts.orderFacts.applicationComplainantIdentity =
      f.complainantIdentity ∧
    f.interimOrderDurationFacts.effectFacts.orderFacts.applicationRespondentIdentity =
      f.respondentIdentity :=
  ⟨h.2.2.2.2.2.1,h.2.2.2.2.2.2,
    h.2.2.2.1,h.2.2.2.2.1⟩

theorem dva_s6_2_a_extension_preserves_mandatory_no_show_consequences
    (f : DVASection6Section5_3NoShowLifecycleFacts)
    (h : DVASection6Section5_3NoShowLifecycleCompliant f) :
    f.noShowFacts.interimProtectionOrderExtended ∧
    f.noShowFacts.returnDateExtended ∧
    f.noShowFacts.complainantNotifiedOfExtendedDate :=
  ⟨h.2.1.2.1,h.2.1.2.2.1,h.2.1.2.2.2.1⟩

private def s6Section5_3NoShowLifecycleFixture :
    DVASection6Section5_3NoShowLifecycleFacts :=
  { interimOrderDurationFacts := s5InterimOrderDurationFixture
    noShowFacts := {
      route := .bothAbsent
      interimProtectionOrderInForce := True
      interimProtectionOrderExtended := True
      returnDateExtended := True
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := True
      notificationInPrescribedFormAndManner := True }
    interimOrderIdentity := 500
    extendedInterimOrderIdentity := 500
    complainantIdentity := 20
    respondentIdentity := 10 }

example : DVASection6Section5_3NoShowLifecycleCompliant
    s6Section5_3NoShowLifecycleFixture := by
  simp [DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_3NoShowLifecycleCompliant
    { s6Section5_3NoShowLifecycleFixture with
      extendedInterimOrderIdentity := 501 } := by
  simp [DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_3NoShowLifecycleCompliant
    { s6Section5_3NoShowLifecycleFixture with
      complainantIdentity := 21 } := by
  simp [DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]


/-!
# DVA section 6(2B)(a)–(b) — no-interim-order return-date disposition and party identity

The s 5(4) no-interim-order track permits, after due consideration of
previously received s 5(1) evidence, either a new oral-evidence return date
or discharge of the matter. The clerk's notice to both parties applies only
to the new-date route. This link binds the disposition to the same
DVA-defined complainant/respondent identities carried by the underlying
domestic-violence evidence.
-/

structure DVASection6Section5_4NoShowApplicationLinkFacts where
  noShowFacts : DVASection6Section5_4NoShowFacts
  respondentDomesticViolenceEvidenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts
  applicationComplainantIdentity : Nat
  applicationRespondentIdentity : Nat
  noShowComplainantIdentity : Nat
  noShowRespondentIdentity : Nat

def DVASection6Section5_4NoShowApplicationLinked
    (f : DVASection6Section5_4NoShowApplicationLinkFacts) : Prop :=
  DVASection6Section5_4NoShowRouteQualifies f.noShowFacts ∧
  DVASection1RespondentDomesticViolenceEvidenceLinkQualifies
    f.respondentDomesticViolenceEvidenceLink ∧
  f.applicationComplainantIdentity =
    DVASection1ComplainantPersonIdentity f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
  f.applicationRespondentIdentity =
    f.respondentDomesticViolenceEvidenceLink.respondentFacts.respondentIdentity ∧
  f.noShowComplainantIdentity = f.applicationComplainantIdentity ∧
  f.noShowRespondentIdentity = f.applicationRespondentIdentity

theorem dva_s6_2_b_no_interim_disposition_keeps_same_application_parties
    (f : DVASection6Section5_4NoShowApplicationLinkFacts)
    (h : DVASection6Section5_4NoShowApplicationLinked f) :
    f.noShowComplainantIdentity = f.applicationComplainantIdentity ∧
    f.noShowRespondentIdentity = f.applicationRespondentIdentity ∧
    f.applicationComplainantIdentity =
      DVASection1ComplainantPersonIdentity f.respondentDomesticViolenceEvidenceLink.complainantEvidence ∧
    f.applicationRespondentIdentity =
      f.respondentDomesticViolenceEvidenceLink.respondentFacts.respondentIdentity :=
  ⟨h.2.2.2.2.1,h.2.2.2.2.2,
    h.2.2.1,h.2.2.2.1⟩

theorem dva_s6_2_b_new_date_requires_notice_to_both_parties
    (f : DVASection6Section5_4NoShowApplicationLinkFacts)
    (h : DVASection6Section5_4NoShowApplicationLinked f)
    (hNewDate :
      f.noShowFacts.decision = .setNewReturnDateForOralEvidence) :
    f.noShowFacts.newReturnDateSet ∧
    f.noShowFacts.oralEvidenceHearingSet ∧
    f.noShowFacts.complainantNotifiedOfExtendedDate ∧
    f.noShowFacts.respondentNotifiedOfExtendedDate ∧
    f.noShowFacts.notificationInPrescribedFormAndManner := by
  have hRouteQualifies :
      f.noShowFacts.previousSection5_1EvidenceConsidered ∧
      f.noShowFacts.newReturnDateSet ∧
      f.noShowFacts.oralEvidenceHearingSet ∧
      f.noShowFacts.complainantNotifiedOfExtendedDate ∧
      f.noShowFacts.respondentNotifiedOfExtendedDate ∧
      f.noShowFacts.notificationInPrescribedFormAndManner := by
    simpa [DVASection6Section5_4NoShowRouteQualifies,hNewDate] using h.1
  exact hRouteQualifies.2

private def s6Section5_4NoShowApplicationFixture
    (complainantIdentity respondentIdentity : Nat) :
    DVASection6Section5_4NoShowApplicationLinkFacts :=
  { noShowFacts := {
      route := .bothAbsent
      previousSection5_1EvidenceConsidered := True
      decision := .setNewReturnDateForOralEvidence
      newReturnDateSet := True
      oralEvidenceHearingSet := True
      matterDischarged := False
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := True
      notificationInPrescribedFormAndManner := True }
    respondentDomesticViolenceEvidenceLink := s5s6RespondentDomesticViolenceLink
    applicationComplainantIdentity := 20
    applicationRespondentIdentity := 10
    noShowComplainantIdentity := complainantIdentity
    noShowRespondentIdentity := respondentIdentity }

example : DVASection6Section5_4NoShowApplicationLinked
    (s6Section5_4NoShowApplicationFixture 20 10) := by
  simp [DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_4NoShowApplicationLinked
    (s6Section5_4NoShowApplicationFixture 21 10) := by
  simp [DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_4NoShowApplicationLinked
    (s6Section5_4NoShowApplicationFixture 20 11) := by
  simp [DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6Section5_4NoShowApplicationLinked
    { (s6Section5_4NoShowApplicationFixture 20 10) with
      noShowFacts := {
        (s6Section5_4NoShowApplicationFixture 20 10).noShowFacts with
        decision := .dischargeMatter
        newReturnDateSet := False
        oralEvidenceHearingSet := False
        matterDischarged := True
        complainantNotifiedOfExtendedDate := False
        respondentNotifiedOfExtendedDate := False
        notificationInPrescribedFormAndManner := False } } := by
  simp [DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]


/-!
# DVA section 6(2A)(b) — discharge on complainant absence at extended date

The court may discharge the interim protection order if the complainant
does not appear on the extended date. This discretionary power is linked
to the same s 6(2A)(a) extension lifecycle, interim-order identity and
complainant identity. The model does not make discharge mandatory.
-/

structure DVASection6ExtendedDateDischargeLifecycleFacts where
  extensionLifecycle : DVASection6Section5_3NoShowLifecycleFacts
  dischargeFacts : DVASection6ExtendedDateDischargeFacts
  interimOrderIdentity : Nat
  dischargedOrderIdentity : Nat
  complainantIdentity : Nat
  absentComplainantIdentity : Nat

def DVASection6ExtendedDateDischargeLifecycleCompliant
    (f : DVASection6ExtendedDateDischargeLifecycleFacts) : Prop :=
  DVASection6Section5_3NoShowLifecycleCompliant f.extensionLifecycle ∧
  DVASection6ExtendedDateDischargePermitted f.dischargeFacts ∧
  f.interimOrderIdentity = f.extensionLifecycle.interimOrderIdentity ∧
  f.dischargedOrderIdentity = f.interimOrderIdentity ∧
  f.complainantIdentity = f.extensionLifecycle.complainantIdentity ∧
  f.absentComplainantIdentity = f.complainantIdentity

theorem dva_s6_2_a_b_discharge_is_same_extended_order_and_complainant
    (f : DVASection6ExtendedDateDischargeLifecycleFacts)
    (h : DVASection6ExtendedDateDischargeLifecycleCompliant f) :
    f.dischargedOrderIdentity =
      f.extensionLifecycle.interimOrderIdentity ∧
    f.absentComplainantIdentity =
      f.extensionLifecycle.complainantIdentity :=
  ⟨h.2.2.2.1.trans h.2.2.1,
    h.2.2.2.2.2.trans h.2.2.2.2.1⟩

theorem dva_s6_2_a_b_discharge_remains_discretionary
    (f : DVASection6ExtendedDateDischargeLifecycleFacts)
    (h : DVASection6ExtendedDateDischargeLifecycleCompliant f) :
    f.dischargeFacts.complainantAbsentOnExtendedDate ∧
    f.dischargeFacts.courtDischargesInterimProtectionOrder :=
  h.2.1

private def s6ExtendedDateDischargeLifecycleFixture :
    DVASection6ExtendedDateDischargeLifecycleFacts :=
  { extensionLifecycle := s6Section5_3NoShowLifecycleFixture
    dischargeFacts := {
      complainantAbsentOnExtendedDate := True
      courtDischargesInterimProtectionOrder := True }
    interimOrderIdentity := 500
    dischargedOrderIdentity := 500
    complainantIdentity := 20
    absentComplainantIdentity := 20 }

example : DVASection6ExtendedDateDischargeLifecycleCompliant
    s6ExtendedDateDischargeLifecycleFixture := by
  simp [DVASection6ExtendedDateDischargeLifecycleCompliant,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection6ExtendedDateDischargePermitted,
    s6ExtendedDateDischargeLifecycleFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6ExtendedDateDischargeLifecycleCompliant
    { s6ExtendedDateDischargeLifecycleFixture with
      dischargedOrderIdentity := 501 } := by
  simp [DVASection6ExtendedDateDischargeLifecycleCompliant,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection6ExtendedDateDischargePermitted,
    s6ExtendedDateDischargeLifecycleFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6ExtendedDateDischargeLifecycleCompliant
    { s6ExtendedDateDischargeLifecycleFixture with
      absentComplainantIdentity := 21 } := by
  simp [DVASection6ExtendedDateDischargeLifecycleCompliant,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection6ExtendedDateDischargePermitted,
    s6ExtendedDateDischargeLifecycleFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]


/-!
# DVA section 6(2A)(a) — clerk identity for extended-date notifications

The mandatory notification of the extended return date is assigned to the
DVA-defined clerk of the court. This bridge binds the notification actor to
the same qualified clerk identity; it does not import external appointment
criteria beyond the DVA's opaque cross-reference.
-/

structure DVASection6Section5_3NoShowClerkLinkFacts where
  lifecycle : DVASection6Section5_3NoShowLifecycleFacts
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  notificationClerkIdentity : Nat
  complainantNotificationRecipientIdentity : Nat
  respondentNotificationRecipientIdentity : Nat

def DVASection6Section5_3NoShowClerkLinked
    (f : DVASection6Section5_3NoShowClerkLinkFacts) : Prop :=
  DVASection6Section5_3NoShowLifecycleCompliant f.lifecycle ∧
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  f.notificationClerkIdentity = f.clerkIdentity ∧
  f.complainantNotificationRecipientIdentity =
    f.lifecycle.complainantIdentity ∧
  (match f.lifecycle.noShowFacts.route with
   | .respondentAppearsComplainantAbsent => True
   | .bothAbsent =>
       f.respondentNotificationRecipientIdentity =
         f.lifecycle.respondentIdentity)

theorem dva_s6_2_a_notification_is_by_same_DVA_defined_clerk
    (f : DVASection6Section5_3NoShowClerkLinkFacts)
    (h : DVASection6Section5_3NoShowClerkLinked f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
    f.clerkFacts.personIdentity = f.notificationClerkIdentity := by
  rcases h with ⟨_,hQualified,hClerkIdentity,hNotificationClerk,_,_⟩
  exact ⟨hQualified,hClerkIdentity.trans hNotificationClerk.symm⟩

theorem dva_s6_2_a_notification_recipients_follow_absence_route
    (f : DVASection6Section5_3NoShowClerkLinkFacts)
    (h : DVASection6Section5_3NoShowClerkLinked f)
    (hBothAbsent : f.lifecycle.noShowFacts.route = .bothAbsent) :
    f.complainantNotificationRecipientIdentity =
      f.lifecycle.complainantIdentity ∧
    f.respondentNotificationRecipientIdentity =
      f.lifecycle.respondentIdentity := by
  have hRecipients := h.2.2.2.2
  simpa [hBothAbsent] using hRecipients

private def s6Section5_3NoShowClerkLinkFixture :
    DVASection6Section5_3NoShowClerkLinkFacts :=
  { lifecycle := s6Section5_3NoShowLifecycleFixture
    clerkIdentity := 60
    clerkFacts := {
      personIdentity := 60
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    notificationClerkIdentity := 60
    complainantNotificationRecipientIdentity := 20
    respondentNotificationRecipientIdentity := 10 }

example : DVASection6Section5_3NoShowClerkLinked
    s6Section5_3NoShowClerkLinkFixture := by
  simp [DVASection6Section5_3NoShowClerkLinked,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_3NoShowClerkLinkFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_3NoShowClerkLinked
    { s6Section5_3NoShowClerkLinkFixture with
      notificationClerkIdentity := 61 } := by
  simp [DVASection6Section5_3NoShowClerkLinked,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_3NoShowClerkLinkFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

/-!
# DVA section 6(2B)(b) — conditional clerk identity for new-date notice

The clerk-notification duty exists only when the court chooses the new
oral-evidence return date. On discharge, this notice route is not triggered.
-/

structure DVASection6Section5_4NoShowClerkLinkFacts where
  applicationLink : DVASection6Section5_4NoShowApplicationLinkFacts
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  notificationClerkIdentity : Nat
  complainantNotificationRecipientIdentity : Nat
  respondentNotificationRecipientIdentity : Nat

def DVASection6Section5_4NoShowClerkLinked
    (f : DVASection6Section5_4NoShowClerkLinkFacts) : Prop :=
  DVASection6Section5_4NoShowApplicationLinked f.applicationLink ∧
  (match f.applicationLink.noShowFacts.decision with
   | .setNewReturnDateForOralEvidence =>
       DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
       f.clerkFacts.personIdentity = f.clerkIdentity ∧
       f.notificationClerkIdentity = f.clerkIdentity ∧
       f.complainantNotificationRecipientIdentity =
         f.applicationLink.applicationComplainantIdentity ∧
       f.respondentNotificationRecipientIdentity =
         f.applicationLink.applicationRespondentIdentity
   | .dischargeMatter => True)

theorem dva_s6_2_b_new_date_notification_uses_DVA_defined_clerk
    (f : DVASection6Section5_4NoShowClerkLinkFacts)
    (h : DVASection6Section5_4NoShowClerkLinked f)
    (hNewDate :
      f.applicationLink.noShowFacts.decision =
        .setNewReturnDateForOralEvidence) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
    f.clerkFacts.personIdentity = f.notificationClerkIdentity := by
  have hActor :
      DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity ∧
      f.notificationClerkIdentity = f.clerkIdentity ∧
      f.complainantNotificationRecipientIdentity =
        f.applicationLink.applicationComplainantIdentity ∧
      f.respondentNotificationRecipientIdentity =
        f.applicationLink.applicationRespondentIdentity := by
    simpa [hNewDate] using h.2
  exact ⟨hActor.1,hActor.2.1.trans hActor.2.2.1.symm⟩

theorem dva_s6_2_b_new_date_notification_recipients_are_same_application_parties
    (f : DVASection6Section5_4NoShowClerkLinkFacts)
    (h : DVASection6Section5_4NoShowClerkLinked f)
    (hNewDate :
      f.applicationLink.noShowFacts.decision =
        .setNewReturnDateForOralEvidence) :
    f.complainantNotificationRecipientIdentity =
      f.applicationLink.applicationComplainantIdentity ∧
    f.respondentNotificationRecipientIdentity =
      f.applicationLink.applicationRespondentIdentity := by
  have hRecipients :
      DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity ∧
      f.notificationClerkIdentity = f.clerkIdentity ∧
      f.complainantNotificationRecipientIdentity =
        f.applicationLink.applicationComplainantIdentity ∧
      f.respondentNotificationRecipientIdentity =
        f.applicationLink.applicationRespondentIdentity := by
    simpa [hNewDate] using h.2
  exact ⟨hRecipients.2.2.2.1,hRecipients.2.2.2.2⟩

private def s6Section5_4NoShowClerkLinkFixture :
    DVASection6Section5_4NoShowClerkLinkFacts :=
  { applicationLink := s6Section5_4NoShowApplicationFixture 20 10
    clerkIdentity := 70
    clerkFacts := {
      personIdentity := 70
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    notificationClerkIdentity := 70
    complainantNotificationRecipientIdentity := 20
    respondentNotificationRecipientIdentity := 10 }

example : DVASection6Section5_4NoShowClerkLinked
    s6Section5_4NoShowClerkLinkFixture := by
  simp [DVASection6Section5_4NoShowClerkLinked,
    DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_4NoShowClerkLinkFixture,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_4NoShowClerkLinked
    { s6Section5_4NoShowClerkLinkFixture with
      notificationClerkIdentity := 71 } := by
  simp [DVASection6Section5_4NoShowClerkLinked,
    DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_4NoShowClerkLinkFixture,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : DVASection6Section5_4NoShowClerkLinked
    { s6Section5_4NoShowClerkLinkFixture with
      applicationLink := {
        (s6Section5_4NoShowApplicationFixture 20 10) with
        noShowFacts := {
          (s6Section5_4NoShowApplicationFixture 20 10).noShowFacts with
          decision := .dischargeMatter
          newReturnDateSet := False
          oralEvidenceHearingSet := False
          matterDischarged := True
          complainantNotifiedOfExtendedDate := False
          respondentNotifiedOfExtendedDate := False
          notificationInPrescribedFormAndManner := False } } } := by
  simp [DVASection6Section5_4NoShowClerkLinked,
    DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_4NoShowClerkLinkFixture,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]


example : ¬ DVASection6Section5_3NoShowClerkLinked
    { s6Section5_3NoShowClerkLinkFixture with
      respondentNotificationRecipientIdentity := 11 } := by
  simp [DVASection6Section5_3NoShowClerkLinked,
    DVASection6Section5_3NoShowLifecycleCompliant,
    DVASection5InterimOrderDurationQualifies,
    DVASection5InterimOrderEffectQualifies,DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies,
    DVASection6Section5_3NoShowDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_3NoShowClerkLinkFixture,
    s6Section5_3NoShowLifecycleFixture,s5InterimOrderDurationFixture,
    s5InterimOrderEffectFixture,s5s6RespondentDomesticViolenceLink,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceFacts,s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]

example : ¬ DVASection6Section5_4NoShowClerkLinked
    { s6Section5_4NoShowClerkLinkFixture with
      respondentNotificationRecipientIdentity := 11 } := by
  simp [DVASection6Section5_4NoShowClerkLinked,
    DVASection6Section5_4NoShowApplicationLinked,
    DVASection6Section5_4NoShowRouteQualifies,
    DVASection1ClerkOfCourtQualifies,
    s6Section5_4NoShowClerkLinkFixture,
    s6Section5_4NoShowApplicationFixture,
    s5s6RespondentDomesticViolenceLink,s5s6RespondentFacts,
    s5s6DomesticRelationshipEvidence,s5s6DomesticViolenceFacts,
    s5s6DomesticViolenceQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CoerciveBehaviourQualifies]


/- Sexual abuse is an independent section 1 form. Its four alternative
effects are consumed through the domestic-violence umbrella and respondent
link in the s 5(2) interim-order prima-facie evidence gateway. The DVA's
express independence from external sexual-offence classification is retained. -/
private def s5s6SexualAbuseDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .sexualAbuse
    evidence := .sexualAbuse {
      complainantIdentity := 20
      conductAbusesComplainant := True
      conductHumiliatesComplainant := False
      conductDegradesComplainant := False
      conductOtherwiseViolatesSexualIntegrity := False
      constitutesSexualOffenceUnderReferencedAct := False } }

private def s5s6SexualAbuseRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6SexualAbuseDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6SexualAbuseRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6SexualAbuseRespondentDomesticViolenceLink,
    s5s6SexualAbuseDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1SexualAbuseQualifies]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6SexualAbuseDomesticViolenceFacts with
          evidence := .sexualAbuse {
            complainantIdentity := 21
            conductAbusesComplainant := True
            conductHumiliatesComplainant := False
            conductDegradesComplainant := False
            conductOtherwiseViolatesSexualIntegrity := False
            constitutesSexualOffenceUnderReferencedAct := False } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6SexualAbuseDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1SexualAbuseQualifies]


/- Spiritual abuse is a distinct section 1 form. This fixture carries the
constitutional-freedom prevention route, with one of the listed interests,
through the section 1 umbrella and respondent link into s 5(2). -/
private def s5s6SpiritualAbuseDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .spiritualAbuse
    evidence := .spiritualAbuse {
      mechanism := .preventionOfConstitutionalFreedom
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      complainantPreventedFromExercisingConstitutionalFreedom := True
      spiritualFreedomInterferences := [.conscience] } }

private def s5s6SpiritualAbuseRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6SpiritualAbuseDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6SpiritualAbuseRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6SpiritualAbuseRespondentDomesticViolenceLink,
    s5s6SpiritualAbuseDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6SpiritualAbuseDomesticViolenceFacts with
          evidence := .spiritualAbuse {
            mechanism := .preventionOfConstitutionalFreedom
            respondentIdentity := 10
            actorIdentity := 99
            complainantIdentity := 20
            complainantPreventedFromExercisingConstitutionalFreedom := True
            spiritualFreedomInterferences := [.conscience] } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6SpiritualAbuseDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1SpiritualAbuseQualifies,
    DVASection1SpiritualAbuseActorLinked]


/- Elder abuse requires both the opaque Older Persons Act s 30(2)
qualification and the DVA's own domestic-relationship condition. The
older-person identity is the complainant; the relationship and actor are
bound to the same complainant/respondent pair. -/
private def s5s6ElderAbuseDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .elderAbuse
    evidence := .elderAbuse {
      respondentIdentity := 10
      actorIdentity := 10
      complainantIdentity := 20
      olderPersonIdentity := 20
      domesticRelationshipEvidence := s5s6DomesticRelationshipEvidence
      abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } }

private def s5s6ElderAbuseRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6ElderAbuseDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ElderAbuseRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6ElderAbuseRespondentDomesticViolenceLink,
    s5s6ElderAbuseDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6ElderAbuseDomesticViolenceFacts with
          evidence := .elderAbuse {
            respondentIdentity := 10
            actorIdentity := 10
            complainantIdentity := 20
            olderPersonIdentity := 30
            domesticRelationshipEvidence := s5s6DomesticRelationshipEvidence
            abuseOfThisComplainantAsAnOlderPersonAsContemplatedInDVAReference := True } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6ElderAbuseDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ElderAbuseQualifies,
    DVASection1ElderAbuseDomesticRelationshipLinked]


/- Intimidation's common compulsion intent and lawful-choice condition apply
to every route. This fixture uses physical violence against another person,
with the intent directed at compelling the complainant, and carries that
typed form into the s 5(2) prima-facie evidence gateway. -/
private def s5s6IntimidationDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .intimidation
    evidence := .intimidation {
      complainantIdentity := 20
      route := .physicalViolence 30 True
      intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
      compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
      lawfulRightForCompelledChoice := True } }

private def s5s6IntimidationRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6IntimidationDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6IntimidationRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6IntimidationRespondentDomesticViolenceLink,
    s5s6IntimidationDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1IntimidationQualifies,
    DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6IntimidationDomesticViolenceFacts with
          evidence := .intimidation {
            complainantIdentity := 20
            route := .physicalViolence 30 True
            intentToCompelComplainantToDoOrAbstainFromLawfulAct := True
            compelledChoice := .abstainFromSomethingComplainantHasLawfulRightToDo
            lawfulRightForCompelledChoice := False } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6IntimidationDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1IntimidationQualifies,
    DVASection1IntimidationRouteQualifies,
    DVASection1IntimidationElectronicEvidenceQualifies]


/- The non-consensual monitoring/tracking paragraph of harassment is a
distinct section 1 route. This positive fixture carries it through the
umbrella and respondent link into the s 5(2) interim-order gateway. -/
private def s5s6HarassmentDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .harassment
    evidence := .harassment {
      mechanism := .nonConsensualMonitoringOrTracking
      complainantIdentity := 20
      targetIdentity := 20
      target := .complainant
      monitoringOrTrackingOfMovementsActivitiesOrAssociations := True
      complainantConsentedToMonitoringOrTracking := False } }

private def s5s6HarassmentRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6HarassmentDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6HarassmentRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6HarassmentRespondentDomesticViolenceLink,
    s5s6HarassmentDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1HarassmentQualifies,
    DVASection1HarassmentQualifiesUnder,
    DVASection1HarassmentComplainantTargeted]


/- Paragraph (j) is a residual domestic-violence form only where the
behaviour is towards the complainant, is other than forms (a)–(i), and
causes actual harm or inspires a reasonable belief of harm. This positive
fixture carries the actual-harm alternative into s 5(2). -/
private def s5s6ResidualDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .residualConduct
    evidence := .residualConduct {
      respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      behaviourNature := .threatening
      behaviourTowardsComplainant := True
      isOtherBehaviourThanFormsAThroughI := True
      actualHarmToComplainant := True
      inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } }

private def s5s6ResidualRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6ResidualDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ResidualRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6ResidualRespondentDomesticViolenceLink,
    s5s6ResidualDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6ResidualDomesticViolenceFacts with
          evidence := .residualConduct {
            respondentIdentity := 10
            actorIdentity := 10
            actorAttribution := .respondent
            complainantIdentity := 20
            behaviourNature := .threatening
            behaviourTowardsComplainant := True
            isOtherBehaviourThanFormsAThroughI := True
            actualHarmToComplainant := False
            inspiresReasonableBeliefHarmMayBeCausedToComplainant := False } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6ResidualDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ResidualDomesticViolenceQualifies,
    DVASection1RespondentAttributionQualifies]


/- Unauthorised entry into a complainant's permanent residence is one
section 1 form. It requires actual entry, absence of consent and, for
residence premises, that the parties do not share that residence. -/
private def s5s6UnauthorisedEntryDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .unauthorisedEntry
    evidence := .unauthorisedEntry {
      respondentIdentity := 10
      actorIdentity := 10
      actorAttribution := .respondent
      complainantIdentity := 20
      premisesIdentity := 30
      premisesKind := .permanentResidence
      entryOccurred := True
      complainantConsentGiven := False
      partiesShareSameResidence := False } }

private def s5s6UnauthorisedEntryRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6UnauthorisedEntryDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6UnauthorisedEntryRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6UnauthorisedEntryRespondentDomesticViolenceLink,
    s5s6UnauthorisedEntryDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]

example : ¬ DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink := {
        respondentFacts := s5s6RespondentFacts
        complainantEvidence := s5s6ComplainantEvidence
        domesticViolenceFacts := {
          s5s6UnauthorisedEntryDomesticViolenceFacts with
          evidence := .unauthorisedEntry {
            respondentIdentity := 10
            actorIdentity := 10
            actorAttribution := .respondent
            complainantIdentity := 20
            premisesIdentity := 30
            premisesKind := .permanentResidence
            entryOccurred := True
            complainantConsentGiven := True
            partiesShareSameResidence := False } } }
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    s5s6UnauthorisedEntryDomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1UnauthorisedEntryQualifies,
    DVASection1RespondentAttributionQualifies]


/- The second coercive-behaviour alternative is independently exercised:
compelling the complainant to do something they have a lawful right to
abstain from doing. -/
private def s5s6CoerciveActionDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .coerciveBehaviour
    evidence := .coerciveBehaviour {
      mechanism := .compelComplainantToDoActTheyMayLawfullyAbstainFrom
      complainantIdentity := 20
      complainantWasCompelledOrForced := True
      complainantHasLawfulRightToAbstainFromAct := True } }

private def s5s6CoerciveActionRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6CoerciveActionDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6CoerciveActionRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6CoerciveActionRespondentDomesticViolenceLink,
    s5s6CoerciveActionDomesticViolenceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1CoerciveBehaviourQualifies]

/- The second controlling-behaviour effect (subservience) independently
reaches s 5(2) without requiring any of the four non-exhaustive illustrations. -/
private def s5s6ControllingSubservienceFacts :
    DVASection1ControllingBehaviourFacts :=
  { respondentIdentity := 10
    actorIdentity := 10
    complainantIdentity := 20
    behaviourTowardsComplainant := True
    effects := [.makesComplainantSubservientToRespondent]
    expressIllustrationsPresent := [] }

private def s5s6ControllingSubservienceDomesticViolenceFacts :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .controllingBehaviour
    evidence := .controllingBehaviour s5s6ControllingSubservienceFacts }

private def s5s6ControllingSubservienceRespondentDomesticViolenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s5s6RespondentFacts
    complainantEvidence := s5s6ComplainantEvidence
    domesticViolenceFacts := s5s6ControllingSubservienceDomesticViolenceFacts }

example : DVASection5InterimProtectionOrderDutyApplies
    { applicationSubmittedUnderSection4_1_b := True
      applicationComplainantIdentity := 20
      applicationRespondentIdentity := 10
      respondentNoticeGiven := False
      respondentDomesticViolenceEvidenceLink :=
        s5s6ControllingSubservienceRespondentDomesticViolenceLink
      courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
      complainantSufferingOrMaySufferHarmAsResult := True
      issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
      applicationCourtFacts := {
        courtIdentity := 1
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      applicationCourtIdentity := 1
      interimProtectionOrderIssued := False } := by
  simp [DVASection5InterimProtectionOrderDutyApplies,DVASection1CourtQualifies, DVASection1CourtQualifies,
    s5s6ControllingSubservienceRespondentDomesticViolenceLink,
    s5s6ControllingSubservienceDomesticViolenceFacts,
    s5s6ControllingSubservienceFacts,
    s5s6RespondentFacts,s5s6DomesticRelationshipEvidence,
    s5s6DomesticViolenceFacts,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    s5s6ComplainantEvidence,s5s6ChildInCareComplainantEvidence,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    DVASection1ControllingBehaviourQualifies]

/-! U-299 alternatives: the ordinary-relational reading permits a witness
distinct from the proceeding complainant, but binds the request to that
witness identity and keeps the relationship proposition explicit/opaque. -/

example : DVASection6CrossExaminationRestrictionPermittedUnder
    .ordinaryRelationalMeaning
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator :=  .ordinaryDomesticRelationshipWitnessRequest
        { witnessIdentity := 30
          respondentIdentity := 10
          relationshipEstablished := True }
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermittedUnder
    .ordinaryRelationalMeaning
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 31
      externalSections51A51CApply := False
      initiator :=  .ordinaryDomesticRelationshipWitnessRequest
        { witnessIdentity := 30
          respondentIdentity := 10
          relationshipEstablished := True }
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermittedUnder
    .ordinaryRelationalMeaning
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator :=  .ordinaryDomesticRelationshipWitnessRequest
        { witnessIdentity := 30
          respondentIdentity := 10
          relationshipEstablished := False }
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermittedUnder
    .ordinaryRelationalMeaning
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator := .ordinaryDomesticRelationshipWitnessRequest
        { witnessIdentity := 30
          respondentIdentity := 11
          relationshipEstablished := True }
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermittedUnder
    .section1DefinedTerm
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator := .ordinaryDomesticRelationshipWitnessRequest
        { witnessIdentity := 30
          respondentIdentity := 10
          relationshipEstablished := True }
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder]

example : ¬ DVASection6CrossExaminationRestrictionPermittedUnder
    .ordinaryRelationalMeaning
    { complainantIdentity := 20
      respondentIdentity := 10
      requestingPartyIdentity := some 30
      externalSections51A51CApply := False
      initiator := .domesticRelationshipWitnessRequest s6DomesticRelationshipWitnessFacts
      respondentHasLegalRepresentative := False
      interestsOfJustice := True
      courtOrdersRestriction := True
      respondentDirectCrossExaminationPermitted := False
      respondentMustPutQuestionsToCourt := True
      courtRepeatsQuestionAccurately := True } := by
  simp [DVASection6CrossExaminationRestrictionPermittedUnder,
    s6DomesticRelationshipWitnessFacts,
    DVASection1DomesticRelationshipEstablished]


end DomesticViolenceAct
