import DomesticViolence.Definitions

namespace DomesticViolenceAct

/-- A case progresses through legally meaningful, non-interchangeable stages. -/
inductive CaseStage
  | incident
  | reported
  | applicationLodged
  | interimConsideration
  | interimIssued
  | respondentServed
  | returnHearing
  | finalOrderIssued
  | enforcement
  | variationPending
  | setAside
  deriving DecidableEq, Repr

/-- Transition labels preserve the distinct statutory procedural routes. -/
inductive CaseTransition
  | reportIncident
  | lodgeApplication
  | considerApplication
  | issueInterimOrder
  | serveRespondent
  | serveNoticeWithoutInterim
  | proceedToReturnHearing
  | issueFinalOrder
  | enforceOrder
  | applyToVary
  | setAsideOrder
  deriving DecidableEq, Repr

/-- The procedural graph is guarded by evidence of the statutory prerequisites.
These propositions are explicit inputs; the transition relation does not
decide disputed facts or exercise judicial discretion. -/
structure CaseTransitionEvidence where
  incidentExists : Prop
  applicantEligible : Prop
  applicationProperlyLodged : Prop
  interimThresholdSatisfied : Prop
  interimOrderIssued : Prop
  respondentServedWithInterimOrder : Prop
  interimOrderEffective : Prop
  noInterimOrderIssued : Prop
  showCauseNoticeServed : Prop
  returnHearingHeld : Prop
  finalOrderEligibilitySatisfied : Prop
  finalOrderIssued : Prop
  finalOrderEffective : Prop
  variationApplicationValid : Prop
  courtOrdersSetAside : Prop

def TransitionAllowed :
    CaseStage → CaseTransition → CaseStage →
      CaseTransitionEvidence → Prop
  | .incident, .reportIncident, .reported, e => e.incidentExists
  | .incident, .lodgeApplication, .applicationLodged, e =>
      e.applicantEligible ∧ e.applicationProperlyLodged
  | .reported, .lodgeApplication, .applicationLodged, e =>
      e.applicantEligible ∧ e.applicationProperlyLodged
  | .applicationLodged, .considerApplication, .interimConsideration, e =>
      e.applicationProperlyLodged
  | .interimConsideration, .issueInterimOrder, .interimIssued, e =>
      e.interimThresholdSatisfied
  | .interimIssued, .serveRespondent, .respondentServed, e =>
      e.interimOrderIssued ∧ e.respondentServedWithInterimOrder
  | .interimIssued, .enforceOrder, .enforcement, e =>
      e.interimOrderIssued ∧ e.interimOrderEffective
  | .interimConsideration, .serveNoticeWithoutInterim, .respondentServed, e =>
      e.noInterimOrderIssued ∧ e.showCauseNoticeServed
  | .respondentServed, .proceedToReturnHearing, .returnHearing, e =>
      e.returnHearingHeld
  | .returnHearing, .issueFinalOrder, .finalOrderIssued, e =>
      e.finalOrderEligibilitySatisfied
  | .finalOrderIssued, .enforceOrder, .enforcement, e =>
      e.finalOrderIssued ∧ e.finalOrderEffective
  | .enforcement, .applyToVary, .variationPending, e =>
      e.finalOrderIssued ∧ e.variationApplicationValid
  | .variationPending, .setAsideOrder, .setAside, e =>
      e.courtOrdersSetAside
  | _, _, _, _ => False

/-- Evidence and service requirements are represented as separate facts. -/
inductive FinalOrderRoute
  | respondentFailsToAppearAfterInterim
  | respondentFailsToAppearAfterNotice
  | opposedHearingAfterInterim
  | noInterimOrderButServedAndHeard
  deriving DecidableEq, Repr

structure FinalOrderEligibility where
  route : FinalOrderRoute
  properService : Prop
  primaFacieEvidence : Prop
  balanceOfProbabilitiesFinding : Prop
  hearingHeldWhereRequired : Prop

def EligibleForFinalOrder (e : FinalOrderEligibility) : Prop :=
  e.properService ∧
  (match e.route with
   | .respondentFailsToAppearAfterInterim => e.primaFacieEvidence
   | .respondentFailsToAppearAfterNotice => e.primaFacieEvidence
   | .opposedHearingAfterInterim => e.hearingHeldWhereRequired ∧ e.balanceOfProbabilitiesFinding
   | .noInterimOrderButServedAndHeard => e.hearingHeldWhereRequired ∧ e.balanceOfProbabilitiesFinding)

/-- Ordinary return date: at least ten days after service. -/
structure OrdinaryReturnDate where
  daysAfterService : Nat

def OrdinaryReturnDate.Compliant (d : OrdinaryReturnDate) : Prop :=
  10 ≤ d.daysAfterService

