import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.ClerkConsumersSections5And6
import DVAActOnly.CaptureConsumers

namespace DomesticViolenceAct

/-!
# DVA section 5(3)(c): interim-order notification and capture

The DVA's interim-order issuance, immediate clerk notification and section 1
capture definition are joined to the same order identity, complainant and
clerk. Prescribed notification form/manner and section 6A(3)(i) capture
manner/format remain opaque DVA cross-references.
-/

structure DVASection5InterimOrderCaptureNotificationFacts where
  orderFacts : DVASection5InterimProtectionOrderFacts
  notificationFacts : DVASection5ClerkInterimOrderNotificationFacts
  notificationComplainantIdentity : Nat
  orderIdentity : Nat
  orderCapture : DVASection1CaptureConsumerFacts

def DVASection5InterimOrderCaptureNotificationLinked
    (f : DVASection5InterimOrderCaptureNotificationFacts) : Prop :=
  DVASection5InterimProtectionOrderDutyApplies f.orderFacts ∧
  DVASection5InterimProtectionOrderCompliant f.orderFacts ∧
  DVASection5ClerkInterimOrderNotificationSatisfied f.notificationFacts ∧
  f.notificationFacts.interimOrderIssued =
    f.orderFacts.interimProtectionOrderIssued ∧
  f.notificationFacts.clerkIdentity =
    f.orderCapture.capturingClerkIdentity ∧
  f.notificationComplainantIdentity =
    f.orderFacts.applicationComplainantIdentity ∧
  f.orderCapture.consumerKind = .section5InterimProtectionOrder ∧
  f.orderCapture.documentIdentity = f.orderIdentity ∧
  DVASection1CaptureConsumerLinked f.orderCapture

theorem dva_s5_3_c_interim_order_notification_and_capture_bind_same_order
    (f : DVASection5InterimOrderCaptureNotificationFacts)
    (h : DVASection5InterimOrderCaptureNotificationLinked f) :
    f.orderFacts.interimProtectionOrderIssued ∧
    f.notificationFacts.interimOrderIssued =
      f.orderFacts.interimProtectionOrderIssued ∧
    f.orderCapture.consumerKind = .section5InterimProtectionOrder ∧
    f.orderCapture.documentIdentity = f.orderIdentity :=
  by
    rcases h with ⟨hDuty,hOrder,hNotification,hTrigger,_,_,hKind,hIdentity,_⟩
    exact ⟨hOrder hDuty,hTrigger,hKind,hIdentity⟩

theorem dva_s5_3_c_notification_uses_same_complainant_and_clerk_as_capture
    (f : DVASection5InterimOrderCaptureNotificationFacts)
    (h : DVASection5InterimOrderCaptureNotificationLinked f) :
    f.notificationComplainantIdentity =
      f.orderFacts.applicationComplainantIdentity ∧
    f.notificationFacts.clerkIdentity =
      f.orderCapture.capturingClerkIdentity ∧
    DVASection1CaptureConsumerLinked f.orderCapture :=
  by
    rcases h with ⟨_,_,_,_,hClerk,hComplainant,_,_,hCapture⟩
    exact ⟨hComplainant,hClerk,hCapture⟩

private def s5CaptureRelationship
    (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s5CapturePhysicalAbuse
    (complainant : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := complainant
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s5CaptureOrderFacts :
    DVASection5InterimProtectionOrderFacts :=
  { applicationSubmittedUnderSection4_1_b := True
    applicationComplainantIdentity := 90
    applicationRespondentIdentity := 20
    respondentNoticeGiven := True
    respondentDomesticViolenceEvidenceLink := {
      respondentFacts := {
        respondentIdentity := 20
        complainantIdentity := 90
        domesticRelationshipEvidence := s5CaptureRelationship 90 20
        respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
        respondentUsedOrAllegedlyUsedThirdPartyActor := False
        thirdPartyActorEvidence := none }
      domesticViolenceFacts := s5CapturePhysicalAbuse 90 }
    courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
    complainantSufferingOrMaySufferHarmAsResult := True
    issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
    interimProtectionOrderIssued := True }

private def s5CaptureOrderConsumer :
    DVASection1CaptureConsumerFacts :=
  { consumerKind := .section5InterimProtectionOrder
    documentIdentity := 600
    capturingClerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := 600
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def s5CaptureNotificationLinkFixture :
    DVASection5InterimOrderCaptureNotificationFacts :=
  { orderFacts := s5CaptureOrderFacts
    notificationFacts := {
      clerkIdentity := 50
      clerkFacts := s5CaptureOrderConsumer.clerkFacts
      interimOrderIssued := True
      complainantNotifiedImmediately := True
      notificationInPrescribedFormAndManner := True }
    notificationComplainantIdentity := 90
    orderIdentity := 600
    orderCapture := s5CaptureOrderConsumer }

example : DVASection5InterimOrderCaptureNotificationLinked
    s5CaptureNotificationLinkFixture := by
  simp [DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,
    s5CaptureOrderConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]

example : ¬ DVASection5InterimOrderCaptureNotificationLinked
    { s5CaptureNotificationLinkFixture with
      notificationComplainantIdentity := 91 } := by
  simp [DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,
    s5CaptureOrderConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]

example : ¬ DVASection5InterimOrderCaptureNotificationLinked
    { s5CaptureNotificationLinkFixture with
      orderCapture := {
        s5CaptureOrderConsumer with
        consumerKind := .section6FinalProtectionOrder } } := by
  simp [DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,
    s5CaptureOrderConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]

end DomesticViolenceAct
