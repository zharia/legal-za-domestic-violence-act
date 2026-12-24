import DomesticViolence.InterimOrders

namespace DomesticViolenceAct

/-- Section 6(1): non-appearance after an interim order permits/makes
mandatory a final order only on proper service and prima facie evidence. -/
structure Section6NoAppearanceAfterInterim where
  respondentDidNotAppearOnSection5_3ReturnDate : Prop
  properServiceEffected : Prop
  applicationContainsPrimaFacieEvidenceOfDomesticViolence : Prop

def Section6FinalOrderMustIssueAfterInterimNonAppearance
    (f : Section6NoAppearanceAfterInterim) : Prop :=
  f.respondentDidNotAppearOnSection5_3ReturnDate ∧
    f.properServiceEffected ∧
    f.applicationContainsPrimaFacieEvidenceOfDomesticViolence

/-- Section 6(1A): non-appearance after the no-interim/show-cause route
requires proper service, a hearing, consideration of prior and further
evidence, and a balance-of-probabilities finding. -/
structure Section6NoAppearanceWithoutInterim where
  respondentDidNotAppearOnSection5_4ReturnDate : Prop
  properServiceEffected : Prop
  hearingHeld : Prop
  priorSection5_1EvidenceConsidered : Prop
  courtDirectsFurtherEvidence : Prop
  furtherAffidavitOrOralEvidenceConsidered : Prop
  balanceOfProbabilitiesDomesticViolenceFinding : Prop

def Section6FinalOrderMustIssueWithoutInterimNonAppearance
    (f : Section6NoAppearanceWithoutInterim) : Prop :=
  f.respondentDidNotAppearOnSection5_4ReturnDate ∧
    f.properServiceEffected ∧ f.hearingHeld ∧
    f.priorSection5_1EvidenceConsidered ∧
    (f.courtDirectsFurtherEvidence →
      f.furtherAffidavitOrOralEvidenceConsidered) ∧
    f.balanceOfProbabilitiesDomesticViolenceFinding

/-- Section 6(2): an opposed return-date hearing considers prior and further
evidence. A factual dispute, where a party applies for an adjournment,
requires both adjournment and extension of the interim order. -/
structure Section6OpposedHearing where
  respondentAppearsToOppose : Prop
  priorSection5_1EvidenceConsidered : Prop
  courtDirectsFurtherEvidence : Prop
  furtherAffidavitOrOralEvidenceConsidered : Prop
  disputeOfFactExists : Prop
  partyAppliesForAdjournment : Prop
  proceedingsAdjourned : Prop
  interimOrderExtended : Prop

def Section6OpposedHearingCompliant (f : Section6OpposedHearing) : Prop :=
  f.respondentAppearsToOppose →
    (f.priorSection5_1EvidenceConsidered ∧
      (f.courtDirectsFurtherEvidence →
        f.furtherAffidavitOrOralEvidenceConsidered) ∧
      (f.disputeOfFactExists ∧ f.partyAppliesForAdjournment →
        (f.proceedingsAdjourned ∧ f.interimOrderExtended)))

/-- Section 6(2A): on the interim-order route, where respondent appears
but complainant does not, or neither appears, the court must extend both
the interim order and return date. Notification recipients depend on who
failed to appear. -/
structure Section6InterimRouteNonAppearance where
  returnDateUnderSection5_3 : Prop
  respondentAppears : Prop
  complainantAppears : Prop
  interimOrderExtended : Prop
  returnDateExtended : Prop
  complainantNotified : Prop
  respondentNotifiedWhereBothAbsent : Prop
  complainantAbsentOnExtendedDate : Prop
  interimOrderDischargedOnExtendedDate : Prop

def Section6InterimRouteNonAppearanceCompliant
    (f : Section6InterimRouteNonAppearance) : Prop :=
  (f.returnDateUnderSection5_3 ∧
    ((f.respondentAppears ∧ ¬ f.complainantAppears) ∨
      (¬ f.respondentAppears ∧ ¬ f.complainantAppears))) →
    (f.interimOrderExtended ∧ f.returnDateExtended ∧
      f.complainantNotified ∧
      ((¬ f.respondentAppears) → f.respondentNotifiedWhereBothAbsent))

