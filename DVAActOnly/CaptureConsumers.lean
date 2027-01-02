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


/-!
# Statutory capture-use-site crosswalk

Each constructor represents one DVA source-use-site class. The mapping is
separate from the consumer-kind type so the source-to-model crosswalk can be
checked for omissions and duplicate targets. Provision labels are locator
metadata; the enacted DVA and B1 reconciliations remain the legal sources.
-/

inductive DVASection1CaptureStatutoryUseSite
  | s4Application
  | s4SupportingAffidavit
  | s4OtherPrescribedInformation
  | s4AMonitoringApplication
  | s4AMonitoringNotice
  | s4AReturnOfServiceOnRespondent
  | s4AReturnOfServiceOnStationCommander
  | s4AOtherPrescribedInformation
  | s5InterimProtectionOrder
  | s5NoInterimOrderReturnOfService
  | s5AnticipatedReturnDateNotice
  | s5InterimOrderReturnOfService
  | s5ComplainantServiceReturn
  | s6FinalProtectionOrder
  | s6WarrantOfArrest
  | s6RespondentFinalOrderReturnOfService
  | s6ComplainantOrderAndWarrantReturnOfService
  deriving DecidableEq, Repr

def dvaSection1CaptureStatutoryUseSites :
    List DVASection1CaptureStatutoryUseSite :=
  [ .s4Application
  , .s4SupportingAffidavit
  , .s4OtherPrescribedInformation
  , .s4AMonitoringApplication
  , .s4AMonitoringNotice
  , .s4AReturnOfServiceOnRespondent
  , .s4AReturnOfServiceOnStationCommander
  , .s4AOtherPrescribedInformation
  , .s5InterimProtectionOrder
  , .s5NoInterimOrderReturnOfService
  , .s5AnticipatedReturnDateNotice
  , .s5InterimOrderReturnOfService
  , .s5ComplainantServiceReturn
  , .s6FinalProtectionOrder
  , .s6WarrantOfArrest
  , .s6RespondentFinalOrderReturnOfService
  , .s6ComplainantOrderAndWarrantReturnOfService ]

def dvaSection1CaptureUseSiteConsumerKind :
    DVASection1CaptureStatutoryUseSite → DVASection1CaptureConsumerKind
  | .s4Application => .section4Application
  | .s4SupportingAffidavit => .section4SupportingAffidavit
  | .s4OtherPrescribedInformation => .section4OtherPrescribedInformation
  | .s4AMonitoringApplication => .section4AMonitoringApplication
  | .s4AMonitoringNotice => .section4AMonitoringNotice
  | .s4AReturnOfServiceOnRespondent => .section4AReturnOfServiceOnRespondent
  | .s4AReturnOfServiceOnStationCommander => .section4AReturnOfServiceOnStationCommander
  | .s4AOtherPrescribedInformation => .section4AOtherPrescribedInformation
  | .s5InterimProtectionOrder => .section5InterimProtectionOrder
  | .s5NoInterimOrderReturnOfService => .section5NoInterimOrderReturnOfService
  | .s5AnticipatedReturnDateNotice => .section5AnticipatedReturnDateNotice
  | .s5InterimOrderReturnOfService => .section5InterimOrderReturnOfService
  | .s5ComplainantServiceReturn => .section5ComplainantServiceReturn
  | .s6FinalProtectionOrder => .section6FinalProtectionOrder
  | .s6WarrantOfArrest => .section6WarrantOfArrest
  | .s6RespondentFinalOrderReturnOfService => .section6RespondentFinalOrderReturnOfService
  | .s6ComplainantOrderAndWarrantReturnOfService =>
      .section6ComplainantOrderAndWarrantReturnOfService

