import DVAActOnly.Court
import DVAActOnly.Section7SharedResidenceHousingPayments

namespace DomesticViolenceAct

/-!
# DVA section 7(7): other-remedy refusal bar and limited-period referral

Paragraph (a) prohibits refusing a protection order, condition or other
competent order merely because other legal remedies are available.
Paragraph (b) imposes a mandatory limited-period continuation duty when
the court forms the stated interests-of-justice opinion that a provision
should be dealt with further under another relevant law.

The other-law reference and appropriate-relief content remain opaque. No
external statute or procedure is imported.
-/

inductive DVASection7_7RefusalTarget
  | protectionOrder
  | conditionUnderSection7
  | otherOrderUnderSection7
  deriving DecidableEq, Repr

structure DVASection7_7RefusalFacts where
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection7ProtectionOrderSource
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  refusalOccurred : Prop
  refusalTargets : List DVASection7_7RefusalTarget
  refusalSolelyBecauseOtherLegalRemediesAreAvailable : Prop

/-- A refusal may occur on other lawful grounds, but may not occur merely
because the complainant has other legal remedies available. -/
def DVASection7_7RefusalCompliant
    (f : DVASection7_7RefusalFacts) : Prop :=
  f.courtFacts.courtIdentity = f.courtIdentity ∧
  DVASection1CourtQualifies f.courtFacts ∧
  (f.refusalOccurred → f.refusalTargets ≠ []) ∧
  ¬ (f.refusalOccurred ∧
    f.refusalSolelyBecauseOtherLegalRemediesAreAvailable)

theorem dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist
    (f : DVASection7_7RefusalFacts)
    (h : DVASection7_7RefusalCompliant f)
    (hRefused : f.refusalOccurred) :
    ¬ f.refusalSolelyBecauseOtherLegalRemediesAreAvailable := by
  intro hSoleGround
  exact h.2.2.2 ⟨hRefused,hSoleGround⟩

/-- Section 7(7)(b): when both statutory opinion elements are formed, the
court must keep the same protection-order provision in force for the
limited period it determines, so the same party can seek appropriate
relief under the other relevant law. -/
/-- The DVA itself names the Maintenance Act, 1998, as an example of
another relevant law. Other relevant-law references remain opaque; no
external statute's content or procedure is imported. -/
inductive DVASection7_7OtherRelevantLaw
  | maintenanceAct1998
  | other (identity : Nat)
  deriving DecidableEq, Repr

structure DVASection7_7LimitedPeriodFacts where
  protectionOrderIdentity : Nat
  provisionIdentity : Nat
  provisionProtectionOrderIdentity : Nat
  limitedPeriodOrderProtectionOrderIdentity : Nat
  limitedPeriodOrderProvisionIdentity : Nat
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw : Prop
  furtherDealingIsInInterestsOfJustice : Prop
  otherRelevantLaw : DVASection7_7OtherRelevantLaw
  opportunityOtherRelevantLaw : DVASection7_7OtherRelevantLaw
  partyConcernedIdentity : Nat
  opportunityPartyIdentity : Nat
  limitedPeriodIdentity : Nat
  orderedPeriodIdentity : Nat
  limitedPeriodDeterminedByCourt : Prop
  orderMadeToKeepProvisionInForce : Prop
  provisionRemainsInForceForCourtDeterminedLimitedPeriod : Prop
  opportunityToSeekAppropriateReliefAfforded : Prop

def DVASection7_7LimitedPeriodDutySatisfied
    (f : DVASection7_7LimitedPeriodFacts) : Prop :=
  (f.provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw ∧
    f.furtherDealingIsInInterestsOfJustice) →
    (f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.provisionProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.limitedPeriodOrderProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.limitedPeriodOrderProvisionIdentity = f.provisionIdentity ∧
      f.limitedPeriodDeterminedByCourt ∧
      f.orderMadeToKeepProvisionInForce ∧
      f.provisionRemainsInForceForCourtDeterminedLimitedPeriod ∧
      f.orderedPeriodIdentity = f.limitedPeriodIdentity ∧
      f.opportunityPartyIdentity = f.partyConcernedIdentity ∧
      f.opportunityOtherRelevantLaw = f.otherRelevantLaw ∧
      f.opportunityToSeekAppropriateReliefAfforded)