/-- Anticipation requires written notice at least twenty-four hours beforehand. -/
structure AnticipatedReturnDate where
  writtenNoticeHours : Nat

def AnticipatedReturnDate.Compliant (d : AnticipatedReturnDate) : Prop :=
  24 ≤ d.writtenNoticeHours

inductive ReturnDateArrangement
  | ordinary (date : OrdinaryReturnDate)
  | anticipated (date : AnticipatedReturnDate)

def ReturnDateCompliant : ReturnDateArrangement → Prop
  | .ordinary d => d.Compliant
  | .anticipated d => d.Compliant

/-- An IPO and FPO are not made effective merely by being signed/issued. -/
structure OrderServiceState where
  issued : Prop
  existenceAndContentServedOnRespondent : Prop

def OrderHasTakenEffect (st : OrderServiceState) : Prop :=
  st.issued ∧ st.existenceAndContentServedOnRespondent

/-- The complainant's service copy and the respondent's service are distinct events. -/
structure OrderDistribution where
  respondentServed : Prop
  complainantReceivedCertifiedCopy : Prop
  complainantReceivedWarrant : Prop
  chosenStationForwardedCopy : Prop
  repositoryCaptureCompleted : Prop

/-- Variation/set-aside requires written notice, material change and good cause. -/
structure VariationApplication where
  writtenNotice : Prop
  materialChangeInCircumstances : Prop
  goodCause : Prop
  properService : Prop
  applicantIsComplainant : Prop
  complainantApplicationFreeAndVoluntary : Prop

def VariationEligible (v : VariationApplication) : Prop :=
  v.writtenNotice ∧ v.materialChangeInCircumstances ∧ v.goodCause ∧
  v.properService ∧
  (v.applicantIsComplainant → v.complainantApplicationFreeAndVoluntary)

/-- An appeal does not itself suspend execution of a final protection order. -/
structure AppealState where
  finalOrderInForce : Prop
  appealNoted : Prop
  executionSuspendedBySeparateCourtOrder : Prop

def AppealAloneSuspendsExecution (a : AppealState) : Prop :=
  a.appealNoted → a.executionSuspendedBySeparateCourtOrder

/-- Costs are a judicial consequence, not an automatic synonym for every expense. -/
inductive CostCategory
  | serviceOfDocuments
  | ecspInformationAndRemoval
  | frivolousVexatiousOrUnreasonableConduct
  | specifiedCostsWhenFinalOrderIssued
  | legalAid
  | witnessAssistance
  deriving DecidableEq, Repr

structure CostsOrder where
  category : CostCategory
  orderedByCourt : Prop
  statutoryBasis : SectionRef

/-- A protection order does not extinguish the separate right to lay a criminal charge. -/
structure CriminalComplaintStatus where
  protectionOrderProceedingExists : Prop
  rightToLayCriminalChargePreserved : Prop

theorem ordinary_return_date_minimum (d : OrdinaryReturnDate)
    (h : d.Compliant) : 10 ≤ d.daysAfterService := h

theorem anticipated_return_date_minimum_notice (d : AnticipatedReturnDate)
    (h : d.Compliant) : 24 ≤ d.writtenNoticeHours := h

theorem order_effect_still_requires_service (st : OrderServiceState)
    (h : OrderHasTakenEffect st) :
    st.issued ∧ st.existenceAndContentServedOnRespondent := h

theorem variation_requires_good_cause_and_material_change
    (v : VariationApplication) (h : VariationEligible v) :
    v.materialChangeInCircumstances ∧ v.goodCause := ⟨h.2.1, h.2.2.1⟩

theorem no_automatic_appeal_stay (a : AppealState)
    (hAppeal : a.appealNoted)
    (hNoSeparateOrder : ¬ a.executionSuspendedBySeparateCourtOrder) :
    ¬ AppealAloneSuspendsExecution a := by
  intro h
  exact hNoSeparateOrder (h hAppeal)

theorem final_order_eligibility_requires_service (e : FinalOrderEligibility)
    (h : EligibleForFinalOrder e) : e.properService := h.1


/-- A final order cannot be reached through the ordinary return-hearing
transition without the final-order eligibility conditions being established. -/
theorem final_order_transition_requires_eligibility
    (e : CaseTransitionEvidence)
    (h : TransitionAllowed .returnHearing .issueFinalOrder .finalOrderIssued e) :
    e.finalOrderEligibilitySatisfied := h

/-- The no-interim route is distinct: it requires a no-interim decision and
service of the prescribed show-cause notice before the return hearing. -/
theorem no_interim_route_requires_notice_service
    (e : CaseTransitionEvidence)
    (h : TransitionAllowed .interimConsideration
      .serveNoticeWithoutInterim .respondentServed e) :
    e.noInterimOrderIssued ∧ e.showCauseNoticeServed := h

end DomesticViolenceAct
