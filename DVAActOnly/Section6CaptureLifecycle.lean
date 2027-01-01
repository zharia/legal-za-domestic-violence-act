import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.CaptureConsumers
import DVAActOnly.ClerkOfCourt
import DVAActOnly.Section6PrescribedLink

namespace DomesticViolenceAct

/-!
# DVA sections 6(5)–(6): final-order service, forwarding and capture lifecycle

This module joins the DVA's final-order service duty, immediate forwarding
to the complainant-chosen police station, and capture of the four statutory
document categories. It preserves the DVA's service-actor alternatives and
does not import prescribed service rules or external qualifications.
-/

structure DVASection6FinalOrderCaptureLifecycleFacts where
  serviceFacts : DVASection6FinalOrderServiceFacts
  forwardingFacts : DVASection6PoliceForwardingFacts
  repositoryFacts : DVASection6RepositoryCaptureFacts
  forwardingClerkIdentity : Nat
  forwardingClerkFacts : DVASection1ClerkOfCourtFacts
  captureClerkIdentity : Nat
  /-- Court that issued the final order and directed its service. -/
  courtIdentity : Nat := 0
  finalOrderIdentity : Nat
  warrantIdentity : Nat
  respondentReturnIdentity : Nat
  complainantReturnIdentity : Nat
  finalOrderCapture : DVASection1CaptureConsumerFacts
  warrantCapture : DVASection1CaptureConsumerFacts
  respondentReturnCapture : DVASection1CaptureConsumerFacts
  complainantReturnCapture : DVASection1CaptureConsumerFacts
  respondentServiceOrderIdentity : Nat
  complainantServiceOrderIdentity : Nat
  complainantServiceWarrantIdentity : Nat
  forwardedOrderIdentity : Nat
  forwardedWarrantIdentity : Nat

def DVASection6FinalOrderCaptureLifecycleCompliant
    (f : DVASection6FinalOrderCaptureLifecycleFacts) : Prop :=
  DVASection6FinalOrderServiceDutySatisfied f.serviceFacts ∧
  DVASection6PoliceForwardingDutySatisfied f.forwardingFacts ∧
  DVASection6RepositoryCaptureDutySatisfied f.repositoryFacts ∧
  f.serviceFacts.finalProtectionOrderIssued ∧
  f.forwardingFacts.finalProtectionOrderIssued =
    f.serviceFacts.finalProtectionOrderIssued ∧
  f.repositoryFacts.finalProtectionOrderIssued =
    f.serviceFacts.finalProtectionOrderIssued ∧
  DVASection1ClerkOfCourtQualifies f.forwardingClerkFacts ∧
  f.forwardingClerkFacts.personIdentity = f.forwardingClerkIdentity ∧
  f.forwardingClerkIdentity = f.captureClerkIdentity ∧
  f.finalOrderCapture.consumerKind = .section6FinalProtectionOrder ∧
  f.finalOrderCapture.documentIdentity = f.finalOrderIdentity ∧
  f.warrantCapture.consumerKind = .section6WarrantOfArrest ∧
  f.warrantCapture.documentIdentity = f.warrantIdentity ∧
  f.respondentReturnCapture.consumerKind =
    .section6RespondentFinalOrderReturnOfService ∧
  f.respondentReturnCapture.documentIdentity = f.respondentReturnIdentity ∧
  f.complainantReturnCapture.consumerKind =
    .section6ComplainantOrderAndWarrantReturnOfService ∧
  f.complainantReturnCapture.documentIdentity = f.complainantReturnIdentity ∧
  f.finalOrderCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
  f.warrantCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
  f.respondentReturnCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
  f.complainantReturnCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
  DVASection1CaptureConsumerLinked f.finalOrderCapture ∧
  DVASection1CaptureConsumerLinked f.warrantCapture ∧
  DVASection1CaptureConsumerLinked f.respondentReturnCapture ∧
  DVASection1CaptureConsumerLinked f.complainantReturnCapture ∧
  f.finalOrderCapture.captureFacts.repositoryFacts.repositoryIdentity =
    f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
  f.warrantCapture.captureFacts.repositoryFacts.repositoryIdentity =
    f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
  f.respondentReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
    f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
  f.complainantReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
    f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
  f.respondentServiceOrderIdentity = f.finalOrderIdentity ∧
  f.complainantServiceOrderIdentity = f.finalOrderIdentity ∧
  f.complainantServiceWarrantIdentity = f.warrantIdentity ∧
  f.forwardedOrderIdentity = f.finalOrderIdentity ∧
  f.forwardedWarrantIdentity = f.warrantIdentity

theorem dva_s6_5_6_final_order_service_forwarding_and_capture_share_order_warrant
    (f : DVASection6FinalOrderCaptureLifecycleFacts)
    (h : DVASection6FinalOrderCaptureLifecycleCompliant f) :
    f.respondentServiceOrderIdentity = f.finalOrderIdentity ∧
    f.complainantServiceOrderIdentity = f.finalOrderIdentity ∧
    f.complainantServiceWarrantIdentity = f.warrantIdentity ∧
    f.forwardedOrderIdentity = f.finalOrderIdentity ∧
    f.forwardedWarrantIdentity = f.warrantIdentity := by
  simp_all [DVASection6FinalOrderCaptureLifecycleCompliant]

