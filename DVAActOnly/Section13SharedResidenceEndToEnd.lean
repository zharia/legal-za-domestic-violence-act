import DVAActOnly.Section13ServiceAndFees
import DVAActOnly.Section13ResidenceDefinitionLink
import DVAActOnly.Section9To13PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA section 13(1)(a) + (b) — shared-residence end-to-end service

Paragraph (a)'s immediate service on the person affected, in the prescribed
manner by a listed actor, remains cumulative with paragraph (b)'s special
shared-residence hand/personal-service requirement for its specified
document groups. This bridge joins both duties to the same service actor,
affected/served person and DVA-defined shared residence.
-/

def DVASection13SharedResidenceExpectedRecipient
    (f : DVASection13SharedResidencePersonalServiceFacts) : Nat :=
  match f.documentGroup with
  | .documentsUnderSection5_3aOr5_4Or6_5a => f.respondentIdentity
  | .documentsUnderSection5_7cOr6_5b => f.complainantIdentity

structure DVASection13SharedResidenceEndToEndFacts where
  affectedRecipientFacts : DVASection13AffectedRecipientFacts
  ordinaryServiceResidenceIdentity : Nat
  sharedResidenceFacts : DVASection13SharedResidenceDefinitionLinkFacts

/-- Cumulative s 13(1)(a) and (b) compliance for the specified shared-
residence document groups. Both duties concern the same qualified actor
and affected recipient; paragraph (b)'s document-group rule selects the
proper party, and the shared place is a DVA-defined residence linked to
the same complainant/respondent pair. -/
def DVASection13SharedResidenceEndToEndCompliant
    (f : DVASection13SharedResidenceEndToEndFacts) : Prop :=
  DVASection13AffectedRecipientCompliant f.affectedRecipientFacts ∧
  DVASection13SharedResidenceDefinitionLinked f.sharedResidenceFacts ∧
  f.sharedResidenceFacts.serviceFacts.complainantAndRespondentShareSameResidence ∧
  f.affectedRecipientFacts.serviceFacts.serviceActorFacts.actorIdentity =
    f.sharedResidenceFacts.serviceFacts.serviceActorFacts.actorIdentity ∧
  f.affectedRecipientFacts.serviceFacts.serviceActorFacts.route =
    f.sharedResidenceFacts.serviceFacts.serviceActorFacts.route ∧
  f.affectedRecipientFacts.serviceFacts.serviceLocation = .residence ∧
  f.ordinaryServiceResidenceIdentity = f.sharedResidenceFacts.residenceIdentity ∧
  f.affectedRecipientFacts.serviceFacts.documentIdentity =
    f.sharedResidenceFacts.serviceFacts.documentIdentity ∧
  f.affectedRecipientFacts.serviceFacts.serviceEventIdentity =
    f.sharedResidenceFacts.serviceFacts.serviceEventIdentity ∧
  f.affectedRecipientFacts.serviceFacts.personAffectedIdentity =
    DVASection13SharedResidenceExpectedRecipient
      f.sharedResidenceFacts.serviceFacts ∧
  f.sharedResidenceFacts.serviceFacts.recipientIdentity =
    DVASection13SharedResidenceExpectedRecipient
      f.sharedResidenceFacts.serviceFacts

theorem dva_s13_shared_residence_end_to_end_requires_immediate_service
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.affectedRecipientFacts.serviceFacts.serviceEffectedImmediately :=
  h.1.2.1

theorem dva_s13_shared_residence_end_to_end_requires_DVA_defined_shared_residence
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    DVASection13SharedResidenceDefinitionLinked f.sharedResidenceFacts :=
  h.2.1

theorem dva_s13_shared_residence_end_to_end_binds_same_service_actor
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.affectedRecipientFacts.serviceFacts.serviceActorFacts.actorIdentity =
      f.sharedResidenceFacts.serviceFacts.serviceActorFacts.actorIdentity :=
  h.2.2.2.1

theorem dva_s13_shared_residence_end_to_end_binds_same_document
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.affectedRecipientFacts.serviceFacts.documentIdentity =
      f.sharedResidenceFacts.serviceFacts.documentIdentity :=
  h.2.2.2.2.2.2.2.1

theorem dva_s13_shared_residence_end_to_end_requires_same_DVA_residence
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.ordinaryServiceResidenceIdentity = f.sharedResidenceFacts.residenceIdentity :=
  h.2.2.2.2.2.2.1

theorem dva_s13_shared_residence_end_to_end_binds_same_service_event
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.affectedRecipientFacts.serviceFacts.serviceEventIdentity =
      f.sharedResidenceFacts.serviceFacts.serviceEventIdentity :=
  h.2.2.2.2.2.2.2.2.1

