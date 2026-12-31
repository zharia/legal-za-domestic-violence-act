import DVAActOnly.Court
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA s 5C — existing orders and reciprocal pending applications

This module formalises the DVA's s 5C coordination duties. It does not import
or formalise the wider civil procedure rules of another enactment.
-/

/-! ## Section 5C(1) — inquiry into other relevant orders -/

structure DVASection5CExistingOrderInquiry where
  beforeInterimOrFinalProtectionOrder : Prop
  courtEstablishedWhetherOtherRelevantOrderExists : Prop
  relevantExistingOrderSetIdentity : Nat

def DVASection5CExistingOrderInquiryDuty
    (f : DVASection5CExistingOrderInquiry) : Prop :=
  f.beforeInterimOrFinalProtectionOrder →
    f.courtEstablishedWhetherOtherRelevantOrderExists

theorem dva_s5c_1_requires_inquiry_before_interim_or_final_order
    (f : DVASection5CExistingOrderInquiry)
    (h : DVASection5CExistingOrderInquiryDuty f)
    (hBefore : f.beforeInterimOrFinalProtectionOrder) :
    f.courtEstablishedWhetherOtherRelevantOrderExists :=
  h hBefore

/-! ## Section 5C(2) — applications pending between the same parties -/

structure DVASection5CPendingApplications where
  currentComplainantIdentity : Nat
  currentComplainantEvidence : DVASection1ComplainantEvidence
  currentRespondentIdentity : Nat
  otherComplainantIdentity : Nat
  otherComplainantEvidence : DVASection1ComplainantEvidence
  otherRespondentIdentity : Nat
  otherSection5_1ApplicationPending : Prop
  bothApplicationsOrderedToBeDealtWithTogether : Prop
  currentMatterAdjournedForSection6Hearing : Prop
  directionsForPartyNotificationAndDocumentServiceGiven : Prop

/-- "Between the same parties" permits the parties to occupy reversed
complainant/respondent roles in the two applications. -/
def DVASection5CPendingApplicationsSameParties
    (f : DVASection5CPendingApplications) : Prop :=
  (f.currentComplainantIdentity = f.otherComplainantIdentity ∧
    f.currentRespondentIdentity = f.otherRespondentIdentity) ∨
  (f.currentComplainantIdentity = f.otherRespondentIdentity ∧
    f.currentRespondentIdentity = f.otherComplainantIdentity)

/-- For a direct complainant record, bind its respondent to the respondent
named by the reciprocal application. The child-in-care extension does not
carry a separate respondent identity in its own facts, so that route retains
the application-level respondent identity as an explicit input rather than
inventing an additional section 1 condition. -/
def DVASection5CComplainantRespondentIdentityLinked
    (evidence : DVASection1ComplainantEvidence)
    (respondentIdentity : Nat) : Prop :=
  match evidence with
  | .direct facts => facts.respondentIdentity = respondentIdentity
  | .childInCare _ => True

def DVASection5CPendingApplicationsDuty
    (f : DVASection5CPendingApplications) : Prop :=
  DVASection1ComplainantQualifies f.currentComplainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.currentComplainantEvidence =
    f.currentComplainantIdentity ∧
  DVASection5CComplainantRespondentIdentityLinked
    f.currentComplainantEvidence f.currentRespondentIdentity ∧
  (f.otherSection5_1ApplicationPending →
    (DVASection1ComplainantQualifies f.otherComplainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.otherComplainantEvidence =
        f.otherComplainantIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.otherComplainantEvidence f.otherRespondentIdentity ∧
      (DVASection5CPendingApplicationsSameParties f →
        f.bothApplicationsOrderedToBeDealtWithTogether ∧
        f.currentMatterAdjournedForSection6Hearing ∧
        f.directionsForPartyNotificationAndDocumentServiceGiven)))

theorem dva_s5c_2_requires_joint_handling_adjournment_and_directions
    (f : DVASection5CPendingApplications)
    (h : DVASection5CPendingApplicationsDuty f)
    (hPending : f.otherSection5_1ApplicationPending)
    (hSameParties : DVASection5CPendingApplicationsSameParties f) :
    f.bothApplicationsOrderedToBeDealtWithTogether ∧
      f.currentMatterAdjournedForSection6Hearing ∧
      f.directionsForPartyNotificationAndDocumentServiceGiven :=
  by
    have hOther := h.2.2.2 hPending
    exact hOther.2.2.2 hSameParties