theorem dva_s6_6_b_captures_all_four_documents_by_same_clerk_and_repository
    (f : DVASection6FinalOrderCaptureLifecycleFacts)
    (h : DVASection6FinalOrderCaptureLifecycleCompliant f) :
    f.finalOrderCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
    f.warrantCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
    f.respondentReturnCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
    f.complainantReturnCapture.capturingClerkIdentity = f.captureClerkIdentity ∧
    f.finalOrderCapture.captureFacts.repositoryFacts.repositoryIdentity =
      f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
    f.warrantCapture.captureFacts.repositoryFacts.repositoryIdentity =
      f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
    f.respondentReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
      f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity ∧
    f.complainantReturnCapture.captureFacts.repositoryFacts.repositoryIdentity =
      f.repositoryFacts.integratedRepositoryFacts.repositoryIdentity := by
  simp_all [DVASection6FinalOrderCaptureLifecycleCompliant]


/-!
## s 6(5)–(6)(a) prescribed service/forwarding composition

The base lifecycle joins service, forwarding and capture facts. The
separately modelled prescribed-use links must also be joined to the exact
same service and forwarding records before the composed lifecycle is treated
as prescribed-compliant.
-/

def DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts) : Prop :=
  DVASection6FinalOrderCaptureLifecycleCompliant lifecycleFacts ∧
  DVASection6FinalOrderServicePrescribedLinked servicePrescribedLinkFacts ∧
  DVASection6PoliceForwardingPrescribedLinked forwardingPrescribedLinkFacts ∧
  servicePrescribedLinkFacts.serviceFacts = lifecycleFacts.serviceFacts ∧
  forwardingPrescribedLinkFacts.forwardingFacts = lifecycleFacts.forwardingFacts

theorem dva_s6_5_6_lifecycle_requires_prescribed_service_and_forwarding
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (h : DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts)
    (hIssued : lifecycleFacts.serviceFacts.finalProtectionOrderIssued) :
    DVASection1PrescribedQualifies
        servicePrescribedLinkFacts.mannerEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies
        forwardingPrescribedLinkFacts.mannerEvidence.prescribedMatter := by
  have hServiceSame := h.2.2.2.1
  have hForwardSame := h.2.2.2.2
  have hServiceIssued :
      servicePrescribedLinkFacts.serviceFacts.finalProtectionOrderIssued := by
    simpa [hServiceSame] using hIssued
  have hForwardLifecycleIssued :
      lifecycleFacts.forwardingFacts.finalProtectionOrderIssued :=
    h.1.2.2.2.2.1.symm ▸ hIssued
  have hForwardIssued :
      forwardingPrescribedLinkFacts.forwardingFacts.finalProtectionOrderIssued := by
    simpa [hForwardSame] using hForwardLifecycleIssued
  exact ⟨
    dva_s6_5_final_order_service_requires_section1_prescribed_manner
      servicePrescribedLinkFacts h.2.1 hServiceIssued,
    dva_s6_6_a_forwarding_requires_section1_prescribed_manner
      forwardingPrescribedLinkFacts h.2.2.1 hForwardIssued⟩

theorem dva_s6_5_6_lifecycle_rejects_wrong_service_event
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (hIssued : servicePrescribedLinkFacts.serviceFacts.finalProtectionOrderIssued)
    (hWrongEvent :
      servicePrescribedLinkFacts.mannerEvidence.eventIdentity ≠
        servicePrescribedLinkFacts.serviceFacts.serviceEventIdentity) :
    ¬ DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts := by
  intro h
  have hServiceLink := h.2.1
  have hEvidence := hServiceLink.2 hIssued
  exact hWrongEvent hEvidence.2.1

/-!
## ss 6(1), 6(1A), 6(4)–(6): final-order form in the same service/forwarding/capture lifecycle

The final-order form route is joined to the service, forwarding and repository
capture lifecycle by order identity, complainant/respondent identity and
issuance status. The route-specific prescribed form remains conditional on
the statutory path that produced the final order.
-/

def DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (finalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts) : Prop :=
  DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
    lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts ∧
  DVASection6FinalOrderPrescribedLinked finalOrderPrescribedLinkFacts ∧
  finalOrderPrescribedLinkFacts.orderFacts.finalOrderIdentity =
    lifecycleFacts.finalOrderIdentity ∧
  finalOrderPrescribedLinkFacts.orderFacts.applicationRespondentIdentity =
    lifecycleFacts.serviceFacts.respondentIdentity ∧
  finalOrderPrescribedLinkFacts.orderFacts.applicationComplainantIdentity =
    lifecycleFacts.serviceFacts.complainantIdentity ∧
  finalOrderPrescribedLinkFacts.orderFacts.finalProtectionOrderIssued =
    lifecycleFacts.serviceFacts.finalProtectionOrderIssued ∧
  finalOrderPrescribedLinkFacts.orderFacts.courtIdentity =
    lifecycleFacts.courtIdentity ∧
  lifecycleFacts.serviceFacts.courtIdentity = lifecycleFacts.courtIdentity