theorem dva_s7_7_b_opinion_triggers_mandatory_limited_period_order
    (f : DVASection7_7LimitedPeriodFacts)
    (h : DVASection7_7LimitedPeriodDutySatisfied f)
    (hOpinion :
      f.provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw ∧
      f.furtherDealingIsInInterestsOfJustice) :
    f.limitedPeriodDeterminedByCourt ∧
      f.orderMadeToKeepProvisionInForce ∧
      f.provisionRemainsInForceForCourtDeterminedLimitedPeriod ∧
      f.orderedPeriodIdentity = f.limitedPeriodIdentity ∧
      f.opportunityPartyIdentity = f.partyConcernedIdentity ∧
      f.opportunityOtherRelevantLawIdentity = f.otherRelevantLawIdentity ∧
      f.opportunityToSeekAppropriateReliefAfforded :=
  by
    rcases h hOpinion with
      ⟨_, _, _, _, _, hPeriod, hOrder, hRemains, hPeriodIdentity,
        hPartyIdentity, hOtherLaw, hOpportunity⟩
    exact ⟨hPeriod,hOrder,hRemains,hPeriodIdentity,hPartyIdentity,
      hOtherLaw,hOpportunity⟩

private def s7_7CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7_7NoRefusal : DVASection7_7RefusalFacts :=
  { protectionOrderIdentity := 10
    protectionOrderSource := .section6
    courtIdentity := 1
    courtFacts := s7_7CourtFacts
    refusalOccurred := False
    refusalTargets := []
    refusalSolelyBecauseOtherLegalRemediesAreAvailable := False }

private def s7_7LimitedPeriod : DVASection7_7LimitedPeriodFacts :=
  { protectionOrderIdentity := 10
    provisionIdentity := 20
    provisionProtectionOrderIdentity := 10
    limitedPeriodOrderProtectionOrderIdentity := 10
    limitedPeriodOrderProvisionIdentity := 20
    courtIdentity := 1
    courtFacts := s7_7CourtFacts
    provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw := True
    furtherDealingIsInInterestsOfJustice := True
    otherRelevantLaw := .other 30
    opportunityOtherRelevantLaw := .other 30
    partyConcernedIdentity := 40
    opportunityPartyIdentity := 40
    limitedPeriodIdentity := 50
    orderedPeriodIdentity := 50
    limitedPeriodDeterminedByCourt := True
    orderMadeToKeepProvisionInForce := True
    provisionRemainsInForceForCourtDeterminedLimitedPeriod := True
    opportunityToSeekAppropriateReliefAfforded := True }

example : DVASection7_7RefusalCompliant s7_7NoRefusal := by
  simp [DVASection7_7RefusalCompliant,s7_7NoRefusal,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_7CourtFacts]

example : DVASection7_7RefusalCompliant
    { s7_7NoRefusal with
      refusalOccurred := True
      refusalTargets := [.conditionUnderSection7]
      refusalSolelyBecauseOtherLegalRemediesAreAvailable := False } := by
  simp [DVASection7_7RefusalCompliant,s7_7NoRefusal,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_7CourtFacts]

example : ¬ DVASection7_7RefusalCompliant
    { s7_7NoRefusal with
      refusalOccurred := True
      refusalTargets := [.protectionOrder]
      refusalSolelyBecauseOtherLegalRemediesAreAvailable := True } := by
  simp [DVASection7_7RefusalCompliant,s7_7NoRefusal]

example : DVASection7_7LimitedPeriodDutySatisfied s7_7LimitedPeriod := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,s7_7LimitedPeriod,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s7_7CourtFacts]

example : DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with
      provisionDealsWithMatterToBeFurtherDealtWithUnderOtherRelevantLaw := False,
      limitedPeriodDeterminedByCourt := False,
      orderMadeToKeepProvisionInForce := False,
      opportunityToSeekAppropriateReliefAfforded := False } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod]

example : ¬ DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with
      limitedPeriodDeterminedByCourt := False } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7_7CourtFacts]

example : ¬ DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with opportunityPartyIdentity := 99 } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7_7CourtFacts]


example : ¬ DVASection7_7RefusalCompliant
    { s7_7NoRefusal with
      refusalOccurred := True
      refusalTargets := [.conditionUnderSection7]
      refusalSolelyBecauseOtherLegalRemediesAreAvailable := True } := by
  simp [DVASection7_7RefusalCompliant,s7_7NoRefusal]

example : ¬ DVASection7_7RefusalCompliant
    { s7_7NoRefusal with
      refusalOccurred := True
      refusalTargets := [.otherOrderUnderSection7]
      refusalSolelyBecauseOtherLegalRemediesAreAvailable := True } := by
  simp [DVASection7_7RefusalCompliant,s7_7NoRefusal]

example : ¬ DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with opportunityOtherRelevantLawIdentity := 99 } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7_7CourtFacts]


example : DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with
      otherRelevantLaw := .maintenanceAct1998
      opportunityOtherRelevantLaw := .maintenanceAct1998 } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7_7CourtFacts]

example : ¬ DVASection7_7LimitedPeriodDutySatisfied
    { s7_7LimitedPeriod with
      otherRelevantLaw := .maintenanceAct1998
      opportunityOtherRelevantLaw := .other 30 } := by
  simp [DVASection7_7LimitedPeriodDutySatisfied,
    s7_7LimitedPeriod,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion,s7_7CourtFacts]

end DomesticViolenceAct