theorem dva_s5c_2_requires_two_DVA_defined_complainants
    (f : DVASection5CPendingApplications)
    (h : DVASection5CPendingApplicationsDuty f)
    (hPending : f.otherSection5_1ApplicationPending) :
    DVASection1ComplainantQualifies f.currentComplainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.currentComplainantEvidence =
        f.currentComplainantIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.currentComplainantEvidence f.currentRespondentIdentity ∧
      DVASection1ComplainantQualifies f.otherComplainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.otherComplainantEvidence =
        f.otherComplainantIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.otherComplainantEvidence f.otherRespondentIdentity := by
  have hOther := h.2.2.2 hPending
  exact ⟨h.1,h.2.1,h.2.2.1,hOther.1,hOther.2.1,hOther.2.2.1⟩

theorem dva_s5c_2_requires_both_direct_complainant_respondent_links
    (f : DVASection5CPendingApplications)
    (h : DVASection5CPendingApplicationsDuty f)
    (hPending : f.otherSection5_1ApplicationPending) :
    DVASection5CComplainantRespondentIdentityLinked
        f.currentComplainantEvidence f.currentRespondentIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.otherComplainantEvidence f.otherRespondentIdentity := by
  have hOther := h.2.2.2 hPending
  exact ⟨h.2.2.1,hOther.2.2.1⟩


theorem dva_s5c_2_no_pending_application_does_not_require_other_complainant
    (f : DVASection5CPendingApplications)
    (hCurrent :
      DVASection1ComplainantQualifies f.currentComplainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.currentComplainantEvidence =
        f.currentComplainantIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.currentComplainantEvidence f.currentRespondentIdentity)
    (hNoPending : ¬ f.otherSection5_1ApplicationPending) :
    DVASection5CPendingApplicationsDuty f := by
  refine ⟨hCurrent.1,hCurrent.2.1,hCurrent.2.2,?_⟩
  intro hPending
  exact False.elim (hNoPending hPending)

theorem dva_s5c_2_pending_application_requires_other_DVA_complainant
    (f : DVASection5CPendingApplications)
    (h : DVASection5CPendingApplicationsDuty f)
    (hPending : f.otherSection5_1ApplicationPending) :
    DVASection1ComplainantQualifies f.otherComplainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.otherComplainantEvidence =
        f.otherComplainantIdentity ∧
      DVASection5CComplainantRespondentIdentityLinked
        f.otherComplainantEvidence f.otherRespondentIdentity := by
  have hOther := h.2.2.2 hPending
  exact ⟨hOther.1,hOther.2.1,hOther.2.2.1⟩

theorem dva_s5c_2_same_parties_allows_role_reversal
    (f : DVASection5CPendingApplications)
    (hComplainantIsOtherRespondent :
      f.currentComplainantIdentity = f.otherRespondentIdentity)
    (hRespondentIsOtherComplainant :
      f.currentRespondentIdentity = f.otherComplainantIdentity) :
    DVASection5CPendingApplicationsSameParties f :=
  Or.inr ⟨hComplainantIsOtherRespondent, hRespondentIsOtherComplainant⟩

/-! ## Section 5C(3) — recording, consistency and urgent temporary relief -/

structure DVASection5CExistingOrdersFacts where
  relevantExistingOrdersInPlace : Prop
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  relevantExistingOrderSetIdentity : Nat
  existingOrdersRecordedOnCourtFile : Prop
  newProtectionOrderOrSection7OrderIssued : Prop
  newOrderContradictsExistingOrders : Prop
  newOrderIssuedNotwithstandingExistingOrders : Prop
  urgentReliefNecessary : Prop
  limitedPeriodDeterminedByCourt : Prop
  complainantOpportunityToApplyForAmendmentVariationOrSettingAside : Prop

/-- Existing relevant orders must be recorded. A new protection order or
section 7 order must not contradict them, unless the court uses the express
urgent-relief route; that route requires urgency, a limited duration and an
opportunity for the complainant to seek amendment, variation or setting aside
of the existing order. -/
def DVASection5CExistingOrdersCompliant
    (f : DVASection5CExistingOrdersFacts) : Prop :=
  (f.relevantExistingOrdersInPlace →
    f.existingOrdersRecordedOnCourtFile) ∧
  (f.relevantExistingOrdersInPlace ∧
    f.newProtectionOrderOrSection7OrderIssued →
      (DVASection1ComplainantQualifies f.complainantEvidence ∧
        DVASection1ComplainantPersonIdentity f.complainantEvidence =
          f.complainantIdentity) ∧
      (f.newOrderIssuedNotwithstandingExistingOrders →
        f.urgentReliefNecessary ∧
          f.limitedPeriodDeterminedByCourt ∧
          f.complainantOpportunityToApplyForAmendmentVariationOrSettingAside) ∧
      (¬ f.newOrderIssuedNotwithstandingExistingOrders →
        ¬ f.newOrderContradictsExistingOrders))

