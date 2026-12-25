import DomesticViolence.BailSafeguards

namespace DomesticViolenceAct

/-!
## CPA s 60(11B): complete disclosure and trial-record consequences

This module refines the DVA-specific first-pass record in BailSafeguards.lean.
It models the full paragraph (a)(i)-(iv) disclosure categories, paragraph
(b)'s counsel-submission safeguard, paragraph (c)'s trial-record rule and
testimony warning, and paragraph (d)'s wilful non-disclosure/false-information
offence. It is a narrow external-statute interface required by the DVA bail
path, not a general formalisation of the CPA.
-/

/-- The four independent categories which the accused or legal adviser must
disclose in bail proceedings under CPA s 60(11B)(a). The protection-order
category is decomposed by enactment so that the DVA, PHA and residual
"similar order" limbs cannot be conflated. -/
structure CPASection60_11B_DisclosureFacts where
  accusedIdentity : Nat
  bailProceedings : Prop

  previousConvictionStatusDisclosed : Prop

  chargesPending : Prop
  pendingChargesStatusDisclosed : Prop
  bailStatusForPendingChargesDisclosed : Prop

  dvaSection5Or6OrderIssuedToProtectComplainant : Prop
  dvaOrderIssueStatusDisclosed : Prop
  dvaOrderStillInForce : Prop
  dvaOrderForceStatusDisclosed : Prop

  phaSection3Or9OrderIssuedToProtectComplainant : Prop
  phaOrderIssueStatusDisclosed : Prop
  phaOrderStillInForce : Prop
  phaOrderForceStatusDisclosed : Prop

  similarOrderUnderOtherLawIssuedToProtectComplainant : Prop
  similarOrderIssueStatusDisclosed : Prop
  similarOrderStillInForce : Prop
  similarOrderForceStatusDisclosed : Prop

  correctionalSupervisionStatusDisclosed : Prop
  dayParoleStatusDisclosed : Prop
  paroleStatusDisclosed : Prop
  medicalParoleStatusDisclosed : Prop

  legalAdviserSubmittedInformationInWritingOrOrally : Prop
  accusedRequiredToDeclareWhetherInformationConfirmed : Prop

  bailRecordExcludingParagraphAInformationFormsPartOfTrialRecord : Prop
  paragraphAInformationExcludedFromTrialRecord : Prop

  accusedElectsToTestifyDuringBailProceedings : Prop
  courtWarnsTestimonyMayBeUsedAtTrial : Prop
  bailTestimonyAdmissibleInSubsequentProceedings : Prop

  wilfulFailureOrRefusalToDiscloseParagraphAInformation : Prop
  wilfulFurnishingOfFalseParagraphAInformation : Prop
  paragraphDOffenceEstablished : Prop
  paragraphDFineIsStatutoryPenaltyAlternative : Prop
  paragraphDImprisonmentUpToTwoYearsIsStatutoryPenaltyAlternative : Prop
  paragraphDMaximumImprisonmentMonths : Nat

/-- Statutory compliance is conditional on bail proceedings being held.
Each protection-order family requires disclosure of whether an order was
issued and, if issued, whether it remains in force. The correctional-status
limbs remain separate because the statute names four statuses. -/
def CPASection60_11B_DisclosureCompliant
    (f : CPASection60_11B_DisclosureFacts) : Prop :=
  (f.bailProceedings →
    (f.previousConvictionStatusDisclosed ∧
      f.pendingChargesStatusDisclosed ∧
      (f.chargesPending → f.bailStatusForPendingChargesDisclosed) ∧
      f.dvaOrderIssueStatusDisclosed ∧
      (f.dvaOrderStillInForce →
        f.dvaSection5Or6OrderIssuedToProtectComplainant) ∧
      (f.dvaSection5Or6OrderIssuedToProtectComplainant →
        f.dvaOrderForceStatusDisclosed) ∧
      f.phaOrderIssueStatusDisclosed ∧
      (f.phaOrderStillInForce →
        f.phaSection3Or9OrderIssuedToProtectComplainant) ∧
      (f.phaSection3Or9OrderIssuedToProtectComplainant →
        f.phaOrderForceStatusDisclosed) ∧
      f.similarOrderIssueStatusDisclosed ∧
      (f.similarOrderStillInForce →
        f.similarOrderUnderOtherLawIssuedToProtectComplainant) ∧
      (f.similarOrderUnderOtherLawIssuedToProtectComplainant →
        f.similarOrderForceStatusDisclosed) ∧
      f.correctionalSupervisionStatusDisclosed ∧
      f.dayParoleStatusDisclosed ∧
      f.paroleStatusDisclosed ∧
      f.medicalParoleStatusDisclosed ∧
      (f.legalAdviserSubmittedInformationInWritingOrOrally →
        f.accusedRequiredToDeclareWhetherInformationConfirmed) ∧
      f.bailRecordExcludingParagraphAInformationFormsPartOfTrialRecord ∧
      f.paragraphAInformationExcludedFromTrialRecord ∧
      (f.accusedElectsToTestifyDuringBailProceedings →
        (f.courtWarnsTestimonyMayBeUsedAtTrial ∧
          f.bailTestimonyAdmissibleInSubsequentProceedings)))) ∧
  ((f.wilfulFailureOrRefusalToDiscloseParagraphAInformation ∨
      f.wilfulFurnishingOfFalseParagraphAInformation) →
    (f.paragraphDOffenceEstablished ∧
      f.paragraphDFineIsStatutoryPenaltyAlternative ∧
      f.paragraphDImprisonmentUpToTwoYearsIsStatutoryPenaltyAlternative ∧
      f.paragraphDMaximumImprisonmentMonths = 24))