/-- The court may discharge on the extended date if the complainant again
does not appear; discharge is not encoded as mandatory. -/
def Section6InterimDischargePermitted
    (f : Section6InterimRouteNonAppearance) : Prop :=
  f.interimOrderDischargedOnExtendedDate →
    f.complainantAbsentOnExtendedDate

/-- Section 6(2B): on the no-interim route, after due consideration of
previous evidence, the court may set a new oral-evidence date or discharge
the matter when respondent appears but complainant does not, or both are
absent. -/
structure Section6NoInterimRouteNonAppearance where
  returnDateUnderSection5_4 : Prop
  respondentAppears : Prop
  complainantAppears : Prop
  priorEvidenceDulyConsidered : Prop
  newReturnDateForOralEvidenceSet : Prop
  matterDischarged : Prop
  partiesNotifiedOfExtendedDate : Prop

def Section6NoInterimRouteNonAppearancePermitted
    (f : Section6NoInterimRouteNonAppearance) : Prop :=
  f.returnDateUnderSection5_4 ∧
    ((f.respondentAppears ∧ ¬ f.complainantAppears) ∨
      (¬ f.respondentAppears ∧ ¬ f.complainantAppears)) ∧
    f.priorEvidenceDulyConsidered ∧
    (f.newReturnDateForOralEvidenceSet ∨ f.matterDischarged) ∧
    (f.newReturnDateForOralEvidenceSet → f.partiesNotifiedOfExtendedDate)

/-- Section 6(3)(b): where the statutory special-witness procedure does not
apply, the court may, in the interests of justice, prohibit direct
cross-examination by an unrepresented respondent and require questions to
be put through the court. -/
structure Section6ProtectedQuestioningFacts where
  specialMagistratesCourtsActProcedureApplies : Prop
  respondentUnrepresented : Prop
  interestsOfJusticeRequireProtection : Prop
  courtOrdersQuestionsThroughCourt : Prop

def Section6ProtectedQuestioningPermitted
    (f : Section6ProtectedQuestioningFacts) : Prop :=
  ¬ f.specialMagistratesCourtsActProcedureApplies ∧
    f.respondentUnrepresented ∧ f.interestsOfJusticeRequireProtection ∧
    f.courtOrdersQuestionsThroughCourt

/-- Section 6(4): after an opposed hearing, a final order must issue if the
court finds domestic violence on a balance of probabilities. -/
structure Section6FinalFinding where
  hearingUnderSection6_2Completed : Prop
  balanceOfProbabilitiesDomesticViolenceFinding : Prop

def Section6FinalOrderMustIssueAfterHearing
    (f : Section6FinalFinding) : Prop :=
  f.hearingUnderSection6_2Completed ∧
    f.balanceOfProbabilitiesDomesticViolenceFinding

/-- Section 1 "court" qualification for the three final-order decision
routes in section 6(1), (1A) and (4). Identity tokens correlate the court
conducting the proceeding, the court issuing the final order and the
qualification record. -/
structure Section6FinalOrderCourtDefinitionLink where
  proceedingsCourtIdentity : Nat
  finalOrderDecisionCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section6FinalOrderCourtDefinitionLinked
    (link : Section6FinalOrderCourtDefinitionLink) : Prop :=
  link.proceedingsCourtIdentity = link.finalOrderDecisionCourtIdentity ∧
    link.finalOrderDecisionCourtIdentity = link.qualificationCourtIdentity ∧
    IsDvaCourt link.courtQualification

def Section6InterimNonAppearanceFinalOrderCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6NoAppearanceAfterInterim) : Prop :=
  Section6FinalOrderMustIssueAfterInterimNonAppearance facts ∧
    Section6FinalOrderCourtDefinitionLinked link

def Section6NoInterimNonAppearanceFinalOrderCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6NoAppearanceWithoutInterim) : Prop :=
  Section6FinalOrderMustIssueWithoutInterimNonAppearance facts ∧
    Section6FinalOrderCourtDefinitionLinked link

def Section6HearingFinalOrderCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6FinalFinding) : Prop :=
  Section6FinalOrderMustIssueAfterHearing facts ∧
    Section6FinalOrderCourtDefinitionLinked link

def Section6OpposedHearingCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6OpposedHearing) : Prop :=
  Section6OpposedHearingCompliant facts ∧
    (facts.respondentAppearsToOppose →
      Section6FinalOrderCourtDefinitionLinked link)