theorem dva_s5c_3_records_existing_relevant_orders
    (f : DVASection5CExistingOrdersFacts)
    (h : DVASection5CExistingOrdersCompliant f)
    (hExisting : f.relevantExistingOrdersInPlace) :
    f.existingOrdersRecordedOnCourtFile :=
  h.1 hExisting

theorem dva_s5c_3_nonurgent_order_must_not_contradict
    (f : DVASection5CExistingOrdersFacts)
    (h : DVASection5CExistingOrdersCompliant f)
    (hExisting : f.relevantExistingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7OrderIssued)
    (hNotOverride : ¬ f.newOrderIssuedNotwithstandingExistingOrders) :
    ¬ f.newOrderContradictsExistingOrders := by
  have hRule := h.2 ⟨hExisting, hNewOrder⟩
  exact hRule.2.2 hNotOverride

theorem dva_s5c_3_urgent_override_requires_limited_period_and_opportunity
    (f : DVASection5CExistingOrdersFacts)
    (h : DVASection5CExistingOrdersCompliant f)
    (hExisting : f.relevantExistingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7OrderIssued)
    (hOverride : f.newOrderIssuedNotwithstandingExistingOrders) :
    f.urgentReliefNecessary ∧
      f.limitedPeriodDeterminedByCourt ∧
      f.complainantOpportunityToApplyForAmendmentVariationOrSettingAside := by
  have hRule := h.2 ⟨hExisting, hNewOrder⟩
  exact hRule.2.1 hOverride

theorem dva_s5c_3_requires_DVA_defined_complainant_for_existing_order_route
    (f : DVASection5CExistingOrdersFacts)
    (h : DVASection5CExistingOrdersCompliant f)
    (hExisting : f.relevantExistingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7OrderIssued) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity :=
  (h.2 ⟨hExisting,hNewOrder⟩).1

theorem dva_s5c_3_rejects_urgent_override_without_opportunity
    (f : DVASection5CExistingOrdersFacts)
    (hNoOpportunity :
      ¬ f.complainantOpportunityToApplyForAmendmentVariationOrSettingAside)
    (hExisting : f.relevantExistingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7OrderIssued)
    (hOverride : f.newOrderIssuedNotwithstandingExistingOrders) :
    ¬ DVASection5CExistingOrdersCompliant f := by
  intro h
  have hRule :=
    dva_s5c_3_urgent_override_requires_limited_period_and_opportunity
      f h hExisting hNewOrder hOverride
  exact hNoOpportunity hRule.2.2

theorem dva_s5c_3_rejects_urgent_override_without_limited_period
    (f : DVASection5CExistingOrdersFacts)
    (hNoLimitedPeriod : ¬ f.limitedPeriodDeterminedByCourt)
    (hExisting : f.relevantExistingOrdersInPlace)
    (hNewOrder : f.newProtectionOrderOrSection7OrderIssued)
    (hOverride : f.newOrderIssuedNotwithstandingExistingOrders) :
    ¬ DVASection5CExistingOrdersCompliant f := by
  intro h
  have hRule :=
    dva_s5c_3_urgent_override_requires_limited_period_and_opportunity
      f h hExisting hNewOrder hOverride
  exact hNoLimitedPeriod hRule.2.1

/-! ## Court identity — all s 5C duties belong to the same DVA court -/

structure DVASection5CCombinedFacts where
  courtFacts : DVASection1CourtFacts
  existingOrderInquiry : DVASection5CExistingOrderInquiry
  pendingApplications : DVASection5CPendingApplications
  existingOrders : DVASection5CExistingOrdersFacts
  inquiryCourtIdentity : Nat
  pendingApplicationsCourtIdentity : Nat
  existingOrdersCourtIdentity : Nat

