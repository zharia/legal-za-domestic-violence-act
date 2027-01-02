import DVAActOnly.Capture
import DVAActOnly.ClerkOfCourt

namespace DomesticViolenceAct

/-!
# DVA section 1 "capture" — operative consumers in ss 4, 4A, 5 and 6

This module records the documents expressly named by the DVA capture duties.
It links each document identity to the section 1 capture definition and to
the DVA-defined clerk of the court. The “other information as may be
prescribed” phrases in ss 4(7)(a) and 4A(9)(b) are retained only as opaque
consumer kinds; no prescribed content is imported.

The manner and format requirements in the section 1 definition remain
opaque inputs referring to DVA s 6A(3)(i). No directive content or
commencement/operational fact is imported.
-/

inductive DVASection1CaptureConsumerKind
  | section4Application
  | section4SupportingAffidavit
  | section4OtherPrescribedInformation
  | section4AMonitoringApplication
  | section4AMonitoringNotice
  | section4AReturnOfServiceOnRespondent
  | section4AReturnOfServiceOnStationCommander
  | section4AOtherPrescribedInformation
  | section5InterimProtectionOrder
  | section5NoInterimOrderReturnOfService
  | section5AnticipatedReturnDateNotice
  | section5InterimOrderReturnOfService
  | section5ComplainantServiceReturn
  | section6FinalProtectionOrder
  | section6WarrantOfArrest
  | section6RespondentFinalOrderReturnOfService
  | section6ComplainantOrderAndWarrantReturnOfService
  deriving DecidableEq, Repr

def dvaSection1CaptureConsumerKinds : List DVASection1CaptureConsumerKind :=
  [ .section4Application
  , .section4SupportingAffidavit
  , .section4OtherPrescribedInformation
  , .section4AMonitoringApplication
  , .section4AMonitoringNotice
  , .section4AReturnOfServiceOnRespondent
  , .section4AReturnOfServiceOnStationCommander
  , .section4AOtherPrescribedInformation
  , .section5InterimProtectionOrder
  , .section5NoInterimOrderReturnOfService
  , .section5AnticipatedReturnDateNotice
  , .section5InterimOrderReturnOfService
  , .section5ComplainantServiceReturn
  , .section6FinalProtectionOrder
  , .section6WarrantOfArrest
  , .section6RespondentFinalOrderReturnOfService
  , .section6ComplainantOrderAndWarrantReturnOfService ]

theorem dva_s1_capture_has_seventeen_named_DVA_consumer_kinds :
    dvaSection1CaptureConsumerKinds.length = 17 := by decide

/-- The named consumer inventory contains no duplicate consumer kinds. -/
theorem dva_s1_capture_consumer_kinds_are_nodup :
    dvaSection1CaptureConsumerKinds.Nodup := by
  decide

/-- Every constructor in the capture-consumer kind type occurs in the inventory. -/
theorem dva_s1_capture_consumer_kind_is_in_inventory
    (kind : DVASection1CaptureConsumerKind) :
    kind ∈ dvaSection1CaptureConsumerKinds := by
  cases kind <;> decide

structure DVASection1CaptureConsumerFacts where
  consumerKind : DVASection1CaptureConsumerKind
  documentIdentity : Nat
  capturingClerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  captureFacts : DVASection1CaptureFacts

def DVASection1CaptureConsumerLinked
    (f : DVASection1CaptureConsumerFacts) : Prop :=
  f.clerkFacts.personIdentity = f.capturingClerkIdentity ∧
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.captureFacts.documentIdentity = f.documentIdentity ∧
  DVASection1CaptureQualifies f.captureFacts

theorem dva_s1_capture_consumer_binds_same_clerk
    (f : DVASection1CaptureConsumerFacts)
    (h : DVASection1CaptureConsumerLinked f) :
    f.clerkFacts.personIdentity = f.capturingClerkIdentity :=
  h.1

theorem dva_s1_capture_consumer_requires_DVA_defined_clerk
    (f : DVASection1CaptureConsumerFacts)
    (h : DVASection1CaptureConsumerLinked f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts :=
  h.2.1

theorem dva_s1_capture_consumer_binds_same_document
    (f : DVASection1CaptureConsumerFacts)
    (h : DVASection1CaptureConsumerLinked f) :
    f.captureFacts.documentIdentity = f.documentIdentity :=
  h.2.2.1

theorem dva_s1_capture_consumer_requires_defined_capture
    (f : DVASection1CaptureConsumerFacts)
    (h : DVASection1CaptureConsumerLinked f) :
    DVASection1CaptureQualifies f.captureFacts :=
  h.2.2.2

private def captureConsumerFixture
    (kind : DVASection1CaptureConsumerKind)
    (documentIdentity clerkIdentity repositoryIdentity : Nat)
    (clerkQualified : Prop := True)
    (storedRepositoryIdentity : Nat := repositoryIdentity) :
    DVASection1CaptureConsumerFacts :=
  { consumerKind := kind
    documentIdentity := documentIdentity
    capturingClerkIdentity := clerkIdentity
    clerkFacts :=
      { personIdentity := clerkIdentity
        role := .clerk
        appointedUnderReferencedMagistratesCourtsActSection13 := clerkQualified }
    captureFacts :=
      { documentIdentity := documentIdentity
        repositoryFacts :=
          { repositoryIdentity := repositoryIdentity
            establishedInTermsOfDVASection6A := True
            establishedForDomesticViolenceProtectionOrders := True }
        storedRepositoryIdentity := storedRepositoryIdentity
        documentStoredInRepository := True
        mannerProvidedForInDVASection6A3iDirective := True
        formatProvidedForInDVASection6A3iDirective := True } }

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section4Application 100 1 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section4AMonitoringNotice 101 2 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section5InterimProtectionOrder 102 3 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section6FinalProtectionOrder 103 4 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    { (captureConsumerFixture .section5InterimProtectionOrder 104 5 10) with
      captureFacts := {
        (captureConsumerFixture .section5InterimProtectionOrder 104 5 10).captureFacts with
        documentIdentity := 999 } } := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    { (captureConsumerFixture .section5NoInterimOrderReturnOfService 105 6 10) with
      capturingClerkIdentity := 7 } := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section6WarrantOfArrest 106 8 10 False) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section4SupportingAffidavit 107 9 10 True 11) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

end DomesticViolenceAct
