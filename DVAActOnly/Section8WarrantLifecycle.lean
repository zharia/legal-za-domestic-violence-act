import DVAActOnly.ProtectionOrder
import DVAActOnly.Complainant
import DVAActOnly.Court
import DVAActOnly.ClerkOfCourt
import DVAActOnly.ClerkConsumersSections7To13

namespace DomesticViolenceAct

/-!
# DVA section 8(1)–(3): warrant authorisation, duration and further warrants

Only the DVA's warrant lifecycle is formalised. Prescribed forms and the
DVA's opaque cross-reference to the external Magistrates' Courts Act
appointment provision remain opaque.
-/

/-- Section 8(1): issuing a protection order under s 5(2) or s 6 requires
both the warrant-authorisation order and the conditional suspension order.
If a warrant is issued, its prescribed form and suspension state are linked
to compliance with the s 7 terms. -/
structure DVASection8WarrantAuthorisationFacts where
  protectionOrderIdentity : Nat
  protectionOrderDefinitionFacts : DVASection1ProtectionOrderFacts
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
    (f.protectionOrderDefinitionFacts.orderIdentity = f.protectionOrderIdentity ∧
      DVASection1ProtectionOrderQualifies f.protectionOrderDefinitionFacts ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      f.warrantIssueAuthorisationOrderMade ∧
      f.warrantExecutionSuspensionOrderMade ∧
      (f.warrantIssued →
        (f.warrantIdentity.isSome ∧
          0 < f.warrantIdentity.getD 0 ∧
          f.warrantInPrescribedForm ∧
          (f.warrantExecutionSuspended ↔ f.section7TermsComplied))))

theorem dva_s8_1_protection_order_requires_both_warrant_orders
    (f : DVASection8WarrantAuthorisationFacts)
    (h : DVASection8WarrantAuthorisationCompliant f)
    (hOrder : f.protectionOrderIssued) :
    f.warrantIssueAuthorisationOrderMade ∧
      f.warrantExecutionSuspensionOrderMade :=
  by
    rcases h hOrder with ⟨_,_,_,_,hAuthorisation,hSuspension,_⟩
    exact ⟨hAuthorisation,hSuspension⟩


theorem dva_s8_1_issued_warrant_requires_positive_identity
    (f : DVASection8WarrantAuthorisationFacts)
    (h : DVASection8WarrantAuthorisationCompliant f)
    (hOrder : f.protectionOrderIssued)
    (hWarrant : f.warrantIssued) :
    0 < f.warrantIdentity.getD 0 := by
  rcases h hOrder with ⟨_, _, _, _, _, _, hWarrantIssued⟩
  exact (hWarrantIssued hWarrant).2.1

theorem dva_s8_1_execution_suspension_tracks_section7_compliance
    (f : DVASection8WarrantAuthorisationFacts)
    (h : DVASection8WarrantAuthorisationCompliant f)
    (hOrder : f.protectionOrderIssued)
    (hWarrant : f.warrantIssued) :
    f.warrantExecutionSuspended ↔ f.section7TermsComplied :=
  by
    rcases h hOrder with ⟨_,_,_,_,_,_,hWarrantIssued⟩
    exact (hWarrantIssued hWarrant).2.2.2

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
    (0 < f.warrantIdentity ∧
      (f.warrantCancelledAfterExecution → f.warrantExecuted) ∧
      (f.warrantRemainsInForce ↔
      (¬ f.protectionOrderSetAside ∧
        ¬ f.warrantCancelledAfterExecution)))


theorem dva_s8_2_issued_warrant_requires_positive_identity
    (f : DVASection8WarrantStatusFacts)
    (h : DVASection8WarrantStatusCompliant f)
    (hWarrant : f.warrantIssued) :
    0 < f.warrantIdentity :=
  (h hWarrant).1

theorem dva_s8_2_warrant_remains_in_force_until_statutory_termination
    (f : DVASection8WarrantStatusFacts)
    (h : DVASection8WarrantStatusCompliant f)
    (hWarrant : f.warrantIssued)
    (hOrderNotSetAside : ¬ f.protectionOrderSetAside)
    (hNotCancelled : ¬ f.warrantCancelledAfterExecution) :
    f.warrantRemainsInForce :=
  (h hWarrant).2.2.mpr ⟨hOrderNotSetAside,hNotCancelled⟩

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