def DVASection5CCombinedCompliant
    (f : DVASection5CCombinedFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  DVASection5CExistingOrderInquiryDuty f.existingOrderInquiry ∧
  DVASection5CPendingApplicationsDuty f.pendingApplications ∧
  DVASection5CExistingOrdersCompliant f.existingOrders ∧
  (f.existingOrderInquiry.beforeInterimOrFinalProtectionOrder →
    f.inquiryCourtIdentity = f.courtFacts.courtIdentity) ∧
  ((f.pendingApplications.otherSection5_1ApplicationPending ∧
      DVASection5CPendingApplicationsSameParties f.pendingApplications) →
    f.pendingApplicationsCourtIdentity = f.courtFacts.courtIdentity) ∧
  (f.existingOrders.relevantExistingOrdersInPlace →
    f.existingOrdersCourtIdentity = f.courtFacts.courtIdentity) ∧
  (f.existingOrderInquiry.beforeInterimOrFinalProtectionOrder →
    f.existingOrderInquiry.courtEstablishedWhetherOtherRelevantOrderExists =
      f.existingOrders.relevantExistingOrdersInPlace ∧
    (f.existingOrders.relevantExistingOrdersInPlace →
      f.existingOrderInquiry.relevantExistingOrderSetIdentity =
        f.existingOrders.relevantExistingOrderSetIdentity))

theorem dva_s5c_combined_requires_qualifying_court
    (f : DVASection5CCombinedFacts)
    (h : DVASection5CCombinedCompliant f) :
    DVASection1CourtQualifies f.courtFacts := h.1

theorem dva_s5c_combined_binds_pending_application_coordination_to_same_court
    (f : DVASection5CCombinedFacts)
    (h : DVASection5CCombinedCompliant f)
    (hTrigger :
      f.pendingApplications.otherSection5_1ApplicationPending ∧
        DVASection5CPendingApplicationsSameParties f.pendingApplications) :
    f.pendingApplicationsCourtIdentity = f.courtFacts.courtIdentity :=
  h.2.2.2.2.2.1 hTrigger

theorem dva_s5c_combined_binds_existing_order_management_to_same_court
    (f : DVASection5CCombinedFacts)
    (h : DVASection5CCombinedCompliant f)
    (hExisting : f.existingOrders.relevantExistingOrdersInPlace) :
    f.existingOrdersCourtIdentity = f.courtFacts.courtIdentity :=
  h.2.2.2.2.2.2.1 hExisting

theorem dva_s5c_combined_binds_inquiry_result_to_recorded_order_set
    (f : DVASection5CCombinedFacts)
    (h : DVASection5CCombinedCompliant f)
    (hBefore : f.existingOrderInquiry.beforeInterimOrFinalProtectionOrder) :
    f.existingOrderInquiry.courtEstablishedWhetherOtherRelevantOrderExists =
      f.existingOrders.relevantExistingOrdersInPlace ∧
    (f.existingOrders.relevantExistingOrdersInPlace →
      f.existingOrderInquiry.relevantExistingOrderSetIdentity =
        f.existingOrders.relevantExistingOrderSetIdentity) := by
  rcases h with ⟨_, _, _, _, _, _, _, hStatus⟩
  exact hStatus hBefore

theorem dva_s5c_combined_binds_existing_order_inquiry_to_same_court
    (f : DVASection5CCombinedFacts)
    (h : DVASection5CCombinedCompliant f)
    (hBefore : f.existingOrderInquiry.beforeInterimOrFinalProtectionOrder) :
    f.inquiryCourtIdentity = f.courtFacts.courtIdentity :=
  h.2.2.2.2.1 hBefore

private def s5cComplainantEvidence
    (complainant respondent : Nat) : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := complainant
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := complainant
      respondentIdentity := respondent
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := complainant
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := complainant
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

private def s5cChildInCareComplainantEvidenceFixture :
    DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 30
    childAgeInYears := 12
    primaryComplainantFacts :=
      match s5cComplainantEvidence 10 20 with
      | .direct facts => facts
      | .childInCare childFacts => childFacts.primaryComplainantFacts
    childInCareOfPrimaryComplainant := True }

example : DVASection5CComplainantRespondentIdentityLinked
    s5cChildInCareComplainantEvidenceFixture 999 := by
  simp [DVASection5CComplainantRespondentIdentityLinked,
    s5cChildInCareComplainantEvidenceFixture]

