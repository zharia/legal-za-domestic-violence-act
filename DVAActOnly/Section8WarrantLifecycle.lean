import DVAActOnly.Court
import DVAActOnly.ClerkOfCourt

namespace DomesticViolenceAct

/-!
# DVA section 8(1)–(3): warrant authorisation, duration and further warrants

Only the DVA's warrant lifecycle is formalised. Prescribed forms and the
DVA's opaque cross-reference to the external Magistrates' Courts Act
appointment provision remain opaque.
-/

inductive DVASection8ProtectionOrderSource
  | section5Subsection2
  | section6
  deriving DecidableEq, Repr

/-- Section 8(1): issuing a protection order under s 5(2) or s 6 requires
both the warrant-authorisation order and the conditional suspension order.
If a warrant is issued, its prescribed form and suspension state are linked
to compliance with the s 7 terms. -/
structure DVASection8WarrantAuthorisationFacts where
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection8ProtectionOrderSource
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  protectionOrderIssued : Prop
  warrantIssueAuthorisationOrderMade : Prop
  warrantExecutionSuspensionOrderMade : Prop
  warrantIssued : Prop
  warrantIdentity : Option Nat
  warrantInPrescribedForm : Prop
  section7TermsComplied : Prop
  warrantExecutionSuspended : Prop

def DVASection8WarrantAuthorisationCompliant
    (f : DVASection8WarrantAuthorisationFacts) : Prop :=
  f.protectionOrderIssued →
    (f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.warrantIssueAuthorisationOrderMade ∧
      f.warrantExecutionSuspensionOrderMade ∧
      (f.warrantIssued →
        (f.warrantIdentity.isSome ∧
          f.warrantInPrescribedForm ∧
          (f.warrantExecutionSuspended ↔ f.section7TermsComplied))))

theorem dva_s8_1_protection_order_requires_both_warrant_orders
    (f : DVASection8WarrantAuthorisationFacts)
    (h : DVASection8WarrantAuthorisationCompliant f)
    (hOrder : f.protectionOrderIssued) :
    f.warrantIssueAuthorisationOrderMade ∧
      f.warrantExecutionSuspensionOrderMade :=
  ⟨(h hOrder).2.2.1,(h hOrder).2.2.2.1⟩

theorem dva_s8_1_execution_suspension_tracks_section7_compliance
    (f : DVASection8WarrantAuthorisationFacts)
    (h : DVASection8WarrantAuthorisationCompliant f)
    (hOrder : f.protectionOrderIssued)
    (hWarrant : f.warrantIssued) :
    f.warrantExecutionSuspended ↔ f.section7TermsComplied :=
  (h hOrder).2.2.2.2 hWarrant |>.2.2

/-- Section 8(2): the warrant remains in force unless the protection order
is set aside or the warrant is cancelled after execution. Cancellation
under this paragraph cannot precede execution. -/
structure DVASection8WarrantStatusFacts where
  protectionOrderIdentity : Nat
  warrantIdentity : Nat
  warrantIssued : Prop
  protectionOrderSetAside : Prop
  warrantExecuted : Prop
  warrantCancelledAfterExecution : Prop
  warrantRemainsInForce : Prop

def DVASection8WarrantStatusCompliant
    (f : DVASection8WarrantStatusFacts) : Prop :=
  f.warrantIssued →
    (f.warrantCancelledAfterExecution → f.warrantExecuted) ∧
    (f.warrantRemainsInForce ↔
      (¬ f.protectionOrderSetAside ∧
        ¬ f.warrantCancelledAfterExecution))

theorem dva_s8_2_warrant_remains_in_force_until_statutory_termination
    (f : DVASection8WarrantStatusFacts)
    (h : DVASection8WarrantStatusCompliant f)
    (hWarrant : f.warrantIssued)
    (hOrderNotSetAside : ¬ f.protectionOrderSetAside)
    (hNotCancelled : ¬ f.warrantCancelledAfterExecution) :
    f.warrantRemainsInForce :=
  (h hWarrant).2.mpr ⟨hOrderNotSetAside,hNotCancelled⟩

/-- The s 8(1) authorisation and s 8(2) duration rules must refer to the
same protection order and, where issued, the same warrant. -/
structure DVASection8WarrantLifecycleFacts where
  authorisationFacts : DVASection8WarrantAuthorisationFacts
  statusFacts : DVASection8WarrantStatusFacts

def DVASection8WarrantLifecycleCompliant
    (f : DVASection8WarrantLifecycleFacts) : Prop :=
  DVASection8WarrantAuthorisationCompliant f.authorisationFacts ∧
    DVASection8WarrantStatusCompliant f.statusFacts ∧
    f.statusFacts.protectionOrderIdentity =
      f.authorisationFacts.protectionOrderIdentity ∧
    (f.statusFacts.warrantIssued →
      (f.authorisationFacts.warrantIssued ∧
        f.authorisationFacts.warrantIdentity = some f.statusFacts.warrantIdentity))

inductive DVASection8ExistingWarrantStatus
  | executedAndCancelled
  | lostOrDestroyed
  deriving DecidableEq, Repr