def Section6InterimRouteNonAppearanceTriggered
    (facts : Section6InterimRouteNonAppearance) : Prop :=
  facts.returnDateUnderSection5_3 ∧
    ((facts.respondentAppears ∧ ¬ facts.complainantAppears) ∨
      (¬ facts.respondentAppears ∧ ¬ facts.complainantAppears))

def Section6InterimRouteCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6InterimRouteNonAppearance) : Prop :=
  Section6InterimRouteNonAppearanceCompliant facts ∧
    Section6InterimDischargePermitted facts ∧
    (Section6InterimRouteNonAppearanceTriggered facts →
      Section6FinalOrderCourtDefinitionLinked link)

def Section6NoInterimRouteCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6NoInterimRouteNonAppearance) : Prop :=
  Section6NoInterimRouteNonAppearancePermitted facts ∧
    Section6FinalOrderCourtDefinitionLinked link

def Section6ProtectedQuestioningCourtLinked
    (link : Section6FinalOrderCourtDefinitionLink)
    (facts : Section6ProtectedQuestioningFacts) : Prop :=
  Section6ProtectedQuestioningPermitted facts ∧
    Section6FinalOrderCourtDefinitionLinked link

theorem section6_final_order_decision_requires_same_defined_court
    (link : Section6FinalOrderCourtDefinitionLink)
    (h : Section6FinalOrderCourtDefinitionLinked link) :
    link.proceedingsCourtIdentity = link.finalOrderDecisionCourtIdentity ∧
      link.finalOrderDecisionCourtIdentity = link.qualificationCourtIdentity ∧
      IsDvaCourt link.courtQualification := h

/-- Section 6(5)-(6): service, forwarding and repository duties after
issuance of a final protection order. -/
structure Section6FinalOrderAdministration where
  finalOrderIssued : Prop
  originalOrderServedOnRespondentWithin48HoursOrAsSoonAsReasonablyPossible : Prop
  servedByClerkSheriffOrIdentifiedPeaceOfficer : Prop
  certifiedOrderAndOriginalWarrantServedOnComplainant : Prop
  orderAndWarrantForwardedImmediatelyToChosenPoliceStation : Prop
  finalOrderCaptured : Prop
  warrantCaptured : Prop
  respondentServiceReturnCaptured : Prop
  complainantServiceReturnsCaptured : Prop
  forwardingClerkIdentity : Nat

def Section6FinalOrderAdministrationCompliant
    (f : Section6FinalOrderAdministration) : Prop :=
  f.finalOrderIssued →
    (f.originalOrderServedOnRespondentWithin48HoursOrAsSoonAsReasonablyPossible ∧
      f.servedByClerkSheriffOrIdentifiedPeaceOfficer ∧
      f.certifiedOrderAndOriginalWarrantServedOnComplainant ∧
      f.orderAndWarrantForwardedImmediatelyToChosenPoliceStation ∧
      f.finalOrderCaptured ∧ f.warrantCaptured ∧
      f.respondentServiceReturnCaptured ∧ f.complainantServiceReturnsCaptured)

/-- Section 6(7): final-order effectiveness depends on service of its
existence and content; it remains in force until set aside, and appeal alone
does not suspend execution. -/
structure Section6FinalOrderStatus where
  finalOrderIssued : Prop
  existenceAndContentServedOnRespondent : Prop
  setAside : Prop
  limitedPeriodUnderSection5COr7_7_b : Prop
  limitedPeriodExpired : Prop
  appealNoted : Prop
  separateSuspensionOrder : Prop

def Section6FinalOrderEffective (f : Section6FinalOrderStatus) : Prop :=
  f.finalOrderIssued ∧ f.existenceAndContentServedOnRespondent

def Section6FinalOrderRemainsInForce (f : Section6FinalOrderStatus) : Prop :=
  f.finalOrderIssued ∧ ¬ f.setAside ∧
    ¬ (f.limitedPeriodUnderSection5COr7_7_b ∧ f.limitedPeriodExpired)

def Section6AppealDoesNotAutomaticallySuspend
    (f : Section6FinalOrderStatus) : Prop :=
  f.appealNoted → f.separateSuspensionOrder

theorem section6_final_order_effect_requires_service
    (f : Section6FinalOrderStatus) (h : Section6FinalOrderEffective f) :
    f.finalOrderIssued ∧ f.existenceAndContentServedOnRespondent := h

