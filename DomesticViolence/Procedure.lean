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
  | proceedToReturnHearing
  | issueFinalOrder
  | enforceOrder
  | applyToVary
  | setAsideOrder
  deriving DecidableEq, Repr

def TransitionAllowed : CaseStage → CaseTransition → CaseStage → Prop
  | .incident, .reportIncident, .reported => True
  | .reported, .lodgeApplication, .applicationLodged => True
  | .applicationLodged, .considerApplication, .interimConsideration => True
  | .interimConsideration, .issueInterimOrder, .interimIssued => True
  | .interimIssued, .serveRespondent, .respondentServed => True
  | .respondentServed, .proceedToReturnHearing, .returnHearing => True
  | .returnHearing, .issueFinalOrder, .finalOrderIssued => True
  | .finalOrderIssued, .enforceOrder, .enforcement => True
  | .enforcement, .applyToVary, .variationPending => True
  | .variationPending, .setAsideOrder, .setAside => True
  | _, _, _ => False

/-- Evidence and service requirements are represented as separate facts. -/
inductive FinalOrderRoute
  | respondentFailsToAppearAfterInterim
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

end DomesticViolenceAct
