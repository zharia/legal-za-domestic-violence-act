import DVAActOnly.Section5And6ProtectionOrders
import DVAActOnly.CaptureConsumers
import DVAActOnly.ClerkOfCourt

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
      serviceActor := .peaceOfficerIdentifiedByCourt
      originalOrderServedOnRespondent := True
      originalOrderServedWithin48HoursOrAsSoonAsReasonablyPossible := True
      certifiedCopyServedOnComplainant := True
      originalWarrantServedOnComplainant := True
      serviceInPrescribedManner := True }
    forwardingFacts := {
      finalProtectionOrderIssued := True
      complainantChosenPoliceStationIdentity := 90
      forwardedToPoliceStationIdentity := 90
      certifiedOrderAndWarrantForwardedByClerk := True
      forwardedImmediately := True
      forwardingInPrescribedManner := True }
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
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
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
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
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
    DVASection6PoliceForwardingDutySatisfied,
    DVASection6RepositoryCaptureDutySatisfied,
    DVASection1IntegratedElectronicRepositoryQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection1CaptureConsumerLinked,
    DVASection1CaptureQualifies,
    s6FinalOrderCaptureLifecycleFixture,s6CaptureConsumerFixture]

end DomesticViolenceAct