theorem section6_appeal_alone_is_not_a_stay
    (f : Section6FinalOrderStatus)
    (hAppeal : f.appealNoted)
    (hNoStay : ¬ f.separateSuspensionOrder) :
    ¬ Section6AppealDoesNotAutomaticallySuspend f := by
  intro h
  exact hNoStay (h hAppeal)

/-- The two complainant non-appearance pathways in section 6 are tied
to different return-date tracks: s 5(3) follows an issued interim order;
s 5(4) is the no-interim-order notice route. -/
inductive Section6ReturnDateTrack
  | interimOrderUnderSection5Subsection3
  | noInterimOrderUnderSection5Subsection4
  deriving DecidableEq, Repr

/-- Section 6(2A)(a) applies only to the s 5(3) interim-order return date.
When the complainant is absent, the court must extend the interim order and
return date. The clerk notifies the complainant, and also notifies the
respondent when both parties were absent, in the prescribed form and manner. -/
structure Section6MandatoryExtensionNoticeFacts where
  returnDateTrack : Section6ReturnDateTrack
  complainantAppeared : Prop
  respondentAppeared : Prop
  interimOrderExtended : Prop
  returnDateExtended : Prop
  complainantNotifiedOfExtendedDate : Prop
  respondentNotifiedOfExtendedDate : Prop
  noticeInPrescribedFormAndManner : Prop
  notificationClerkIdentity : Nat

def Section6MandatoryExtensionNoticeCompliant
    (f : Section6MandatoryExtensionNoticeFacts) : Prop :=
  f.returnDateTrack = .interimOrderUnderSection5Subsection3 ∧
  (¬ f.complainantAppeared →
    (f.interimOrderExtended ∧
      f.returnDateExtended ∧
      f.complainantNotifiedOfExtendedDate ∧
      (¬ f.respondentAppeared → f.respondentNotifiedOfExtendedDate) ∧
      f.noticeInPrescribedFormAndManner))

/-- Section 6(2B)(a): after due consideration of previously received
evidence, the court may set a new date for oral evidence or discharge the
matter. The option type preserves the court's discretion not to exercise
either power. -/
inductive Section6NonAppearanceDisposition
  | newReturnDateForOralEvidence
  | matterDischarged
  deriving DecidableEq, Repr

/-- Section 6(2B)(b) belongs only to the s 5(4) no-interim-order
return-date track. The clerk's prescribed notice is required only when the
court chooses the new-return-date branch, not when it discharges the matter
or declines to exercise the subsection (2B) power. -/
structure Section6DiscretionaryNewDateNoticeFacts where
  returnDateTrack : Section6ReturnDateTrack
  complainantAppeared : Prop
  respondentAppeared : Prop
  disposition : Option Section6NonAppearanceDisposition
  previouslyReceivedEvidenceConsidered : Prop
  complainantNotifiedOfNewDate : Prop
  respondentNotifiedOfNewDate : Prop
  noticeInPrescribedFormAndManner : Prop
  notificationClerkIdentity : Nat

def Section6DiscretionaryNewDateNoticeCompliant
    (f : Section6DiscretionaryNewDateNoticeFacts) : Prop :=
  f.returnDateTrack = .noInterimOrderUnderSection5Subsection4 ∧
  (f.disposition.isSome →
    (¬ f.complainantAppeared ∧
      f.previouslyReceivedEvidenceConsidered)) ∧
  (f.disposition = some .newReturnDateForOralEvidence →
    (f.complainantNotifiedOfNewDate ∧
      f.respondentNotifiedOfNewDate ∧
      f.noticeInPrescribedFormAndManner))


/-- Section 6(1A)(b) and 6(2)(b): further evidence directed at the
hearing is a distinct lifecycle stage. If such evidence is adduced, it must
be included in the proceedings record as the same item at that stage. -/
structure Section6FurtherEvidenceLifecycleLink where
  courtDirectsFurtherEvidence : Prop
  furtherEvidenceAdduced : Prop
  evidenceForm : Option DvaEvidenceForm
  evidenceIdentity : Nat
  proceedingsRecordEvidenceIdentity : Nat
  evidenceAtStage : DvaEvidenceLifecycleStage
  recordedAtStage : DvaEvidenceLifecycleStage
  evidenceFormsPartOfProceedingsRecord : Prop

