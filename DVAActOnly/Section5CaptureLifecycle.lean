import DVAActOnly.Section4Applications
import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.ClerkConsumersSections5And6
import DVAActOnly.CaptureConsumers
import DVAActOnly.Section5PrescribedLink
import DVAActOnly.Section9To13PrescribedLink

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
  DVASection5InterimOrderIssuanceCompliant f.orderFacts ∧
  f.orderFacts.interimOrderIdentity = f.orderIdentity ∧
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
    f.orderFacts.interimOrderIdentity = f.orderIdentity ∧
    f.orderFacts.interimProtectionOrderIssued ∧
    f.notificationFacts.interimOrderIssued =
      f.orderFacts.interimProtectionOrderIssued ∧
    f.orderCapture.consumerKind = .section5InterimProtectionOrder ∧
    f.orderCapture.documentIdentity = f.orderIdentity :=
  by
    rcases h with ⟨hIssuance,hOrderIdentity,hNotification,hTrigger,_,_,hKind,hIdentity,_⟩
    exact ⟨hOrderIdentity,
      (dva_s5_2_issuance_compliance_requires_form_and_positive_order_identity
        f.orderFacts hIssuance).1,
      hTrigger,hKind,hIdentity⟩



theorem dva_s5_3_capture_rejects_different_s5_2_order_identity
    (f : DVASection5InterimOrderCaptureNotificationFacts)
    (hMismatch : f.orderFacts.interimOrderIdentity ≠ f.orderIdentity) :
    ¬ DVASection5InterimOrderCaptureNotificationLinked f := by
  intro h
  exact hMismatch h.2.1

theorem dva_s5_3_capture_uses_same_compliant_s5_2_order_identity
    (f : DVASection5InterimOrderCaptureNotificationFacts)
    (h : DVASection5InterimOrderCaptureNotificationLinked f) :
    f.orderFacts.interimOrderIdentity = f.orderIdentity ∧
      f.orderFacts.interimProtectionOrderInPrescribedForm ∧
      0 < f.orderFacts.interimOrderIdentity := by
  have hIssuance :=
    dva_s5_2_issuance_compliance_requires_form_and_positive_order_identity
      f.orderFacts h.1
  exact ⟨h.2.1,hIssuance.2.1,hIssuance.2.2⟩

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

/-!
## s 5(2)–(3)(c): prescribed order/notification evidence in the same capture lifecycle

The base lifecycle binds issuance, complainant notification and repository
capture to one interim order. This composite additionally requires the
separately typed prescribed order-form and notification form/manner evidence
to refer to those exact same order and notification records.
-/

def DVASection5InterimOrderPrescribedCaptureNotificationCompliant
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts) : Prop :=
  DVASection5InterimOrderCaptureNotificationLinked lifecycleFacts ∧
  DVASection5InterimOrderPrescribedLinked orderPrescribedLinkFacts ∧
  DVASection5InterimNotificationPrescribedLinked notificationPrescribedLinkFacts ∧
  orderPrescribedLinkFacts.orderFacts = lifecycleFacts.orderFacts ∧
  notificationPrescribedLinkFacts.notificationFacts = lifecycleFacts.notificationFacts

theorem dva_s5_2_3_c_lifecycle_requires_prescribed_order_and_notification
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (h : DVASection5InterimOrderPrescribedCaptureNotificationCompliant
      lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts) :
    (lifecycleFacts.orderFacts.interimProtectionOrderIssued →
      DVASection1PrescribedQualifies
        orderPrescribedLinkFacts.formEvidence.prescribedMatter) ∧
    (lifecycleFacts.notificationFacts.interimOrderIssued →
      (DVASection1PrescribedQualifies
          notificationPrescribedLinkFacts.formEvidence.prescribedMatter ∧
        DVASection1PrescribedQualifies
          notificationPrescribedLinkFacts.mannerEvidence.prescribedMatter)) := by
  constructor
  · intro hIssued
    have hSame := h.2.2.2.1
    have hOrderIssued :
        orderPrescribedLinkFacts.orderFacts.interimProtectionOrderIssued := by
      simpa [hSame] using hIssued
    exact (dva_s5_2_issued_interim_order_requires_prescribed_form
      orderPrescribedLinkFacts h.2.1 hOrderIssued).2
  · intro hIssued
    have hSame := h.2.2.2.2
    have hNotificationIssued :
        notificationPrescribedLinkFacts.notificationFacts.interimOrderIssued := by
      simpa [hSame] using hIssued
    exact dva_s5_3_c_interim_order_notification_requires_prescribed_form_and_manner
      notificationPrescribedLinkFacts h.2.2.1 hNotificationIssued

theorem dva_s5_2_3_c_lifecycle_rejects_wrong_notification_event
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (hIssued : notificationPrescribedLinkFacts.notificationFacts.interimOrderIssued)
    (hWrongEvent :
      notificationPrescribedLinkFacts.formEvidence.eventIdentity ≠
        notificationPrescribedLinkFacts.notificationFacts.notificationEventIdentity) :
    ¬ DVASection5InterimOrderPrescribedCaptureNotificationCompliant
      lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts := by
  intro h
  exact dva_s5_3_c_notification_rejects_wrong_event
    notificationPrescribedLinkFacts hIssued hWrongEvent h.2.2.1

/-!
## s 5(2)–(3)(a)–(c), (6): complete interim-order service/effect/notification/capture join

The order, respondent service, service-effect rule, complainant notification
and repository capture are joined to the same interim order. Service is tied
to the issuing court and order identity; effect is tied to the same respondent
and service of the order's existence and content.
-/

def DVASection5InterimOrderFullPrescribedLifecycleCompliant
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts)
    (effectFacts : DVASection5InterimOrderEffectFacts) : Prop :=
  DVASection5InterimOrderPrescribedCaptureNotificationCompliant
    lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts ∧
  DVASection5RespondentServicePrescribedLinked respondentServicePrescribedLinkFacts ∧
  DVASection5InterimOrderEffectQualifies effectFacts ∧
  respondentServicePrescribedLinkFacts.serviceFacts.servedMatterIdentity =
    lifecycleFacts.orderIdentity ∧
  respondentServicePrescribedLinkFacts.serviceFacts.directingCourtIdentity =
    lifecycleFacts.orderFacts.applicationCourtIdentity ∧
  respondentServicePrescribedLinkFacts.serviceFacts.servedRespondentIdentity =
    lifecycleFacts.orderFacts.applicationRespondentIdentity ∧
  effectFacts.orderFacts = lifecycleFacts.orderFacts ∧
  effectFacts.orderIdentity = lifecycleFacts.orderIdentity

theorem dva_s5_2_3_6_full_lifecycle_requires_prescribed_respondent_service_and_effect
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts)
    (effectFacts : DVASection5InterimOrderEffectFacts)
    (h : DVASection5InterimOrderFullPrescribedLifecycleCompliant
      lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts
      respondentServicePrescribedLinkFacts effectFacts) :
    DVASection1PrescribedQualifies
      respondentServicePrescribedLinkFacts.mannerEvidence.prescribedMatter ∧
    (effectFacts.orderEffective →
      (effectFacts.noticeOfExistenceAndContentServedOnRespondent ∧
       effectFacts.effectiveDateYYYYMMDD = effectFacts.serviceDateYYYYMMDD)) :=
  ⟨dva_s5_3_a_respondent_service_requires_section1_prescribed_manner
      respondentServicePrescribedLinkFacts h.2.1,
    fun hEffective =>
      dva_s5_6_order_effect_requires_service_of_existence_and_content
        effectFacts h.2.2.1 hEffective⟩