private def s5cCourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 7
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5cReversedPendingApplicationsFixture :
    DVASection5CPendingApplications :=
  { currentComplainantIdentity := 10
    currentComplainantEvidence := s5cComplainantEvidence 10 20
    currentRespondentIdentity := 20
    otherComplainantIdentity := 20
    otherComplainantEvidence := s5cComplainantEvidence 20 10
    otherRespondentIdentity := 10
    otherSection5_1ApplicationPending := True
    bothApplicationsOrderedToBeDealtWithTogether := True
    currentMatterAdjournedForSection6Hearing := True
    directionsForPartyNotificationAndDocumentServiceGiven := True }

private def s5cNonUrgentExistingOrdersFixture :
    DVASection5CExistingOrdersFacts :=
  { relevantExistingOrdersInPlace := True
    complainantIdentity := 10
    complainantEvidence := s5cComplainantEvidence 10 20
    relevantExistingOrderSetIdentity := 31
    existingOrdersRecordedOnCourtFile := True
    newProtectionOrderOrSection7OrderIssued := True
    newOrderContradictsExistingOrders := False
    newOrderIssuedNotwithstandingExistingOrders := False
    urgentReliefNecessary := False
    limitedPeriodDeterminedByCourt := False
    complainantOpportunityToApplyForAmendmentVariationOrSettingAside := False }

private def s5cUrgentExistingOrdersFixture :
    DVASection5CExistingOrdersFacts :=
  { relevantExistingOrdersInPlace := True
    complainantIdentity := 10
    complainantEvidence := s5cComplainantEvidence 10 20
    relevantExistingOrderSetIdentity := 31
    existingOrdersRecordedOnCourtFile := True
    newProtectionOrderOrSection7OrderIssued := True
    newOrderContradictsExistingOrders := True
    newOrderIssuedNotwithstandingExistingOrders := True
    urgentReliefNecessary := True
    limitedPeriodDeterminedByCourt := True
    complainantOpportunityToApplyForAmendmentVariationOrSettingAside := True }

private def s5cCombinedFixture : DVASection5CCombinedFacts :=
  { courtFacts := s5cCourtFixture
    existingOrderInquiry := {
      beforeInterimOrFinalProtectionOrder := True
      courtEstablishedWhetherOtherRelevantOrderExists := True
      relevantExistingOrderSetIdentity := 31 }
    pendingApplications := s5cReversedPendingApplicationsFixture
    existingOrders := s5cUrgentExistingOrdersFixture
    inquiryCourtIdentity := 7
    pendingApplicationsCourtIdentity := 7
    existingOrdersCourtIdentity := 7 }

example : DVASection5CExistingOrderInquiryDuty
    { beforeInterimOrFinalProtectionOrder := True
      courtEstablishedWhetherOtherRelevantOrderExists := True
      relevantExistingOrderSetIdentity := 1 } := by
  simp [DVASection5CExistingOrderInquiryDuty]

example : ¬ DVASection5CExistingOrderInquiryDuty
    { beforeInterimOrFinalProtectionOrder := True
      courtEstablishedWhetherOtherRelevantOrderExists := False
      relevantExistingOrderSetIdentity := 1 } := by
  simp [DVASection5CExistingOrderInquiryDuty]

example : DVASection5CPendingApplicationsSameParties
    s5cReversedPendingApplicationsFixture := by
  simp [DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture]

example : DVASection5CPendingApplicationsDuty
    s5cReversedPendingApplicationsFixture := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture]

private def s5cNoPendingApplicationFixture :
    DVASection5CPendingApplications :=
  { s5cReversedPendingApplicationsFixture with
    otherSection5_1ApplicationPending := False
    bothApplicationsOrderedToBeDealtWithTogether := False
    currentMatterAdjournedForSection6Hearing := False
    directionsForPartyNotificationAndDocumentServiceGiven := False }

private def s5cDifferentPartiesFixture :
    DVASection5CPendingApplications :=
  { s5cReversedPendingApplicationsFixture with
    otherComplainantIdentity := 99
    otherComplainantEvidence := s5cComplainantEvidence 99 98
    otherRespondentIdentity := 98
    bothApplicationsOrderedToBeDealtWithTogether := False
    currentMatterAdjournedForSection6Hearing := False
    directionsForPartyNotificationAndDocumentServiceGiven := False }

example : DVASection5CPendingApplicationsDuty
    s5cNoPendingApplicationFixture := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cNoPendingApplicationFixture,
    s5cReversedPendingApplicationsFixture]

example : DVASection5CPendingApplicationsDuty
    s5cDifferentPartiesFixture := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cDifferentPartiesFixture,
    s5cReversedPendingApplicationsFixture]