theorem dva_s8_1_2_lifecycle_binds_order_and_warrant
    (f : DVASection8WarrantLifecycleFacts)
    (h : DVASection8WarrantLifecycleCompliant f) :
    f.statusFacts.protectionOrderIdentity =
        f.authorisationFacts.protectionOrderIdentity ∧
      (f.statusFacts.warrantIssued →
        (f.authorisationFacts.warrantIssued ∧
          f.authorisationFacts.warrantIdentity =
            some f.statusFacts.warrantIdentity)) :=
  ⟨h.2.2.1, h.2.2.2⟩

/-- Section 8(3) extends the existing clerk-duty model with the
protection-order court, old-warrant identity and new-warrant party joins. -/
structure DVASection8FurtherWarrantIdentityFacts where
  baseFacts : DVASection8FurtherWarrantFacts
  protectionOrderIdentity : Nat
  protectionOrderCourtIdentity : Nat
  clerkCourtIdentity : Nat
  clerkAttachedToProtectionOrderCourt : Prop
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  affidavitComplainantIdentity : Nat
  /-- Identity of the s 8(3) further-warrant affidavit. -/
  affidavitIdentity : Nat := 0
  respondentIdentity : Nat
  existingWarrantIdentity : Nat
  existingWarrantProtectionOrderIdentity : Nat
  existingWarrantComplainantIdentity : Nat
  existingWarrantRespondentIdentity : Nat
  furtherWarrantIdentity : Nat
  furtherWarrantRecipientIdentity : Nat
  furtherWarrantRespondentIdentity : Nat
  furtherWarrantProtectionOrderIdentity : Nat

def DVASection8FurtherWarrantTrigger
    (f : DVASection8FurtherWarrantIdentityFacts) : Prop :=
  f.baseFacts.complainantAffidavitFiledInPrescribedForm ∧
    f.baseFacts.affidavitStatesFurtherWarrantRequiredForProtection ∧
    (f.baseFacts.existingWarrantExecutedAndCancelled ∨
      f.baseFacts.existingWarrantLostOrDestroyed)

def DVASection8FurtherWarrantIdentityCompliant
    (f : DVASection8FurtherWarrantIdentityFacts) : Prop :=
  DVASection8FurtherWarrantDutySatisfied f.baseFacts ∧
    DVASection1ComplainantQualifies f.complainantEvidence ∧
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.complainantIdentity ∧
    f.clerkCourtIdentity = f.protectionOrderCourtIdentity ∧
    f.clerkAttachedToProtectionOrderCourt ∧
    (DVASection8FurtherWarrantTrigger f →
      (f.affidavitComplainantIdentity = f.complainantIdentity ∧
        0 < f.affidavitIdentity ∧
        0 < f.existingWarrantIdentity ∧
        0 < f.furtherWarrantIdentity ∧
        f.existingWarrantProtectionOrderIdentity =
          f.protectionOrderIdentity ∧
        f.existingWarrantComplainantIdentity = f.complainantIdentity ∧
        f.existingWarrantRespondentIdentity = f.respondentIdentity ∧
        f.furtherWarrantIdentity ≠ f.existingWarrantIdentity ∧
        f.furtherWarrantRecipientIdentity = f.complainantIdentity ∧
        f.furtherWarrantRespondentIdentity = f.respondentIdentity ∧
        f.furtherWarrantProtectionOrderIdentity = f.protectionOrderIdentity ∧
        f.baseFacts.furtherWarrantIssued))

theorem dva_s8_3_affidavit_triggers_further_warrant_for_same_parties
    (f : DVASection8FurtherWarrantIdentityFacts)
    (h : DVASection8FurtherWarrantIdentityCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f) :
    f.furtherWarrantIdentity ≠ f.existingWarrantIdentity ∧
      f.furtherWarrantRecipientIdentity = f.complainantIdentity ∧
      f.furtherWarrantRespondentIdentity = f.respondentIdentity ∧
      f.furtherWarrantProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.baseFacts.furtherWarrantIssued := by
  rcases h.2.2.2.2.2 hTrigger with
    ⟨_, _, _, _, _, _, _, hDifferent, hRecipient, hRespondent, hOrder, hIssued⟩
  exact ⟨hDifferent,hRecipient,hRespondent,hOrder,hIssued⟩