/-- The expanded disclosure record is bound to the same accused identity as
the DVA section 3 arrest execution and the existing bail-path model. -/
/- The earlier DVA-only record remains a legacy consumer inside the
existing bail-link aggregate. This equivalence guard prevents the expanded
record and legacy record from silently asserting different values for their
overlapping facts. The four correctional-status disclosures refine the
legacy aggregate correctional/parole disclosure field. -/
def CPASection60_11B_LegacyRecordConsistent
    (old : CPASection60DVAPriorOrderDisclosureFacts)
    (new : CPASection60_11B_DisclosureFacts) : Prop :=
  old.accusedIdentity = new.accusedIdentity ∧
  (old.bailProceedings ↔ new.bailProceedings) ∧
  (old.previousConvictionStatusDisclosed ↔
    new.previousConvictionStatusDisclosed) ∧
  (old.pendingChargesAndBailStatusDisclosed ↔
    (new.pendingChargesStatusDisclosed ∧
      (new.chargesPending → new.bailStatusForPendingChargesDisclosed))) ∧
  (old.DVASection5Or6OrderIssuedToProtectComplainant ↔
    new.dvaSection5Or6OrderIssuedToProtectComplainant) ∧
  (old.orderRemainsInForce ↔ new.dvaOrderStillInForce) ∧
  (old.courtInformedWhetherOrderWasIssued ↔
    new.dvaOrderIssueStatusDisclosed) ∧
  (old.courtInformedWhetherOrderRemainsInForce ↔
    new.dvaOrderForceStatusDisclosed) ∧
  (old.correctionalSupervisionOrParoleStatusDisclosed ↔
    (new.correctionalSupervisionStatusDisclosed ∧
      new.dayParoleStatusDisclosed ∧ new.paroleStatusDisclosed ∧
      new.medicalParoleStatusDisclosed)) ∧
  (old.legalAdviserSubmittedInformationOnAccusedBehalf ↔
    new.legalAdviserSubmittedInformationInWritingOrOrally) ∧
  (old.accusedRequiredToConfirmOrDenyInformation ↔
    new.accusedRequiredToDeclareWhetherInformationConfirmed) ∧
  (old.recordExcludesParagraphAInformation ↔
    new.paragraphAInformationExcludedFromTrialRecord) ∧
  (old.accusedElectsToTestifyAtBailProceedings ↔
    new.accusedElectsToTestifyDuringBailProceedings) ∧
  (old.courtWarnedThatTestimonyMayBeUsedAtTrial ↔
    new.courtWarnsTestimonyMayBeUsedAtTrial) ∧
  (old.testimonyAdmissibleInSubsequentProceedings ↔
    new.bailTestimonyAdmissibleInSubsequentProceedings) ∧
  (old.wilfulFailureOrRefusalToDisclose ↔
    new.wilfulFailureOrRefusalToDiscloseParagraphAInformation) ∧
  (old.wilfullyFurnishedFalseInformation ↔
    new.wilfulFurnishingOfFalseParagraphAInformation) ∧
  (old.statutoryOffenceElementsRecorded ↔
    new.paragraphDOffenceEstablished)

structure Section3CPASection60_11B_Link where
  execution : Section3ArrestExecutionLink
  existingBail : Section3CPASection60BailLink
  disclosure : CPASection60_11B_DisclosureFacts