theorem dva_s6_1_1a_4_full_lifecycle_requires_route_specific_order_form
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (finalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts)
    (h : DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts
      finalOrderPrescribedLinkFacts)
    (hIssued : lifecycleFacts.serviceFacts.finalProtectionOrderIssued) :
    (finalOrderPrescribedLinkFacts.orderFacts.route =
      .respondentAbsentAfterSection5_3 →
      DVASection1PrescribedQualifies
        finalOrderPrescribedLinkFacts.s1FormEvidence.prescribedMatter) ∧
    (finalOrderPrescribedLinkFacts.orderFacts.route =
      .respondentAbsentAfterSection5_4 →
      DVASection1PrescribedQualifies
        finalOrderPrescribedLinkFacts.s1AFormEvidence.prescribedMatter) ∧
    (finalOrderPrescribedLinkFacts.orderFacts.route =
      .respondentAppearsAndOpposes →
      DVASection1PrescribedQualifies
        finalOrderPrescribedLinkFacts.s4FormEvidence.prescribedMatter) := by
  have hOrderIssued :
      finalOrderPrescribedLinkFacts.orderFacts.finalProtectionOrderIssued := by
    simpa [h.2.2.2.2.2.1] using hIssued
  exact ⟨
    fun hRoute =>
      dva_s6_1_final_order_requires_section1_prescribed_form
        finalOrderPrescribedLinkFacts h.2.1 hRoute hOrderIssued,
    fun hRoute =>
      dva_s6_1A_final_order_requires_section1_prescribed_form
        finalOrderPrescribedLinkFacts h.2.1 hRoute hOrderIssued,
    fun hRoute =>
      dva_s6_4_opposed_final_order_requires_section1_prescribed_form
        finalOrderPrescribedLinkFacts h.2.1 hRoute hOrderIssued⟩

theorem dva_s6_1_1a_4_full_lifecycle_rejects_wrong_final_order_identity
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (finalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts)
    (hWrong : finalOrderPrescribedLinkFacts.orderFacts.finalOrderIdentity ≠
      lifecycleFacts.finalOrderIdentity) :
    ¬ DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts
      finalOrderPrescribedLinkFacts := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s6_1_1a_4_full_lifecycle_rejects_wrong_issuing_court
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (servicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts)
    (forwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts)
    (finalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts)
    (hWrong : finalOrderPrescribedLinkFacts.orderFacts.courtIdentity ≠
      lifecycleFacts.courtIdentity) :
    ¬ DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
      lifecycleFacts servicePrescribedLinkFacts forwardingPrescribedLinkFacts
      finalOrderPrescribedLinkFacts := by
  intro h
  exact hWrong h.2.2.2.2.2.2.1

theorem dva_s6_5_peace_officer_must_be_identified_by_issuing_court
    (lifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts)
    (h : DVASection6FinalOrderCaptureLifecycleCompliant lifecycleFacts)
    (hSameCourt :
      lifecycleFacts.serviceFacts.courtIdentity = lifecycleFacts.courtIdentity)
    (hIssued : lifecycleFacts.serviceFacts.finalProtectionOrderIssued)
    (hPeaceOfficer :
      lifecycleFacts.serviceFacts.serviceActor = .peaceOfficerIdentifiedByCourt) :
    lifecycleFacts.serviceFacts.serviceActorIdentifyingCourtIdentity =
      lifecycleFacts.courtIdentity := by
  have hActorQualifies := (h.1 hIssued).2.2.2.1.1
  have hActorFields := by
    simpa [DVASection6FinalOrderServiceActorQualifies, hPeaceOfficer]
      using hActorQualifies
  simpa [hSameCourt] using hActorFields.2.2.1