def dvaSection1CaptureUseSiteProvision :
    DVASection1CaptureStatutoryUseSite → String
  | .s4Application => "DVA:s4(7)(a):application"
  | .s4SupportingAffidavit => "DVA:s4(7)(a):supporting-affidavit"
  | .s4OtherPrescribedInformation => "DVA:s4(7)(a):other-prescribed-information"
  | .s4AMonitoringApplication => "DVA:s4A(9)(b):application"
  | .s4AMonitoringNotice => "DVA:s4A(9)(b):monitoring-notice"
  | .s4AReturnOfServiceOnRespondent => "DVA:s4A(9)(b):respondent-return-of-service"
  | .s4AReturnOfServiceOnStationCommander =>
      "DVA:s4A(9)(b):station-commander-return-of-service"
  | .s4AOtherPrescribedInformation => "DVA:s4A(9)(b):other-prescribed-information"
  | .s5InterimProtectionOrder => "DVA:s5(3)(c)(ii):interim-order"
  | .s5NoInterimOrderReturnOfService => "DVA:s5(4)(c):no-interim-order-return"
  | .s5AnticipatedReturnDateNotice => "DVA:s5(5)(b):anticipated-return-date-notice"
  | .s5InterimOrderReturnOfService => "DVA:s5(7)(a):respondent-service-return"
  | .s5ComplainantServiceReturn => "DVA:s5(8)(a):complainant-service-return"
  | .s6FinalProtectionOrder => "DVA:s6(6)(b):final-protection-order"
  | .s6WarrantOfArrest => "DVA:s6(6)(b):warrant-of-arrest"
  | .s6RespondentFinalOrderReturnOfService =>
      "DVA:s6(6)(b):respondent-final-order-return"
  | .s6ComplainantOrderAndWarrantReturnOfService =>
      "DVA:s6(6)(b):complainant-order-and-warrant-return"

def dvaSection1CaptureStatutoryUseSiteIds : List String :=
  dvaSection1CaptureStatutoryUseSites.map dvaSection1CaptureUseSiteProvision

def dvaSection1CaptureStatutoryUseSiteConsumerKinds :
    List DVASection1CaptureConsumerKind :=
  dvaSection1CaptureStatutoryUseSites.map dvaSection1CaptureUseSiteConsumerKind

theorem dva_s1_capture_statutory_use_site_inventory_has_seventeen_entries :
    dvaSection1CaptureStatutoryUseSites.length = 17 := by decide

theorem dva_s1_capture_statutory_use_site_inventory_is_nodup :
    dvaSection1CaptureStatutoryUseSites.Nodup := by decide

theorem dva_s1_capture_statutory_use_site_consumer_map_is_exact :
    dvaSection1CaptureStatutoryUseSiteConsumerKinds =
      dvaSection1CaptureConsumerKinds := by decide

theorem dva_s1_capture_statutory_use_site_ids_are_nodup :
    dvaSection1CaptureStatutoryUseSiteIds.Nodup := by decide

theorem dva_s1_capture_statutory_use_site_is_in_inventory
    (site : DVASection1CaptureStatutoryUseSite) :
    site ∈ dvaSection1CaptureStatutoryUseSites := by
  cases site <;> decide

theorem dva_s1_capture_statutory_use_site_consumer_kinds_are_nodup :
    dvaSection1CaptureStatutoryUseSiteConsumerKinds.Nodup := by
  rw [dva_s1_capture_statutory_use_site_consumer_map_is_exact]
  exact dva_s1_capture_consumer_kinds_are_nodup

theorem dva_s1_capture_every_consumer_has_source_use_site
    (kind : DVASection1CaptureConsumerKind) :
    kind ∈ dvaSection1CaptureStatutoryUseSiteConsumerKinds := by
  rw [dva_s1_capture_statutory_use_site_consumer_map_is_exact]
  exact dva_s1_capture_consumer_kind_is_in_inventory kind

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
    (clerkQualified : Prop)
    (storedRepositoryIdentity : Nat) :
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
    (captureConsumerFixture .section4Application 100 1 10 True 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section4AMonitoringNotice 101 2 10 True 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section5InterimProtectionOrder 102 3 10 True 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section6FinalProtectionOrder 103 4 10 True 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    { (captureConsumerFixture .section5InterimProtectionOrder 104 5 10 True 10) with
      captureFacts := {
        (captureConsumerFixture .section5InterimProtectionOrder 104 5 10 True 10).captureFacts with
        documentIdentity := 999 } } := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    { (captureConsumerFixture .section5NoInterimOrderReturnOfService 105 6 10 True 10) with
      capturingClerkIdentity := 7 } := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section6WarrantOfArrest 106 8 10 False 10) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

example : ¬ DVASection1CaptureConsumerLinked
    (captureConsumerFixture .section4SupportingAffidavit 107 9 10 True 11) := by
  simp [DVASection1CaptureConsumerLinked,captureConsumerFixture,
    DVASection1ClerkOfCourtQualifies,DVASection1CaptureQualifies,
    DVASection1IntegratedElectronicRepositoryQualifies]

end DomesticViolenceAct