def Section6FurtherEvidenceLifecycleCompliant
    (link : Section6FurtherEvidenceLifecycleLink) : Prop :=
  (link.courtDirectsFurtherEvidence →
    (link.furtherEvidenceAdduced →
      (link.evidenceForm.isSome ∧
        (link.evidenceFormsPartOfProceedingsRecord ∧
          link.evidenceIdentity = link.proceedingsRecordEvidenceIdentity ∧
          link.evidenceAtStage = .section6Hearing ∧
          link.recordedAtStage = .section6Hearing)))) ∧
  (link.furtherEvidenceAdduced → link.courtDirectsFurtherEvidence)

theorem section6_further_evidence_requires_direction_when_adduced
    (link : Section6FurtherEvidenceLifecycleLink)
    (h : Section6FurtherEvidenceLifecycleCompliant link)
    (hAdduced : link.furtherEvidenceAdduced) :
    link.courtDirectsFurtherEvidence :=
  h.2 hAdduced

theorem section6_further_evidence_requires_same_item_and_hearing_stage
    (link : Section6FurtherEvidenceLifecycleLink)
    (h : Section6FurtherEvidenceLifecycleCompliant link)
    (hDirected : link.courtDirectsFurtherEvidence)
    (hAdduced : link.furtherEvidenceAdduced) :
    link.evidenceFormsPartOfProceedingsRecord ∧
      link.evidenceIdentity = link.proceedingsRecordEvidenceIdentity ∧
      link.evidenceAtStage = .section6Hearing ∧
      link.recordedAtStage = .section6Hearing := by
  exact (h.1 hDirected hAdduced).2

theorem section6_further_evidence_rejects_wrong_stage
    (link : Section6FurtherEvidenceLifecycleLink)
    (h : Section6FurtherEvidenceLifecycleCompliant link)
    (hDirected : link.courtDirectsFurtherEvidence)
    (hAdduced : link.furtherEvidenceAdduced)
    (hWrongStage : link.recordedAtStage ≠ .section6Hearing) : False := by
  exact hWrongStage
    (section6_further_evidence_requires_same_item_and_hearing_stage
      link h hDirected hAdduced).2.2.2

theorem section6_further_evidence_rejects_wrong_record_item
    (link : Section6FurtherEvidenceLifecycleLink)
    (h : Section6FurtherEvidenceLifecycleCompliant link)
    (hDirected : link.courtDirectsFurtherEvidence)
    (hAdduced : link.furtherEvidenceAdduced)
    (hWrongItem : link.evidenceIdentity ≠ link.proceedingsRecordEvidenceIdentity) :
    False := by
  exact hWrongItem
    (section6_further_evidence_requires_same_item_and_hearing_stage
      link h hDirected hAdduced).2.1



/-- Joined s 6(1A) route: the Boolean hearing facts and the per-item
lifecycle record refer to the same court direction. Any evidence actually
adduced is considered and entered at the hearing stage. -/
def Section6NoAppearanceEvidenceLifecycleLinkedCompliant
    (facts : Section6NoAppearanceWithoutInterim)
    (evidence : Section6FurtherEvidenceLifecycleLink) : Prop :=
  Section6FinalOrderMustIssueWithoutInterimNonAppearance facts ∧
    Section6FurtherEvidenceLifecycleCompliant evidence ∧
    (facts.courtDirectsFurtherEvidence = evidence.courtDirectsFurtherEvidence) ∧
    (evidence.furtherEvidenceAdduced →
      facts.furtherAffidavitOrOralEvidenceConsidered)

/-- Joined s 6(2) route: the opposed-hearing facts and the per-item lifecycle
record share the court-direction trigger; adduced evidence is considered. -/
def Section6OpposedHearingEvidenceLifecycleLinkedCompliant
    (facts : Section6OpposedHearing)
    (evidence : Section6FurtherEvidenceLifecycleLink) : Prop :=
  Section6OpposedHearingCompliant facts ∧
    Section6FurtherEvidenceLifecycleCompliant evidence ∧
    (facts.courtDirectsFurtherEvidence = evidence.courtDirectsFurtherEvidence) ∧
    (evidence.furtherEvidenceAdduced →
      facts.furtherAffidavitOrOralEvidenceConsidered)