theorem dva_s5_2_3_6_full_lifecycle_rejects_wrong_respondent_service_event
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts)
    (effectFacts : DVASection5InterimOrderEffectFacts)
    (hWrongEvent : respondentServicePrescribedLinkFacts.mannerEvidence.eventIdentity ≠
      respondentServicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection5InterimOrderFullPrescribedLifecycleCompliant
      lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts
      respondentServicePrescribedLinkFacts effectFacts := by
  intro h
  exact dva_s5_3_a_service_rejects_wrong_event
    respondentServicePrescribedLinkFacts hWrongEvent h.2.1

theorem dva_s5_2_3_6_full_lifecycle_rejects_wrong_served_respondent
    (lifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts)
    (orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts)
    (respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts)
    (effectFacts : DVASection5InterimOrderEffectFacts)
    (hWrongRespondent :
      respondentServicePrescribedLinkFacts.serviceFacts.servedRespondentIdentity ≠
        lifecycleFacts.orderFacts.applicationRespondentIdentity) :
    ¬ DVASection5InterimOrderFullPrescribedLifecycleCompliant
      lifecycleFacts orderPrescribedLinkFacts notificationPrescribedLinkFacts
      respondentServicePrescribedLinkFacts effectFacts := by
  intro h
  exact hWrongRespondent h.2.2.2.2.2.1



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
      complainantEvidence := .direct {
        personIdentity := 90
        respondentIdentity := 20
        isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
        domesticRelationshipEvidence := s5CaptureRelationship 90 20
        domesticViolenceFacts := s5CapturePhysicalAbuse 90 }
      domesticViolenceFacts := s5CapturePhysicalAbuse 90 }
    courtSatisfiedPrimaFacieEvidenceOfDomesticViolence := True
    complainantSufferingOrMaySufferHarmAsResult := True
    issuingProtectionOrderImmediatelyNecessaryToProtectAgainstHarm := True
    applicationCourtFacts := {
      courtIdentity := 70
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    applicationCourtIdentity := 70
    interimProtectionOrderIssued := True
    interimOrderIdentity := 600
    interimProtectionOrderInPrescribedForm := True }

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
      notificationInPrescribedFormAndManner := True
      notificationEventIdentity := 610
      interimOrderIdentity := 600 }
    notificationComplainantIdentity := 90
    orderIdentity := 600
    orderCapture := s5CaptureOrderConsumer }