theorem dva_s13_shared_residence_end_to_end_selects_correct_person
    (f : DVASection13SharedResidenceEndToEndFacts)
    (h : DVASection13SharedResidenceEndToEndCompliant f) :
    f.affectedRecipientFacts.serviceFacts.personAffectedIdentity =
      DVASection13SharedResidenceExpectedRecipient
        f.sharedResidenceFacts.serviceFacts ∧
    f.sharedResidenceFacts.serviceFacts.recipientIdentity =
      DVASection13SharedResidenceExpectedRecipient
        f.sharedResidenceFacts.serviceFacts :=
  ⟨h.2.2.2.2.2.2.2.2.2.1,h.2.2.2.2.2.2.2.2.2.2⟩

private def s13EndToEndClerk : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 13
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s13EndToEndOrdinaryFacts :
    DVASection13AffectedRecipientFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .clerk
        actorIdentity := 13
        clerkFacts := some s13EndToEndClerk
        sheriffFacts := none
        peaceOfficerFacts := none }
      personAffectedIdentity := 22
      documentIdentity := 31
      serviceLocation := .residence
      serviceEventIdentity := 31
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True }
    peaceOfficerFacts := none
    servedPersonIdentity := some 22 }

private def s13EndToEndSharedFacts :
    DVASection13SharedResidenceDefinitionLinkFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .clerk
        actorIdentity := 13
        clerkFacts := some s13EndToEndClerk
        sheriffFacts := none
        peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 31
      serviceEventIdentity := 31
      documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 22
      serviceEffectedByHand := True
      recipientPersonallyServed := True }
    residenceIdentity := 80
    residenceEvidence := some {
      residenceIdentity := 80
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    relationFacts := {
      residenceIdentity := 80
      complainantIdentity := 21
      respondentIdentity := 22
      sharedByComplainantAndRespondent := True
      complainantUsesResidence := True
      complainantOrdinarilyLivesOrLivedInResidence := True }
    respondentResidenceIdentity := 80
    respondentUsesSameResidence := True }

private def s13EndToEndFixture : DVASection13SharedResidenceEndToEndFacts :=
  { affectedRecipientFacts := s13EndToEndOrdinaryFacts
    ordinaryServiceResidenceIdentity := 80
    sharedResidenceFacts := s13EndToEndSharedFacts }

example : DVASection13SharedResidenceEndToEndCompliant
    s13EndToEndFixture := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]

example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with
      affectedRecipientFacts := {
        s13EndToEndOrdinaryFacts with
        servedPersonIdentity := some 21 } } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]

example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with
      sharedResidenceFacts := {
        s13EndToEndSharedFacts with
        serviceFacts := {
          s13EndToEndSharedFacts.serviceFacts with
          serviceActorFacts := {
            s13EndToEndSharedFacts.serviceFacts.serviceActorFacts with
            actorIdentity := 99 } } } } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]

example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with
      sharedResidenceFacts := {
        s13EndToEndSharedFacts with
        serviceFacts := {
          s13EndToEndSharedFacts.serviceFacts with
          complainantAndRespondentShareSameResidence := False } } } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]

private def s13EndToEndComplainantService :
    DVASection13SharedResidenceEndToEndFacts :=
  { affectedRecipientFacts := {
      serviceFacts := {
        serviceActorFacts := {
          route := .clerk
          actorIdentity := 13
          clerkFacts := some s13EndToEndClerk
          sheriffFacts := none
          peaceOfficerFacts := none }
        personAffectedIdentity := 21
        documentIdentity := 32
        serviceEventIdentity := 31
        serviceLocation := .residence
        serviceEffectedImmediately := True
        serviceInPrescribedManner := True }
      peaceOfficerFacts := none
      servedPersonIdentity := some 21 }
    ordinaryServiceResidenceIdentity := 80
    sharedResidenceFacts := {
      serviceFacts := {
        serviceActorFacts := {
          route := .clerk
          actorIdentity := 13
          clerkFacts := some s13EndToEndClerk
          sheriffFacts := none
          peaceOfficerFacts := none }
        complainantIdentity := 21
        respondentIdentity := 22
        complainantAndRespondentShareSameResidence := True
        documentIdentity := 32
        serviceEventIdentity := 31
        documentGroup := .documentsUnderSection5_7cOr6_5b
        documentSourceSection := .section5InterimOrder
        recipientIdentity := 21
        serviceEffectedByHand := True
        recipientPersonallyServed := True }
      residenceIdentity := 80
      residenceEvidence := some {
        residenceIdentity := 80
        kind := .house
        usedAsPlaceOfResidenceByNaturalPerson := True
        otherPersonsAlsoOccupy := True }
      relationFacts := {
        residenceIdentity := 80
        complainantIdentity := 21
        respondentIdentity := 22
        sharedByComplainantAndRespondent := True
        complainantUsesResidence := True
        complainantOrdinarilyLivesOrLivedInResidence := True }
      respondentResidenceIdentity := 80
      respondentUsesSameResidence := True } }