private def s6CaptureConsumerFixture
    (kind : DVASection1CaptureConsumerKind)
    (identity : Nat) : DVASection1CaptureConsumerFacts :=
  { consumerKind := kind
    documentIdentity := identity
    capturingClerkIdentity := 60
    clerkFacts := {
      personIdentity := 60
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureFacts := {
      documentIdentity := identity
      repositoryFacts := {
        repositoryIdentity := 20
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      storedRepositoryIdentity := 20
      documentStoredInRepository := True
      mannerProvidedForInDVASection6A3iDirective := True
      formatProvidedForInDVASection6A3iDirective := True } }

private def s6FinalOrderCaptureLifecycleFixture :
    DVASection6FinalOrderCaptureLifecycleFacts :=
  { serviceFacts := {
      finalProtectionOrderIssued := True
      protectionOrderDefinitionLinkFacts := {
        protectionOrderIdentity := 1000
        definitionFacts := {
          orderIdentity := 1000
          issueSource := .section6Final
          termUsedInSection6 := True } }
      serviceActor := .peaceOfficerIdentifiedByCourt
      serviceActorIdentity := 80
      serviceActorClerkFacts := none
      serviceActorSheriffFacts := none
      serviceActorPeaceOfficerFacts := some {
        personIdentity := 80
        qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      serviceActorIdentifiedByCourt := True
      courtIdentity := 70
      serviceActorIdentifyingCourtIdentity := 70
      respondentIdentity := 20
      complainantIdentity := 30
      respondentServiceRecipientIdentity := 20
      complainantServiceRecipientIdentity := 30
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True
      serviceEventIdentity := 610
      finalOrderIdentity := 1000 }
    forwardingFacts := {
      finalProtectionOrderIssued := True
      complainantChosenPoliceStationIdentity := 90
      forwardedToPoliceStationIdentity := 90
      certifiedOrderAndWarrantForwardedByClerk := True
      forwardedImmediately := True
      forwardingInPrescribedManner := True
      forwardingEventIdentity := 611
      finalOrderIdentity := 1000 }
    repositoryFacts := {
      finalProtectionOrderIssued := True
      integratedRepositoryFacts := {
        repositoryIdentity := 20
        establishedInTermsOfDVASection6A := True
        establishedForDomesticViolenceProtectionOrders := True }
      finalProtectionOrderCaptured := True
      section8_1_aWarrantCaptured := True
      returnOfServiceOriginalOrderOnRespondentCaptured := True
      returnOfServiceCopyAndWarrantOnComplainantCaptured := True }
    forwardingClerkIdentity := 60
    forwardingClerkFacts := {
      personIdentity := 60
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    captureClerkIdentity := 60
    courtIdentity := 70
    finalOrderIdentity := 1000
    warrantIdentity := 1001
    respondentReturnIdentity := 1002
    complainantReturnIdentity := 1003
    finalOrderCapture := s6CaptureConsumerFixture .section6FinalProtectionOrder 1000
    warrantCapture := s6CaptureConsumerFixture .section6WarrantOfArrest 1001
    respondentReturnCapture :=
      s6CaptureConsumerFixture .section6RespondentFinalOrderReturnOfService 1002
    complainantReturnCapture :=
      s6CaptureConsumerFixture .section6ComplainantOrderAndWarrantReturnOfService 1003
    respondentServiceOrderIdentity := 1000
    complainantServiceOrderIdentity := 1000
    complainantServiceWarrantIdentity := 1001
    forwardedOrderIdentity := 1000
    forwardedWarrantIdentity := 1001 }

example : DVASection6FinalOrderCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleFixture := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1SheriffQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleFixture with
      serviceFacts := {
        s6FinalOrderCaptureLifecycleFixture.serviceFacts with
        respondentServiceRecipientIdentity := 21 } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleFixture with
      forwardingFacts := {
        s6FinalOrderCaptureLifecycleFixture.forwardingFacts with
        forwardedToPoliceStationIdentity := 91 } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleFixture with
      complainantReturnCapture := {
        s6FinalOrderCaptureLifecycleFixture.complainantReturnCapture with
        consumerKind := .section6RespondentFinalOrderReturnOfService } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]



example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleFixture with
      serviceFacts := {
        s6FinalOrderCaptureLifecycleFixture.serviceFacts with
        serviceActorPeaceOfficerFacts := some {
          personIdentity := 81
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleFixture with
      serviceFacts := {
        s6FinalOrderCaptureLifecycleFixture.serviceFacts with
        serviceActorPeaceOfficerFacts := some {
          personIdentity := 80
          qualifiesAsPeaceOfficerUnderReferencedSection1 := False } } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

private def s6FinalOrderCaptureLifecycleSheriffFixture :
    DVASection6FinalOrderCaptureLifecycleFacts :=
  { s6FinalOrderCaptureLifecycleFixture with
    serviceFacts := {
      s6FinalOrderCaptureLifecycleFixture.serviceFacts with
      serviceActor := .sheriff
      serviceActorSheriffFacts := some {
        personIdentity := 80
        appointedUnderSheriffsActSection2 := True
        actingSheriffAppointedUnderSection5 := False }
      serviceActorPeaceOfficerFacts := none
      serviceActorIdentifiedByCourt := False } }

example : DVASection6FinalOrderCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleSheriffFixture := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1SheriffQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleSheriffFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleSheriffFixture with
      serviceFacts := {
        s6FinalOrderCaptureLifecycleSheriffFixture.serviceFacts with
        serviceActorSheriffFacts := some {
          personIdentity := 81
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False } } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1SheriffQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleSheriffFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderCaptureLifecycleCompliant
    { s6FinalOrderCaptureLifecycleSheriffFixture with
      serviceFacts := {
        s6FinalOrderCaptureLifecycleSheriffFixture.serviceFacts with
        serviceActorSheriffFacts := some {
          personIdentity := 80
          appointedUnderSheriffsActSection2 := False
          actingSheriffAppointedUnderSection5 := False } } } := by
  simp [DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1SheriffQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleSheriffFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]



/-!
# DVA section 6(7): final-order effect and duration linked to service lifecycle

The final order's effective time is linked to the same original order and
respondent service record in subsection (5). The statutory duration rule is
modelled as remaining in force exactly until set-aside. The DVA's express
cross-reference to sections 5C(3)(c) and 7(7)(b) remains a DVA-internal
qualification and is not replaced by external content.
-/

structure DVASection6FinalOrderEffectLifecycleFacts where
  captureLifecycle : DVASection6FinalOrderCaptureLifecycleFacts
  effectFacts : DVASection6FinalOrderEffectFacts
  effectOrderIdentity : Nat
  servedOrderIdentity : Nat
  respondentIdentity : Nat
  serviceRespondentIdentity : Nat
  respondentServiceTime : Nat

def DVASection6FinalOrderEffectLifecycleCompliant
    (f : DVASection6FinalOrderEffectLifecycleFacts) : Prop :=
  DVASection6FinalOrderCaptureLifecycleCompliant f.captureLifecycle ∧
  DVASection6FinalOrderEffectQualifies f.effectFacts ∧
  f.effectFacts.finalProtectionOrderIssued =
    f.captureLifecycle.serviceFacts.finalProtectionOrderIssued ∧
  f.effectFacts.existenceAndContentServedOnRespondent =
    f.captureLifecycle.serviceFacts.originalOrderServedOnRespondent ∧
  f.effectOrderIdentity = f.captureLifecycle.finalOrderIdentity ∧
  f.servedOrderIdentity = f.effectOrderIdentity ∧
  f.serviceRespondentIdentity = f.respondentIdentity ∧
  f.respondentIdentity = f.captureLifecycle.serviceFacts.respondentIdentity ∧
  f.respondentServiceTime = f.effectFacts.serviceTime

theorem dva_s6_7_effect_is_bound_to_same_served_final_order_and_respondent
    (f : DVASection6FinalOrderEffectLifecycleFacts)
    (h : DVASection6FinalOrderEffectLifecycleCompliant f) :
    f.effectOrderIdentity = f.captureLifecycle.finalOrderIdentity ∧
    f.servedOrderIdentity = f.effectOrderIdentity ∧
    f.serviceRespondentIdentity = f.respondentIdentity ∧
    f.respondentIdentity = f.captureLifecycle.serviceFacts.respondentIdentity ∧
    f.respondentServiceTime = f.effectFacts.serviceTime := by
  simp_all [DVASection6FinalOrderEffectLifecycleCompliant]

theorem dva_s6_7_appeal_does_not_suspend_execution_in_linked_lifecycle
    (f : DVASection6FinalOrderEffectLifecycleFacts)
    (h : DVASection6FinalOrderEffectLifecycleCompliant f)
    (hAppeal : f.effectFacts.appealNoted) :
    ¬ f.effectFacts.executionAutomaticallySuspendedUponAppeal :=
  dva_s6_7_appeal_does_not_automatically_suspend_execution
    f.effectFacts h.2.1 hAppeal

private def s6FinalOrderEffectLifecycleFixture :
    DVASection6FinalOrderEffectLifecycleFacts :=
  { captureLifecycle := s6FinalOrderCaptureLifecycleFixture
    effectFacts := {
      finalProtectionOrderIssued := True
      subjectToSection5C3cAndSection7_7b := True
      existenceAndContentServedOnRespondent := True
      serviceTime := 100
      effectiveFromTime := 100
      orderSetAside := False
      orderRemainsInForce := True
      appealNoted := True
      executionAutomaticallySuspendedUponAppeal := False }
    effectOrderIdentity := 1000
    servedOrderIdentity := 1000
    respondentIdentity := 20
    serviceRespondentIdentity := 20
    respondentServiceTime := 100 }

example : DVASection6FinalOrderEffectLifecycleCompliant
    s6FinalOrderEffectLifecycleFixture := by
  simp [DVASection6FinalOrderEffectLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection6FinalOrderEffectQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderEffectLifecycleFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderEffectLifecycleCompliant
    { s6FinalOrderEffectLifecycleFixture with
      servedOrderIdentity := 1001 } := by
  simp [DVASection6FinalOrderEffectLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection6FinalOrderEffectQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderEffectLifecycleFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : DVASection6FinalOrderEffectLifecycleCompliant
    { s6FinalOrderEffectLifecycleFixture with
      effectFacts := {
        s6FinalOrderEffectLifecycleFixture.effectFacts with
        orderSetAside := True
        orderRemainsInForce := False }
      } := by
  simp [DVASection6FinalOrderEffectLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection6FinalOrderEffectQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderEffectLifecycleFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

example : ¬ DVASection6FinalOrderEffectLifecycleCompliant
    { s6FinalOrderEffectLifecycleFixture with
      effectFacts := {
        s6FinalOrderEffectLifecycleFixture.effectFacts with
        orderSetAside := True
        orderRemainsInForce := True }
      } := by
  simp [DVASection6FinalOrderEffectLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection6FinalOrderEffectQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderEffectLifecycleFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]


/-!
# DVA sections 6(1A)(b) and 6(2)(b): further evidence enters the record

Where further affidavits or oral evidence are directed and adduced under
these routes, the DVA requires that evidence to form part of the record of
the proceedings. This link preserves the separate s 6(1) route, which does
not carry this additional further-evidence record condition.
-/

inductive DVASection6HearingEvidenceRoute
  | notApplicableUnderSection6_1
  | respondentAbsentUnderSection6_1A
  | respondentAppearsAndOpposesUnderSection6_2
  deriving DecidableEq, Repr

structure DVASection6HearingEvidenceRecordLinkFacts where
  orderFacts : DVASection6FinalProtectionOrderFacts
  evidenceRoute : DVASection6HearingEvidenceRoute
  respondentIdentity : Nat
  evidenceRespondentIdentity : Nat
  furtherEvidenceDirected : Prop
  furtherEvidenceAdduced : Prop
  furtherEvidenceConsidered : Prop
  furtherEvidenceFormsPartOfProceedingsRecord : Prop

def DVASection6HearingEvidenceRouteMatchesOrder
    (f : DVASection6HearingEvidenceRecordLinkFacts) : Prop :=
  match f.orderFacts.route with
  | .respondentAbsentAfterSection5_3 =>
      f.evidenceRoute = .notApplicableUnderSection6_1
  | .respondentAbsentAfterSection5_4 =>
      f.evidenceRoute = .respondentAbsentUnderSection6_1A
  | .respondentAppearsAndOpposes =>
      f.evidenceRoute = .respondentAppearsAndOpposesUnderSection6_2

def DVASection6HearingEvidenceRecordLinked
    (f : DVASection6HearingEvidenceRecordLinkFacts) : Prop :=
  DVASection6FinalProtectionOrderDutyApplies f.orderFacts ∧
  DVASection6HearingEvidenceRouteMatchesOrder f ∧
  f.respondentIdentity =
    f.orderFacts.respondentDomesticViolenceEvidenceLink.respondentFacts.respondentIdentity ∧
  f.evidenceRespondentIdentity = f.respondentIdentity ∧
  f.orderFacts.furtherEvidenceDirected = f.furtherEvidenceDirected ∧
  f.orderFacts.furtherEvidenceAdduced = f.furtherEvidenceAdduced ∧
  match f.evidenceRoute with
  | .notApplicableUnderSection6_1 => True
  | .respondentAbsentUnderSection6_1A
  | .respondentAppearsAndOpposesUnderSection6_2 =>
      f.furtherEvidenceAdduced →
        (f.furtherEvidenceDirected ∧
          f.furtherEvidenceConsidered ∧
          f.furtherEvidenceFormsPartOfProceedingsRecord ∧
          f.orderFacts.furtherAffidavitsOrOralEvidenceAsDirectedConsidered =
            f.furtherEvidenceConsidered)

theorem dva_s6_directed_further_evidence_when_adduced_is_considered_and_recorded
    (f : DVASection6HearingEvidenceRecordLinkFacts)
    (h : DVASection6HearingEvidenceRecordLinked f)
    (hNotSection6_1 :
      f.evidenceRoute ≠ .notApplicableUnderSection6_1)
    (hAdduced : f.furtherEvidenceAdduced) :
    f.furtherEvidenceDirected ∧
    f.furtherEvidenceConsidered ∧
    f.furtherEvidenceFormsPartOfProceedingsRecord ∧
    f.orderFacts.furtherAffidavitsOrOralEvidenceAsDirectedConsidered =
      f.furtherEvidenceConsidered := by
  rcases h with ⟨_, _, _, _, _, _, hEvidence⟩
  cases hRoute : f.evidenceRoute with
  | notApplicableUnderSection6_1 =>
      exact False.elim (hNotSection6_1 hRoute)
  | respondentAbsentUnderSection6_1A =>
      have hEvidence' : f.furtherEvidenceAdduced →
          (f.furtherEvidenceDirected ∧
            f.furtherEvidenceConsidered ∧
            f.furtherEvidenceFormsPartOfProceedingsRecord ∧
            f.orderFacts.furtherAffidavitsOrOralEvidenceAsDirectedConsidered =
              f.furtherEvidenceConsidered) := by
        simpa [hRoute] using hEvidence
      exact hEvidence' hAdduced
  | respondentAppearsAndOpposesUnderSection6_2 =>
      have hEvidence' : f.furtherEvidenceAdduced →
          (f.furtherEvidenceDirected ∧
            f.furtherEvidenceConsidered ∧
            f.furtherEvidenceFormsPartOfProceedingsRecord ∧
            f.orderFacts.furtherAffidavitsOrOralEvidenceAsDirectedConsidered =
              f.furtherEvidenceConsidered) := by
        simpa [hRoute] using hEvidence
      exact hEvidence' hAdduced

private def s6EvidenceRelationshipEvidence :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 20
    respondentIdentity := 10
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s6EvidenceRespondentFacts : DVASection1RespondentFacts :=
  { respondentIdentity := 10
    complainantIdentity := 20
    domesticRelationshipEvidence := s6EvidenceRelationshipEvidence
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s6EvidenceDomesticViolenceFacts : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 20
    form := .coerciveBehaviour
    evidence := .coerciveBehaviour
      { mechanism := .compelComplainantToAbstainFromLawfulAct
        complainantIdentity := 20
        complainantWasCompelledOrForced := True
        complainantHasLawfulRightToDoAct := True } }

private def s6EvidenceComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 20
    respondentIdentity := 10
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s6EvidenceRelationshipEvidence
    domesticViolenceFacts := s6EvidenceDomesticViolenceFacts }

private def s6EvidenceRespondentLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := s6EvidenceRespondentFacts
    complainantEvidence := s6EvidenceComplainantEvidence
    domesticViolenceFacts := s6EvidenceDomesticViolenceFacts }

private theorem s6EvidenceDomesticViolenceQualifies :
    DVASection1DomesticViolenceQualifies s6EvidenceDomesticViolenceFacts := by
  simp [DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    s6EvidenceDomesticViolenceFacts,DVASection1CoerciveBehaviourQualifies]

private def s6EvidenceRecordOrderFacts :
    DVASection6FinalProtectionOrderFacts :=
  { route := .respondentAbsentAfterSection5_4
    applicationComplainantIdentity := 20
    applicationRespondentIdentity := 10
    respondentDomesticViolenceEvidenceLink := s6EvidenceRespondentLink
    properServiceEffected := True
    applicationContainsPrimaFacieEvidenceOfDomesticViolence := False
    previousEvidenceUnderSection5_1Considered := True
    furtherAffidavitsOrOralEvidenceAsDirectedConsidered := True
    furtherEvidenceDirected := True
    furtherEvidenceAdduced := True
    hearingCompleted := True
    courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := True
    finalProtectionOrderIssued := True
    finalProtectionOrderInPrescribedForm := True }

private def s6EvidenceRecordFixture :
    DVASection6HearingEvidenceRecordLinkFacts :=
  { orderFacts := s6EvidenceRecordOrderFacts
    evidenceRoute := .respondentAbsentUnderSection6_1A
    respondentIdentity := 10
    evidenceRespondentIdentity := 10
    furtherEvidenceDirected := True
    furtherEvidenceAdduced := True
    furtherEvidenceConsidered := True
    furtherEvidenceFormsPartOfProceedingsRecord := True }

private def s6NoFurtherEvidenceRecordFixture :
    DVASection6HearingEvidenceRecordLinkFacts :=
  { s6EvidenceRecordFixture with
    orderFacts := {
      s6EvidenceRecordFixture.orderFacts with
      furtherAffidavitsOrOralEvidenceAsDirectedConsidered := False
      furtherEvidenceDirected := False
      furtherEvidenceAdduced := False }
    furtherEvidenceDirected := False
    furtherEvidenceAdduced := False
    furtherEvidenceConsidered := False
    furtherEvidenceFormsPartOfProceedingsRecord := False }

example : DVASection6HearingEvidenceRecordLinked
    s6EvidenceRecordFixture := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6EvidenceRecordFixture,s6EvidenceRecordOrderFacts,
    s6EvidenceRespondentLink,s6EvidenceRespondentFacts,
    s6EvidenceComplainantEvidence,s6EvidenceRelationshipEvidence,
    s6EvidenceDomesticViolenceFacts,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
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
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,s6EvidenceDomesticViolenceQualifies]

example : DVASection6HearingEvidenceRecordLinked
    s6NoFurtherEvidenceRecordFixture := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6NoFurtherEvidenceRecordFixture,s6EvidenceRecordFixture,
    s6EvidenceRecordOrderFacts,s6EvidenceRespondentLink,
    s6EvidenceRespondentFacts,s6EvidenceComplainantEvidence,
    s6EvidenceRelationshipEvidence,s6EvidenceDomesticViolenceFacts,
    DVASection1DirectComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1RespondentDomesticViolenceEvidenceLinkQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,s6EvidenceDomesticViolenceQualifies]

example : ¬ DVASection6HearingEvidenceRecordLinked
    { s6EvidenceRecordFixture with
      furtherEvidenceFormsPartOfProceedingsRecord := False } := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6EvidenceRecordFixture,s6EvidenceRecordOrderFacts,
    s6EvidenceRespondentLink,s6EvidenceRespondentFacts,
    s6EvidenceComplainantEvidence,s6EvidenceRelationshipEvidence,
    s6EvidenceDomesticViolenceFacts,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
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
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,s6EvidenceDomesticViolenceQualifies]

example : ¬ DVASection6HearingEvidenceRecordLinked
    { s6EvidenceRecordFixture with
      evidenceRespondentIdentity := 11 } := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6EvidenceRecordFixture,s6EvidenceRecordOrderFacts,
    s6EvidenceRespondentLink,s6EvidenceRespondentFacts,
    s6EvidenceComplainantEvidence,s6EvidenceRelationshipEvidence,
    s6EvidenceDomesticViolenceFacts,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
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
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s6EvidenceDomesticViolenceQualifies]

example : ¬ DVASection6HearingEvidenceRecordLinked
    { s6EvidenceRecordFixture with
      orderFacts := {
        s6EvidenceRecordFixture.orderFacts with
        furtherAffidavitsOrOralEvidenceAsDirectedConsidered := False } } := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6EvidenceRecordFixture,s6EvidenceRecordOrderFacts,
    s6EvidenceRespondentLink,s6EvidenceRespondentFacts,
    s6EvidenceComplainantEvidence,s6EvidenceRelationshipEvidence,
    s6EvidenceDomesticViolenceFacts,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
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
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s6EvidenceDomesticViolenceQualifies]

example : ¬ DVASection6HearingEvidenceRecordLinked
    { s6EvidenceRecordFixture with
      respondentIdentity := 11 } := by
  simp [DVASection6HearingEvidenceRecordLinked,
    DVASection6HearingEvidenceRouteMatchesOrder,
    DVASection6FinalProtectionOrderDutyApplies,
    s6EvidenceRecordFixture,s6EvidenceRecordOrderFacts,
    s6EvidenceRespondentLink,s6EvidenceRespondentFacts,
    s6EvidenceComplainantEvidence,s6EvidenceRelationshipEvidence,
    s6EvidenceDomesticViolenceFacts,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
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
    DVASection1DomesticViolenceEvidenceActorIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1CoerciveBehaviourQualifies,
    s6EvidenceDomesticViolenceQualifies]


private def s6FinalOrderServicePrescribedLinkFixture :
    DVASection6FinalOrderServicePrescribedLinkFacts :=
  { serviceFacts := s6FinalOrderCaptureLifecycleFixture.serviceFacts
    mannerEvidence := {
      useSite := .section6FinalOrderServiceManner
      eventIdentity := 610
      matterIdentity := 1000
      prescribedMatter := {
        matterIdentity := 1000
        providedForBySection19Regulation := True } } }

private def s6FinalOrderForwardingPrescribedLinkFixture :
    DVASection6PoliceForwardingPrescribedLinkFacts :=
  { forwardingFacts := s6FinalOrderCaptureLifecycleFixture.forwardingFacts
    mannerEvidence := {
      useSite := .section6PoliceForwardingManner
      eventIdentity := 611
      matterIdentity := 1000
      prescribedMatter := {
        matterIdentity := 1000
        providedForBySection19Regulation := True } } }

example : DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleFixture
    s6FinalOrderServicePrescribedLinkFixture
    s6FinalOrderForwardingPrescribedLinkFixture := by
  simp [DVASection6FinalOrderPrescribedCaptureLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderServicePrescribedLinked,
    DVASection6PoliceForwardingPrescribedLinked,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
    s6FinalOrderServicePrescribedLinkFixture,
    s6FinalOrderForwardingPrescribedLinkFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

private def s6FinalOrderServiceWrongEventPrescribedLinkFixture :
    DVASection6FinalOrderServicePrescribedLinkFacts :=
  { s6FinalOrderServicePrescribedLinkFixture with
    mannerEvidence := {
      s6FinalOrderServicePrescribedLinkFixture.mannerEvidence with
      eventIdentity := 999 } }

example : ¬ DVASection6FinalOrderPrescribedCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleFixture
    s6FinalOrderServiceWrongEventPrescribedLinkFixture
    s6FinalOrderForwardingPrescribedLinkFixture := by
  apply dva_s6_5_6_lifecycle_rejects_wrong_service_event
  · simp [s6FinalOrderServiceWrongEventPrescribedLinkFixture,
      s6FinalOrderServicePrescribedLinkFixture,
      s6FinalOrderCaptureLifecycleFixture]
  · simp [s6FinalOrderServiceWrongEventPrescribedLinkFixture,
      s6FinalOrderServicePrescribedLinkFixture,
      s6FinalOrderCaptureLifecycleFixture]



private def s6FinalOrderDomesticRelationshipEvidence :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 30
    respondentIdentity := 20
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s6FinalOrderPhysicalAbuseEvidence :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 30
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 30
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s6FinalOrderRespondentEvidenceLink :
    DVASection1RespondentDomesticViolenceEvidenceLinkFacts :=
  { respondentFacts := {
      respondentIdentity := 20
      complainantIdentity := 30
      domesticRelationshipEvidence := s6FinalOrderDomesticRelationshipEvidence
      respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
      respondentUsedOrAllegedlyUsedThirdPartyActor := False
      thirdPartyActorEvidence := none }
    complainantEvidence := .direct {
      personIdentity := 30
      respondentIdentity := 20
      isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
      domesticRelationshipEvidence := s6FinalOrderDomesticRelationshipEvidence
      domesticViolenceFacts := s6FinalOrderPhysicalAbuseEvidence }
    domesticViolenceFacts := s6FinalOrderPhysicalAbuseEvidence }

private def s6FinalOrderFactsFixture :
    DVASection6FinalProtectionOrderFacts :=
  { route := .respondentAbsentAfterSection5_3
    applicationComplainantIdentity := 30
    applicationRespondentIdentity := 20
    courtIdentity := 70
    respondentDomesticViolenceEvidenceLink := s6FinalOrderRespondentEvidenceLink
    properServiceEffected := True
    applicationContainsPrimaFacieEvidenceOfDomesticViolence := True
    previousEvidenceUnderSection5_1Considered := False
    furtherAffidavitsOrOralEvidenceAsDirectedConsidered := False
    furtherEvidenceDirected := False
    furtherEvidenceAdduced := False
    hearingCompleted := False
    courtFindsOnBalanceOfProbabilitiesThatDomesticViolenceOccurred := False
    finalProtectionOrderIssued := True
    finalOrderIdentity := 1000
    finalProtectionOrderInPrescribedForm := True }

private def s6FinalOrderFormPrescribedLinkFixture :
    DVASection6FinalOrderPrescribedLinkFacts :=
  { orderFacts := s6FinalOrderFactsFixture
    s1FormEvidence := {
      useSite := .section6FinalOrderFormS1
      eventIdentity := 1000
      matterIdentity := 1000
      prescribedMatter := {
        matterIdentity := 1000
        providedForBySection19Regulation := True } }
    s1AFormEvidence := {
      useSite := .section6FinalOrderFormS1A
      eventIdentity := 1000
      matterIdentity := 1000
      prescribedMatter := {
        matterIdentity := 1000
        providedForBySection19Regulation := True } }
    s4FormEvidence := {
      useSite := .section6FinalOrderFormS4
      eventIdentity := 1000
      matterIdentity := 1000
      prescribedMatter := {
        matterIdentity := 1000
        providedForBySection19Regulation := True } } }

example : DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleFixture
    s6FinalOrderServicePrescribedLinkFixture
    s6FinalOrderForwardingPrescribedLinkFixture
    s6FinalOrderFormPrescribedLinkFixture := by
  simp [DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant,
    DVASection6FinalOrderPrescribedCaptureLifecycleCompliant,
    DVASection6FinalOrderCaptureLifecycleCompliant,
    DVASection6FinalOrderPrescribedLinked,
    DVASection6FinalProtectionOrderCompliant,
    DVASection6FinalProtectionOrderDutyApplies,
    DVASection6FinalOrderServicePrescribedLinked,
    DVASection6PoliceForwardingPrescribedLinked,
    DVASection6FinalOrderServiceDutySatisfied,
    DVASection6FinalOrderServiceActorQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ComplainantServiceActorQualifies,
    DVASection6ComplainantServiceActorEvidenceQualifies,
    DVASection1SheriffQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection6ProtectionOrderDefinitionLinked,
    DVASection1ProtectionOrderQualifies,
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1PeaceOfficerQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    DVASection1PrescribedUseEvidenceQualifies,
    DVASection1PrescribedQualifies,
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
    s6FinalOrderFormPrescribedLinkFixture,s6FinalOrderFactsFixture,
    s6FinalOrderRespondentEvidenceLink,s6FinalOrderDomesticRelationshipEvidence,
    s6FinalOrderPhysicalAbuseEvidence,
    s6FinalOrderServicePrescribedLinkFixture,
    s6FinalOrderForwardingPrescribedLinkFixture,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]


private def s6FinalOrderWrongCourtFormPrescribedLinkFixture :
    DVASection6FinalOrderPrescribedLinkFacts :=
  { s6FinalOrderFormPrescribedLinkFixture with
    orderFacts := {
      s6FinalOrderFactsFixture with
      courtIdentity := 99 } }

example : ¬ DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    s6FinalOrderCaptureLifecycleFixture
    s6FinalOrderServicePrescribedLinkFixture
    s6FinalOrderForwardingPrescribedLinkFixture
    s6FinalOrderWrongCourtFormPrescribedLinkFixture := by
  exact dva_s6_1_1a_4_full_lifecycle_rejects_wrong_issuing_court
    s6FinalOrderCaptureLifecycleFixture
    s6FinalOrderServicePrescribedLinkFixture
    s6FinalOrderForwardingPrescribedLinkFixture
    s6FinalOrderWrongCourtFormPrescribedLinkFixture
    (by simp [s6FinalOrderWrongCourtFormPrescribedLinkFixture,
      s6FinalOrderFormPrescribedLinkFixture,
      s6FinalOrderFactsFixture,s6FinalOrderCaptureLifecycleFixture])

end DomesticViolenceAct