theorem dva_s8_3_triggered_warrants_and_affidavit_have_positive_identities
    (f : DVASection8FurtherWarrantIdentityFacts)
    (h : DVASection8FurtherWarrantIdentityCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f) :
    0 < f.affidavitIdentity ∧
      0 < f.existingWarrantIdentity ∧
      0 < f.furtherWarrantIdentity := by
  rcases h.2.2.2.2.2 hTrigger with
    ⟨_, hAffidavitPositive, hExistingPositive, hFurtherPositive, _, _, _, _, _, _, _, _⟩
  exact ⟨hAffidavitPositive,hExistingPositive,hFurtherPositive⟩

theorem dva_s8_3_further_warrant_affidavit_belongs_to_same_complainant
    (f : DVASection8FurtherWarrantIdentityFacts)
    (h : DVASection8FurtherWarrantIdentityCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f) :
    f.affidavitComplainantIdentity = f.complainantIdentity :=
  (h.2.2.2.2.2 hTrigger).1

private def s8CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s8WarrantAuthorisation : DVASection8WarrantAuthorisationFacts :=
  { protectionOrderIdentity := 10
    protectionOrderDefinitionFacts := {
      orderIdentity := 10
      issueSource := .section6Final
      termUsedInSection6 := True }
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
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]


example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with warrantIdentity := some 0 } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      warrantExecutionSuspended := False } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]




example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      warrantIssueAuthorisationOrderMade := False } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      warrantExecutionSuspensionOrderMade := False } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]

example : DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      section7TermsComplied := False
      warrantExecutionSuspended := False } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]


example : ¬ DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 0
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := True } := by
  simp [DVASection8WarrantStatusCompliant]

example : DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := True } := by
  simp [DVASection8WarrantStatusCompliant]


example : DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := True
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := False } := by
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

private def s8ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 2
    respondentIdentity := 3
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 2
      respondentIdentity := 3
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 2
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 2
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

private def s8FurtherWarrant : DVASection8FurtherWarrantIdentityFacts :=
  { baseFacts :=
      { clerkIdentity := 30
        clerkFacts := s8ClerkFacts
        complainantAffidavitFiledInPrescribedForm := True
        affidavitStatesFurtherWarrantRequiredForProtection := True
        existingWarrantExecutedAndCancelled := False
        existingWarrantLostOrDestroyed := True
        furtherWarrantIssued := True }
    protectionOrderIdentity := 10
    protectionOrderCourtIdentity := 1
    clerkCourtIdentity := 1
    clerkAttachedToProtectionOrderCourt := True
    complainantIdentity := 2
    complainantEvidence := s8ComplainantEvidence
    affidavitComplainantIdentity := 2
    affidavitIdentity := 19
    respondentIdentity := 3
    existingWarrantIdentity := 20
    existingWarrantProtectionOrderIdentity := 10
    existingWarrantComplainantIdentity := 2
    existingWarrantRespondentIdentity := 3
    furtherWarrantIdentity := 21
    furtherWarrantRecipientIdentity := 2
    furtherWarrantRespondentIdentity := 3
    furtherWarrantProtectionOrderIdentity := 10 }

example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with complainantIdentity := 9 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8FurtherWarrant,s8ClerkFacts,s8ComplainantEvidence]

example : DVASection8FurtherWarrantIdentityCompliant s8FurtherWarrant := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with affidavitIdentity := 0 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]


example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with existingWarrantIdentity := 0 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]


example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with furtherWarrantIdentity := 0 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with
      furtherWarrantRespondentIdentity := 99 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with
      baseFacts :=
        { s8FurtherWarrant.baseFacts with
          complainantAffidavitFiledInPrescribedForm := False
          furtherWarrantIssued := False } } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]


example : DVASection8WarrantStatusCompliant
    { protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := True
      warrantCancelledAfterExecution := True
      warrantRemainsInForce := False } := by
  simp [DVASection8WarrantStatusCompliant]

example : DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with
      baseFacts :=
        { s8FurtherWarrant.baseFacts with
          existingWarrantExecutedAndCancelled := True
          existingWarrantLostOrDestroyed := False } } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]

example : ¬ DVASection8FurtherWarrantIdentityCompliant
    { s8FurtherWarrant with
      affidavitComplainantIdentity := 99 } := by
  simp [DVASection8FurtherWarrantIdentityCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s8ComplainantEvidence,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    s8FurtherWarrant,s8ClerkFacts]