private def s5cNoExistingOrdersFixture :
    DVASection5CExistingOrdersFacts :=
  { s5cNonUrgentExistingOrdersFixture with
    relevantExistingOrdersInPlace := False
    existingOrdersRecordedOnCourtFile := False
    newProtectionOrderOrSection7OrderIssued := False }

private def s5cNoNewOrderFixture :
    DVASection5CExistingOrdersFacts :=
  { s5cNonUrgentExistingOrdersFixture with
    newProtectionOrderOrSection7OrderIssued := False
    newOrderContradictsExistingOrders := True }

example : DVASection5CExistingOrdersCompliant
    s5cNoExistingOrdersFixture := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cNoExistingOrdersFixture, s5cNonUrgentExistingOrdersFixture]

example : DVASection5CExistingOrdersCompliant
    s5cNoNewOrderFixture := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cNoNewOrderFixture, s5cNonUrgentExistingOrdersFixture]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      bothApplicationsOrderedToBeDealtWithTogether := False } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      currentMatterAdjournedForSection6Hearing := False } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      directionsForPartyNotificationAndDocumentServiceGiven := False } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture]

example : DVASection5CExistingOrdersCompliant
    s5cNonUrgentExistingOrdersFixture := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cNonUrgentExistingOrdersFixture]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cNonUrgentExistingOrdersFixture with
      newOrderContradictsExistingOrders := True } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cNonUrgentExistingOrdersFixture]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cNonUrgentExistingOrdersFixture with
      existingOrdersRecordedOnCourtFile := False } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cNonUrgentExistingOrdersFixture]

example : DVASection5CExistingOrdersCompliant
    s5cUrgentExistingOrdersFixture := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cUrgentExistingOrdersFixture]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cUrgentExistingOrdersFixture with
      urgentReliefNecessary := False } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cUrgentExistingOrdersFixture]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cUrgentExistingOrdersFixture with
      complainantOpportunityToApplyForAmendmentVariationOrSettingAside := False } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cUrgentExistingOrdersFixture]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cUrgentExistingOrdersFixture with
      limitedPeriodDeterminedByCourt := False } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    s5cUrgentExistingOrdersFixture]

example : DVASection5CCombinedCompliant s5cCombinedFixture := by
  simp [DVASection5CCombinedCompliant,
    DVASection5CPendingApplicationsDuty,DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection1CourtQualifies,
    
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CExistingOrderInquiryDuty,
    DVASection5CPendingApplicationsDuty,
    DVASection5CPendingApplicationsSameParties,
    DVASection5CExistingOrdersCompliant,
    s5cCombinedFixture, s5cCourtFixture,
    s5cReversedPendingApplicationsFixture,
    s5cUrgentExistingOrdersFixture]

example : ¬ DVASection5CCombinedCompliant
    { s5cCombinedFixture with pendingApplicationsCourtIdentity := 8 } := by
  simp [DVASection5CCombinedCompliant,
    DVASection5CPendingApplicationsDuty,DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection1CourtQualifies,
    
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s5cComplainantEvidence,
    DVASection5CExistingOrderInquiryDuty,
    DVASection5CPendingApplicationsDuty,
    DVASection5CPendingApplicationsSameParties,
    DVASection5CExistingOrdersCompliant,
    s5cCombinedFixture, s5cCourtFixture,
    s5cReversedPendingApplicationsFixture,
    s5cUrgentExistingOrdersFixture]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      currentComplainantEvidence := s5cComplainantEvidence 10 99 } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture,s5cComplainantEvidence]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      otherComplainantEvidence := s5cComplainantEvidence 20 99 } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture,s5cComplainantEvidence]

example : ¬ DVASection5CPendingApplicationsDuty
    { s5cReversedPendingApplicationsFixture with
      currentComplainantIdentity := 99 } := by
  simp [DVASection5CPendingApplicationsDuty,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection5CPendingApplicationsSameParties,
    s5cReversedPendingApplicationsFixture,s5cComplainantEvidence]

example : ¬ DVASection5CExistingOrdersCompliant
    { s5cUrgentExistingOrdersFixture with complainantIdentity := 99 } := by
  simp [DVASection5CExistingOrdersCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection5CComplainantRespondentIdentityLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s5cUrgentExistingOrdersFixture,s5cComplainantEvidence]

end DomesticViolenceAct