def Section3CPASection60_11B_LinkedCompliant
    (link : Section3CPASection60_11B_Link) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
  Section3CPASection60BailLinkedCompliant link.existingBail ∧
  link.execution.arrestedRespondentIdentity =
    link.existingBail.execution.arrestedRespondentIdentity ∧
  link.execution.arrestedRespondentIdentity = link.disclosure.accusedIdentity ∧
  CPASection60_11B_LegacyRecordConsistent
    link.existingBail.priorOrderDisclosure link.disclosure ∧
  CPASection60_11B_DisclosureCompliant link.disclosure

theorem section3_cpa_60_11b_link_requires_same_accused
    (link : Section3CPASection60_11B_Link)
    (h : Section3CPASection60_11B_LinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.disclosure.accusedIdentity := by
  exact h.2.2.2.1

theorem cpa_60_11b_requires_all_four_disclosure_categories
    (f : CPASection60_11B_DisclosureFacts)
    (h : CPASection60_11B_DisclosureCompliant f)
    (hbail : f.bailProceedings) :
    f.previousConvictionStatusDisclosed ∧
    f.pendingChargesStatusDisclosed ∧
    (f.chargesPending → f.bailStatusForPendingChargesDisclosed) ∧
    f.dvaOrderIssueStatusDisclosed ∧
    f.phaOrderIssueStatusDisclosed ∧
    f.similarOrderIssueStatusDisclosed ∧
    f.correctionalSupervisionStatusDisclosed ∧
    f.dayParoleStatusDisclosed ∧
    f.paroleStatusDisclosed ∧
    f.medicalParoleStatusDisclosed := by
  rcases h.1 hbail with
    ⟨hConv, hPending, hPendingBail, hDva, _, _, hPha, _, _, hSimilar, _,
      _, hSupervision, hDay, hParole, hMedical, _, _, _, _⟩
  exact ⟨hConv, hPending, hPendingBail, hDva, hPha, hSimilar,
    hSupervision, hDay, hParole, hMedical⟩

theorem cpa_60_11b_order_force_status_required_when_order_exists
    (f : CPASection60_11B_DisclosureFacts)
    (h : CPASection60_11B_DisclosureCompliant f)
    (hbail : f.bailProceedings)
    (horder : f.phaSection3Or9OrderIssuedToProtectComplainant) :
    f.phaOrderForceStatusDisclosed := by
  rcases h.1 hbail with
    ⟨_, _, _, _, _, _, _, _, hPhaForce, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hPhaForce horder

theorem cpa_60_11b_counsel_submission_requires_accused_declaration
    (f : CPASection60_11B_DisclosureFacts)
    (h : CPASection60_11B_DisclosureCompliant f)
    (hbail : f.bailProceedings)
    (hcounsel : f.legalAdviserSubmittedInformationInWritingOrOrally) :
    f.accusedRequiredToDeclareWhetherInformationConfirmed := by
  rcases h.1 hbail with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCounsel, _, _, _⟩
  exact hCounsel hcounsel

theorem cpa_60_11b_testimony_requires_warning_and_admissibility
    (f : CPASection60_11B_DisclosureFacts)
    (h : CPASection60_11B_DisclosureCompliant f)
    (hbail : f.bailProceedings)
    (htestify : f.accusedElectsToTestifyDuringBailProceedings) :
    f.courtWarnsTestimonyMayBeUsedAtTrial ∧
      f.bailTestimonyAdmissibleInSubsequentProceedings := by
  rcases h.1 hbail with
    ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hTestify⟩
  exact hTestify htestify

theorem cpa_60_11b_wilful_noncompliance_triggers_offence
    (f : CPASection60_11B_DisclosureFacts)
    (h : CPASection60_11B_DisclosureCompliant f)
    (hconduct :
      f.wilfulFailureOrRefusalToDiscloseParagraphAInformation ∨
        f.wilfulFurnishingOfFalseParagraphAInformation) :
    f.paragraphDOffenceEstablished ∧
      f.paragraphDFineIsStatutoryPenaltyAlternative ∧
      f.paragraphDImprisonmentUpToTwoYearsIsStatutoryPenaltyAlternative ∧
      f.paragraphDMaximumImprisonmentMonths = 24 := by
  exact h.2 hconduct


/-- A fully disclosed bail record is accepted by the expanded predicate. -/
def cpa60_11b_completeDisclosureFixture : CPASection60_11B_DisclosureFacts where
  accusedIdentity := 1
  bailProceedings := True
  previousConvictionStatusDisclosed := True
  chargesPending := True
  pendingChargesStatusDisclosed := True
  bailStatusForPendingChargesDisclosed := True
  dvaSection5Or6OrderIssuedToProtectComplainant := True
  dvaOrderIssueStatusDisclosed := True
  dvaOrderStillInForce := True
  dvaOrderForceStatusDisclosed := True
  phaSection3Or9OrderIssuedToProtectComplainant := True
  phaOrderIssueStatusDisclosed := True
  phaOrderStillInForce := True
  phaOrderForceStatusDisclosed := True
  similarOrderUnderOtherLawIssuedToProtectComplainant := True
  similarOrderIssueStatusDisclosed := True
  similarOrderStillInForce := True
  similarOrderForceStatusDisclosed := True
  correctionalSupervisionStatusDisclosed := True
  dayParoleStatusDisclosed := True
  paroleStatusDisclosed := True
  medicalParoleStatusDisclosed := True
  legalAdviserSubmittedInformationInWritingOrOrally := True
  accusedRequiredToDeclareWhetherInformationConfirmed := True
  bailRecordExcludingParagraphAInformationFormsPartOfTrialRecord := True
  paragraphAInformationExcludedFromTrialRecord := True
  accusedElectsToTestifyDuringBailProceedings := True
  courtWarnsTestimonyMayBeUsedAtTrial := True
  bailTestimonyAdmissibleInSubsequentProceedings := True
  wilfulFailureOrRefusalToDiscloseParagraphAInformation := False
  wilfulFurnishingOfFalseParagraphAInformation := False
  paragraphDOffenceEstablished := False
  paragraphDFineIsStatutoryPenaltyAlternative := True
  paragraphDImprisonmentUpToTwoYearsIsStatutoryPenaltyAlternative := True
  paragraphDMaximumImprisonmentMonths := 24

example : CPASection60_11B_DisclosureCompliant
    cpa60_11b_completeDisclosureFixture := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- An issued PHA order cannot be represented as compliant if its continuing
force status is not disclosed. -/
example :
    ¬ CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        phaOrderForceStatusDisclosed := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- Where no PHA order was issued, no continuing-force disclosure is
required; the court must still be told whether an order was issued. -/
example :
    CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        phaSection3Or9OrderIssuedToProtectComplainant := False
        phaOrderStillInForce := False
        phaOrderForceStatusDisclosed := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- The four correctional-status disclosures are independent requirements:
omitting day-parole status fails the bail disclosure rule. -/
example :
    ¬ CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        dayParoleStatusDisclosed := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- A wilful paragraph (a) failure activates the paragraph (d) offence
consequence and its statutory two-year maximum. -/
example :
    CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        wilfulFailureOrRefusalToDiscloseParagraphAInformation := True
        paragraphDOffenceEstablished := True } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]