/-- Section 8(3): a complainant's prescribed-form affidavit stating that a
further warrant is required for protection, together with one of the two
statutory existing-warrant states, triggers the clerk's mandatory duty to
issue a further warrant to the same complainant for the same respondent
and protection order. -/
structure DVASection8FurtherWarrantFacts where
  protectionOrderIdentity : Nat
  protectionOrderCourtIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  clerkIdentity : Nat
  clerkCourtIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  clerkAttachedToProtectionOrderCourt : Prop
  complainantFiledAffidavit : Prop
  affidavitInPrescribedForm : Prop
  affidavitStatesFurtherWarrantRequiredForProtection : Prop
  existingWarrantIdentity : Nat
  existingWarrantProtectionOrderIdentity : Nat
  existingWarrantComplainantIdentity : Nat
  existingWarrantRespondentIdentity : Nat
  existingWarrantStatus : DVASection8ExistingWarrantStatus
  furtherWarrantIdentity : Nat
  furtherWarrantRecipientIdentity : Nat
  furtherWarrantRespondentIdentity : Nat
  furtherWarrantProtectionOrderIdentity : Nat
  furtherWarrantIssued : Prop

def DVASection8FurtherWarrantCompliant
    (f : DVASection8FurtherWarrantFacts) : Prop :=
  f.complainantFiledAffidavit →
    (f.clerkFacts.personIdentity = f.clerkIdentity ∧
      DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkCourtIdentity = f.protectionOrderCourtIdentity ∧
      f.clerkAttachedToProtectionOrderCourt ∧
      f.affidavitInPrescribedForm ∧
      f.affidavitStatesFurtherWarrantRequiredForProtection ∧
      f.existingWarrantProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.existingWarrantComplainantIdentity = f.complainantIdentity ∧
      f.existingWarrantRespondentIdentity = f.respondentIdentity ∧
      f.furtherWarrantIdentity ≠ f.existingWarrantIdentity ∧
      f.furtherWarrantRecipientIdentity = f.complainantIdentity ∧
      f.furtherWarrantRespondentIdentity = f.respondentIdentity ∧
      f.furtherWarrantProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.furtherWarrantIssued)

theorem dva_s8_3_affidavit_triggers_further_warrant_for_same_parties
    (f : DVASection8FurtherWarrantFacts)
    (h : DVASection8FurtherWarrantCompliant f)
    (hAffidavit : f.complainantFiledAffidavit) :
    f.furtherWarrantIdentity ≠ f.existingWarrantIdentity ∧
      f.furtherWarrantRecipientIdentity = f.complainantIdentity ∧
      f.furtherWarrantRespondentIdentity = f.respondentIdentity ∧
      f.furtherWarrantProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.furtherWarrantIssued := by
  rcases h hAffidavit with
    ⟨_, _, _, _, _, _, _, _, _, hDifferent, hRecipient, hRespondent, hOrder, hIssued⟩
  exact ⟨hDifferent,hRecipient,hRespondent,hOrder,hIssued⟩

private def s8CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s8WarrantAuthorisation : DVASection8WarrantAuthorisationFacts :=
  { protectionOrderIdentity := 10
    protectionOrderSource := .section6
    courtIdentity := 1
    courtFacts := s8CourtFacts
    protectionOrderIssued := True
    warrantIssueAuthorisationOrderMade := True
    warrantExecutionSuspensionOrderMade := True
    warrantIssued := True
    warrantIdentity := some 20
    warrantInPrescribedForm := True
    section7TermsComplied := True
    warrantExecutionSuspended := True }

example : DVASection8WarrantAuthorisationCompliant s8WarrantAuthorisation := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      warrantExecutionSuspended := False } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s8WarrantAuthorisation,s8CourtFacts]

example : DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := True } := by
  simp [DVASection8WarrantStatusCompliant]

example : ¬ DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := True
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := True } := by
  simp [DVASection8WarrantStatusCompliant]

example : ¬ DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := False
      warrantCancelledAfterExecution := True
      warrantRemainsInForce := False } := by
  simp [DVASection8WarrantStatusCompliant]

private def s8ClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 30
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s8FurtherWarrant : DVASection8FurtherWarrantFacts :=
  { protectionOrderIdentity := 10
    protectionOrderCourtIdentity := 1
    complainantIdentity := 2
    respondentIdentity := 3
    clerkIdentity := 30
    clerkCourtIdentity := 1
    clerkFacts := s8ClerkFacts
    clerkAttachedToProtectionOrderCourt := True
    complainantFiledAffidavit := True
    affidavitInPrescribedForm := True
    affidavitStatesFurtherWarrantRequiredForProtection := True
    existingWarrantIdentity := 20
    existingWarrantProtectionOrderIdentity := 10
    existingWarrantComplainantIdentity := 2
    existingWarrantRespondentIdentity := 3
    existingWarrantStatus := .lostOrDestroyed
    furtherWarrantIdentity := 21
    furtherWarrantRecipientIdentity := 2
    furtherWarrantRespondentIdentity := 3
    furtherWarrantProtectionOrderIdentity := 10
    furtherWarrantIssued := True }

example : DVASection8FurtherWarrantCompliant s8FurtherWarrant := by
  simp [DVASection8FurtherWarrantCompliant,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : ¬ DVASection8FurtherWarrantCompliant
    { s8FurtherWarrant with
      furtherWarrantRespondentIdentity := 99 } := by
  simp [DVASection8FurtherWarrantCompliant,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : DVASection8FurtherWarrantCompliant
    { s8FurtherWarrant with
      complainantFiledAffidavit := False
      furtherWarrantIssued := False } := by
  simp [DVASection8FurtherWarrantCompliant]

end DomesticViolenceAct