private def s5CaptureOrderPrescribedLinkFixture :
    DVASection5InterimOrderPrescribedLinkFacts :=
  { orderFacts := s5CaptureOrderFacts
    formEvidence := {
      useSite := .section5InterimOrderForm
      eventIdentity := 600
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def s5CaptureNotificationPrescribedLinkFixture :
    DVASection5InterimNotificationPrescribedLinkFacts :=
  { notificationFacts := s5CaptureNotificationLinkFixture.notificationFacts
    formEvidence := {
      useSite := .section5InterimOrderNotificationForm
      eventIdentity := 610
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5InterimOrderNotificationManner
      eventIdentity := 610
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

example : DVASection5InterimOrderCaptureNotificationLinked
    s5CaptureNotificationLinkFixture := by
  simp [DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection1CourtQualifies,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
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
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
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
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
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


/-!
# DVA section 5(4)(b)–(c): no-interim-order notice and return capture

The clerk's notice to the complainant that no interim order was issued and
the return date is joined to the DVA-defined complainant from the application.
The return-of-service capture is joined to the same qualified clerk.
-/

structure DVASection5NoInterimOrderReturnCaptureFacts where
  applicationFacts : DVASection4DirectApplicationFacts
  applicationIdentity : Nat
  notificationFacts : DVASection5ClerkNoInterimOrderNotificationFacts
  notificationComplainantIdentity : Nat
  returnOfServiceExists : Prop
  returnIdentity : Nat
  returnCapture : DVASection1CaptureConsumerFacts

def DVASection5NoInterimOrderReturnCaptureLinked
    (f : DVASection5NoInterimOrderReturnCaptureFacts) : Prop :=
  DVASection4DirectApplicationPermitted f.applicationFacts ∧
  DVASection5ClerkNoInterimOrderNotificationSatisfied f.notificationFacts ∧
  f.notificationFacts.interimOrderNotIssued ∧
  f.notificationComplainantIdentity =
    DVASection1ComplainantPersonIdentity
      f.applicationFacts.complainantEvidence ∧
  f.returnOfServiceExists ∧
  f.returnCapture.consumerKind = .section5NoInterimOrderReturnOfService ∧
  f.returnCapture.documentIdentity = f.returnIdentity ∧
  f.notificationFacts.clerkIdentity =
    f.returnCapture.capturingClerkIdentity ∧
  DVASection1CaptureConsumerLinked f.returnCapture

theorem dva_s5_4_b_c_no_order_notice_uses_same_DVA_complainant_and_captured_return
    (f : DVASection5NoInterimOrderReturnCaptureFacts)
    (h : DVASection5NoInterimOrderReturnCaptureLinked f) :
    DVASection1ComplainantQualifies
      f.applicationFacts.complainantEvidence ∧
    f.notificationComplainantIdentity =
      DVASection1ComplainantPersonIdentity
        f.applicationFacts.complainantEvidence ∧
    f.returnCapture.documentIdentity = f.returnIdentity ∧
    DVASection1CaptureConsumerLinked f.returnCapture :=
  by
    rcases h with ⟨hApplication,hNotification,hNoOrder,hComplainant,
      hReturnExists,hKind,hReturnIdentity,hClerk,hCapture⟩
    exact ⟨hApplication.1,hComplainant,hReturnIdentity,hCapture⟩

/-!
## s 5(4)(a)–(c): prescribed service/notification and return-capture composition

The no-interim-order route is now composed across respondent service,
complainant notification and return-of-service capture. The separate
prescribed-use records are bound to the same application and clerk; the
notification and return-capture facts are the exact records in the lifecycle.
-/

def DVASection5NoOrderPrescribedReturnLifecycleCompliant
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts) : Prop :=
  DVASection5NoInterimOrderReturnCaptureLinked lifecycleFacts ∧
  DVASection5NoOrderServicePrescribedLinked servicePrescribedLinkFacts ∧
  DVASection5NoOrderNotificationPrescribedLinked notificationPrescribedLinkFacts ∧
  lifecycleFacts.applicationIdentity = lifecycleFacts.applicationFacts.applicationIdentity ∧
  servicePrescribedLinkFacts.applicationIdentity = lifecycleFacts.applicationIdentity ∧
  notificationPrescribedLinkFacts.notificationFacts = lifecycleFacts.notificationFacts ∧
  notificationPrescribedLinkFacts.notificationFacts.applicationIdentity =
    lifecycleFacts.applicationIdentity

theorem dva_s5_4_a_b_c_lifecycle_requires_prescribed_service_and_notification
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (h : DVASection5NoOrderPrescribedReturnLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts notificationPrescribedLinkFacts) :
    (servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService →
      (DVASection1PrescribedQualifies servicePrescribedLinkFacts.noticeEvidence.prescribedMatter ∧
       DVASection1PrescribedQualifies servicePrescribedLinkFacts.mannerEvidence.prescribedMatter)) ∧
    (notificationPrescribedLinkFacts.notificationFacts.interimOrderNotIssued →
      (DVASection1PrescribedQualifies notificationPrescribedLinkFacts.formEvidence.prescribedMatter ∧
       DVASection1PrescribedQualifies notificationPrescribedLinkFacts.mannerEvidence.prescribedMatter)) ∧
    lifecycleFacts.applicationIdentity = lifecycleFacts.applicationFacts.applicationIdentity ∧
    servicePrescribedLinkFacts.applicationIdentity = lifecycleFacts.applicationIdentity ∧
    notificationPrescribedLinkFacts.notificationFacts.applicationIdentity =
      lifecycleFacts.applicationIdentity := by
  exact ⟨
    fun hDirected =>
      dva_s5_4_a_show_cause_service_requires_prescribed_notice_and_manner
        servicePrescribedLinkFacts h.2.1 hDirected,
    fun hNoOrder =>
      dva_s5_4_b_no_order_notification_requires_prescribed_form_and_manner
        notificationPrescribedLinkFacts h.2.2.1 hNoOrder,
    h.2.2.2.1,
    h.2.2.2.2.1,
    h.2.2.2.2.2.2⟩


theorem dva_s5_4_b_c_lifecycle_rejects_notification_from_different_application
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (hWrongApplication :
      notificationPrescribedLinkFacts.notificationFacts.applicationIdentity ≠
        lifecycleFacts.applicationIdentity) :
    ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts notificationPrescribedLinkFacts := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,hApplication⟩
  exact hWrongApplication hApplication


theorem dva_s5_4_b_c_lifecycle_rejects_different_application_record_identity
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (hWrongApplication :
      lifecycleFacts.applicationIdentity ≠ lifecycleFacts.applicationFacts.applicationIdentity) :
    ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts notificationPrescribedLinkFacts := by
  intro h
  rcases h with ⟨_,_,_,hApplication,_,_,_⟩
  exact hWrongApplication hApplication

theorem dva_s5_4_a_c_lifecycle_rejects_wrong_show_cause_notice_event
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (hDirected : servicePrescribedLinkFacts.serviceFacts.courtDirectedClerkToCauseRespondentService)
    (hWrongEvent : servicePrescribedLinkFacts.noticeEvidence.eventIdentity ≠
      servicePrescribedLinkFacts.serviceFacts.showCauseNoticeIdentity) :
    ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts notificationPrescribedLinkFacts := by
  intro h
  exact dva_s5_4_a_service_rejects_wrong_show_cause_notice_event
    servicePrescribedLinkFacts hDirected hWrongEvent h.2.1

theorem dva_s5_4_b_c_lifecycle_rejects_wrong_notification_event
    (lifecycleFacts : DVASection5NoInterimOrderReturnCaptureFacts)
    (servicePrescribedLinkFacts : DVASection5NoOrderServicePrescribedLinkFacts)
    (notificationPrescribedLinkFacts : DVASection5NoOrderNotificationPrescribedLinkFacts)
    (hNoOrder : notificationPrescribedLinkFacts.notificationFacts.interimOrderNotIssued)
    (hWrongEvent : notificationPrescribedLinkFacts.formEvidence.eventIdentity ≠
      notificationPrescribedLinkFacts.notificationFacts.notificationEventIdentity) :
    ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts notificationPrescribedLinkFacts := by
  intro h
  have hEvidence := (h.2.2.1).2 hNoOrder
  exact hWrongEvent hEvidence.1.2.1


private def s5NoOrderApplicationFacts :
    DVASection4DirectApplicationFacts :=
  { applicantIdentity := 90
    applicationIdentity := 500
    complainantEvidence := .direct {
      personIdentity := 90
      respondentIdentity := 20
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := s5CaptureRelationship 90 20
      domesticViolenceFacts := s5CapturePhysicalAbuse 90 }
    applicationMade := True
    applicationMadeExParte := True
    prescribedFormAndMannerRequirementSatisfied := True }

private def s5NoOrderReturnConsumer :
    DVASection1CaptureConsumerFacts :=
  { consumerKind := .section5NoInterimOrderReturnOfService
    documentIdentity := 700
    capturingClerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := 700
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def s5NoOrderReturnCaptureFixture :
    DVASection5NoInterimOrderReturnCaptureFacts :=
  { applicationFacts := s5NoOrderApplicationFacts
    applicationIdentity := 500
    notificationFacts := {
      clerkIdentity := 50
      clerkFacts := s5NoOrderReturnConsumer.clerkFacts
      interimOrderNotIssued := True
      complainantNotifiedOfNonIssue := True
      returnDateNotified := True
      notificationInPrescribedFormAndManner := True
      notificationEventIdentity := 521
      applicationIdentity := 500 }
    notificationComplainantIdentity := 90
    returnOfServiceExists := True
    returnIdentity := 700
    returnCapture := s5NoOrderReturnConsumer }

private def s5NoOrderServicePrescribedLinkFixture :
    DVASection5NoOrderServicePrescribedLinkFacts :=
  { applicationIdentity := 500
    serviceFacts := {
      clerkIdentity := 50
      clerkFacts := s5NoOrderReturnConsumer.clerkFacts
      courtDirectedClerkToCauseRespondentService := True
      certifiedApplicationAndSupportingAffidavitsServed := True
      prescribedShowCauseNoticeServed := True
      serviceEffectedInPrescribedManner := True
      serviceEventIdentity := 520
      showCauseNoticeIdentity := 501 }
    noticeEvidence := {
      useSite := .section5NoOrderShowCauseNotice
      eventIdentity := 501
      matterIdentity := 501
      prescribedMatter := {
        matterIdentity := 501
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5NoOrderServiceManner
      eventIdentity := 520
      matterIdentity := 501
      prescribedMatter := {
        matterIdentity := 501
        providedForBySection19Regulation := True } } }

private def s5NoOrderNotificationPrescribedLinkFixture :
    DVASection5NoOrderNotificationPrescribedLinkFacts :=
  { notificationFacts := s5NoOrderReturnCaptureFixture.notificationFacts
    formEvidence := {
      useSite := .section5NoOrderNotificationForm
      eventIdentity := 521
      matterIdentity := 500
      prescribedMatter := {
        matterIdentity := 500
        providedForBySection19Regulation := True } }
    mannerEvidence := {
      useSite := .section5NoOrderNotificationManner
      eventIdentity := 521
      matterIdentity := 500
      prescribedMatter := {
        matterIdentity := 500
        providedForBySection19Regulation := True } } }

example : DVASection5NoInterimOrderReturnCaptureLinked
    s5NoOrderReturnCaptureFixture := by
  simp [DVASection5NoInterimOrderReturnCaptureLinked,
    DVASection4DirectApplicationPermitted,
    DVASection5ClerkNoInterimOrderNotificationSatisfied,
    DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5NoOrderReturnCaptureFixture,s5NoOrderApplicationFacts,
    s5NoOrderReturnConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]

example : DVASection5NoOrderPrescribedReturnLifecycleCompliant
    s5NoOrderReturnCaptureFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationPrescribedLinkFixture := by
  simp [DVASection5NoOrderPrescribedReturnLifecycleCompliant,
    DVASection5NoInterimOrderReturnCaptureLinked,
    DVASection5NoOrderServicePrescribedLinked,
    DVASection5NoOrderNotificationPrescribedLinked,
    DVASection4DirectApplicationPermitted,
    DVASection5ClerkNoInterimOrderNotificationSatisfied,
    DVASection5ClerkCauseRespondentServiceSatisfied,
    DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    s5NoOrderReturnCaptureFixture,s5NoOrderServicePrescribedLinkFixture,
    s5NoOrderNotificationPrescribedLinkFixture,s5NoOrderApplicationFacts,
    s5NoOrderReturnConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]

private def s5NoOrderNotificationWrongEventFixture :
    DVASection5NoOrderNotificationPrescribedLinkFacts :=
  { s5NoOrderNotificationPrescribedLinkFixture with
    formEvidence := {
      s5NoOrderNotificationPrescribedLinkFixture.formEvidence with
      eventIdentity := 999 } }

example : ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
    s5NoOrderReturnCaptureFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationWrongEventFixture := by
  exact dva_s5_4_b_c_lifecycle_rejects_wrong_notification_event
    s5NoOrderReturnCaptureFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationWrongEventFixture
    (by simp [s5NoOrderNotificationWrongEventFixture,
      s5NoOrderNotificationPrescribedLinkFixture,
      s5NoOrderReturnCaptureFixture])
    (by simp [s5NoOrderNotificationWrongEventFixture,
      s5NoOrderNotificationPrescribedLinkFixture,
      s5NoOrderReturnCaptureFixture])


private def s5NoOrderNotificationWrongApplicationFixture :
    DVASection5NoOrderNotificationPrescribedLinkFacts :=
  { s5NoOrderNotificationPrescribedLinkFixture with
    notificationFacts := {
      s5NoOrderNotificationPrescribedLinkFixture.notificationFacts with
      applicationIdentity := 999 } }

example : ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
    s5NoOrderReturnCaptureFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationWrongApplicationFixture := by
  exact dva_s5_4_b_c_lifecycle_rejects_notification_from_different_application
    s5NoOrderReturnCaptureFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationWrongApplicationFixture
    (by decide)


private def s5NoOrderWrongApplicationRecordFixture :
    DVASection5NoInterimOrderReturnCaptureFacts :=
  { s5NoOrderReturnCaptureFixture with applicationIdentity := 501 }

example : ¬ DVASection5NoOrderPrescribedReturnLifecycleCompliant
    s5NoOrderWrongApplicationRecordFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationPrescribedLinkFixture := by
  exact dva_s5_4_b_c_lifecycle_rejects_different_application_record_identity
    s5NoOrderWrongApplicationRecordFixture
    s5NoOrderServicePrescribedLinkFixture
    s5NoOrderNotificationPrescribedLinkFixture
    (by decide)

example : ¬ DVASection5NoInterimOrderReturnCaptureLinked
    { s5NoOrderReturnCaptureFixture with
      notificationComplainantIdentity := 91 } := by
  simp [DVASection5NoInterimOrderReturnCaptureLinked,
    DVASection4DirectApplicationPermitted,
    DVASection5ClerkNoInterimOrderNotificationSatisfied,
    DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5NoOrderReturnCaptureFixture,s5NoOrderApplicationFacts,
    s5NoOrderReturnConsumer,s5CaptureRelationship,s5CapturePhysicalAbuse]


/-!
# DVA section 5(5)(a)–(b): anticipated return-date notice and capture

The ordinary return-date route requires at least ten days after service.
Where the respondent anticipates the return date, written notice of at least
24 hours must be given to both the complainant and the court, and the clerk
must capture that same notice under the section 1 definition.
-/

structure DVASection5ReturnDateNoticeCaptureFacts where
  daysAfterService : Nat
  respondentAnticipatesDate : Prop
  writtenNoticeHours : Nat
  noticeGivenToComplainant : Prop
  noticeGivenToCourt : Prop
  clerkIdentity : Nat
  noticeDocumentIdentity : Nat
  noticeCapture : Option DVASection1CaptureConsumerFacts

def DVASection5ReturnDateNoticeCaptureCompliant
    (f : DVASection5ReturnDateNoticeCaptureFacts) : Prop :=
  (f.respondentAnticipatesDate →
    (24 ≤ f.writtenNoticeHours ∧
      f.noticeGivenToComplainant ∧
      f.noticeGivenToCourt ∧
      ∃ capture, f.noticeCapture = some capture ∧
        capture.consumerKind = .section5AnticipatedReturnDateNotice ∧
        capture.documentIdentity = f.noticeDocumentIdentity ∧
        capture.capturingClerkIdentity = f.clerkIdentity ∧
        DVASection1CaptureConsumerLinked capture)) ∧
  (¬ f.respondentAnticipatesDate → 10 ≤ f.daysAfterService)

theorem dva_s5_5_b_anticipated_return_date_requires_24_hour_dual_notice_and_capture
    (f : DVASection5ReturnDateNoticeCaptureFacts)
    (h : DVASection5ReturnDateNoticeCaptureCompliant f)
    (hAnticipated : f.respondentAnticipatesDate) :
    24 ≤ f.writtenNoticeHours ∧
    f.noticeGivenToComplainant ∧
    f.noticeGivenToCourt ∧
    ∃ capture, f.noticeCapture = some capture ∧
      capture.consumerKind = .section5AnticipatedReturnDateNotice ∧
      capture.documentIdentity = f.noticeDocumentIdentity ∧
      capture.capturingClerkIdentity = f.clerkIdentity ∧
      DVASection1CaptureConsumerLinked capture := by
  rcases h.1 hAnticipated with
    ⟨hHours,hComplainant,hCourt,capture,hSome,hKind,hDocument,hClerk,hCapture⟩
  exact ⟨hHours,hComplainant,hCourt,capture,hSome,hKind,
    hDocument,hClerk,hCapture⟩

theorem dva_s5_5_a_ordinary_return_date_requires_ten_days
    (f : DVASection5ReturnDateNoticeCaptureFacts)
    (h : DVASection5ReturnDateNoticeCaptureCompliant f)
    (hOrdinary : ¬ f.respondentAnticipatesDate) :
    10 ≤ f.daysAfterService :=
  h.2 hOrdinary

private def s5CaptureConsumerFixture
    (kind : DVASection1CaptureConsumerKind)
    (identity clerkIdentity : Nat) :
    DVASection1CaptureConsumerFacts :=
  { consumerKind := kind
    documentIdentity := identity
    capturingClerkIdentity := clerkIdentity
    clerkFacts := {
      personIdentity := clerkIdentity
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := identity
      repositoryFacts := {
        repositoryIdentity := 10
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 10
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def s5AnticipatedNoticeCaptureFixture :
    DVASection5ReturnDateNoticeCaptureFacts :=
  { daysAfterService := 0
    respondentAnticipatesDate := True
    writtenNoticeHours := 24
    noticeGivenToComplainant := True
    noticeGivenToCourt := True
    clerkIdentity := 50
    noticeDocumentIdentity := 800
    noticeCapture := some (s5CaptureConsumerFixture
      .section5AnticipatedReturnDateNotice 800 50) }

example : DVASection5ReturnDateNoticeCaptureCompliant
    s5AnticipatedNoticeCaptureFixture := by
  simp [DVASection5ReturnDateNoticeCaptureCompliant,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5AnticipatedNoticeCaptureFixture,s5CaptureConsumerFixture]

example : ¬ DVASection5ReturnDateNoticeCaptureCompliant
    { s5AnticipatedNoticeCaptureFixture with
      noticeCapture := some (s5CaptureConsumerFixture
        .section5AnticipatedReturnDateNotice 801 50) } := by
  simp [DVASection5ReturnDateNoticeCaptureCompliant,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5AnticipatedNoticeCaptureFixture,s5CaptureConsumerFixture]

example : ¬ DVASection5ReturnDateNoticeCaptureCompliant
    { s5AnticipatedNoticeCaptureFixture with
      noticeCapture := some (s5CaptureConsumerFixture
        .section5AnticipatedReturnDateNotice 800 51) } := by
  simp [DVASection5ReturnDateNoticeCaptureCompliant,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5AnticipatedNoticeCaptureFixture,s5CaptureConsumerFixture]

example : ¬ DVASection5ReturnDateNoticeCaptureCompliant
    { s5AnticipatedNoticeCaptureFixture with
      noticeGivenToCourt := False } := by
  simp [DVASection5ReturnDateNoticeCaptureCompliant,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5AnticipatedNoticeCaptureFixture,s5CaptureConsumerFixture]

example : DVASection5ReturnDateNoticeCaptureCompliant
    { s5AnticipatedNoticeCaptureFixture with
      daysAfterService := 10
      respondentAnticipatesDate := False
      noticeCapture := none } := by
  simp [DVASection5ReturnDateNoticeCaptureCompliant]


/-!
# DVA sections 5(7)(a)–(c) and 5(8)(a)–(b): service-return lifecycle

This lifecycle composes the clerk's post-respondent-service duties and
post-complainant-service forwarding duty with the two distinct section 1
capture records. It preserves the same clerk, repository, interim-order and
warrant identities, and the complainant-chosen police-station destination.
-/

structure DVASection5ServiceReturnLifecycleFacts where
  postRespondentServiceFacts : DVASection5ClerkPostRespondentServiceFacts
  forwardCopiesFacts : DVASection5ClerkForwardCopiesFacts
  captureClerkIdentity : Nat
  respondentReturnIdentity : Nat
  complainantReturnIdentity : Nat
  respondentReturnCapture : DVASection1CaptureConsumerFacts
  complainantReturnCapture : DVASection1CaptureConsumerFacts
  complainantServiceOrReturnReceived : Prop
  interimOrderIdentity : Nat
  servedInterimOrderIdentity : Nat
  forwardedInterimOrderIdentity : Nat
  warrantIdentity : Nat
  servedOriginalWarrantIdentity : Nat
  forwardedWarrantIdentity : Nat
  chosenPoliceStationIdentity : Nat
  forwardedPoliceStationIdentity : Nat

def DVASection5ServiceReturnLifecycleCompliant
    (f : DVASection5ServiceReturnLifecycleFacts) : Prop :=
  DVASection5ClerkPostRespondentServiceSatisfied
    f.postRespondentServiceFacts ∧
  DVASection5ClerkForwardCopiesSatisfied f.forwardCopiesFacts ∧
  f.postRespondentServiceFacts.respondentServedOrReturnReceived ∧
  f.forwardCopiesFacts.complainantServedOrReturnReceived ∧
  f.postRespondentServiceFacts.clerkIdentity = f.captureClerkIdentity ∧
  f.forwardCopiesFacts.clerkIdentity = f.captureClerkIdentity ∧
  f.respondentReturnCapture.consumerKind =
    .section5InterimOrderReturnOfService ∧
  f.respondentReturnCapture.documentIdentity = f.respondentReturnIdentity ∧
  f.complainantReturnCapture.consumerKind =
    .section5ComplainantServiceReturn ∧
  f.complainantReturnCapture.documentIdentity = f.complainantReturnIdentity ∧
  f.respondentReturnCapture.capturingClerkIdentity =
    f.captureClerkIdentity ∧
  f.complainantReturnCapture.capturingClerkIdentity =
    f.captureClerkIdentity ∧
  DVASection1CaptureConsumerLinked f.respondentReturnCapture ∧
  DVASection1CaptureConsumerLinked f.complainantReturnCapture ∧
  f.respondentReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
    f.complainantReturnCapture.captureFacts.repositoryFacts.repositoryIdentity ∧
  (f.postRespondentServiceFacts.certifiedInterimOrderAndOriginalWarrantServedOnComplainant →
    f.complainantServiceOrReturnReceived) ∧
  f.forwardCopiesFacts.complainantServedOrReturnReceived =
    f.complainantServiceOrReturnReceived ∧
  f.servedInterimOrderIdentity = f.interimOrderIdentity ∧
  f.forwardedInterimOrderIdentity = f.interimOrderIdentity ∧
  f.servedOriginalWarrantIdentity = f.warrantIdentity ∧
  f.forwardedWarrantIdentity = f.warrantIdentity ∧
  f.forwardedPoliceStationIdentity = f.chosenPoliceStationIdentity

theorem dva_s5_7_8_returns_capture_distinct_documents_by_same_clerk_repository
    (f : DVASection5ServiceReturnLifecycleFacts)
    (h : DVASection5ServiceReturnLifecycleCompliant f) :
    f.respondentReturnCapture.consumerKind =
      .section5InterimOrderReturnOfService ∧
    f.complainantReturnCapture.consumerKind =
      .section5ComplainantServiceReturn ∧
    f.respondentReturnCapture.documentIdentity =
      f.respondentReturnIdentity ∧
    f.complainantReturnCapture.documentIdentity =
      f.complainantReturnIdentity ∧
    f.respondentReturnCapture.capturingClerkIdentity =
      f.captureClerkIdentity ∧
    f.complainantReturnCapture.capturingClerkIdentity =
      f.captureClerkIdentity ∧
    f.respondentReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
      f.complainantReturnCapture.captureFacts.repositoryFacts.repositoryIdentity := by
  simp_all [DVASection5ServiceReturnLifecycleCompliant]

theorem dva_s5_7_8_forwarding_preserves_order_warrant_and_chosen_station
    (f : DVASection5ServiceReturnLifecycleFacts)
    (h : DVASection5ServiceReturnLifecycleCompliant f) :
    f.servedInterimOrderIdentity = f.interimOrderIdentity ∧
    f.forwardedInterimOrderIdentity = f.interimOrderIdentity ∧
    f.servedOriginalWarrantIdentity = f.warrantIdentity ∧
    f.forwardedWarrantIdentity = f.warrantIdentity ∧
    f.forwardedPoliceStationIdentity = f.chosenPoliceStationIdentity := by
  simp_all [DVASection5ServiceReturnLifecycleCompliant]

private def s5ServiceReturnLifecycleFixture :
    DVASection5ServiceReturnLifecycleFacts :=
  { postRespondentServiceFacts := {
      clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      respondentServedOrReturnReceived := True
      complainantNotifiedOfRespondentService := True
      certifiedInterimOrderAndOriginalWarrantServedOnComplainant := True
      serviceEffectedInPrescribedManner := True
      notificationInPrescribedFormAndManner := True
      notificationEventIdentity := 510
      serviceEventIdentity := 511
      interimOrderIdentity := 600 }
    forwardCopiesFacts := {
      clerkIdentity := 50
      clerkFacts := {
        personIdentity := 50
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := True }
      complainantServedOrReturnReceived := True
      certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation := True
      forwardingInPrescribedManner := True
      forwardingEventIdentity := 512
      interimOrderIdentity := 600 }
    captureClerkIdentity := 50
    respondentReturnIdentity := 801
    complainantReturnIdentity := 802
    respondentReturnCapture := s5CaptureConsumerFixture
      .section5InterimOrderReturnOfService 801 50
    complainantReturnCapture := s5CaptureConsumerFixture
      .section5ComplainantServiceReturn 802 50
    complainantServiceOrReturnReceived := True
    interimOrderIdentity := 600
    servedInterimOrderIdentity := 600
    forwardedInterimOrderIdentity := 600
    warrantIdentity := 700
    servedOriginalWarrantIdentity := 700
    forwardedWarrantIdentity := 700
    chosenPoliceStationIdentity := 90
    forwardedPoliceStationIdentity := 90 }

private def s5PostRespondentServicePrescribedLinkFixture :
    DVASection5PostRespondentServicePrescribedLinkFacts :=
  { serviceFacts := s5ServiceReturnLifecycleFixture.postRespondentServiceFacts
    notificationFormEvidence := {
      useSite := .section5PostRespondentNotificationForm
      eventIdentity := 510
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } }
    notificationMannerEvidence := {
      useSite := .section5PostRespondentNotificationManner
      eventIdentity := 510
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } }
    complainantServiceMannerEvidence := {
      useSite := .section5ComplainantServiceManner
      eventIdentity := 511
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def s5ForwardCopiesPrescribedLinkFixture :
    DVASection5ForwardCopiesPrescribedLinkFacts :=
  { forwardingFacts := s5ServiceReturnLifecycleFixture.forwardCopiesFacts
    mannerEvidence := {
      useSite := .section5PoliceStationForwardingManner
      eventIdentity := 512
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

example : DVASection5ServiceReturnLifecycleCompliant
    s5ServiceReturnLifecycleFixture := by
  simp [DVASection5ServiceReturnLifecycleCompliant,
    DVASection5ClerkPostRespondentServiceSatisfied,
    DVASection5ClerkForwardCopiesSatisfied,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5ServiceReturnLifecycleFixture,s5CaptureConsumerFixture]

example : ¬ DVASection5ServiceReturnLifecycleCompliant
    { s5ServiceReturnLifecycleFixture with
      forwardedPoliceStationIdentity := 91 } := by
  simp [DVASection5ServiceReturnLifecycleCompliant,
    DVASection5ClerkPostRespondentServiceSatisfied,
    DVASection5ClerkForwardCopiesSatisfied,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5ServiceReturnLifecycleFixture,s5CaptureConsumerFixture]

example : ¬ DVASection5ServiceReturnLifecycleCompliant
    { s5ServiceReturnLifecycleFixture with
      complainantReturnCapture := {
        s5ServiceReturnLifecycleFixture.complainantReturnCapture with
        consumerKind := .section5InterimOrderReturnOfService } } := by
  simp [DVASection5ServiceReturnLifecycleCompliant,
    DVASection5ClerkPostRespondentServiceSatisfied,
    DVASection5ClerkForwardCopiesSatisfied,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    s5ServiceReturnLifecycleFixture,s5CaptureConsumerFixture]


/-!
## s 5(7)(b)–(c) prescribed-notification/service composition

The post-respondent-service lifecycle above previously consumed the base
service predicate without joining the separately modelled prescribed
notification-form/manner evidence. This composition binds that evidence to
the exact same service facts, notification event and interim-order identity.
-/

def DVASection5ServiceReturnPrescribedLifecycleCompliant
    (lifecycleFacts : DVASection5ServiceReturnLifecycleFacts)
    (prescribedLinkFacts : DVASection5PostRespondentServicePrescribedLinkFacts)
    (forwardCopiesPrescribedLinkFacts : DVASection5ForwardCopiesPrescribedLinkFacts) : Prop :=
  DVASection5ServiceReturnLifecycleCompliant lifecycleFacts ∧
  DVASection5PostRespondentServicePrescribedLinked prescribedLinkFacts ∧
  DVASection5ForwardCopiesPrescribedLinked forwardCopiesPrescribedLinkFacts ∧
  prescribedLinkFacts.serviceFacts =
    lifecycleFacts.postRespondentServiceFacts ∧
  forwardCopiesPrescribedLinkFacts.forwardingFacts =
    lifecycleFacts.forwardCopiesFacts

theorem dva_s5_7_8_lifecycle_requires_prescribed_notification_service_and_forwarding
    (lifecycleFacts : DVASection5ServiceReturnLifecycleFacts)
    (prescribedLinkFacts : DVASection5PostRespondentServicePrescribedLinkFacts)
    (forwardCopiesPrescribedLinkFacts : DVASection5ForwardCopiesPrescribedLinkFacts)
    (h : DVASection5ServiceReturnPrescribedLifecycleCompliant
      lifecycleFacts prescribedLinkFacts forwardCopiesPrescribedLinkFacts) :
    (lifecycleFacts.postRespondentServiceFacts.respondentServedOrReturnReceived →
      (DVASection1PrescribedQualifies
          prescribedLinkFacts.notificationFormEvidence.prescribedMatter ∧
        DVASection1PrescribedQualifies
          prescribedLinkFacts.notificationMannerEvidence.prescribedMatter ∧
        DVASection1PrescribedQualifies
          prescribedLinkFacts.complainantServiceMannerEvidence.prescribedMatter)) ∧
    (lifecycleFacts.forwardCopiesFacts.complainantServedOrReturnReceived →
      DVASection1PrescribedQualifies
        forwardCopiesPrescribedLinkFacts.mannerEvidence.prescribedMatter) := by
  constructor
  · intro hTriggered
    have hSame := h.2.2.2.1
    have hPrescribedTrigger :
        prescribedLinkFacts.serviceFacts.respondentServedOrReturnReceived := by
      simpa [hSame] using hTriggered
    exact dva_s5_7_b_c_post_service_requires_prescribed_notification_and_service
      prescribedLinkFacts h.2.1 hPrescribedTrigger
  · intro hTriggered
    have hSame := h.2.2.2.2
    have hPrescribedTrigger :
        forwardCopiesPrescribedLinkFacts.forwardingFacts.complainantServedOrReturnReceived := by
      simpa [hSame] using hTriggered
    exact dva_s5_8_b_forwarding_requires_section1_prescribed_manner
      forwardCopiesPrescribedLinkFacts h.2.2.1 hPrescribedTrigger

theorem dva_s5_7_8_lifecycle_rejects_unprescribed_notification
    (lifecycleFacts : DVASection5ServiceReturnLifecycleFacts)
    (prescribedLinkFacts : DVASection5PostRespondentServicePrescribedLinkFacts)
    (forwardCopiesPrescribedLinkFacts : DVASection5ForwardCopiesPrescribedLinkFacts)
    (hTriggered :
      prescribedLinkFacts.serviceFacts.respondentServedOrReturnReceived)
    (hNotPrescribed :
      ¬ prescribedLinkFacts.serviceFacts.notificationInPrescribedFormAndManner) :
    ¬ DVASection5ServiceReturnPrescribedLifecycleCompliant
      lifecycleFacts prescribedLinkFacts forwardCopiesPrescribedLinkFacts := by
  intro h
  exact dva_s5_7_b_post_service_rejects_unprescribed_notification
    prescribedLinkFacts hTriggered hNotPrescribed (h.2.1)

theorem dva_s5_7_8_lifecycle_rejects_wrong_forwarding_event
    (lifecycleFacts : DVASection5ServiceReturnLifecycleFacts)
    (prescribedLinkFacts : DVASection5PostRespondentServicePrescribedLinkFacts)
    (forwardCopiesPrescribedLinkFacts : DVASection5ForwardCopiesPrescribedLinkFacts)
    (hTriggered :
      forwardCopiesPrescribedLinkFacts.forwardingFacts.complainantServedOrReturnReceived)
    (hWrongEvent :
      forwardCopiesPrescribedLinkFacts.mannerEvidence.eventIdentity ≠
        forwardCopiesPrescribedLinkFacts.forwardingFacts.forwardingEventIdentity) :
    ¬ DVASection5ServiceReturnPrescribedLifecycleCompliant
      lifecycleFacts prescribedLinkFacts forwardCopiesPrescribedLinkFacts := by
  intro h
  have hEvidence := h.2.2.1.2 hTriggered
  exact hWrongEvent hEvidence.2.1


example : DVASection5ServiceReturnPrescribedLifecycleCompliant
    s5ServiceReturnLifecycleFixture
    s5PostRespondentServicePrescribedLinkFixture
    s5ForwardCopiesPrescribedLinkFixture := by
  simp [DVASection5ServiceReturnPrescribedLifecycleCompliant,
    DVASection5ServiceReturnLifecycleCompliant,
    DVASection5PostRespondentServicePrescribedLinked,
    DVASection5ForwardCopiesPrescribedLinked,
    DVASection5ClerkPostRespondentServiceSatisfied,
    DVASection5ClerkForwardCopiesSatisfied,
    DVASection1CaptureConsumerLinked,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s5PostRespondentServicePrescribedLinkFixture,
    s5ForwardCopiesPrescribedLinkFixture,
    s5ServiceReturnLifecycleFixture,s5CaptureConsumerFixture]



example : DVASection5InterimOrderPrescribedCaptureNotificationCompliant
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture := by
  simp [DVASection5InterimOrderPrescribedCaptureNotificationCompliant,
    DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimOrderPrescribedLinked,
    DVASection5InterimNotificationPrescribedLinked,
    DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection1CourtQualifies,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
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
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,
    s5CaptureOrderConsumer,s5CaptureOrderPrescribedLinkFixture,
    s5CaptureNotificationPrescribedLinkFixture,
    s5CaptureRelationship,s5CapturePhysicalAbuse]



private def s5InterimRespondentServicePrescribedLinkFixture :
    DVASection5RespondentServicePrescribedLinkFacts :=
  { serviceFacts := {
      serviceActorFacts := {
        route := .sheriff
        actorIdentity := 30
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 30
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none
        peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True
      serviceEventIdentity := 620
      servedMatterIdentity := 600
      servedRespondentIdentity := 20 }
    mannerEvidence := {
      useSite := .section5RespondentServiceManner
      eventIdentity := 620
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def s5InterimOrderEffectFixture :
    DVASection5InterimOrderEffectFacts :=
  { orderFacts := s5CaptureOrderFacts
    orderIdentity := 600
    issuedOrderIdentity := 600
    servedOrderIdentity := 600
    servedRespondentIdentity := 20
    orderIssued := True
    noticeOfExistenceAndContentServedOnRespondent := True
    serviceDateYYYYMMDD := 20270101
    effectiveDateYYYYMMDD := 20270101
    orderEffective := True }

example : DVASection5InterimOrderFullPrescribedLifecycleCompliant
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture
    s5InterimRespondentServicePrescribedLinkFixture
    s5InterimOrderEffectFixture := by
  simp [DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5InterimOrderFullPrescribedLifecycleCompliant,
    DVASection5InterimOrderPrescribedCaptureNotificationCompliant,
    DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimOrderPrescribedLinked,
    DVASection5InterimNotificationPrescribedLinked,
    DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection1CourtQualifies,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection5RespondentServicePrescribedLinked,
    DVASection5And6DirectedServiceCompliant,
    DVASection5And6ServiceActorQualifies,
    DVASection1SheriffQualifies,
    DVASection5InterimOrderEffectQualifies,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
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
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,
    s5CaptureOrderConsumer,s5CaptureOrderPrescribedLinkFixture,
    s5CaptureNotificationPrescribedLinkFixture,
    s5InterimRespondentServicePrescribedLinkFixture,
    s5InterimOrderEffectFixture,
    s5CaptureRelationship,s5CapturePhysicalAbuse]
  all_goals decide

private def s5InterimRespondentServiceWrongEventFixture :
    DVASection5RespondentServicePrescribedLinkFacts :=
  { s5InterimRespondentServicePrescribedLinkFixture with
    mannerEvidence := {
      s5InterimRespondentServicePrescribedLinkFixture.mannerEvidence with
      eventIdentity := 999 } }

example : ¬ DVASection5InterimOrderFullPrescribedLifecycleCompliant
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture
    s5InterimRespondentServiceWrongEventFixture
    s5InterimOrderEffectFixture := by
  exact dva_s5_2_3_6_full_lifecycle_rejects_wrong_respondent_service_event
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture
    s5InterimRespondentServiceWrongEventFixture
    s5InterimOrderEffectFixture
    (by simp [s5InterimRespondentServiceWrongEventFixture,
      s5InterimRespondentServicePrescribedLinkFixture])


private def s5InterimRespondentServiceWrongRespondentFixture :
    DVASection5RespondentServicePrescribedLinkFacts :=
  { s5InterimRespondentServicePrescribedLinkFixture with
    serviceFacts := {
      s5InterimRespondentServicePrescribedLinkFixture.serviceFacts with
      servedRespondentIdentity := 99 } }

example : ¬ DVASection5InterimOrderFullPrescribedLifecycleCompliant
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture
    s5InterimRespondentServiceWrongRespondentFixture
    s5InterimOrderEffectFixture := by
  exact dva_s5_2_3_6_full_lifecycle_rejects_wrong_served_respondent
    s5CaptureNotificationLinkFixture
    s5CaptureOrderPrescribedLinkFixture
    s5CaptureNotificationPrescribedLinkFixture
    s5InterimRespondentServiceWrongRespondentFixture
    s5InterimOrderEffectFixture
    (by simp [s5InterimRespondentServiceWrongRespondentFixture,
      s5InterimRespondentServicePrescribedLinkFixture,
      s5CaptureNotificationLinkFixture,s5CaptureOrderFacts])


/-! ## U-241 — s 5(7)(c) complainant-side ordinary service of the certified order and original warrant

The post-respondent-service clerk lifecycle requires the certified interim
order and original warrant to be served on the complainant. The s 13(1)(b)
shared-residence route and alternative-service route do not replace ordinary
s 13(1)(a) service. This composition represents the order and warrant as
separate documents, bound to the same complainant and the s 5(7)(c) service
event. The s 13 actor for each document is independently qualified; the
clerk's responsibility to cause service is not converted into an unsupported
same-actor requirement.
-/

structure DVASection5ComplainantOrdinaryServiceLifecycleFacts where
  orderLifecycleFacts : DVASection5InterimOrderCaptureNotificationFacts
  orderPrescribedLinkFacts : DVASection5InterimOrderPrescribedLinkFacts
  notificationPrescribedLinkFacts : DVASection5InterimNotificationPrescribedLinkFacts
  respondentServicePrescribedLinkFacts : DVASection5RespondentServicePrescribedLinkFacts
  effectFacts : DVASection5InterimOrderEffectFacts
  serviceReturnFacts : DVASection5ServiceReturnLifecycleFacts
  postRespondentServicePrescribedLinkFacts : DVASection5PostRespondentServicePrescribedLinkFacts
  certifiedOrderServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts
  originalWarrantServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts

def DVASection5ComplainantOrdinaryServiceLifecycleCompliant
    (f : DVASection5ComplainantOrdinaryServiceLifecycleFacts) : Prop :=
  DVASection5InterimOrderFullPrescribedLifecycleCompliant
    f.orderLifecycleFacts f.orderPrescribedLinkFacts
    f.notificationPrescribedLinkFacts f.respondentServicePrescribedLinkFacts
    f.effectFacts ∧
  DVASection5ServiceReturnLifecycleCompliant f.serviceReturnFacts ∧
  DVASection5PostRespondentServicePrescribedLinked
    f.postRespondentServicePrescribedLinkFacts ∧
  f.postRespondentServicePrescribedLinkFacts.serviceFacts =
    f.serviceReturnFacts.postRespondentServiceFacts ∧
  f.serviceReturnFacts.interimOrderIdentity =
    f.orderLifecycleFacts.orderIdentity ∧
  f.serviceReturnFacts.captureClerkIdentity =
    f.orderLifecycleFacts.orderCapture.capturingClerkIdentity ∧
  0 < f.serviceReturnFacts.warrantIdentity ∧
  DVASection13OrdinaryServicePrescribedLinked f.certifiedOrderServiceFacts ∧
  DVASection13OrdinaryServicePrescribedLinked f.originalWarrantServiceFacts ∧
  f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.documentIdentity =
    f.orderLifecycleFacts.orderIdentity ∧
  f.originalWarrantServiceFacts.serviceFacts.serviceFacts.documentIdentity =
    f.serviceReturnFacts.warrantIdentity ∧
  f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
    f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
  f.originalWarrantServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
    f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
  f.certifiedOrderServiceFacts.serviceFacts.servedPersonIdentity =
    some f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
  f.originalWarrantServiceFacts.serviceFacts.servedPersonIdentity =
    some f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
  f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
    f.serviceReturnFacts.postRespondentServiceFacts.serviceEventIdentity ∧
  f.originalWarrantServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
    f.serviceReturnFacts.postRespondentServiceFacts.serviceEventIdentity

theorem dva_s5_7_c_ordinary_service_uses_same_complainant_order_warrant_and_event
    (f : DVASection5ComplainantOrdinaryServiceLifecycleFacts)
    (h : DVASection5ComplainantOrdinaryServiceLifecycleCompliant f) :
    f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.orderLifecycleFacts.orderIdentity ∧
      f.originalWarrantServiceFacts.serviceFacts.serviceFacts.documentIdentity =
        f.serviceReturnFacts.warrantIdentity ∧
      f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.certifiedOrderServiceFacts.serviceFacts.servedPersonIdentity =
        some f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.originalWarrantServiceFacts.serviceFacts.serviceFacts.personAffectedIdentity =
        f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.originalWarrantServiceFacts.serviceFacts.servedPersonIdentity =
        some f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity ∧
      f.certifiedOrderServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
        f.serviceReturnFacts.postRespondentServiceFacts.serviceEventIdentity ∧
      f.originalWarrantServiceFacts.serviceFacts.serviceFacts.serviceEventIdentity =
        f.serviceReturnFacts.postRespondentServiceFacts.serviceEventIdentity := by
  exact ⟨
    h.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

theorem dva_s5_7_c_ordinary_service_rejects_wrong_warrant
    (f : DVASection5ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.originalWarrantServiceFacts.serviceFacts.serviceFacts.documentIdentity ≠
        f.serviceReturnFacts.warrantIdentity) :
    ¬ DVASection5ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  have hSame := dva_s5_7_c_ordinary_service_uses_same_complainant_order_warrant_and_event f h
  rcases hSame with ⟨_,hWarrantDoc,_,_,_,_,_,_⟩
  exact hWrong hWarrantDoc

theorem dva_s5_7_c_ordinary_service_rejects_wrong_complainant
    (f : DVASection5ComplainantOrdinaryServiceLifecycleFacts)
    (hWrong :
      f.originalWarrantServiceFacts.serviceFacts.servedPersonIdentity ≠
        some f.orderLifecycleFacts.orderFacts.applicationComplainantIdentity) :
    ¬ DVASection5ComplainantOrdinaryServiceLifecycleCompliant f := by
  intro h
  have hSame := dva_s5_7_c_ordinary_service_uses_same_complainant_order_warrant_and_event f h
  rcases hSame with ⟨_,_,_,_,_,hWarrantServed,_,_⟩
  exact hWrong hWarrantServed

private def u241CertifiedOrderServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts :=
  { serviceFacts := {
      serviceFacts := {
        serviceActorFacts := {
          route := .clerk
          actorIdentity := 50
          clerkFacts := some s5ServiceReturnLifecycleFixture.postRespondentServiceFacts.clerkFacts
          sheriffFacts := none
          peaceOfficerFacts := none }
        personAffectedIdentity := 90
        documentIdentity := 600
        serviceEventIdentity := 511
        serviceLocation := .residence
        serviceEffectedImmediately := True
        serviceInPrescribedManner := True }
      peaceOfficerFacts := none
      servedPersonIdentity := some 90 }
    prescribedMannerEvidence := {
      useSite := .section13OrdinaryServiceManner
      eventIdentity := 511
      matterIdentity := 600
      prescribedMatter := {
        matterIdentity := 600
        providedForBySection19Regulation := True } } }

private def u241OriginalWarrantServiceFacts : DVASection13OrdinaryServicePrescribedLinkFacts :=
  { serviceFacts := {
      serviceFacts := {
        serviceActorFacts := {
          route := .clerk
          actorIdentity := 50
          clerkFacts := some s5ServiceReturnLifecycleFixture.postRespondentServiceFacts.clerkFacts
          sheriffFacts := none
          peaceOfficerFacts := none }
        personAffectedIdentity := 90
        documentIdentity := 700
        serviceEventIdentity := 511
        serviceLocation := .residence
        serviceEffectedImmediately := True
        serviceInPrescribedManner := True }
      peaceOfficerFacts := none
      servedPersonIdentity := some 90 }
    prescribedMannerEvidence := {
      useSite := .section13OrdinaryServiceManner
      eventIdentity := 511
      matterIdentity := 700
      prescribedMatter := {
        matterIdentity := 700
        providedForBySection19Regulation := True } } }

private def u241PositiveFixture : DVASection5ComplainantOrdinaryServiceLifecycleFacts :=
  { orderLifecycleFacts := s5CaptureNotificationLinkFixture
    orderPrescribedLinkFacts := s5CaptureOrderPrescribedLinkFixture
    notificationPrescribedLinkFacts := s5CaptureNotificationPrescribedLinkFixture
    respondentServicePrescribedLinkFacts := s5InterimRespondentServicePrescribedLinkFixture
    effectFacts := s5InterimOrderEffectFixture
    serviceReturnFacts := s5ServiceReturnLifecycleFixture
    postRespondentServicePrescribedLinkFacts := s5PostRespondentServicePrescribedLinkFixture
    certifiedOrderServiceFacts := u241CertifiedOrderServiceFacts
    originalWarrantServiceFacts := u241OriginalWarrantServiceFacts }

example : DVASection5ComplainantOrdinaryServiceLifecycleCompliant
    u241PositiveFixture := by
  simp [DVASection5ComplainantOrdinaryServiceLifecycleCompliant,
    DVASection5InterimOrderFullPrescribedLifecycleCompliant,
    DVASection5InterimOrderPrescribedCaptureNotificationCompliant,
    DVASection5InterimOrderCaptureNotificationLinked,
    DVASection5InterimOrderPrescribedLinked,
    DVASection5InterimNotificationPrescribedLinked,
    DVASection5InterimOrderIssuanceCompliant,
    DVASection5InterimProtectionOrderDutyApplies,
    DVASection5InterimProtectionOrderCompliant,
    DVASection1CourtQualifies,
    DVASection5ClerkInterimOrderNotificationSatisfied,
    DVASection5RespondentServicePrescribedLinked,
    DVASection5And6DirectedServiceCompliant,
    DVASection5And6ServiceActorQualifies,
    DVASection1SheriffQualifies,
    DVASection5InterimOrderEffectQualifies,
    DVASection5ServiceReturnLifecycleCompliant,
    DVASection5ClerkPostRespondentServiceSatisfied,
    DVASection5ClerkForwardCopiesSatisfied,
    DVASection5PostRespondentServicePrescribedLinked,
    DVASection13OrdinaryServicePrescribedLinked,
    DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    u241PositiveFixture,u241CertifiedOrderServiceFacts,u241OriginalWarrantServiceFacts,
    s5CaptureNotificationLinkFixture,s5CaptureOrderFacts,s5CaptureOrderConsumer,
    s5CaptureOrderPrescribedLinkFixture,s5CaptureNotificationPrescribedLinkFixture,
    s5InterimRespondentServicePrescribedLinkFixture,s5InterimOrderEffectFixture,
    s5ServiceReturnLifecycleFixture,s5PostRespondentServicePrescribedLinkFixture,
    s5CaptureRelationship,s5CapturePhysicalAbuse,s5CaptureConsumerFixture]


end DomesticViolenceAct