/-- A record cannot say that an order remains in force while also saying
that no such order was issued. -/
example :
    ¬ CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        phaSection3Or9OrderIssuedToProtectComplainant := False
        phaOrderStillInForce := True } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]


/-- Bail status for pending charges is conditional: where no charges are
pending, the disclosure of that absence is sufficient. -/
example :
    CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        chargesPending := False
        bailStatusForPendingChargesDisclosed := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- If charges are pending, omitting whether the accused was released on
bail in respect of them is non-compliant. -/
example :
    ¬ CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        chargesPending := True
        bailStatusForPendingChargesDisclosed := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]


/-- The offence consequence preserves both statutory penalty alternatives
without inventing a fine ceiling. -/
example :
    CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        wilfulFailureOrRefusalToDiscloseParagraphAInformation := True
        paragraphDOffenceEstablished := True
        paragraphDFineIsStatutoryPenaltyAlternative := True
        paragraphDImprisonmentUpToTwoYearsIsStatutoryPenaltyAlternative := True } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

/-- Omitting the fine alternative misstates paragraph (d)'s available
penalty routes. -/
example :
    ¬ CPASection60_11B_DisclosureCompliant
      { cpa60_11b_completeDisclosureFixture with
        wilfulFailureOrRefusalToDiscloseParagraphAInformation := True
        paragraphDOffenceEstablished := True
        paragraphDFineIsStatutoryPenaltyAlternative := False } := by
  simp [CPASection60_11B_DisclosureCompliant,
    cpa60_11b_completeDisclosureFixture]

end DomesticViolenceAct