private def s8InterimWarrantAuthorisation : DVASection8WarrantAuthorisationFacts :=
  { s8WarrantAuthorisation with
    protectionOrderDefinitionFacts := {
      orderIdentity := 10
      issueSource := .section5Interim
      termUsedInSection6 := False } }

example : DVASection8WarrantAuthorisationCompliant
    s8InterimWarrantAuthorisation := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1ProtectionOrderQualifies,
    DVASection1CourtQualifies,
    s8InterimWarrantAuthorisation,s8WarrantAuthorisation,s8CourtFacts]


example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8InterimWarrantAuthorisation with
      protectionOrderDefinitionFacts :=
        { s8InterimWarrantAuthorisation.protectionOrderDefinitionFacts with
          termUsedInSection6 := True } } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1ProtectionOrderQualifies,
    DVASection1CourtQualifies,
    s8InterimWarrantAuthorisation,s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      protectionOrderDefinitionFacts := {
        orderIdentity := 11
        issueSource := .section6Final
        termUsedInSection6 := True } } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1ProtectionOrderQualifies,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantAuthorisation,s8CourtFacts]


example : DVASection8WarrantAuthorisationCompliant
    { s8WarrantAuthorisation with
      protectionOrderDefinitionFacts :=
        { s8WarrantAuthorisation.protectionOrderDefinitionFacts with
          termUsedInSection6 := True } } := by
  simp [DVASection8WarrantAuthorisationCompliant,
    DVASection1ProtectionOrderQualifies,
    DVASection1ProtectionOrderFacts,
    DVASection1CourtQualifies,
    s8WarrantAuthorisation,s8CourtFacts]


private def s8WarrantLifecycle : DVASection8WarrantLifecycleFacts :=
  { authorisationFacts := s8WarrantAuthorisation
    statusFacts := {
      protectionOrderIdentity := 10
      warrantIdentity := 20
      warrantIssued := True
      protectionOrderSetAside := False
      warrantExecuted := False
      warrantCancelledAfterExecution := False
      warrantRemainsInForce := True } }

example : DVASection8WarrantLifecycleCompliant s8WarrantLifecycle := by
  simp [DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantLifecycleCompliant
    { s8WarrantLifecycle with
      statusFacts := { s8WarrantLifecycle.statusFacts with
        protectionOrderIdentity := 11 } } := by
  simp [DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8WarrantAuthorisation,s8CourtFacts]

example : ¬ DVASection8WarrantLifecycleCompliant
    { s8WarrantLifecycle with
      statusFacts := { s8WarrantLifecycle.statusFacts with
        warrantIdentity := 21 } } := by
  simp [DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1CourtQualifies,
    DVASection1ProtectionOrderQualifies,
    s8WarrantLifecycle,s8WarrantAuthorisation,s8CourtFacts]


/-- The s 8(3) further-warrant route must be grounded in the same already
issued warrant lifecycle when its affidavit trigger is satisfied. -/
structure DVASection8FurtherWarrantExistingLifecycleFacts where
  furtherWarrantFacts : DVASection8FurtherWarrantIdentityFacts
  existingWarrantLifecycleFacts : DVASection8WarrantLifecycleFacts

def DVASection8FurtherWarrantExistingLifecycleCompliant
    (f : DVASection8FurtherWarrantExistingLifecycleFacts) : Prop :=
  DVASection8FurtherWarrantIdentityCompliant f.furtherWarrantFacts ∧
    (DVASection8FurtherWarrantTrigger f.furtherWarrantFacts →
      (DVASection8WarrantLifecycleCompliant f.existingWarrantLifecycleFacts ∧
        f.existingWarrantLifecycleFacts.statusFacts.warrantIssued ∧
        f.existingWarrantLifecycleFacts.statusFacts.warrantIdentity =
          f.furtherWarrantFacts.existingWarrantIdentity ∧
        f.existingWarrantLifecycleFacts.statusFacts.protectionOrderIdentity =
          f.furtherWarrantFacts.protectionOrderIdentity ∧
        f.existingWarrantLifecycleFacts.authorisationFacts.courtIdentity =
          f.furtherWarrantFacts.protectionOrderCourtIdentity))

theorem dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (h : DVASection8FurtherWarrantExistingLifecycleCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts) :
    f.existingWarrantLifecycleFacts.statusFacts.warrantIssued ∧
      f.existingWarrantLifecycleFacts.statusFacts.warrantIdentity =
        f.furtherWarrantFacts.existingWarrantIdentity ∧
      f.existingWarrantLifecycleFacts.statusFacts.protectionOrderIdentity =
        f.furtherWarrantFacts.protectionOrderIdentity ∧
      f.existingWarrantLifecycleFacts.authorisationFacts.courtIdentity =
        f.furtherWarrantFacts.protectionOrderCourtIdentity := by
  rcases h.2 hTrigger with ⟨_, hIssued, hWarrant, hOrder, hCourt⟩
  exact ⟨hIssued,hWarrant,hOrder,hCourt⟩

theorem dva_s8_3_further_warrant_rejects_substituted_existing_warrant
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts)
    (hWrong :
      f.existingWarrantLifecycleFacts.statusFacts.warrantIdentity ≠
        f.furtherWarrantFacts.existingWarrantIdentity) :
    ¬ DVASection8FurtherWarrantExistingLifecycleCompliant f := by
  intro h
  exact hWrong
    (dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle
      f h hTrigger).2.1