/-- Section 6 prior-evidence continuity. An item received under s 5(1)
remains the same item when the court considers previously received evidence
at the s 6 hearing. This link is conditional on actual s 5(1) additional-
evidence receipt: it does not invent an item or impose a consideration
condition for a dormant evidence route. -/
structure Section6PriorEvidenceContinuityLink where
  section5Evidence : Section5AdditionalEvidenceLifecycleLink
  hearingEvidenceIdentity : Nat
  hearingEvidenceStage : DvaEvidenceLifecycleStage
  hearingEvidenceConsidered : Prop

def Section6PriorEvidenceContinuityCompliant
    (link : Section6PriorEvidenceContinuityLink) : Prop :=
  Section5AdditionalEvidenceLifecycleCompliant link.section5Evidence ∧
    (link.hearingEvidenceConsidered →
      (link.hearingEvidenceIdentity =
          link.section5Evidence.receivedEvidenceIdentity ∧
        link.hearingEvidenceStage = .section6Hearing))

theorem section6_prior_evidence_requires_same_item_at_hearing
    (link : Section6PriorEvidenceContinuityLink)
    (h : Section6PriorEvidenceContinuityCompliant link)
    (hConsidered : link.hearingEvidenceConsidered) :
    link.hearingEvidenceIdentity =
        link.section5Evidence.receivedEvidenceIdentity ∧
      link.hearingEvidenceStage = .section6Hearing :=
  h.2 hConsidered

/-- Joined s 6(1A) no-interim route. The route's existing prior-evidence
consideration condition is retained; if s 5(1) additional evidence was
received, this selected item must be among the evidence considered at the
hearing, with its identity preserved across stages. -/
def Section6NoAppearancePriorEvidenceContinuityLinkedCompliant
    (facts : Section6NoAppearanceWithoutInterim)
    (link : Section6PriorEvidenceContinuityLink) : Prop :=
  Section6FinalOrderMustIssueWithoutInterimNonAppearance facts ∧
    Section6PriorEvidenceContinuityCompliant link ∧
    (link.section5Evidence.facts.additionalEvidenceReceived →
      facts.priorSection5_1EvidenceConsidered ∧
        link.hearingEvidenceConsidered)

/-- Joined s 6(2) opposed-hearing route. The same selected s 5(1) item
must be considered as prior evidence when that item was actually received;
the opposed-hearing and further-evidence rules remain separate. -/
def Section6OpposedHearingPriorEvidenceContinuityLinkedCompliant
    (facts : Section6OpposedHearing)
    (link : Section6PriorEvidenceContinuityLink) : Prop :=
  Section6OpposedHearingCompliant facts ∧
    Section6PriorEvidenceContinuityCompliant link ∧
    (facts.respondentAppearsToOppose ∧
      link.section5Evidence.facts.additionalEvidenceReceived →
        facts.priorSection5_1EvidenceConsidered ∧
          link.hearingEvidenceConsidered)

theorem section6_no_appearance_route_preserves_prior_evidence_identity
    (facts : Section6NoAppearanceWithoutInterim)
    (link : Section6PriorEvidenceContinuityLink)
    (h : Section6NoAppearancePriorEvidenceContinuityLinkedCompliant facts link)
    (hReceived : link.section5Evidence.facts.additionalEvidenceReceived) :
    link.hearingEvidenceConsidered ∧
      link.hearingEvidenceIdentity =
        link.section5Evidence.receivedEvidenceIdentity ∧
      link.hearingEvidenceStage = .section6Hearing := by
  have hItemConsidered := (h.2.2 hReceived).2
  exact ⟨hItemConsidered, (h.2.1).2 hItemConsidered⟩

theorem section6_opposed_hearing_preserves_prior_evidence_identity
    (facts : Section6OpposedHearing)
    (link : Section6PriorEvidenceContinuityLink)
    (h : Section6OpposedHearingPriorEvidenceContinuityLinkedCompliant facts link)
    (hRespondentOpposes : facts.respondentAppearsToOppose)
    (hReceived : link.section5Evidence.facts.additionalEvidenceReceived) :
    link.hearingEvidenceConsidered ∧
      link.hearingEvidenceIdentity =
        link.section5Evidence.receivedEvidenceIdentity ∧
      link.hearingEvidenceStage = .section6Hearing := by
  have hItemConsidered := (h.2.2 ⟨hRespondentOpposes, hReceived⟩).2
  exact ⟨hItemConsidered, (h.2.1).2 hItemConsidered⟩

end DomesticViolenceAct