example : DVASection13SharedResidenceEndToEndCompliant
    s13EndToEndComplainantService := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndComplainantService,s13EndToEndClerk]


example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with
      sharedResidenceFacts := {
        s13EndToEndSharedFacts with
        serviceFacts := {
          s13EndToEndSharedFacts.serviceFacts with
          documentIdentity := 99 } } } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]


example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with ordinaryServiceResidenceIdentity := 99 } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]


example : ¬ DVASection13SharedResidenceEndToEndCompliant
    { s13EndToEndFixture with
      sharedResidenceFacts := {
        s13EndToEndSharedFacts with
        serviceFacts := {
          s13EndToEndSharedFacts.serviceFacts with
          serviceEventIdentity := 99 } } } := by
  simp [DVASection13SharedResidenceEndToEndCompliant,
    DVASection13SharedResidenceExpectedRecipient,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection13SharedResidenceDefinitionLinked,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection1ClerkOfCourtQualifies,DVASection1ResidenceQualifies,
    s13EndToEndFixture,s13EndToEndOrdinaryFacts,
    s13EndToEndSharedFacts,s13EndToEndClerk]



/-! ## U-231 — typed prescribed-manner evidence in shared-residence service

Paragraph (a)'s prescribed-manner evidence and the paragraph (a)/(b)
same-event shared-residence composition are now tied to the exact same
affected-recipient record. This keeps the prescribed-use proof on the
ordinary-service event that the hand/personal-service and residence
requirements also consume.
-/

structure DVASection13SharedResidencePrescribedEndToEndFacts where
  endToEndFacts : DVASection13SharedResidenceEndToEndFacts
  prescribedServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection13SharedResidencePrescribedEndToEndCompliant
    (f : DVASection13SharedResidencePrescribedEndToEndFacts) : Prop :=
  DVASection13SharedResidenceEndToEndCompliant f.endToEndFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.prescribedServiceFacts ∧
  f.prescribedServiceFacts.serviceFacts = f.endToEndFacts.affectedRecipientFacts

theorem dva_s13_shared_residence_prescribed_service_uses_same_event_and_document
    (f : DVASection13SharedResidencePrescribedEndToEndFacts)
    (h : DVASection13SharedResidencePrescribedEndToEndCompliant f) :
    f.prescribedServiceFacts.prescribedMannerEvidence.useSite =
        .section13OrdinaryServiceManner ∧
      f.prescribedServiceFacts.prescribedMannerEvidence.eventIdentity =
        f.endToEndFacts.affectedRecipientFacts.serviceFacts.serviceEventIdentity ∧
      f.prescribedServiceFacts.prescribedMannerEvidence.matterIdentity =
        f.endToEndFacts.affectedRecipientFacts.serviceFacts.documentIdentity := by
  have hSame := h.2.2
  have hImmediate :=
    dva_s13_shared_residence_end_to_end_requires_immediate_service
      f.endToEndFacts h.1
  have hImmediatePrescribed :
      f.prescribedServiceFacts.serviceFacts.serviceFacts.serviceEffectedImmediately := by
    rw [hSame]
    exact hImmediate
  have hEvidence :=
    dva_s13_1_a_service_requires_prescribed_manner_evidence
      f.prescribedServiceFacts h.2.1 hImmediatePrescribed
  have hEvent := congrArg
    (fun x : DVASection13AffectedRecipientFacts =>
      x.serviceFacts.serviceEventIdentity) hSame
  have hDocument := congrArg
    (fun x : DVASection13AffectedRecipientFacts =>
      x.serviceFacts.documentIdentity) hSame
  exact ⟨hEvidence.1, hEvidence.2.1.trans hEvent,
    hEvidence.2.2.trans hDocument⟩

theorem dva_s13_shared_residence_prescribed_service_rejects_detached_recipient_facts
    (f : DVASection13SharedResidencePrescribedEndToEndFacts)
    (hDetached :
      f.prescribedServiceFacts.serviceFacts ≠
        f.endToEndFacts.affectedRecipientFacts) :
    ¬ DVASection13SharedResidencePrescribedEndToEndCompliant f := by
  intro h
  exact hDetached h.2.2

end DomesticViolenceAct