theorem dva_s8_3_further_warrant_requires_existing_warrant_to_have_been_issued
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (h : DVASection8FurtherWarrantExistingLifecycleCompliant f)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts) :
    f.existingWarrantLifecycleFacts.statusFacts.warrantIssued :=
  (dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle
    f h hTrigger).1



private def s8FurtherWarrantExistingLifecycle :
    DVASection8FurtherWarrantExistingLifecycleFacts :=
  { furtherWarrantFacts := s8FurtherWarrant
    existingWarrantLifecycleFacts := s8WarrantLifecycle }

example : DVASection8FurtherWarrantExistingLifecycleCompliant
    s8FurtherWarrantExistingLifecycle := by
  simp [DVASection8FurtherWarrantExistingLifecycleCompliant,
    DVASection8FurtherWarrantIdentityCompliant,
    DVASection8FurtherWarrantTrigger,
    DVASection8FurtherWarrantDutySatisfied,
    DVASection8WarrantLifecycleCompliant,
    DVASection8WarrantAuthorisationCompliant,
    DVASection8WarrantStatusCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CourtQualifies,DVASection1ProtectionOrderQualifies,
    DVASection1DomesticRelationshipQualifies,
    s8FurtherWarrant,s8WarrantLifecycle,s8WarrantAuthorisation,
    s8CourtFacts,s8ClerkFacts,s8ComplainantEvidence,
    s8FurtherWarrantExistingLifecycle]



theorem dva_s8_3_further_warrant_rejects_unissued_existing_warrant
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts)
    (hNotIssued : ¬ f.existingWarrantLifecycleFacts.statusFacts.warrantIssued) :
    ¬ DVASection8FurtherWarrantExistingLifecycleCompliant f := by
  intro h
  exact hNotIssued
    (dva_s8_3_further_warrant_requires_existing_warrant_to_have_been_issued
      f h hTrigger)

theorem dva_s8_3_further_warrant_rejects_existing_warrant_for_different_order
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts)
    (hWrong :
      f.existingWarrantLifecycleFacts.statusFacts.protectionOrderIdentity ≠
        f.furtherWarrantFacts.protectionOrderIdentity) :
    ¬ DVASection8FurtherWarrantExistingLifecycleCompliant f := by
  intro h
  exact hWrong
    (dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle
      f h hTrigger).2.2.1

theorem dva_s8_3_further_warrant_rejects_existing_warrant_for_different_court
    (f : DVASection8FurtherWarrantExistingLifecycleFacts)
    (hTrigger : DVASection8FurtherWarrantTrigger f.furtherWarrantFacts)
    (hWrong :
      f.existingWarrantLifecycleFacts.authorisationFacts.courtIdentity ≠
        f.furtherWarrantFacts.protectionOrderCourtIdentity) :
    ¬ DVASection8FurtherWarrantExistingLifecycleCompliant f := by
  intro h
  exact hWrong
    (dva_s8_3_further_warrant_uses_same_previously_issued_warrant_lifecycle
      f h hTrigger).2.2.2.2


end DomesticViolenceAct
