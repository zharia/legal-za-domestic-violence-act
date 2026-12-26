import DomesticViolence.ElectronicCommunications
import DomesticViolence.RegulationSemantics

namespace DomesticViolenceAct

/-- Section 5B(2): service is not complete merely because a direction was
issued. The ordinary route requires actual prescribed service. The alternative
route requires the court's satisfaction that prescribed service cannot be
effected, an order specifying the alternative form, and actual completion of
that ordered service. -/
structure Section5BDirectionServiceCompletion where
  directionService : Section5BDirectionServiceFacts
  courtSatisfiedPrescribedServiceCannotBeEffected : Prop
  alternativeServiceEffected : Prop

def Section5BDirectionServed
    (f : Section5BDirectionServiceCompletion) : Prop :=
  Section5BDirectionServiceCompliant f.directionService ∧
    f.directionService.prescribedDirectionIssued ∧
    ((f.directionService.providerCanBeServedInPrescribedManner ∧
        f.directionService.servedInPrescribedManner) ∨
      (¬ f.directionService.providerCanBeServedInPrescribedManner ∧
        f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
        f.directionService.courtOrdersAlternativeService ∧
        f.directionService.alternativeServiceFormSpecifiedByCourt ∧
        f.alternativeServiceEffected))

/-- The response-period record is usable only when the service event that
starts the statutory clock is connected to a completed lawful service route.
The provider's extension/cancellation application must itself be made in the
prescribed manner by affidavit. -/
structure Section5BServiceLinkedResponse where
  serviceCompletion : Section5BDirectionServiceCompletion
  responseTiming : Section5BResponseTiming
  providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm : Prop

def Section5BServiceLinkedDefaultResponseCompliant
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    Section5BDefaultResponseInTime f.responseTiming

def Section5BServiceLinkedExtensionPermitted
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    f.responseTiming.extensionGranted ∧
    f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm ∧
    Section5BExtensionPermitted f.responseTiming

def Section5BServiceLinkedCancellationPermitted
    (f : Section5BServiceLinkedResponse) : Prop :=
  Section5BDirectionServed f.serviceCompletion ∧
    f.responseTiming.cancellationRequested ∧
    f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm ∧
    Section5BCancellationPermitted f.responseTiming

/-- Direct prescribed service starts the response clock once actually effected. -/
example :
    Section5BDirectionServed
      { directionService := {
          prescribedDirectionIssued := True
          providerCanBeServedInPrescribedManner := True
          servedInPrescribedManner := True
          courtOrdersAlternativeService := False
          alternativeServiceFormSpecifiedByCourt := False }
        courtSatisfiedPrescribedServiceCannotBeEffected := False
        alternativeServiceEffected := False } := by
  simp [Section5BDirectionServed, Section5BDirectionServiceCompliant]

/-- A direction that is issued but not actually served does not start the
response clock, even where prescribed service was available. -/
example :
    ¬ Section5BDirectionServed
      { directionService := {
          prescribedDirectionIssued := True
          providerCanBeServedInPrescribedManner := True
          servedInPrescribedManner := False
          courtOrdersAlternativeService := False
          alternativeServiceFormSpecifiedByCourt := False }
        courtSatisfiedPrescribedServiceCannotBeEffected := False
        alternativeServiceEffected := False } := by
  simp [Section5BDirectionServed, Section5BDirectionServiceCompliant]

/-- A merely issued but unserved direction cannot start the five-day clock. -/
example (f : Section5BServiceLinkedResponse)
    (hNoService : ¬ Section5BDirectionServed f.serviceCompletion) :
    ¬ Section5BServiceLinkedDefaultResponseCompliant f := by
  intro h
  exact hNoService h.1

/-- An alternative service route requires the court's inability-to-serve
satisfaction, specified form and actual service before the clock starts. -/
example (f : Section5BDirectionServiceCompletion)
    (h : Section5BDirectionServed f)
    (hNotPrescribed : ¬ f.directionService.servedInPrescribedManner) :
    f.courtSatisfiedPrescribedServiceCannotBeEffected ∧
      f.directionService.courtOrdersAlternativeService ∧
      f.directionService.alternativeServiceFormSpecifiedByCourt ∧
      f.alternativeServiceEffected := by
  rcases h with ⟨_, _, directOrAlternative⟩
  rcases directOrAlternative with direct | alternative
  · exact False.elim (hNotPrescribed direct.2)
  · exact ⟨alternative.2.1, alternative.2.2.1,
      alternative.2.2.2.1, alternative.2.2.2.2⟩

/-- The prescribed affidavit/manner gateway applies to both extension and
cancellation applications, not merely to the court's later decision. -/
example (f : Section5BServiceLinkedResponse)
    (hNoPrescribedApplication :
      ¬ f.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm) :
    ¬ Section5BServiceLinkedExtensionPermitted f ∧
      ¬ Section5BServiceLinkedCancellationPermitted f := by
  constructor
  · intro h
    exact hNoPrescribedApplication h.2.2.1
  · intro h
    exact hNoPrescribedApplication h.2.2.1

/-- Test fixture: a direction has been issued and actually served in the
prescribed manner. -/
def section5BDirectServiceFixture : Section5BDirectionServiceCompletion :=
  { directionService := {
      prescribedDirectionIssued := True
      providerCanBeServedInPrescribedManner := True
      servedInPrescribedManner := True
      courtOrdersAlternativeService := False
      alternativeServiceFormSpecifiedByCourt := False }
    courtSatisfiedPrescribedServiceCannotBeEffected := False
    alternativeServiceEffected := False }

/-- Test fixture for the s 5B(3)(a)-(b) clock and any extension. The elapsed
value is ordinary court days from the completed service event, not calendar
days. -/
def section5BResponseFixture
    (elapsed : Nat) (extensionGranted affidavit cannotProvide application : Prop) :
    Section5BServiceLinkedResponse :=
  { serviceCompletion := section5BDirectServiceFixture
    responseTiming := {
      ordinaryCourtDaysFromService := elapsed
      extensionGranted := extensionGranted
      furtherOrdinaryCourtDays := 5
      affidavitForExtensionOrCancellation := affidavit
      cannotProvideTimeously := cannotProvide
      cancellationRequested := False
      noServiceToComplainantOrRespondent := False
      informationNotInProviderRecords := False
      providerNotHostOrDiscloser := False }
    providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm := application }

/-- The s 5B(11)(a) failure route is available only after completed service,
non-furnishing, non-cancellation and expiry of the default period or a valid
court-granted extension. -/
structure Section5BFailureToFurnishAssessment where
  response : Section5BServiceLinkedResponse
  actor : Section17ECSPActor
  requiredInformationFurnishedWithinApplicablePeriod : Prop
  directionCancelledByCourt : Prop

/-- A refused or absent extension cannot activate the further-period
branch: the service-linked extension predicate requires the grant flag. -/
example (f : Section5BServiceLinkedResponse)
    (hNotGranted : ¬ f.responseTiming.extensionGranted) :
    ¬ Section5BServiceLinkedExtensionPermitted f := by
  intro h
  exact hNotGranted h.2.1

def Section5BFailureToFurnishInTime
    (f : Section5BFailureToFurnishAssessment) : Prop :=
  Section5BDirectionServed f.response.serviceCompletion ∧
    ¬ f.requiredInformationFurnishedWithinApplicablePeriod ∧
    ¬ f.directionCancelledByCourt ∧
    ((f.response.responseTiming.ordinaryCourtDaysFromService > 5 ∧
        ¬ Section5BServiceLinkedExtensionPermitted f.response) ∨
      (f.response.responseTiming.ordinaryCourtDaysFromService >
          5 + f.response.responseTiming.furtherOrdinaryCourtDays ∧
        Section5BServiceLinkedExtensionPermitted f.response))

/-- Once more than five ordinary court days have elapsed after completed
service, a non-response with no court cancellation is a failure where no
extension was granted. A refused application does not defer that threshold. -/
example (f : Section5BFailureToFurnishAssessment)
    (hServed : Section5BDirectionServed f.response.serviceCompletion)
    (hLate : 5 < f.response.responseTiming.ordinaryCourtDaysFromService)
    (hNotFurnished : ¬ f.requiredInformationFurnishedWithinApplicablePeriod)
    (hNotCancelled : ¬ f.directionCancelledByCourt)
    (hNoGrant : ¬ f.response.responseTiming.extensionGranted) :
    Section5BFailureToFurnishInTime f := by
  refine ⟨hServed, hNotFurnished, hNotCancelled, Or.inl ?_⟩
  refine ⟨hLate, ?_⟩
  intro hExtension
  exact hNoGrant hExtension.2.1

/-- Status of a calendar source schedule. Provisional schedules are useful
evidence of a proposed calendar but cannot by themselves support a final
ordinary-court-day count. -/
inductive Section5BCalendarScheduleStatus where
  | provisional
  | confirmed
  | superseded
  deriving DecidableEq, Repr

/-- Source record for the weekday anchor used to derive the service
date's weekday. Identity copies are retained in the calendar evidence. -/
structure Section5BWeekdayAnchorSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCalendar : Nat
  anchorDateSerial : Nat
  anchorDateSerialInCalendar : Nat
  anchorWeekday : Nat
  anchorWeekdayInCalendar : Nat

/-- Source record for the national public-holiday schedule applicable to a
calendar interval. The schedule's publisher, identity, coverage and date list
are copied into the calendar evidence. -/
structure Section5BPublicHolidayScheduleSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCalendar : Nat
  scheduleIdentity : Nat
  scheduleIdentityInCalendar : Nat
  publisherIdentity : Nat
  publisherIdentityInCalendar : Nat
  scheduleStatus : Section5BCalendarScheduleStatus
  scheduleStatusInCalendar : Section5BCalendarScheduleStatus
  supplementalProclamationIdentities : List Nat
  supplementalProclamationIdentitiesInCalendar : List Nat
  coverageStartSerial : Nat
  coverageStartSerialInCalendar : Nat
  coverageEndSerial : Nat
  coverageEndSerialInCalendar : Nat
  dateSerials : List Nat
  dateSerialsInCalendar : List Nat

/-- Source record for court-specific closure dates. A national public-holiday
schedule is not treated as a substitute for a particular court's closure
calendar. -/
structure Section5BCourtClosureScheduleSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCalendar : Nat
  scheduleIdentity : Nat
  scheduleIdentityInCalendar : Nat
  courtIdentity : Nat
  courtIdentityInCalendar : Nat
  scheduleStatus : Section5BCalendarScheduleStatus
  scheduleStatusInCalendar : Section5BCalendarScheduleStatus
  coverageStartSerial : Nat
  coverageStartSerialInCalendar : Nat
  coverageEndSerial : Nat
  coverageEndSerialInCalendar : Nat
  dateSerials : List Nat
  dateSerialsInCalendar : List Nat

/-- Calendar evidence for counting ordinary court days after actual service.
Weekday numbering is Monday=0 through Sunday=6. The weekday anchor,
public-holiday list and court-closure list are explicit evidence inputs; this
model does not assume that every court shares an identical closure calendar.
Their source-document, schedule, publisher/court, coverage and date-list
identities are recorded separately. -/
structure Section5BCourtDayCalendarEvidence where
  serviceDateSerial : Nat
  evaluationDateSerial : Nat
  weekdayOfServiceDate : Nat
  publicHolidayDateSerials : List Nat
  courtClosureDateSerials : List Nat
  weekdayAnchorSupported : Prop
  publicHolidayCalendarSupported : Prop
  courtClosureCalendarSupported : Prop
  weekdayAnchorSource : Option Section5BWeekdayAnchorSourceEvidence
  publicHolidaySource : Option Section5BPublicHolidayScheduleSourceEvidence
  courtClosureSource : Option Section5BCourtClosureScheduleSourceEvidence

def Section5BWeekdayAnchorSourceLinked
    (calendar : Section5BCourtDayCalendarEvidence) : Prop :=
  ∃ source,
    calendar.weekdayAnchorSource = some source ∧
    0 < source.sourceDocumentIdentity ∧
    source.sourceDocumentIdentity = source.sourceDocumentIdentityInCalendar ∧
    source.anchorDateSerial = source.anchorDateSerialInCalendar ∧
    source.anchorWeekday = source.anchorWeekdayInCalendar ∧
    source.anchorDateSerial ≤ calendar.serviceDateSerial ∧
    source.anchorWeekday < 7 ∧
    calendar.weekdayOfServiceDate =
      (source.anchorWeekday +
        (calendar.serviceDateSerial - source.anchorDateSerial)) % 7

def Section5BPublicHolidayScheduleSourceLinked
    (calendar : Section5BCourtDayCalendarEvidence) : Prop :=
  ∃ source,
    calendar.publicHolidaySource = some source ∧
    0 < source.sourceDocumentIdentity ∧
    0 < source.scheduleIdentity ∧
    0 < source.publisherIdentity ∧
    source.sourceDocumentIdentity = source.sourceDocumentIdentityInCalendar ∧
    source.scheduleIdentity = source.scheduleIdentityInCalendar ∧
    source.publisherIdentity = source.publisherIdentityInCalendar ∧
    source.scheduleStatus = .confirmed ∧
    source.scheduleStatus = source.scheduleStatusInCalendar ∧
    source.supplementalProclamationIdentities =
      source.supplementalProclamationIdentitiesInCalendar ∧
    source.coverageStartSerial = source.coverageStartSerialInCalendar ∧
    source.coverageEndSerial = source.coverageEndSerialInCalendar ∧
    source.dateSerials = source.dateSerialsInCalendar ∧
    source.dateSerials = calendar.publicHolidayDateSerials ∧
    source.coverageStartSerial ≤ calendar.serviceDateSerial ∧
    calendar.evaluationDateSerial ≤ source.coverageEndSerial

def Section5BCourtClosureScheduleSourceLinked
    (calendar : Section5BCourtDayCalendarEvidence) : Prop :=
  ∃ source,
    calendar.courtClosureSource = some source ∧
    0 < source.sourceDocumentIdentity ∧
    0 < source.scheduleIdentity ∧
    0 < source.courtIdentity ∧
    source.sourceDocumentIdentity = source.sourceDocumentIdentityInCalendar ∧
    source.scheduleIdentity = source.scheduleIdentityInCalendar ∧
    source.courtIdentity = source.courtIdentityInCalendar ∧
    source.scheduleStatus = .confirmed ∧
    source.scheduleStatus = source.scheduleStatusInCalendar ∧
    source.coverageStartSerial = source.coverageStartSerialInCalendar ∧
    source.coverageEndSerial = source.coverageEndSerialInCalendar ∧
    source.dateSerials = source.dateSerialsInCalendar ∧
    source.dateSerials = calendar.courtClosureDateSerials ∧
    source.coverageStartSerial ≤ calendar.serviceDateSerial ∧
    calendar.evaluationDateSerial ≤ source.coverageEndSerial

/-- All three calendar inputs must be linked to source records whose copied
identities, date lists and coverage periods agree with the calendar used for
the statutory count. This is provenance continuity, not source authenticity. -/
def Section5BCourtDayCalendarSourceLinked
    (calendar : Section5BCourtDayCalendarEvidence) : Prop :=
  Section5BWeekdayAnchorSourceLinked calendar ∧
  Section5BPublicHolidayScheduleSourceLinked calendar ∧
  Section5BCourtClosureScheduleSourceLinked calendar

/-- A date after service is an ordinary court day only if it is a weekday
and is absent from both the public-holiday and court-closure evidence lists. -/
def Section5BIsOrdinaryCourtDay
    (calendar : Section5BCourtDayCalendarEvidence)
    (dayOffset : Nat) : Bool :=
  let date := calendar.serviceDateSerial + dayOffset
  let weekday := (calendar.weekdayOfServiceDate + dayOffset) % 7
  decide (weekday < 5) &&
    !(calendar.publicHolidayDateSerials.contains date) &&
    !(calendar.courtClosureDateSerials.contains date)

/-- The elapsed count excludes the service date itself and includes each
subsequent date through the evaluation date. -/
def Section5BOrdinaryCourtDaysElapsed
    (calendar : Section5BCourtDayCalendarEvidence) : Nat :=
  (List.range (calendar.evaluationDateSerial - calendar.serviceDateSerial)).filter
    (fun offset => Section5BIsOrdinaryCourtDay calendar (offset + 1)) |>.length

def Section5BCourtDayCalendarEvidence.Valid
    (calendar : Section5BCourtDayCalendarEvidence) : Prop :=
  calendar.serviceDateSerial ≤ calendar.evaluationDateSerial ∧
    calendar.weekdayOfServiceDate < 7 ∧
    calendar.weekdayAnchorSupported ∧
    calendar.publicHolidayCalendarSupported ∧
    calendar.courtClosureCalendarSupported ∧
    Section5BCourtDayCalendarSourceLinked calendar

/-- Stronger failure assessment: the abstract elapsed-day field used by the
legacy clock is accepted only when it equals the count derived from explicit
calendar evidence, and the calendar is joined to the same direction/service
event. -/
structure Section5BCalendarVerifiedFailureAssessment where
  failure : Section5BFailureToFurnishAssessment
  calendar : Section5BCourtDayCalendarEvidence
  directionIdentity : Nat
  serviceDirectionIdentity : Nat
  serviceEventIdentity : Nat
  calendarServiceEventIdentity : Nat

def Section5BCalendarVerifiedFailureToFurnish
    (f : Section5BCalendarVerifiedFailureAssessment) : Prop :=
  Section5BFailureToFurnishInTime f.failure ∧
    f.calendar.Valid ∧
    f.failure.response.responseTiming.ordinaryCourtDaysFromService =
      Section5BOrdinaryCourtDaysElapsed f.calendar ∧
    f.directionIdentity = f.serviceDirectionIdentity ∧
    f.serviceEventIdentity = f.calendarServiceEventIdentity

/-- The s 5B(11)(a) offence projection requires the calendar-verified
response clock; the abstract scalar timing predicate alone is insufficient. -/
def section5BSection17OffenceFacts
    (f : Section5BCalendarVerifiedFailureAssessment) : Section17ECSPOffenceFacts :=
  { actor := f.failure.actor
    failure := .failureToProvideRequiredInformationInTime
    requiredInformationNotProvidedWithinFiveDaysOrExtension :=
      Section5BCalendarVerifiedFailureToFurnish f
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_failure_to_furnish_projects_to_section17
    (f : Section5BCalendarVerifiedFailureAssessment) :
    Section17ECSPOffenceCommitted
      (section5BSection17OffenceFacts f) ↔
        Section5BCalendarVerifiedFailureToFurnish f := by
  rfl

/-- Section 5B(11)(a) identity continuity: the provider served with the
direction is the provider whose response period is being assessed. The
offence actor must be that provider or an employee of that provider. -/
structure Section5BFailureToFurnishIdentityLink where
  failure : Section5BCalendarVerifiedFailureAssessment
  directionProviderIdentity : Nat
  servedProviderIdentity : Nat
  assessedProviderIdentity : Nat
  actorIdentity : Nat
  actorProviderIdentity : Nat
  actorIsEmployeeOfProvider : Prop

def Section5BFailureToFurnishIdentityLinked
    (link : Section5BFailureToFurnishIdentityLink) : Prop :=
  Section5BCalendarVerifiedFailureToFurnish link.failure ∧
    link.directionProviderIdentity = link.servedProviderIdentity ∧
    link.servedProviderIdentity = link.assessedProviderIdentity ∧
    link.actorProviderIdentity = link.assessedProviderIdentity ∧
    (match link.failure.failure.actor with
      | .serviceProvider => link.actorIdentity = link.assessedProviderIdentity
      | .employee => link.actorIsEmployeeOfProvider)

def section5BFailureToFurnishIdentitySection17OffenceFacts
    (link : Section5BFailureToFurnishIdentityLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.failure.failure.actor
    failure := .failureToProvideRequiredInformationInTime
    requiredInformationNotProvidedWithinFiveDaysOrExtension :=
      Section5BFailureToFurnishIdentityLinked link
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_failure_to_furnish_identity_projects_to_section17
    (link : Section5BFailureToFurnishIdentityLink) :
    Section17ECSPOffenceCommitted
      (section5BFailureToFurnishIdentitySection17OffenceFacts link) ↔
        Section5BFailureToFurnishIdentityLinked link := by
  rfl


/-- A reusable calendar fixture with a Monday service-date anchor and no
holidays or exceptional court closures. It computes the calendar span needed
to reach the requested number of ordinary court days. -/
def section5BCalendarFixture (ordinaryDays : Nat) :
    Section5BCourtDayCalendarEvidence :=
  { serviceDateSerial := 100
    evaluationDateSerial := 100 + ordinaryDays + 2 * (ordinaryDays / 5)
    weekdayOfServiceDate := 0
    publicHolidayDateSerials := []
    courtClosureDateSerials := []
    weekdayAnchorSupported := True
    publicHolidayCalendarSupported := True
    courtClosureCalendarSupported := True
    weekdayAnchorSource := some ({
      sourceDocumentIdentity := 8101
      sourceDocumentIdentityInCalendar := 8101
      anchorDateSerial := 100
      anchorDateSerialInCalendar := 100
      anchorWeekday := 0
      anchorWeekdayInCalendar := 0 } : Section5BWeekdayAnchorSourceEvidence)
    publicHolidaySource := some {
      sourceDocumentIdentity := 8201
      sourceDocumentIdentityInCalendar := 8201
      scheduleIdentity := 8202
      scheduleIdentityInCalendar := 8202
      publisherIdentity := 8203
      publisherIdentityInCalendar := 8203
      scheduleStatus := .confirmed
      scheduleStatusInCalendar := .confirmed
      supplementalProclamationIdentities := []
      supplementalProclamationIdentitiesInCalendar := []
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 100 + ordinaryDays + 2 * (ordinaryDays / 5)
      coverageEndSerialInCalendar := 100 + ordinaryDays + 2 * (ordinaryDays / 5)
      dateSerials := []
      dateSerialsInCalendar := [] }
    courtClosureSource := some ({
      sourceDocumentIdentity := 8301
      sourceDocumentIdentityInCalendar := 8301
      scheduleIdentity := 8302
      scheduleIdentityInCalendar := 8302
      courtIdentity := 8303
      courtIdentityInCalendar := 8303
      scheduleStatus := .confirmed
      scheduleStatusInCalendar := .confirmed
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 100 + ordinaryDays + 2 * (ordinaryDays / 5)
      coverageEndSerialInCalendar := 100 + ordinaryDays + 2 * (ordinaryDays / 5)
      dateSerials := []
      dateSerialsInCalendar := [] } : Section5BCourtClosureScheduleSourceEvidence) }

theorem section5BCalendarFixture_valid (ordinaryDays : Nat) :
    (section5BCalendarFixture ordinaryDays).Valid := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked, section5BCalendarFixture]
  exact Nat.le_trans
    (Nat.le_add_right 100 ordinaryDays)
    (Nat.le_add_right (100 + ordinaryDays) (2 * (ordinaryDays / 5)))

example : Section5BCourtDayCalendarSourceLinked
    (section5BCalendarFixture 5) := by
  simp [Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- A calendar with no identified public-holiday source is not authoritative
calendar evidence, even if its date arithmetic is otherwise well-formed. -/
example : ¬ ({ section5BCalendarFixture 5 with
    publicHolidaySource := none }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- A copied public-holiday list that differs from its source schedule is
rejected rather than treated as a verified calendar. -/
example : ¬ ({ section5BCalendarFixture 5 with
    publicHolidayDateSerials := [101] }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- A provisional national holiday schedule is not sufficient for a
final court-day count. -/
example : ¬ ({ section5BCalendarFixture 5 with
    publicHolidaySource := some ({
      sourceDocumentIdentity := 8201
      sourceDocumentIdentityInCalendar := 8201
      scheduleIdentity := 8202
      scheduleIdentityInCalendar := 8202
      publisherIdentity := 8203
      publisherIdentityInCalendar := 8203
      scheduleStatus := .provisional
      scheduleStatusInCalendar := .provisional
      supplementalProclamationIdentities := []
      supplementalProclamationIdentitiesInCalendar := []
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 107
      coverageEndSerialInCalendar := 107
      dateSerials := []
      dateSerialsInCalendar := [] } : Section5BPublicHolidayScheduleSourceEvidence) }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- Additional section 2A public-holiday proclamations must be preserved in
the calendar source record; an omitted proclamation identity breaks the join. -/
example : ¬ ({ section5BCalendarFixture 5 with
    publicHolidaySource := some ({
      sourceDocumentIdentity := 8201
      sourceDocumentIdentityInCalendar := 8201
      scheduleIdentity := 8202
      scheduleIdentityInCalendar := 8202
      publisherIdentity := 8203
      publisherIdentityInCalendar := 8203
      scheduleStatus := .confirmed
      scheduleStatusInCalendar := .confirmed
      supplementalProclamationIdentities := [9999]
      supplementalProclamationIdentitiesInCalendar := []
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 107
      coverageEndSerialInCalendar := 107
      dateSerials := []
      dateSerialsInCalendar := [] } : Section5BPublicHolidayScheduleSourceEvidence) }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- A provisional court-recess schedule is not treated as a confirmed
court-closure source for a final statutory deadline calculation. -/
example : ¬ ({ section5BCalendarFixture 5 with
    courtClosureSource := some ({
      sourceDocumentIdentity := 8301
      sourceDocumentIdentityInCalendar := 8301
      scheduleIdentity := 8302
      scheduleIdentityInCalendar := 8302
      courtIdentity := 8303
      courtIdentityInCalendar := 8303
      scheduleStatus := .provisional
      scheduleStatusInCalendar := .provisional
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 107
      coverageEndSerialInCalendar := 107
      dateSerials := []
      dateSerialsInCalendar := [] } : Section5BCourtClosureScheduleSourceEvidence) }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- A court-closure schedule must identify the court whose closure days it
supplies; a substituted court identity breaks the source join. -/
example : ¬ ({ section5BCalendarFixture 5 with
    courtClosureSource := some ({
      sourceDocumentIdentity := 8301
      sourceDocumentIdentityInCalendar := 8301
      scheduleIdentity := 8302
      scheduleIdentityInCalendar := 8302
      courtIdentity := 8303
      courtIdentityInCalendar := 999
      scheduleStatus := .confirmed
      scheduleStatusInCalendar := .confirmed
      coverageStartSerial := 100
      coverageStartSerialInCalendar := 100
      coverageEndSerial := 107
      coverageEndSerialInCalendar := 107
      dateSerials := []
      dateSerialsInCalendar := [] } : Section5BCourtClosureScheduleSourceEvidence) }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

/-- The weekday anchor's date and weekday must be copied consistently; a
different weekday anchor cannot silently alter the court-day count. -/
example : ¬ ({ section5BCalendarFixture 5 with
    weekdayAnchorSource := some ({
      sourceDocumentIdentity := 8101
      sourceDocumentIdentityInCalendar := 8101
      anchorDateSerial := 100
      anchorDateSerialInCalendar := 100
      anchorWeekday := 0
      anchorWeekdayInCalendar := 1 } : Section5BWeekdayAnchorSourceEvidence) }.Valid) := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BCalendarFixture]

example : Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 5) = 5 := by
  decide

example : Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 6) = 6 := by
  decide

example : Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 10) = 10 := by
  decide

example : Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 11) = 11 := by
  decide

example : ¬ Section5BIsOrdinaryCourtDay (section5BCalendarFixture 5) 5 := by
  decide

example : ¬ Section5BIsOrdinaryCourtDay (section5BCalendarFixture 5) 6 := by
  decide

/-- A public holiday inside the interval is excluded from the ordinary
court-day count. -/
example :
    Section5BOrdinaryCourtDaysElapsed
      { section5BCalendarFixture 5 with
        publicHolidayDateSerials := [101] } = 4 := by
  decide

/-- A court-specific closure is independently excluded from the count. -/
example :
    Section5BOrdinaryCourtDaysElapsed
      { section5BCalendarFixture 5 with
        courtClosureDateSerials := [101] } = 4 := by
  decide

/-- A calendar without a supported weekday anchor is not valid evidence. -/
def section5BUnsupportedCalendarFixture : Section5BCourtDayCalendarEvidence :=
  { section5BCalendarFixture 7 with weekdayAnchorSupported := False }

example : ¬ section5BUnsupportedCalendarFixture.Valid := by
  simp [Section5BCourtDayCalendarEvidence.Valid,
    Section5BCourtDayCalendarSourceLinked,
    Section5BWeekdayAnchorSourceLinked,
    Section5BPublicHolidayScheduleSourceLinked,
    Section5BCourtClosureScheduleSourceLinked,
    section5BUnsupportedCalendarFixture, section5BCalendarFixture]

def section5BCalendarVerifiedFailureFixture (ordinaryDays : Nat) :
    Section5BCalendarVerifiedFailureAssessment :=
  { failure := {
      response := section5BResponseFixture ordinaryDays False False False False
      actor := .serviceProvider
      requiredInformationFurnishedWithinApplicablePeriod := False
      directionCancelledByCourt := False }
    calendar := section5BCalendarFixture ordinaryDays
    directionIdentity := 700
    serviceDirectionIdentity := 700
    serviceEventIdentity := 800
    calendarServiceEventIdentity := 800 }

theorem section5b_calendar_six_day_failure_accepted :
    Section5BCalendarVerifiedFailureToFurnish
      (section5BCalendarVerifiedFailureFixture 6) := by
  have hCount :
      Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 6) = 6 := by
    decide
  have hValid := section5BCalendarFixture_valid 6
  simp [Section5BCalendarVerifiedFailureToFurnish,
    section5BCalendarVerifiedFailureFixture, Section5BFailureToFurnishInTime,
    section5BResponseFixture, section5BDirectServiceFixture,
    Section5BDirectionServed, Section5BDirectionServiceCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted,
    hCount, hValid]

example : Section17ECSPOffenceCommitted
    (section5BSection17OffenceFacts
      (section5BCalendarVerifiedFailureFixture 6)) := by
  exact (section5b_failure_to_furnish_projects_to_section17
    (section5BCalendarVerifiedFailureFixture 6)).2
      section5b_calendar_six_day_failure_accepted

example :
    ¬ Section5BCalendarVerifiedFailureToFurnish
      { section5BCalendarVerifiedFailureFixture 6 with
        serviceDirectionIdentity := 701 } := by
  have hCount :
      Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 6) = 6 := by
    decide
  have hValid := section5BCalendarFixture_valid 6
  simp [Section5BCalendarVerifiedFailureToFurnish,
    section5BCalendarVerifiedFailureFixture, Section5BFailureToFurnishInTime,
    section5BResponseFixture, section5BDirectServiceFixture,
    Section5BDirectionServed, Section5BDirectionServiceCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted,
    hCount, hValid]

example :
    ¬ Section5BCalendarVerifiedFailureToFurnish
      (section5BCalendarVerifiedFailureFixture 5) := by
  have hCount :
      Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 5) = 5 := by
    decide
  have hValid := section5BCalendarFixture_valid 5
  simp [Section5BCalendarVerifiedFailureToFurnish,
    section5BCalendarVerifiedFailureFixture, Section5BFailureToFurnishInTime,
    section5BResponseFixture, section5BDirectServiceFixture,
    Section5BDirectionServed, Section5BDirectionServiceCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted,
    hCount, hValid]

example :
    ¬ Section5BCalendarVerifiedFailureToFurnish
      { section5BCalendarVerifiedFailureFixture 6 with
        calendarServiceEventIdentity := 801 } := by
  have hCount :
      Section5BOrdinaryCourtDaysElapsed (section5BCalendarFixture 6) = 6 := by
    decide
  have hValid := section5BCalendarFixture_valid 6
  simp [Section5BCalendarVerifiedFailureToFurnish,
    section5BCalendarVerifiedFailureFixture, Section5BFailureToFurnishInTime,
    section5BResponseFixture, section5BDirectServiceFixture,
    Section5BDirectionServed, Section5BDirectionServiceCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted,
    hCount, hValid]

/-- Five ordinary court days from completed service is not yet a failure. -/
example :
    ¬ Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 5 False False False False
        actor := .serviceProvider
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- Six ordinary court days without a valid extension and without furnishing
the required information crosses the s 5B(11)(a) time boundary. -/
example :
    Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 6 False False False False
        actor := .employee
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- A valid further five-day extension preserves the response window through
ordinary court day ten. -/
example :
    ¬ Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 10 True True True True
        actor := .serviceProvider
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- Failure to furnish after the valid extended period satisfies the
s 5B(11)(a) timing branch. -/
example :
    Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 11 True True True True
        actor := .employee
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- A nominal extension without the statutory affidavit/grounds and
prescribed-form application does not postpone the five-day boundary. -/
example :
    Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 6 True False False False
        actor := .serviceProvider
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- No s 5B(11)(a) failure is inferred where the direction was cancelled by
the court, even after the former response period has elapsed. -/
example :
    ¬ Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 20 False False False False
        actor := .serviceProvider
        requiredInformationFurnishedWithinApplicablePeriod := False
        directionCancelledByCourt := True } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]

/-- No s 5B(11)(a) failure is inferred where the required information was
furnished, regardless of elapsed time. -/
example :
    ¬ Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 20 False False False False
        actor := .employee
        requiredInformationFurnishedWithinApplicablePeriod := True
        directionCancelledByCourt := False } := by
  simp [Section5BFailureToFurnishInTime, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant, Section5BServiceLinkedExtensionPermitted,
    Section5BExtensionPermitted]


/-- Section 5B(4): after a provider application is received, the court must
communicate its decision in both the prescribed form and prescribed manner. -/
example (f : Section5BProviderApplicationDecision)
    (h : Section5BProviderApplicationDecisionCompliant f)
    (received : f.providerApplicationReceived) :
    f.providerInformedOfOutcomeInPrescribedForm ∧
      f.providerInformedOfOutcomeInPrescribedManner := by
  rcases h received with ⟨_, _, form, manner, _⟩
  exact ⟨form, manner⟩

/-- Section 5B(4): a prescribed-form outcome notice does not satisfy the
separate prescribed-manner requirement. -/
example (f : Section5BProviderApplicationDecision)
    (received : f.providerApplicationReceived)
    (missingManner : ¬ f.providerInformedOfOutcomeInPrescribedManner) :
    ¬ Section5BProviderApplicationDecisionCompliant f := by
  intro h
  rcases h received with ⟨_, _, _, manner, _⟩
  exact missingManner manner


/-- Section 5B(2)-(3): the five-ordinary-court-day clock is tied to
service on the same provider that the court directed to furnish information.
A service event on another provider cannot start this provider's clock. -/
structure Section5BServiceProviderIdentityLink where
  serviceCompletion : Section5BDirectionServiceCompletion
  directionTargetProviderIdentity : Nat
  servedProviderIdentity : Nat

def Section5BServiceProviderIdentityLinked
    (link : Section5BServiceProviderIdentityLink) : Prop :=
  Section5BDirectionServed link.serviceCompletion ∧
    link.directionTargetProviderIdentity = link.servedProviderIdentity

theorem section5b_response_clock_requires_service_on_directed_provider
    (link : Section5BServiceProviderIdentityLink)
    (h : Section5BServiceProviderIdentityLinked link) :
    link.directionTargetProviderIdentity = link.servedProviderIdentity :=
  h.2


/-- Combined section 5B(1)-(3) chain: the provider believed capable,
the provider named in the direction, and the provider actually served are
one and the same. The separate s 5B(6) hosting/disclosure provider is not
forced to be identical; the Act permits that role to be distinct. -/
structure Section5BDirectionAndServiceProviderIdentityChain where
  directionLink : Section5BDirectionProviderIdentityLink
  serviceLink : Section5BServiceProviderIdentityLink

def Section5BDirectionAndServiceProviderIdentityChainLinked
    (link : Section5BDirectionAndServiceProviderIdentityChain) : Prop :=
  Section5BDirectionProviderIdentityLinked link.directionLink ∧
    Section5BServiceProviderIdentityLinked link.serviceLink ∧
    link.directionLink.directionTargetProviderIdentity =
      link.serviceLink.directionTargetProviderIdentity

theorem section5b_direction_and_service_share_provider
    (link : Section5BDirectionAndServiceProviderIdentityChain)
    (h : Section5BDirectionAndServiceProviderIdentityChainLinked link) :
    link.directionLink.directionTargetProviderIdentity =
      link.serviceLink.servedProviderIdentity := by
  rw [h.2.2]
  exact h.2.1.2


/-! ## Section 5B(3)-(4): same-direction provider application/decision lifecycle -/

/-- The two application kinds are kept distinct: an extension request and a
request to cancel the direction are not interchangeable. -/
inductive Section5BProviderApplicationKind
  | extension
  | cancellation
  deriving DecidableEq, Repr

/-- Section 5B(4) outcomes are typed against the application kind. -/
inductive Section5BProviderApplicationOutcome
  | extensionGranted
  | extensionRefused
  | directionCancelled
  | cancellationRefused
  deriving DecidableEq, Repr

/-- Correlate the provider application and the court's subsection (4)
decision with the exact direction and completed service event. The explicit
identities are correlation tokens, not proof of real-world authenticity. -/
structure Section5BProviderApplicationDecisionIdentityLink where
  response : Section5BServiceLinkedResponse
  decision : Section5BProviderApplicationDecision
  applicationKind : Section5BProviderApplicationKind
  outcome : Section5BProviderApplicationOutcome
  directionIdentity : Nat
  serviceDirectionIdentity : Nat
  applicationDirectionIdentity : Nat
  decisionDirectionIdentity : Nat
  providerIdentity : Nat
  directedProviderIdentity : Nat
  servedProviderIdentity : Nat
  applicationProviderIdentity : Nat
  decisionProviderIdentity : Nat
  applicationIdentity : Nat
  decisionApplicationIdentity : Nat
  serviceEventIdentity : Nat
  serviceEventIdentityInApplication : Nat
  serviceEventIdentityInDecision : Nat
  applicationAffidavitIdentity : Nat
  applicationAffidavitIdentityInApplication : Nat
  applicationAffidavitIdentityInCourtRecord : Nat
  applicationAffidavitDeponentIdentity : Nat
  applicationAffidavitDeponentIdentityInApplication : Nat
  applicationAffidavitDeponentIdentityInCourtRecord : Nat
  extensionApplicationMade : Prop
  cancellationApplicationMade : Prop

/-- A valid subsection (4) lifecycle preserves direction, service, provider
and application identity. The outcome constructor must match the application
kind. A granted extension or allowed cancellation must also satisfy the
existing service-linked substantive gate; a refusal remains representable. -/
def Section5BProviderApplicationDecisionIdentityLinked
    (link : Section5BProviderApplicationDecisionIdentityLink) : Prop :=
  Section5BDirectionServed link.response.serviceCompletion ∧
    link.response.providerApplicationMadeInPrescribedMannerByAffidavitInPrescribedForm ∧
    link.decision.providerApplicationReceived ∧
    Section5BProviderApplicationDecisionCompliant link.decision ∧
    link.directionIdentity = link.serviceDirectionIdentity ∧
    link.directionIdentity = link.applicationDirectionIdentity ∧
    link.directionIdentity = link.decisionDirectionIdentity ∧
    link.providerIdentity = link.directedProviderIdentity ∧
    link.providerIdentity = link.servedProviderIdentity ∧
    link.providerIdentity = link.applicationProviderIdentity ∧
    link.providerIdentity = link.decisionProviderIdentity ∧
    link.applicationIdentity = link.decisionApplicationIdentity ∧
    link.serviceEventIdentity = link.serviceEventIdentityInApplication ∧
    link.serviceEventIdentity = link.serviceEventIdentityInDecision ∧
    link.applicationAffidavitIdentity =
      link.applicationAffidavitIdentityInApplication ∧
    link.applicationAffidavitIdentity =
      link.applicationAffidavitIdentityInCourtRecord ∧
    link.applicationAffidavitDeponentIdentity =
      link.applicationAffidavitDeponentIdentityInApplication ∧
    link.applicationAffidavitDeponentIdentity =
      link.applicationAffidavitDeponentIdentityInCourtRecord ∧
    match link.applicationKind, link.outcome with
    | .extension, .extensionGranted =>
        link.extensionApplicationMade ∧
          link.response.responseTiming.extensionGranted ∧
          Section5BServiceLinkedExtensionPermitted link.response
    | .extension, .extensionRefused =>
        link.extensionApplicationMade ∧
          ¬ link.response.responseTiming.extensionGranted
    | .cancellation, .directionCancelled =>
        link.cancellationApplicationMade ∧
          link.response.responseTiming.cancellationRequested ∧
          Section5BServiceLinkedCancellationPermitted link.response
    | .cancellation, .cancellationRefused =>
        link.cancellationApplicationMade ∧
          link.response.responseTiming.cancellationRequested
    | _, _ => False

theorem section5b_provider_decision_requires_same_direction
    (link : Section5BProviderApplicationDecisionIdentityLink)
    (h : Section5BProviderApplicationDecisionIdentityLinked link) :
    link.directionIdentity = link.applicationDirectionIdentity ∧
      link.directionIdentity = link.decisionDirectionIdentity := by
  simp only [Section5BProviderApplicationDecisionIdentityLinked] at h
  rcases h with ⟨_, _, _, _, _, sameApplicationDirection,
    sameDecisionDirection, _, _, _, _, _, _⟩
  exact ⟨sameApplicationDirection, sameDecisionDirection⟩

theorem section5b_provider_decision_requires_same_application
    (link : Section5BProviderApplicationDecisionIdentityLink)
    (h : Section5BProviderApplicationDecisionIdentityLinked link) :
    link.applicationIdentity = link.decisionApplicationIdentity :=
  by
    simp only [Section5BProviderApplicationDecisionIdentityLinked] at h
    rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, sameApplication, _⟩
    exact sameApplication

/-- A positive extension application/decision fixture. -/
def section5BExtensionDecisionFixture :
    Section5BProviderApplicationDecisionIdentityLink where
  response := section5BResponseFixture 6 True True True True
  decision := {
    providerApplicationReceived := True
    courtConsidersApplication := True
    courtRequestsAdditionalAffidavitEvidence := False
    additionalEvidenceReceived := False
    additionalEvidenceFormsPartOfRecord := False
    courtDecidesApplication := True
    providerInformedOfOutcomeInPrescribedForm := True
    providerInformedOfOutcomeInPrescribedManner := True }
  applicationKind := .extension
  outcome := .extensionGranted
  directionIdentity := 100
  serviceDirectionIdentity := 100
  applicationDirectionIdentity := 100
  decisionDirectionIdentity := 100
  providerIdentity := 20
  directedProviderIdentity := 20
  servedProviderIdentity := 20
  applicationProviderIdentity := 20
  decisionProviderIdentity := 20
  applicationIdentity := 300
  decisionApplicationIdentity := 300
  serviceEventIdentity := 8001
  serviceEventIdentityInApplication := 8001
  serviceEventIdentityInDecision := 8001
  applicationAffidavitIdentity := 7002
  applicationAffidavitIdentityInApplication := 7002
  applicationAffidavitIdentityInCourtRecord := 7002
  applicationAffidavitDeponentIdentity := 502
  applicationAffidavitDeponentIdentityInApplication := 502
  applicationAffidavitDeponentIdentityInCourtRecord := 502
  extensionApplicationMade := True
  cancellationApplicationMade := False

example : Section5BProviderApplicationDecisionIdentityLinked
    section5BExtensionDecisionFixture := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]

example : ¬ Section5BProviderApplicationDecisionIdentityLinked
    { section5BExtensionDecisionFixture with
      applicationDirectionIdentity := 101 } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]

example : ¬ Section5BProviderApplicationDecisionIdentityLinked
    { section5BExtensionDecisionFixture with
      decisionApplicationIdentity := 301 } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]

example : ¬ Section5BProviderApplicationDecisionIdentityLinked
    { section5BExtensionDecisionFixture with
      servedProviderIdentity := 21 } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]

/-- An extension outcome cannot be used to label a cancellation application. -/
example : ¬ Section5BProviderApplicationDecisionIdentityLinked
    { section5BExtensionDecisionFixture with
      applicationKind := .cancellation
      outcome := .extensionGranted } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]


/-- Cancellation application fixture: the same directed and served provider
seeks cancellation on a statutory ground. -/
def section5BCancellationDecisionFixture :
    Section5BProviderApplicationDecisionIdentityLink where
  response := {
    section5BResponseFixture 1 False True False True with
    responseTiming := {
      (section5BResponseFixture 1 False True False True).responseTiming with
      cancellationRequested := True
      noServiceToComplainantOrRespondent := True } }
  decision := {
    providerApplicationReceived := True
    courtConsidersApplication := True
    courtRequestsAdditionalAffidavitEvidence := False
    additionalEvidenceReceived := False
    additionalEvidenceFormsPartOfRecord := False
    courtDecidesApplication := True
    providerInformedOfOutcomeInPrescribedForm := True
    providerInformedOfOutcomeInPrescribedManner := True }
  applicationKind := .cancellation
  outcome := .directionCancelled
  directionIdentity := 101
  serviceDirectionIdentity := 101
  applicationDirectionIdentity := 101
  decisionDirectionIdentity := 101
  providerIdentity := 21
  directedProviderIdentity := 21
  servedProviderIdentity := 21
  applicationProviderIdentity := 21
  decisionProviderIdentity := 21
  applicationIdentity := 301
  decisionApplicationIdentity := 301
  serviceEventIdentity := 8002
  serviceEventIdentityInApplication := 8002
  serviceEventIdentityInDecision := 8002
  applicationAffidavitIdentity := 7005
  applicationAffidavitIdentityInApplication := 7005
  applicationAffidavitIdentityInCourtRecord := 7005
  applicationAffidavitDeponentIdentity := 502
  applicationAffidavitDeponentIdentityInApplication := 502
  applicationAffidavitDeponentIdentityInCourtRecord := 502
  extensionApplicationMade := False
  cancellationApplicationMade := True

example : Section5BProviderApplicationDecisionIdentityLinked
    section5BCancellationDecisionFixture := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BCancellationDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedCancellationPermitted, Section5BCancellationPermitted]

/-- A cancellation refusal is a distinct typed outcome and remains
representable without pretending that the direction was cancelled. -/
example : Section5BProviderApplicationDecisionIdentityLinked
    { section5BCancellationDecisionFixture with
      outcome := .cancellationRefused } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BCancellationDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedCancellationPermitted, Section5BCancellationPermitted]

/-- A subsection (4) outcome cannot be accepted if the court decision was
not communicated in the prescribed manner. -/
example : ¬ Section5BProviderApplicationDecisionIdentityLinked
    { section5BExtensionDecisionFixture with
      decision := {
        section5BExtensionDecisionFixture.decision with
        providerInformedOfOutcomeInPrescribedManner := False } } := by
  simp [Section5BProviderApplicationDecisionIdentityLinked,
    section5BExtensionDecisionFixture, section5BResponseFixture,
    section5BDirectServiceFixture, Section5BDirectionServed,
    Section5BDirectionServiceCompliant,
    Section5BProviderApplicationDecisionCompliant,
    Section5BServiceLinkedExtensionPermitted, Section5BExtensionPermitted]


/-! ## Section 5B(7)-(8): notification and provider-list identity continuity -/

/-- The provider's source record for information furnished to the
court under the direction. It distinguishes the court-furnishing event from
the later respondent-notification attempt. -/
structure Section5BInformationFurnishingRecord where
  furnishingRecordIdentity : Nat
  providerIdentity : Nat
  directionIdentity : Nat
  informationItemIdentity : Nat
  courtRecordIdentity : Nat
  furnishedAtHour : Nat
  furnishingRecorded : Prop

/-- A provider-side source record for an electronic notification attempt.
It records the message artifact, content, sending provider, destination,
destination owner, information item and transmission time. It does not
assert successful delivery, opening or reading by the respondent. -/
structure Section5BProviderTransmissionRecord where
  transmissionRecordIdentity : Nat
  messageArtifactIdentity : Nat
  messageContentIdentity : Nat
  providerIdentity : Nat
  destinationIdentity : Nat
  destinationOwnerIdentity : Nat
  informationItemIdentity : Nat
  directionIdentity : Nat
  transmittedAtHour : Nat
  transmissionAttemptRecorded : Prop

/-- The respondent notice must concern the same information item furnished
by the provider, and must be sent by that provider to the respondent
identified by the statutory notice route. Message and transmission-record
identities are separate from the legal notification facts. -/
structure Section5BRespondentNotificationIdentityLink where
  notification : Section5BRespondentNotification
  furnishingProviderIdentity : Nat
  notifyingProviderIdentity : Nat
  intendedRespondentIdentity : Nat
  notifiedRespondentIdentity : Nat
  furnishedInformationIdentity : Nat
  notifiedInformationIdentity : Nat
  directionIdentity : Nat
  intendedRespondentDestinationIdentity : Nat
  notifiedRespondentDestinationIdentity : Nat
  intendedRespondentDestinationIdentityInCourtRecord : Nat
  notifiedRespondentDestinationIdentityInCourtRecord : Nat
  notificationMessageIdentity : Nat
  notificationMessageIdentityInCourtRecord : Nat
  notificationMessageContentIdentity : Nat
  notificationMessageContentIdentityInCourtRecord : Nat
  providerTransmissionRecordIdentityInCourtRecord : Option Nat
  providerTransmissionRecord : Option Section5BProviderTransmissionRecord

def Section5BRespondentNotificationIdentityLinked
    (link : Section5BRespondentNotificationIdentityLink) : Prop :=
  Section5BRespondentNotificationCompliant link.notification ∧
    link.furnishingProviderIdentity = link.notifyingProviderIdentity ∧
    link.intendedRespondentIdentity = link.notifiedRespondentIdentity ∧
    link.furnishedInformationIdentity = link.notifiedInformationIdentity ∧
    link.intendedRespondentDestinationIdentity =
      link.notifiedRespondentDestinationIdentity ∧
    link.intendedRespondentDestinationIdentity =
      link.intendedRespondentDestinationIdentityInCourtRecord ∧
    link.notifiedRespondentDestinationIdentity =
      link.notifiedRespondentDestinationIdentityInCourtRecord ∧
    link.notificationMessageIdentity = link.notificationMessageIdentityInCourtRecord ∧
    link.notificationMessageContentIdentity =
      link.notificationMessageContentIdentityInCourtRecord

/-- Documentary provenance for the electronic message: the provider-side
transmission record must identify the same message artifact and content,
actual sending provider, destination and destination owner, information item
and transmission time as the notification record and court-file copies.
This is a record-continuity predicate, not a delivery/read receipt. -/
def Section5BRespondentNotificationProvenanceLinked
    (link : Section5BRespondentNotificationIdentityLink) : Prop :=
  link.notification.electronicCommunicationUsed ∧
  link.notificationMessageIdentity =
    link.notificationMessageIdentityInCourtRecord ∧
  link.notificationMessageContentIdentity =
    link.notificationMessageContentIdentityInCourtRecord ∧
  link.notifiedRespondentDestinationIdentity =
    link.notifiedRespondentDestinationIdentityInCourtRecord ∧
  (∃ record,
    link.providerTransmissionRecord = some record ∧
    link.providerTransmissionRecordIdentityInCourtRecord =
      some record.transmissionRecordIdentity ∧
    record.transmissionAttemptRecorded ∧
    record.providerIdentity = link.notifyingProviderIdentity ∧
    record.messageArtifactIdentity = link.notificationMessageIdentity ∧
    record.messageContentIdentity = link.notificationMessageContentIdentity ∧
    record.destinationIdentity = link.notifiedRespondentDestinationIdentity ∧
    record.destinationOwnerIdentity = link.notifiedRespondentIdentity ∧
    record.informationItemIdentity = link.notifiedInformationIdentity ∧
    record.directionIdentity = link.directionIdentity ∧
    record.transmittedAtHour = link.notification.respondentNotifiedAtHour)

theorem section5b_notification_preserves_provider_respondent_and_information
    (link : Section5BRespondentNotificationIdentityLink)
    (h : Section5BRespondentNotificationIdentityLinked link) :
    link.furnishingProviderIdentity = link.notifyingProviderIdentity ∧
      link.intendedRespondentIdentity = link.notifiedRespondentIdentity ∧
      link.furnishedInformationIdentity = link.notifiedInformationIdentity ∧
      link.intendedRespondentDestinationIdentity =
        link.notifiedRespondentDestinationIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩

/-- Section 5B(8): the maintained list entry and the provider's update
notice must concern the same provider. This identity link does not model an
administrative system or infer that the list was in fact distributed. -/
structure Section5BProviderListIdentityLink where
  facts : Section5BProviderListFacts
  providerIdentity : Nat
  listEntryProviderIdentity : Nat
  changeNotifierProviderIdentity : Nat

def Section5BProviderListIdentityLinked
    (link : Section5BProviderListIdentityLink) : Prop :=
  Section5BProviderListCompliant link.facts ∧
    link.providerIdentity = link.listEntryProviderIdentity ∧
    link.providerIdentity = link.changeNotifierProviderIdentity

theorem section5b_provider_list_update_is_attributed_to_listed_provider
    (link : Section5BProviderListIdentityLink)
    (h : Section5BProviderListIdentityLinked link) :
    link.providerIdentity = link.listEntryProviderIdentity ∧
      link.providerIdentity = link.changeNotifierProviderIdentity :=
  h.2

/-! ## Section 5B(11)(b)-(d): explicit offence-route projections to s 17(3) -/

/-- Section 5B(11)(b) applies only to an affidavit referred to in one
of four identified statutory provisions. The additional-evidence affidavit
under subsection (6)(c) is distinct from the provider's application affidavit
under subsection (6)(b). -/
inductive Section5BFalseAffidavitRoute
  | directionInformationAffidavitUnder5B1b
  | extensionOrCancellationApplicationUnder5B3b
  | removalOrderVariationApplicationUnder5B6b
  | additionalEvidenceAffidavitUnder5B6c
  deriving DecidableEq, Repr

structure Section5BFalseAffidavitAssessment where
  actor : Section17ECSPActor
  affidavitRoute : Section5BFalseAffidavitRoute
  affidavitContainsMateriallyFalseStatement : Prop

def Section5BFalseAffidavitOffence (f : Section5BFalseAffidavitAssessment) : Prop :=
  f.affidavitContainsMateriallyFalseStatement

/-- Route-specific event context for each affidavit named in s 5B(11)(b).
The fields identify the statutory transaction to which the affidavit belongs;
they do not assert the truth of its contents. -/
inductive Section5BFalseAffidavitRouteContext
  | directionInformation
      (applicationIdentity directionIdentity serviceEventIdentity providerIdentity : Nat)
  | extensionCancellation
      (directionIdentity serviceEventIdentity applicationIdentity providerIdentity : Nat)
  | removalOrderChallenge
      (removalOrderIdentity serviceEventIdentity challengeIdentity providerIdentity : Nat)
  | additionalEvidence
      (removalOrderIdentity challengeIdentity evidenceRequestIdentity serviceEventIdentity providerIdentity : Nat)
  deriving DecidableEq, Repr

def Section5BFalseAffidavitRouteContext.providerIdentity :
    Section5BFalseAffidavitRouteContext → Nat
  | .directionInformation _ _ _ provider => provider
  | .extensionCancellation _ _ _ provider => provider
  | .removalOrderChallenge _ _ _ provider => provider
  | .additionalEvidence _ _ _ _ provider => provider

def Section5BFalseAffidavitContextMatchesRoute
    (route : Section5BFalseAffidavitRoute)
    (context : Section5BFalseAffidavitRouteContext) : Prop :=
  match route, context with
  | .directionInformationAffidavitUnder5B1b, .directionInformation .. => True
  | .extensionOrCancellationApplicationUnder5B3b, .extensionCancellation .. => True
  | .removalOrderVariationApplicationUnder5B6b, .removalOrderChallenge .. => True
  | .additionalEvidenceAffidavitUnder5B6c, .additionalEvidence .. => True
  | _, _ => False

/-- Documentary identity and provenance for one specified affidavit. The
court-record and route-context copies must identify the same affidavit and
transaction; the deponent must be the offence actor. This does not decide
whether the statement is factually false or whether the source document is
authentic. -/
structure Section5BFalseAffidavitDocumentIdentityLink where
  assessment : Section5BFalseAffidavitAssessment
  context : Section5BFalseAffidavitRouteContext
  contextInAffidavit : Section5BFalseAffidavitRouteContext
  contextInCourtRecord : Section5BFalseAffidavitRouteContext
  affidavitIdentity : Nat
  affidavitIdentityInCourtRecord : Nat
  affidavitIdentityInContextRecord : Nat
  deponentIdentity : Nat
  deponentIdentityInAffidavit : Nat
  providerIdentity : Nat
  actorIdentity : Nat
  actorProviderIdentity : Nat
  actorIsEmployeeOfProvider : Prop
  prescribedFormUsed : Prop
  oathOrAffirmationRecorded : Prop
  additionalEvidenceFormsPartOfRecord : Prop

def Section5BFalseAffidavitDocumentIdentityLinked
    (link : Section5BFalseAffidavitDocumentIdentityLink) : Prop :=
  Section5BFalseAffidavitOffence link.assessment ∧
    Section5BFalseAffidavitContextMatchesRoute
      link.assessment.affidavitRoute link.context ∧
    link.context = link.contextInAffidavit ∧
    link.context = link.contextInCourtRecord ∧
    link.affidavitIdentity = link.affidavitIdentityInCourtRecord ∧
    link.affidavitIdentity = link.affidavitIdentityInContextRecord ∧
    link.deponentIdentity = link.deponentIdentityInAffidavit ∧
    link.actorIdentity = link.deponentIdentity ∧
    link.providerIdentity = link.actorProviderIdentity ∧
    link.providerIdentity = link.context.providerIdentity ∧
    link.prescribedFormUsed ∧
    link.oathOrAffirmationRecorded ∧
    (match link.assessment.actor with
      | .serviceProvider => link.actorIdentity = link.providerIdentity
      | .employee => link.actorIsEmployeeOfProvider) ∧
    (match link.context with
      | .additionalEvidence .. => link.additionalEvidenceFormsPartOfRecord
      | _ => True)

/-- Direct source-record join for the s 5B(11)(b) affidavit under
subsection (6)(c). The affidavit's own document/deponent identity is joined
to the Form 25 request and Form 26 provider affidavit, including the
Regulation 32 service event. This establishes record continuity, not the
truth of the affidavit or its admissibility. -/
def Section5BAdditionalEvidenceAffidavitSourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (source : Regulation20AdditionalEvidenceTo32ServiceJoin) : Prop :=
  Section5BFalseAffidavitDocumentIdentityLinked affidavit ∧
  Regulation20AdditionalEvidenceTo32ServiceJoinCompliant source ∧
  (match affidavit.context with
    | .additionalEvidence removalOrder challenge request serviceEvent provider =>
        affidavit.assessment.affidavitRoute =
          .additionalEvidenceAffidavitUnder5B6c ∧
        removalOrder = source.identityLink.removalOrderIdentity ∧
        challenge = source.identityLink.challengeIdentity ∧
        request = source.identityLink.requestIdentity ∧
        serviceEvent = source.identityLink.serviceEventIdentity ∧
        provider = source.identityLink.providerIdentityInChallenge ∧
        affidavit.affidavitIdentity = source.identityLink.providerAffidavitIdentity ∧
        affidavit.deponentIdentity =
          source.identityLink.providerAffidavitDeponentIdentity
    | _ => False)

/-- Direct Form 24 source-record join for the s 5B(11)(b) affidavit
under subsection (6)(b). The offence-side affidavit/deponent identity is
joined to the Regulation 20 challenge filing, including the originating
Form 23 service event. -/
def Section5BRemovalOrderChallengeAffidavitSourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (source : Regulation20ChallengeFilingJoin) : Prop :=
  Section5BFalseAffidavitDocumentIdentityLinked affidavit ∧
  Regulation20ChallengeFilingJoinCompliant source ∧
  (match affidavit.context with
    | .removalOrderChallenge removalOrder serviceEvent challenge provider =>
        affidavit.assessment.affidavitRoute =
          .removalOrderVariationApplicationUnder5B6b ∧
        removalOrder = source.identityLink.removalOrderIdentity ∧
        serviceEvent = source.identityLink.removalOrderServiceEventIdentity ∧
        challenge = source.identityLink.challengeIdentity ∧
        provider = source.identityLink.providerIdentityInChallenge ∧
        affidavit.affidavitIdentity = source.identityLink.challengeAffidavitIdentity ∧
        affidavit.deponentIdentity =
          source.identityLink.challengeAffidavitDeponentIdentity
    | _ => False)

/-- Source identity bundle for the s 5B(1)(b) direction/application
transaction. It composes the statutory disclosure-infrastructure gateway
with the prescribed direction/service record and the affidavit artifact and
deponent recorded for that application. -/
structure Section5BDirectionApplicationSourceLink where
  infrastructure : Section5BDisclosureInfrastructureLink
  prescribedDirection : Section5BPrescribedDirectionDefinitionLink
  section4ApplicationIdentityInDirection : Nat
  providerIdentityInDirection : Nat
  applicationAffidavitIdentity : Nat
  applicationAffidavitIdentityInCourtRecord : Nat
  deponentIdentity : Nat
  deponentIdentityInAffidavit : Nat
  section4ApplicationSourceDocumentIdentity : Nat
  section4ApplicationSourceDocumentIdentityInCourtRecord : Nat
  section4ApplicationArtifactIdentity : Nat
  section4ApplicationArtifactIdentityInCapture : Nat
  directionSourceDocumentIdentity : Nat
  directionSourceDocumentIdentityInCourtRecord : Nat
  directionIdentity : Nat
  directionIdentityInCourtRecord : Nat
  directionArtifactIdentity : Nat
  directionArtifactIdentityInCourtRecord : Nat
  applicationAffidavitSourceDocumentIdentity : Nat
  applicationAffidavitSourceDocumentIdentityInCourtRecord : Nat
  applicationAffidavitArtifactIdentity : Nat
  applicationAffidavitArtifactIdentityInCapture : Nat
  applicationSourceOriginRecorded : Prop
  applicationAuthenticityAssessmentRecorded : Prop
  applicationArtifactMatchesCourtRecord : Prop
  directionSourceOriginRecorded : Prop
  directionAuthenticityAssessmentRecorded : Prop
  directionArtifactMatchesCourtRecord : Prop
  affidavitSourceOriginRecorded : Prop
  affidavitAuthenticityAssessmentRecorded : Prop
  affidavitArtifactMatchesCourtRecord : Prop

/-- Composite s 5B(11)(b) Form 24 provenance: the offence-side
challenge affidavit and deponent must match the Regulation 20 filing, while
the Form 24 challenge and affidavit documents/artifacts must independently
match their source/court-file records. -/
def Section5BRemovalOrderChallengeAffidavitDocumentarySourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (filing : Regulation20ChallengeFilingJoin)
    (source : Regulation20ChallengeFilingSourceEvidence) : Prop :=
  Section5BRemovalOrderChallengeAffidavitSourceLinked affidavit filing ∧
  Regulation20ChallengeFilingSourceEvidenceLinked filing source

/-- Composite s 5B(11)(b) Form 25/Form 26 provenance: the offence-side
additional-evidence affidavit is tied to the same request/deponent as the
Regulation 20 service join, and both prescribed instruments have independent
source-document/artifact continuity. -/
def Section5BAdditionalEvidenceAffidavitDocumentarySourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (request : Regulation20AdditionalEvidenceTo32ServiceJoin)
    (source : Regulation20AdditionalEvidenceSourceEvidence) : Prop :=
  Section5BAdditionalEvidenceAffidavitSourceLinked affidavit request ∧
  Regulation20AdditionalEvidenceSourceEvidenceLinked request source

def Section5BDirectionApplicationSourceLinked
    (source : Section5BDirectionApplicationSourceLink) : Prop :=
  Section5BDisclosureInfrastructureLinkedPermitted source.infrastructure ∧
  Section5BPrescribedDirectionDefinitionLinkedCompliant
    source.prescribedDirection ∧
  source.infrastructure.gateway.section4ApplicationMade ∧
  source.infrastructure.section4ApplicationIdentity =
    source.section4ApplicationIdentityInDirection ∧
  source.infrastructure.directionIdentity =
    source.prescribedDirection.directionIdentity ∧
  source.providerIdentityInDirection = source.infrastructure.providerIdentity ∧
  source.applicationAffidavitIdentity =
    source.applicationAffidavitIdentityInCourtRecord ∧
  source.deponentIdentity = source.deponentIdentityInAffidavit ∧
  0 < source.section4ApplicationSourceDocumentIdentity ∧
  source.section4ApplicationSourceDocumentIdentity =
    source.section4ApplicationSourceDocumentIdentityInCourtRecord ∧
  0 < source.section4ApplicationArtifactIdentity ∧
  source.section4ApplicationArtifactIdentity =
    source.section4ApplicationArtifactIdentityInCapture ∧
  source.section4ApplicationIdentityInDirection =
    source.infrastructure.section4ApplicationIdentity ∧
  0 < source.directionSourceDocumentIdentity ∧
  source.directionSourceDocumentIdentity =
    source.directionSourceDocumentIdentityInCourtRecord ∧
  0 < source.directionIdentity ∧
  source.directionIdentity = source.directionIdentityInCourtRecord ∧
  source.directionIdentity = source.prescribedDirection.directionIdentity ∧
  0 < source.directionArtifactIdentity ∧
  source.directionArtifactIdentity = source.directionArtifactIdentityInCourtRecord ∧
  0 < source.applicationAffidavitSourceDocumentIdentity ∧
  source.applicationAffidavitSourceDocumentIdentity =
    source.applicationAffidavitSourceDocumentIdentityInCourtRecord ∧
  0 < source.applicationAffidavitArtifactIdentity ∧
  source.applicationAffidavitArtifactIdentity =
    source.applicationAffidavitArtifactIdentityInCapture ∧
  source.applicationAffidavitIdentity =
    source.applicationAffidavitIdentityInCourtRecord ∧
  source.applicationSourceOriginRecorded ∧
  source.applicationAuthenticityAssessmentRecorded ∧
  source.applicationArtifactMatchesCourtRecord ∧
  source.directionSourceOriginRecorded ∧
  source.directionAuthenticityAssessmentRecorded ∧
  source.directionArtifactMatchesCourtRecord ∧
  source.affidavitSourceOriginRecorded ∧
  source.affidavitAuthenticityAssessmentRecorded ∧
  source.affidavitArtifactMatchesCourtRecord

/-- Join the s 5B(11)(b) direction-information affidavit to its underlying
s 5B(1)(b) application, prescribed direction, provider and service event. -/
def Section5BDirectionInformationAffidavitSourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (source : Section5BDirectionApplicationSourceLink) : Prop :=
  Section5BFalseAffidavitDocumentIdentityLinked affidavit ∧
  Section5BDirectionApplicationSourceLinked source ∧
  (match affidavit.context with
    | .directionInformation application direction serviceEvent provider =>
        affidavit.assessment.affidavitRoute =
          .directionInformationAffidavitUnder5B1b ∧
        application = source.infrastructure.section4ApplicationIdentity ∧
        direction = source.infrastructure.directionIdentity ∧
        serviceEvent = source.prescribedDirection.serviceEventIdentity ∧
        provider = source.providerIdentityInDirection ∧
        affidavit.affidavitIdentity = source.applicationAffidavitIdentity ∧
        affidavit.deponentIdentity = source.deponentIdentity
    | _ => False)

/-- Direct source-record join for the s 5B(11)(b) application affidavit
under subsection (3)(b). The affidavit artefact and deponent are correlated
with the provider's application, completed service event and court decision.
This is record continuity, not a finding of authenticity or truth. -/
def Section5BExtensionCancellationAffidavitSourceLinked
    (affidavit : Section5BFalseAffidavitDocumentIdentityLink)
    (source : Section5BProviderApplicationDecisionIdentityLink) : Prop :=
  Section5BFalseAffidavitDocumentIdentityLinked affidavit ∧
  Section5BProviderApplicationDecisionIdentityLinked source ∧
  (match affidavit.context with
    | .extensionCancellation direction serviceEvent application provider =>
        affidavit.assessment.affidavitRoute =
          .extensionOrCancellationApplicationUnder5B3b ∧
        direction = source.directionIdentity ∧
        serviceEvent = source.serviceEventIdentity ∧
        application = source.applicationIdentity ∧
        provider = source.providerIdentity ∧
        affidavit.affidavitIdentity = source.applicationAffidavitIdentity ∧
        affidavit.deponentIdentity = source.applicationAffidavitDeponentIdentity
    | _ => False)

def section5BFalseAffidavitSection17OffenceFacts
    (link : Section5BFalseAffidavitDocumentIdentityLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.assessment.actor
    failure := .materiallyFalseAffidavitStatement
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit :=
      Section5BFalseAffidavitDocumentIdentityLinked link
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_false_affidavit_projects_to_section17
    (link : Section5BFalseAffidavitDocumentIdentityLink) :
    Section17ECSPOffenceCommitted
      (section5BFalseAffidavitSection17OffenceFacts link) ↔
        Section5BFalseAffidavitDocumentIdentityLinked link := by
  rfl

def section5BFalseAffidavitDirectionProvenanceFixture :
    Section5BFalseAffidavitDocumentIdentityLink :=
  { assessment := {
      actor := .serviceProvider
      affidavitRoute := .directionInformationAffidavitUnder5B1b
      affidavitContainsMateriallyFalseStatement := True }
    context := .directionInformation 1001 901 902 800
    contextInAffidavit := .directionInformation 1001 901 902 800
    contextInCourtRecord := .directionInformation 1001 901 902 800
    affidavitIdentity := 7001
    affidavitIdentityInCourtRecord := 7001
    affidavitIdentityInContextRecord := 7001
    deponentIdentity := 800
    deponentIdentityInAffidavit := 800
    providerIdentity := 800
    actorIdentity := 800
    actorProviderIdentity := 800
    actorIsEmployeeOfProvider := False
    prescribedFormUsed := True
    oathOrAffirmationRecorded := True
    additionalEvidenceFormsPartOfRecord := False }

def section5BFalseAffidavitExtensionProvenanceFixture :
    Section5BFalseAffidavitDocumentIdentityLink :=
  { section5BFalseAffidavitDirectionProvenanceFixture with
      assessment := {
        actor := .employee
        affidavitRoute := .extensionOrCancellationApplicationUnder5B3b
        affidavitContainsMateriallyFalseStatement := True }
      context := .extensionCancellation 100 8001 300 20
      contextInAffidavit := .extensionCancellation 100 8001 300 20
      contextInCourtRecord := .extensionCancellation 100 8001 300 20
      providerIdentity := 20
      actorProviderIdentity := 20
      affidavitIdentity := 7002
      affidavitIdentityInCourtRecord := 7002
      affidavitIdentityInContextRecord := 7002
      deponentIdentity := 502
      deponentIdentityInAffidavit := 502
      actorIdentity := 502
      actorIsEmployeeOfProvider := True }

def section5BFalseAffidavitChallengeProvenanceFixture :
    Section5BFalseAffidavitDocumentIdentityLink :=
  { section5BFalseAffidavitDirectionProvenanceFixture with
      assessment := {
        actor := .serviceProvider
        affidavitRoute := .removalOrderVariationApplicationUnder5B6b
        affidavitContainsMateriallyFalseStatement := True }
      context := .removalOrderChallenge 2301 800 2401 501
      contextInAffidavit := .removalOrderChallenge 2301 800 2401 501
      contextInCourtRecord := .removalOrderChallenge 2301 800 2401 501
      providerIdentity := 501
      actorIdentity := 501
      actorProviderIdentity := 501
      deponentIdentity := 501
      deponentIdentityInAffidavit := 501
      affidavitIdentity := 2450
      affidavitIdentityInCourtRecord := 2450
      affidavitIdentityInContextRecord := 2450 }

def section5BFalseAffidavitAdditionalEvidenceProvenanceFixture :
    Section5BFalseAffidavitDocumentIdentityLink :=
  { section5BFalseAffidavitDirectionProvenanceFixture with
      assessment := {
        actor := .employee
        affidavitRoute := .additionalEvidenceAffidavitUnder5B6c
        affidavitContainsMateriallyFalseStatement := True }
      context := .additionalEvidence 2301 2401 2501 820 501
      contextInAffidavit := .additionalEvidence 2301 2401 2501 820 501
      contextInCourtRecord := .additionalEvidence 2301 2401 2501 820 501
      providerIdentity := 501
      actorProviderIdentity := 501
      affidavitIdentity := 2601
      affidavitIdentityInCourtRecord := 2601
      affidavitIdentityInContextRecord := 2601
      deponentIdentity := 502
      deponentIdentityInAffidavit := 502
      actorIdentity := 502
      actorIsEmployeeOfProvider := True
      additionalEvidenceFormsPartOfRecord := True }

example : Section5BFalseAffidavitDocumentIdentityLinked
    section5BFalseAffidavitDirectionProvenanceFixture := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture]

example : Section5BFalseAffidavitDocumentIdentityLinked
    section5BFalseAffidavitExtensionProvenanceFixture := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture,
    section5BFalseAffidavitExtensionProvenanceFixture]

example : Section5BFalseAffidavitDocumentIdentityLinked
    section5BFalseAffidavitChallengeProvenanceFixture := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture,
    section5BFalseAffidavitChallengeProvenanceFixture]

example : Section5BFalseAffidavitDocumentIdentityLinked
    section5BFalseAffidavitAdditionalEvidenceProvenanceFixture := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture,
    section5BFalseAffidavitAdditionalEvidenceProvenanceFixture]

example : ¬ Section5BFalseAffidavitDocumentIdentityLinked
    { section5BFalseAffidavitDirectionProvenanceFixture with
      affidavitIdentityInCourtRecord := 7999 } := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture]

example : ¬ Section5BFalseAffidavitDocumentIdentityLinked
    { section5BFalseAffidavitDirectionProvenanceFixture with
      contextInCourtRecord := .extensionCancellation 1002 8001 7002 501 } := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture]

example : ¬ Section5BFalseAffidavitDocumentIdentityLinked
    { section5BFalseAffidavitAdditionalEvidenceProvenanceFixture with
      additionalEvidenceFormsPartOfRecord := False } := by
  simp [Section5BFalseAffidavitDocumentIdentityLinked,
    Section5BFalseAffidavitOffence,
    Section5BFalseAffidavitContextMatchesRoute,
    Section5BFalseAffidavitRouteContext.providerIdentity,
    section5BFalseAffidavitDirectionProvenanceFixture,
    section5BFalseAffidavitAdditionalEvidenceProvenanceFixture]

/-- The s 5B(1)(b) information affidavit is one of the specified
s 5B(11)(b) document routes. -/
example : Section5BFalseAffidavitOffence
    { actor := .serviceProvider
      affidavitRoute := .directionInformationAffidavitUnder5B1b
      affidavitContainsMateriallyFalseStatement := True } := by
  simp [Section5BFalseAffidavitOffence]

/-- The s 5B(3)(b) extension/cancellation application affidavit is a
specified s 5B(11)(b) document route. -/
example : Section5BFalseAffidavitOffence
    { actor := .employee
      affidavitRoute := .extensionOrCancellationApplicationUnder5B3b
      affidavitContainsMateriallyFalseStatement := True } := by
  simp [Section5BFalseAffidavitOffence]

/-- The s 5B(6)(b) provider application affidavit is a specified
s 5B(11)(b) document route. -/
example : Section5BFalseAffidavitOffence
    { actor := .serviceProvider
      affidavitRoute := .removalOrderVariationApplicationUnder5B6b
      affidavitContainsMateriallyFalseStatement := True } := by
  simp [Section5BFalseAffidavitOffence]

/-- The additional-evidence affidavit requested under s 5B(6)(c) is a
separate specified s 5B(11)(b) document route. -/
example : Section5BFalseAffidavitOffence
    { actor := .employee
      affidavitRoute := .additionalEvidenceAffidavitUnder5B6c
      affidavitContainsMateriallyFalseStatement := True } := by
  simp [Section5BFalseAffidavitOffence]

/-- A statement that is not false in a material respect does not satisfy
the s 5B(11)(b) offence predicate, regardless of the specified route. -/
example : ¬ Section5BFalseAffidavitOffence
    { actor := .serviceProvider
      affidavitRoute := .additionalEvidenceAffidavitUnder5B6c
      affidavitContainsMateriallyFalseStatement := False } := by
  simp [Section5BFalseAffidavitOffence]

/-- Section 5B(11)(c): non-compliance with the removal/disable-access order
is a separate route, tied to the order recipient's provider/employee actor. -/
structure Section5BRemovalOrderFailureAssessment where
  actor : Section17ECSPActor
  removalOrderLink : Section5BRemovalOrderProviderIdentityLink
  removalOrDisablingOrderNotCompliedWith : Prop

def Section5BRemovalOrderFailureOffence (f : Section5BRemovalOrderFailureAssessment) : Prop :=
  Section5BRemovalOrderProviderIdentityLinked f.removalOrderLink ∧
    f.removalOrDisablingOrderNotCompliedWith

def section5BRemovalFailureSection17OffenceFacts
    (f : Section5BRemovalOrderFailureAssessment) : Section17ECSPOffenceFacts :=
  { actor := f.actor
    failure := .failureToComplyWithRemovalOrDisablingOrder
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith :=
      Section5BRemovalOrderFailureOffence f
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_removal_failure_projects_to_section17
    (f : Section5BRemovalOrderFailureAssessment) :
    Section17ECSPOffenceCommitted
      (section5BRemovalFailureSection17OffenceFacts f) ↔
        Section5BRemovalOrderFailureOffence f := by
  rfl

/-- Section 5B(11)(d): failure to comply with the respondent-notification
duty is the fourth, independent s 17(3) offence route. -/
structure Section5BNotificationFailureAssessment where
  actor : Section17ECSPActor
  informationFurnishedToCourt : Prop
  notificationOccurred : Prop
  notification : Section5BRespondentNotification

def Section5BNotificationFailure (f : Section5BNotificationFailureAssessment) : Prop :=
  f.informationFurnishedToCourt ∧
    (¬ f.notificationOccurred ∨
      ¬ Section5BRespondentNotificationCompliant f.notification)

/-- The s 5B(11)(d) offence is tied to the provider who received the
direction and furnished the information, the intended respondent and the
specific information item. If a notification occurred, its actual identity
record is retained even where it identifies the wrong provider, recipient,
information item or direction; those mismatches are themselves failures. -/
structure Section5BNotificationFailureIdentityLink where
  failure : Section5BNotificationFailureAssessment
  informationFurnishingRecord : Section5BInformationFurnishingRecord
  informationFurnishingRecordIdentityInCourtRecord : Nat
  informationItemIdentityInCourtRecord : Nat
  directionProviderIdentity : Nat
  furnishingProviderIdentity : Nat
  actorIdentity : Nat
  actorProviderIdentity : Nat
  actorIsEmployeeOfProvider : Prop
  intendedRespondentIdentity : Nat
  furnishedInformationIdentity : Nat
  directionIdentity : Nat
  notificationDirectionIdentity : Option Nat
  notificationIdentityEvidence : Option Section5BRespondentNotificationIdentityLink

def Section5BNotificationFailureIdentityLinked
    (link : Section5BNotificationFailureIdentityLink) : Prop :=
  link.failure.informationFurnishedToCourt ∧
    link.informationFurnishingRecord.furnishingRecorded ∧
    link.informationFurnishingRecordIdentityInCourtRecord =
      link.informationFurnishingRecord.furnishingRecordIdentity ∧
    link.informationFurnishingRecord.providerIdentity =
      link.furnishingProviderIdentity ∧
    link.informationFurnishingRecord.directionIdentity = link.directionIdentity ∧
    link.informationFurnishingRecord.informationItemIdentity =
      link.furnishedInformationIdentity ∧
    link.informationItemIdentityInCourtRecord =
      link.furnishedInformationIdentity ∧
    link.directionProviderIdentity = link.furnishingProviderIdentity ∧
    link.actorProviderIdentity = link.furnishingProviderIdentity ∧
    (match link.failure.actor with
    | .serviceProvider => link.actorIdentity = link.furnishingProviderIdentity
    | .employee => link.actorIsEmployeeOfProvider) ∧
    ((¬ link.failure.notificationOccurred ∧
        link.notificationIdentityEvidence = none ∧
        link.notificationDirectionIdentity = none) ∨
      (∃ evidence,
        link.failure.notificationOccurred ∧
          link.notificationIdentityEvidence = some evidence ∧
          evidence.notification = link.failure.notification ∧
          evidence.furnishingProviderIdentity = link.furnishingProviderIdentity ∧
          evidence.intendedRespondentIdentity = link.intendedRespondentIdentity ∧
          evidence.furnishedInformationIdentity = link.furnishedInformationIdentity ∧
          (¬ Section5BRespondentNotificationCompliant evidence.notification ∨
            evidence.notifyingProviderIdentity ≠ link.furnishingProviderIdentity ∨
            evidence.notifiedRespondentIdentity ≠ link.intendedRespondentIdentity ∨
            evidence.notifiedInformationIdentity ≠ link.furnishedInformationIdentity ∨
            evidence.notifiedRespondentDestinationIdentity ≠
              evidence.intendedRespondentDestinationIdentity ∨
            link.notificationDirectionIdentity ≠ some link.directionIdentity)))

/-- Source provenance for the notification branch of s 5B(11)(d).
No-notification is represented by the explicit absence branch. Where a
notification occurred, the message and provider transmission record must be
linked; this does not add a receipt/read requirement to the statutory duty. -/
def Section5BNotificationFailureSourceProvenanceLinked
    (link : Section5BNotificationFailureIdentityLink) : Prop :=
  Section5BNotificationFailureIdentityLinked link ∧
  link.informationFurnishingRecord.furnishingRecorded ∧
  link.informationFurnishingRecordIdentityInCourtRecord =
    link.informationFurnishingRecord.furnishingRecordIdentity ∧
  link.informationFurnishingRecord.providerIdentity =
    link.furnishingProviderIdentity ∧
  link.informationFurnishingRecord.directionIdentity = link.directionIdentity ∧
  link.informationFurnishingRecord.informationItemIdentity =
    link.furnishedInformationIdentity ∧
  link.informationItemIdentityInCourtRecord =
    link.furnishedInformationIdentity ∧
  ((¬ link.failure.notificationOccurred ∧
      link.notificationIdentityEvidence = none ∧
      link.notificationDirectionIdentity = none) ∨
    (∃ evidence,
      link.failure.notificationOccurred ∧
      link.notificationIdentityEvidence = some evidence ∧
      evidence.notification = link.failure.notification ∧
      evidence.furnishingProviderIdentity = link.furnishingProviderIdentity ∧
      evidence.intendedRespondentIdentity = link.intendedRespondentIdentity ∧
      evidence.furnishedInformationIdentity = link.furnishedInformationIdentity ∧
      link.notificationDirectionIdentity = some evidence.directionIdentity ∧
      Section5BRespondentNotificationProvenanceLinked evidence))

def section5BNotificationFailureSection17OffenceFacts
    (link : Section5BNotificationFailureIdentityLink) : Section17ECSPOffenceFacts :=
  { actor := link.failure.actor
    failure := .failureToNotifyRespondentWithin48Hours
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours :=
      Section5BNotificationFailureIdentityLinked link }

theorem section5b_notification_failure_projects_to_section17
    (link : Section5BNotificationFailureIdentityLink) :
    Section17ECSPOffenceCommitted
      (section5BNotificationFailureSection17OffenceFacts link) ↔
        Section5BNotificationFailureIdentityLinked link := by
  rfl

def section5BNotificationFailureNoNoticeFixture :
    Section5BNotificationFailureIdentityLink :=
  { failure := {
      actor := .serviceProvider
      informationFurnishedToCourt := True
      notificationOccurred := False
      notification := {
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := 100
        electronicCommunicationUsed := False
        informationProvidedToCourtDisclosed := False
        directionReferenceNumberIncluded := False
        issuingCourtAddressIncluded := False } }
    informationFurnishingRecord := {
      furnishingRecordIdentity := 8001
      providerIdentity := 11
      directionIdentity := 44
      informationItemIdentity := 33
      courtRecordIdentity := 6001
      furnishedAtHour := 100
      furnishingRecorded := True }
    informationFurnishingRecordIdentityInCourtRecord := 8001
    informationItemIdentityInCourtRecord := 33
    directionProviderIdentity := 11
    furnishingProviderIdentity := 11
    actorIdentity := 11
    actorProviderIdentity := 11
    actorIsEmployeeOfProvider := False
    intendedRespondentIdentity := 22
    furnishedInformationIdentity := 33
    directionIdentity := 44
    notificationDirectionIdentity := none
    notificationIdentityEvidence := none }

example : Section5BNotificationFailureIdentityLinked
    section5BNotificationFailureNoNoticeFixture := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

def section5BValidRespondentNotification : Section5BRespondentNotification :=
  { informationFurnishedToCourtAtHour := 100
    respondentNotifiedAtHour := 148
    electronicCommunicationUsed := True
    informationProvidedToCourtDisclosed := True
    directionReferenceNumberIncluded := True
    issuingCourtAddressIncluded := True }

def section5BNotificationTransmissionRecordFixture
    (notifyingProvider notifiedRespondent notifiedInformation direction : Nat) :
    Section5BProviderTransmissionRecord :=
  { transmissionRecordIdentity := 9001
    messageArtifactIdentity := 7001
    messageContentIdentity := 7002
    providerIdentity := notifyingProvider
    destinationIdentity := 221
    destinationOwnerIdentity := notifiedRespondent
    informationItemIdentity := notifiedInformation
    directionIdentity := direction
    transmittedAtHour := 148
    transmissionAttemptRecorded := True }

def section5BRespondentNotificationIdentityFixture
    (notifyingProvider notifiedRespondent notifiedInformation direction : Nat) :
    Section5BRespondentNotificationIdentityLink :=
  { notification := section5BValidRespondentNotification
    furnishingProviderIdentity := 11
    notifyingProviderIdentity := notifyingProvider
    intendedRespondentIdentity := 22
    notifiedRespondentIdentity := notifiedRespondent
    furnishedInformationIdentity := 33
    notifiedInformationIdentity := notifiedInformation
    directionIdentity := direction
    intendedRespondentDestinationIdentity := 221
    notifiedRespondentDestinationIdentity := 221
    intendedRespondentDestinationIdentityInCourtRecord := 221
    notifiedRespondentDestinationIdentityInCourtRecord := 221
    notificationMessageIdentity := 7001
    notificationMessageIdentityInCourtRecord := 7001
    notificationMessageContentIdentity := 7002
    notificationMessageContentIdentityInCourtRecord := 7002
    providerTransmissionRecordIdentityInCourtRecord := some 9001
    providerTransmissionRecord :=
      some (section5BNotificationTransmissionRecordFixture
        notifyingProvider notifiedRespondent notifiedInformation direction) }

def section5BNotificationFailureWithNoticeFixture
    (notifyingProvider notifiedRespondent notifiedInformation direction : Nat) :
    Section5BNotificationFailureIdentityLink :=
  { section5BNotificationFailureNoNoticeFixture with
    failure := {
      section5BNotificationFailureNoNoticeFixture.failure with
      notificationOccurred := True
      notification := section5BValidRespondentNotification }
    notificationDirectionIdentity := some direction
    notificationIdentityEvidence :=
      some (section5BRespondentNotificationIdentityFixture
        notifyingProvider notifiedRespondent notifiedInformation direction) }

example : Section5BNotificationFailureIdentityLinked
    (section5BNotificationFailureWithNoticeFixture 11 23 33 44) := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BValidRespondentNotification,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    Section5BRespondentNotificationCompliant]

example : Section5BNotificationFailureIdentityLinked
    (section5BNotificationFailureWithNoticeFixture 11 22 34 44) := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BValidRespondentNotification,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    Section5BRespondentNotificationCompliant]

example : Section5BNotificationFailureIdentityLinked
    (section5BNotificationFailureWithNoticeFixture 11 22 33 45) := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BValidRespondentNotification,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    Section5BRespondentNotificationCompliant]

example : Section5BNotificationFailureIdentityLinked
    { section5BNotificationFailureNoNoticeFixture with
      failure := {
        section5BNotificationFailureNoNoticeFixture.failure with
        actor := .employee }
      actorIdentity := 91
      actorIsEmployeeOfProvider := True } := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

example : ¬ Section5BNotificationFailureIdentityLinked
    { section5BNotificationFailureNoNoticeFixture with
      failure := {
        section5BNotificationFailureNoNoticeFixture.failure with
        actor := .employee }
      actorIdentity := 91
      actorIsEmployeeOfProvider := False } := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

/-- A notice that is otherwise complete but is sent by a different provider
still fails the identity-bound s 5B(7) duty. -/
example : Section5BNotificationFailureIdentityLinked
    (section5BNotificationFailureWithNoticeFixture 12 22 33 44) := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification,
    Section5BRespondentNotificationCompliant]

/-- A fully compliant notice with matching provider, respondent,
information and direction does not create a subsection (11)(d) offence. -/
example : ¬ Section5BNotificationFailureIdentityLinked
    (section5BNotificationFailureWithNoticeFixture 11 22 33 44) := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification,
    Section5BRespondentNotificationCompliant]

/-- A notification without a corresponding event-identity record cannot
support the identity-bound failure route. -/
example : ¬ Section5BNotificationFailureIdentityLinked
    { section5BNotificationFailureNoNoticeFixture with
      failure := {
        actor := .serviceProvider
        informationFurnishedToCourt := True
        notificationOccurred := True
        notification := section5BNotificationFailureNoNoticeFixture.failure.notification } } := by
  simp [Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

/-- A complete provider-side source record is linked to the message artifact,
content, actual sender, destination owner, information item and transmission
time. No delivery or read receipt is required. -/
example : Section5BRespondentNotificationProvenanceLinked
    (section5BRespondentNotificationIdentityFixture 11 22 33 44) := by
  simp [Section5BRespondentNotificationProvenanceLinked,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification]

/-- A message artifact that differs from the provider's transmission record
is not accepted as provenance for that record. -/
example : ¬ Section5BRespondentNotificationProvenanceLinked
    { section5BRespondentNotificationIdentityFixture 11 22 33 44 with
      providerTransmissionRecord := some {
        section5BNotificationTransmissionRecordFixture 11 22 33 44 with
        messageArtifactIdentity := 7003 } } := by
  simp [Section5BRespondentNotificationProvenanceLinked,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification]

/-- A provider transmission record addressed to a different destination
cannot be attributed to the respondent notification. -/
example : ¬ Section5BRespondentNotificationProvenanceLinked
    { section5BRespondentNotificationIdentityFixture 11 22 33 44 with
      providerTransmissionRecord := some {
        section5BNotificationTransmissionRecordFixture 11 22 33 44 with
        destinationIdentity := 222 } } := by
  simp [Section5BRespondentNotificationProvenanceLinked,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification]

/-- A transmission record attributed to another provider is not
provenance for the provider identified by the notification event. -/
example : ¬ Section5BRespondentNotificationProvenanceLinked
    { section5BRespondentNotificationIdentityFixture 11 22 33 44 with
      providerTransmissionRecord := some {
        section5BNotificationTransmissionRecordFixture 11 22 33 44 with
        providerIdentity := 12 } } := by
  simp [Section5BRespondentNotificationProvenanceLinked,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification]

/-- Even when the actual provider differs from the directed provider, its
transmission record remains traceable as evidence of the actual event. -/
example : Section5BNotificationFailureSourceProvenanceLinked
    (section5BNotificationFailureWithNoticeFixture 12 22 33 44) := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification,
    Section5BRespondentNotificationProvenanceLinked,
    Section5BNotificationFailureIdentityLinked]

/-- A missing provider transmission record leaves electronic-message
provenance incomplete, without changing the separate statutory failure test. -/
example : ¬ Section5BRespondentNotificationProvenanceLinked
    { section5BRespondentNotificationIdentityFixture 11 22 33 44 with
      providerTransmissionRecordIdentityInCourtRecord := none
      providerTransmissionRecord := none } := by
  simp [Section5BRespondentNotificationProvenanceLinked,
    section5BRespondentNotificationIdentityFixture,
    section5BValidRespondentNotification]

/-- A destination mismatch remains visible as a statutory identity failure,
while the provider's actual transmission record remains traceable. -/
example : Section5BNotificationFailureSourceProvenanceLinked
    { section5BNotificationFailureWithNoticeFixture 11 22 33 44 with
      notificationIdentityEvidence := some {
        section5BRespondentNotificationIdentityFixture 11 22 33 44 with
        notifiedRespondentDestinationIdentity := 222
        notifiedRespondentDestinationIdentityInCourtRecord := 222
        providerTransmissionRecord := some {
          section5BNotificationTransmissionRecordFixture 11 22 33 44 with
          destinationIdentity := 222 } } } := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    section5BNotificationFailureWithNoticeFixture,
    section5BNotificationFailureNoNoticeFixture,
    section5BRespondentNotificationIdentityFixture,
    section5BNotificationTransmissionRecordFixture,
    section5BValidRespondentNotification,
    Section5BRespondentNotificationProvenanceLinked,
    Section5BNotificationFailureIdentityLinked]

/-- A no-notification branch is complete as an explicit absence; it does
not fabricate a message or transmission record. -/
example : Section5BNotificationFailureSourceProvenanceLinked
    section5BNotificationFailureNoNoticeFixture := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    section5BNotificationFailureNoNoticeFixture,
    Section5BNotificationFailureIdentityLinked]

example : Section5BNotificationFailure
    { actor := .serviceProvider
      informationFurnishedToCourt := True
      notificationOccurred := True
      notification := {
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := 149
        electronicCommunicationUsed := True
        informationProvidedToCourtDisclosed := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } } := by
  simp [Section5BNotificationFailure, Section5BRespondentNotificationCompliant]

example : ¬ Section5BNotificationFailure
    { actor := .employee
      informationFurnishedToCourt := True
      notificationOccurred := True
      notification := {
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := 148
        electronicCommunicationUsed := True
        informationProvidedToCourtDisclosed := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } } := by
  simp [Section5BNotificationFailure, Section5BRespondentNotificationCompliant]

/-! Provider-list positive and wrong-provider regressions. -/
def section5BValidProviderListFacts : Section5BProviderListFacts :=
  { directorGeneralCompilesAndMaintainsList := True
    providerNameAndPhysicalPostalAddressesRecorded := True
    emailAddressRecorded := True
    telephoneAndFacsimileRecorded := True
    responsiblePersonsRecorded := True
    providerNotifiesChangesWithoutUndueDelay := True
    directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay := True }

example : Section5BProviderListIdentityLinked
    { facts := section5BValidProviderListFacts
      providerIdentity := 41
      listEntryProviderIdentity := 41
      changeNotifierProviderIdentity := 41 } := by
  simp [Section5BProviderListIdentityLinked, Section5BProviderListCompliant,
    section5BValidProviderListFacts]

example : ¬ Section5BProviderListIdentityLinked
    { facts := section5BValidProviderListFacts
      providerIdentity := 41
      listEntryProviderIdentity := 42
      changeNotifierProviderIdentity := 41 } := by
  simp [Section5BProviderListIdentityLinked, Section5BProviderListCompliant,
    section5BValidProviderListFacts]

example : Section5BNotificationFailure
    { actor := .employee
      informationFurnishedToCourt := True
      notificationOccurred := False
      notification := {
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := 100
        electronicCommunicationUsed := False
        informationProvidedToCourtDisclosed := False
        directionReferenceNumberIncluded := False
        issuingCourtAddressIncluded := False } } := by
  simp [Section5BNotificationFailure, Section5BRespondentNotificationCompliant]


/-! Section 5B(11)(a) actor/provider identity regressions. -/
def section5BFailureToFurnishIdentityFixture :
    Section5BFailureToFurnishIdentityLink :=
  { failure := section5BCalendarVerifiedFailureFixture 6
    directionProviderIdentity := 11
    servedProviderIdentity := 11
    assessedProviderIdentity := 11
    actorIdentity := 11
    actorProviderIdentity := 11
    actorIsEmployeeOfProvider := False }

example : Section5BFailureToFurnishIdentityLinked
    section5BFailureToFurnishIdentityFixture := by
  exact ⟨section5b_calendar_six_day_failure_accepted,
    rfl, rfl, rfl, rfl⟩

example : Section17ECSPOffenceCommitted
    (section5BFailureToFurnishIdentitySection17OffenceFacts
      section5BFailureToFurnishIdentityFixture) := by
  have hLinked : Section5BFailureToFurnishIdentityLinked
      section5BFailureToFurnishIdentityFixture :=
    ⟨section5b_calendar_six_day_failure_accepted, rfl, rfl, rfl, rfl⟩
  exact (section5b_failure_to_furnish_identity_projects_to_section17
    section5BFailureToFurnishIdentityFixture).2 hLinked

example : ¬ Section5BFailureToFurnishIdentityLinked
    { section5BFailureToFurnishIdentityFixture with
      servedProviderIdentity := 12 } := by
  intro h
  have hMismatch : (11 : Nat) = 12 := h.2.1
  omega

example : Section5BFailureToFurnishIdentityLinked
    { section5BFailureToFurnishIdentityFixture with
      failure := {
        section5BFailureToFurnishIdentityFixture.failure with
        failure := {
          section5BFailureToFurnishIdentityFixture.failure.failure with
          actor := .employee } }
      actorIdentity := 91
      actorIsEmployeeOfProvider := True } := by
  exact ⟨section5b_calendar_six_day_failure_accepted,
    rfl, rfl, rfl, True.intro⟩

example : ¬ Section5BFailureToFurnishIdentityLinked
    { section5BFailureToFurnishIdentityFixture with
      failure := {
        section5BFailureToFurnishIdentityFixture.failure with
        failure := {
          section5BFailureToFurnishIdentityFixture.failure.failure with
          actor := .employee } }
      actorIdentity := 91
      actorIsEmployeeOfProvider := False } := by
  intro h
  exact h.2.2.2.2.elim


/-- The court-file furnishing-record reference must identify the same
source event as the provider-side record. -/
example : ¬ Section5BNotificationFailureSourceProvenanceLinked
    { section5BNotificationFailureNoNoticeFixture with
      informationFurnishingRecordIdentityInCourtRecord := 8002 } := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

/-- The court-file information-item reference must identify the same item
that the provider records as having been furnished under the direction. -/
example : ¬ Section5BNotificationFailureSourceProvenanceLinked
    { section5BNotificationFailureNoNoticeFixture with
      informationItemIdentityInCourtRecord := 34 } := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]

/-- The furnishing event cannot be attributed to a provider other than the
provider identified as having furnished the information. -/
example : ¬ Section5BNotificationFailureSourceProvenanceLinked
    { section5BNotificationFailureNoNoticeFixture with
      informationFurnishingRecord := {
        section5BNotificationFailureNoNoticeFixture.informationFurnishingRecord with
        providerIdentity := 12 } } := by
  simp [Section5BNotificationFailureSourceProvenanceLinked,
    Section5BNotificationFailureIdentityLinked,
    section5BNotificationFailureNoNoticeFixture]



/-- Documentary source packet for the Regulation 15/Form 16 direction and
its Regulation 32 service return. The electronic-proof artifact is present
only on the electronic-service route. These identifiers establish record
continuity; the explicit origin/authenticity propositions remain evidence
inputs and are not derived from identifier equality. -/
structure Section5BDirectionServiceSourceEvidence where
  directionDocumentIdentity : Nat
  directionDocumentIdentityInCourtRecord : Nat
  directionArtifactIdentity : Nat
  directionArtifactIdentityInServiceRecord : Nat
  directionIdentity : Nat
  directionIdentityInCourtRecord : Nat
  directionIdentityInReturn : Nat
  directionIdentityInCapture : Nat
  providerIdentity : Nat
  providerIdentityInCourtRecord : Nat
  providerIdentityInReturn : Nat
  caseReference : String
  caseReferenceInCourtRecord : String
  caseReferenceInReturn : String
  serviceReturnDocumentIdentity : Nat
  serviceReturnDocumentIdentityInCourtRecord : Nat
  serviceReturnArtifactIdentity : Nat
  serviceReturnArtifactIdentityInCapture : Nat
  serviceEventIdentity : Nat
  serviceEventIdentityInReturn : Nat
  electronicProofDocumentIdentity : Option Nat
  electronicProofDocumentIdentityInCourtRecord : Option Nat
  electronicProofArtifactIdentity : Option Nat
  electronicProofArtifactIdentityInCapture : Option Nat
  directionSourceOriginRecorded : Prop
  directionAuthenticityAssessmentRecorded : Prop
  serviceReturnSourceOriginRecorded : Prop
  serviceReturnAuthenticityAssessmentRecorded : Prop
  electronicProofSourceOriginRecorded : Prop
  electronicProofAuthenticityAssessmentRecorded : Prop
  directionArtifactMatchesCourtRecord : Prop
  serviceReturnArtifactMatchesCourtRecord : Prop
  electronicProofArtifactMatchesCourtRecord : Prop

def Section5BDirectionServiceSourceEvidenceLinked
    (join : Regulation15DirectionTo32ServiceJoin)
    (source : Section5BDirectionServiceSourceEvidence) : Prop :=
  0 < source.directionDocumentIdentity ∧
  source.directionDocumentIdentity =
    source.directionDocumentIdentityInCourtRecord ∧
  0 < source.directionArtifactIdentity ∧
  source.directionArtifactIdentity =
    source.directionArtifactIdentityInServiceRecord ∧
  source.directionIdentity = join.identityLink.directionIdentity ∧
  source.directionIdentity = source.directionIdentityInCourtRecord ∧
  source.directionIdentity = source.directionIdentityInReturn ∧
  source.directionIdentity = source.directionIdentityInCapture ∧
  source.providerIdentity = join.identityLink.providerIdentityInDirection ∧
  source.providerIdentity = source.providerIdentityInCourtRecord ∧
  source.providerIdentity = source.providerIdentityInReturn ∧
  source.caseReference = join.identityLink.caseReferenceInDirection ∧
  source.caseReference = source.caseReferenceInCourtRecord ∧
  source.caseReference = source.caseReferenceInReturn ∧
  0 < source.serviceReturnDocumentIdentity ∧
  source.serviceReturnDocumentIdentity =
    source.serviceReturnDocumentIdentityInCourtRecord ∧
  0 < source.serviceReturnArtifactIdentity ∧
  source.serviceReturnArtifactIdentity =
    source.serviceReturnArtifactIdentityInCapture ∧
  source.serviceEventIdentity = join.identityLink.serviceEventIdentity ∧
  source.serviceEventIdentity = source.serviceEventIdentityInReturn ∧
  source.directionSourceOriginRecorded ∧
  source.directionAuthenticityAssessmentRecorded ∧
  source.directionArtifactMatchesCourtRecord ∧
  source.serviceReturnSourceOriginRecorded ∧
  source.serviceReturnAuthenticityAssessmentRecorded ∧
  source.serviceReturnArtifactMatchesCourtRecord ∧
  (join.serviceMode = .inPerson →
    (source.electronicProofDocumentIdentity = none ∧
     source.electronicProofDocumentIdentityInCourtRecord = none ∧
     source.electronicProofArtifactIdentity = none ∧
     source.electronicProofArtifactIdentityInCapture = none ∧
     join.identityLink.electronicProofServiceEventIdentity = none)) ∧
  (join.serviceMode = .electronic →
    (∃ documentIdentity artifactIdentity,
      source.electronicProofDocumentIdentity = some documentIdentity ∧
      source.electronicProofDocumentIdentityInCourtRecord = some documentIdentity ∧
      source.electronicProofArtifactIdentity = some artifactIdentity ∧
      source.electronicProofArtifactIdentityInCapture = some artifactIdentity ∧
      0 < documentIdentity ∧
      0 < artifactIdentity ∧
      join.identityLink.electronicProofServiceEventIdentity =
        some source.serviceEventIdentity ∧
      source.electronicProofSourceOriginRecorded ∧
      source.electronicProofAuthenticityAssessmentRecorded ∧
      source.electronicProofArtifactMatchesCourtRecord))

/-- Optional Regulation 16/Form 18 provider-response provenance. Its presence
records a filed response artifact; it does not establish that the response
was complete, timely, or sufficient to satisfy the direction. -/
structure Section5BProviderResponseSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  artifactIdentity : Nat
  artifactIdentityInICMSCapture : Nat
  artifactIdentityInCourtSubmission : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  caseReference : String
  affidavitIdentity : Nat
  responseDateSerial : Nat
  responseDateSerialInCourtRecord : Nat
  responseTimeMinuteOfDay : Nat
  responseTimeMinuteOfDayInCourtRecord : Nat
  responseCalendar : Section5BCourtDayCalendarEvidence
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  artifactMatchesCourtRecord : Prop

def Section5BProviderResponseSourceEvidenceLinked
    (filing : Regulation16FilingJoin)
    (source : Section5BProviderResponseSourceEvidence) : Prop :=
  Regulation16FilingJoinCompliant filing ∧
  0 < source.sourceDocumentIdentity ∧
  source.sourceDocumentIdentity =
    source.sourceDocumentIdentityInCourtRecord ∧
  0 < source.artifactIdentity ∧
  source.artifactIdentity = source.artifactIdentityInICMSCapture ∧
  source.artifactIdentity = source.artifactIdentityInCourtSubmission ∧
  source.directionIdentity = filing.identityLink.directionIdentity ∧
  source.providerIdentity = filing.identityLink.providerIdentityInAffidavit ∧
  source.caseReference = filing.identityLink.caseReferenceInDirection ∧
  source.affidavitIdentity = filing.identityLink.affidavitIdentity ∧
  source.responseDateSerial = source.responseDateSerialInCourtRecord ∧
  source.responseTimeMinuteOfDay =
    source.responseTimeMinuteOfDayInCourtRecord ∧
  source.responseTimeMinuteOfDay < 1440 ∧
  source.responseCalendar.Valid ∧
  source.responseCalendar.evaluationDateSerial = source.responseDateSerial ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.artifactMatchesCourtRecord


/-- Calendar-derived furnishing deadline for a located provider response.
A valid service-linked extension moves the deadline by the actual further period granted,
which must not exceed five ordinary court days; otherwise the default five-day period applies. -/
def Section5BProviderResponseWithinApplicablePeriod
    (failure : Section5BFailureToFurnishAssessment)
    (responseCalendar : Section5BCourtDayCalendarEvidence) : Prop :=
  (Section5BServiceLinkedExtensionPermitted failure.response →
    Section5BOrdinaryCourtDaysElapsed responseCalendar ≤
      5 + failure.response.responseTiming.furtherOrdinaryCourtDays) ∧
  (¬ Section5BServiceLinkedExtensionPermitted failure.response →
    Section5BOrdinaryCourtDaysElapsed responseCalendar ≤ 5)

/-- A Form 18 response timestamp is assessed against a calendar with the
same service-date anchor as the offence clock. The explicit furnishing
proposition must agree with the calendar-derived five-day or actual extended-period result. -/
def Section5BProviderResponseTimelinessLinked
    (failure : Section5BFailureToFurnishAssessment)
    (serviceDateSerial : Nat)
    (source : Section5BProviderResponseSourceEvidence) : Prop :=
  source.responseCalendar.Valid ∧
  source.responseCalendar.serviceDateSerial = serviceDateSerial ∧
  source.responseCalendar.evaluationDateSerial = source.responseDateSerial ∧
  (failure.requiredInformationFurnishedWithinApplicablePeriod ↔
    Section5BProviderResponseWithinApplicablePeriod
      failure source.responseCalendar)


/-- Composite s 5B(11)(a) documentary provenance. It consumes the
identity-bound failure assessment, the Regulation 15/Form 16 service join,
the Regulation 32 return/electronic-proof source packet, and any Form 18
provider response record that is supplied. An absent response artifact is
represented as absence; it is not itself proof that no response occurred. -/
structure Section5BFailureToFurnishDocumentaryProvenanceLink where
  failure : Section5BFailureToFurnishIdentityLink
  directionService : Regulation15DirectionTo32ServiceJoin
  directionServiceSource : Section5BDirectionServiceSourceEvidence
  providerResponse : Option Regulation16FilingJoin
  providerResponseSource : Option Section5BProviderResponseSourceEvidence

def Section5BFailureToFurnishDocumentaryProvenanceLinked
    (link : Section5BFailureToFurnishDocumentaryProvenanceLink) : Prop :=
  Section5BFailureToFurnishIdentityLinked link.failure ∧
  Regulation15DirectionTo32ServiceJoinCompliant link.directionService ∧
  Section5BDirectionServiceSourceEvidenceLinked
    link.directionService link.directionServiceSource ∧
  link.failure.failure.directionIdentity =
    link.directionService.identityLink.directionIdentity ∧
  link.failure.failure.serviceDirectionIdentity =
    link.directionService.identityLink.directionIdentity ∧
  link.failure.failure.serviceEventIdentity =
    link.directionService.identityLink.serviceEventIdentity ∧
  link.failure.directionProviderIdentity =
    link.directionService.identityLink.providerIdentityInDirection ∧
  (match link.providerResponse, link.providerResponseSource with
    | none, none => True
    | some filing, some source =>
        Section5BProviderResponseSourceEvidenceLinked filing source ∧
        Section5BProviderResponseTimelinessLinked
          link.failure.failure.failure
          link.failure.failure.calendar.serviceDateSerial source ∧
        filing.identityLink.directionIdentity =
          link.failure.failure.directionIdentity ∧
        filing.identityLink.providerIdentityInAffidavit =
          link.failure.assessedProviderIdentity
    | _, _ => False)

def section5BFailureToFurnishDocumentaryProvenanceSection17OffenceFacts
    (link : Section5BFailureToFurnishDocumentaryProvenanceLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.failure.failure.failure.actor
    failure := .failureToProvideRequiredInformationInTime
    requiredInformationNotProvidedWithinFiveDaysOrExtension :=
      Section5BFailureToFurnishDocumentaryProvenanceLinked link ∧
      ¬ link.failure.failure.failure.response.responseTiming.extensionGranted ∧
      ¬ link.failure.failure.failure.response.responseTiming.cancellationRequested
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }


/-- Documentary source evidence for a Regulation 17/Form 19 extension or
cancellation application. The affidavit and deponent are correlated with
the application-decision identity link; source origin and authenticity
remain explicit evidence inputs. -/
structure Section5BProviderApplicationSourceEvidence where
  sourceDocumentIdentity : Nat
  sourceDocumentIdentityInCourtRecord : Nat
  artifactIdentity : Nat
  artifactIdentityInICMSCapture : Nat
  artifactIdentityInCourtSubmission : Nat
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  caseReference : String
  affidavitIdentity : Nat
  deponentIdentity : Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  artifactMatchesCourtRecord : Prop

def Section5BProviderApplicationSourceEvidenceLinked
    (decision : Section5BProviderApplicationDecisionIdentityLink)
    (filing : Regulation17FilingJoin)
    (source : Section5BProviderApplicationSourceEvidence) : Prop :=
  Regulation17FilingJoinCompliant filing ∧
  0 < source.sourceDocumentIdentity ∧
  source.sourceDocumentIdentity = source.sourceDocumentIdentityInCourtRecord ∧
  0 < source.artifactIdentity ∧
  source.artifactIdentity = source.artifactIdentityInICMSCapture ∧
  source.artifactIdentity = source.artifactIdentityInCourtSubmission ∧
  source.applicationIdentity = filing.identityLink.applicationIdentity ∧
  source.directionIdentity = filing.identityLink.directionIdentity ∧
  source.providerIdentity = filing.identityLink.providerIdentityInApplication ∧
  source.caseReference = filing.identityLink.caseReferenceInApplication ∧
  source.applicationIdentity = decision.applicationIdentity ∧
  source.directionIdentity = decision.directionIdentity ∧
  source.providerIdentity = decision.providerIdentity ∧
  source.affidavitIdentity = decision.applicationAffidavitIdentity ∧
  source.deponentIdentity = decision.applicationAffidavitDeponentIdentity ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.artifactMatchesCourtRecord

/-- Documentary source evidence for the Regulation 19/Form 22 outcome,
its Regulation 32 service return, and any electronic service proof. -/
structure Section5BProviderOutcomeSourceEvidence where
  outcomeDocumentIdentity : Nat
  outcomeDocumentIdentityInCourtRecord : Nat
  outcomeArtifactIdentity : Nat
  outcomeArtifactIdentityInICMSCapture : Nat
  outcomeIdentity : Nat
  outcomeIdentityInReturn : Nat
  outcomeIdentityInCapture : Nat
  applicationIdentity : Nat
  directionIdentity : Nat
  providerIdentity : Nat
  caseReference : String
  serviceEventIdentity : Nat
  serviceReturnDocumentIdentity : Nat
  serviceReturnDocumentIdentityInCourtRecord : Nat
  serviceReturnArtifactIdentity : Nat
  serviceReturnArtifactIdentityInCapture : Nat
  serviceReturnEventIdentity : Nat
  electronicProofDocumentIdentity : Option Nat
  electronicProofDocumentIdentityInCourtRecord : Option Nat
  electronicProofArtifactIdentity : Option Nat
  electronicProofArtifactIdentityInCapture : Option Nat
  sourceOriginRecorded : Prop
  authenticityAssessmentRecorded : Prop
  serviceReturnSourceOriginRecorded : Prop
  serviceReturnAuthenticityAssessmentRecorded : Prop
  electronicProofSourceOriginRecorded : Prop
  electronicProofAuthenticityAssessmentRecorded : Prop
  outcomeArtifactMatchesCourtRecord : Prop
  serviceReturnArtifactMatchesCourtRecord : Prop
  electronicProofArtifactMatchesCourtRecord : Prop

def Section5BProviderOutcomeSourceEvidenceLinked
    (join : Regulation19To32ServiceJoin)
    (source : Section5BProviderOutcomeSourceEvidence) : Prop :=
  Regulation19To32ServiceJoinCompliant join ∧
  0 < source.outcomeDocumentIdentity ∧
  source.outcomeDocumentIdentity =
    source.outcomeDocumentIdentityInCourtRecord ∧
  0 < source.outcomeArtifactIdentity ∧
  source.outcomeArtifactIdentity = source.outcomeArtifactIdentityInICMSCapture ∧
  source.outcomeIdentity = join.identityLink.outcomeIdentity ∧
  source.outcomeIdentity = source.outcomeIdentityInReturn ∧
  source.outcomeIdentity = source.outcomeIdentityInCapture ∧
  source.applicationIdentity =
    join.identityLink.applicationIdentityInOutcome ∧
  source.directionIdentity = join.identityLink.directionIdentityInOutcome ∧
  source.providerIdentity = join.identityLink.providerIdentityInOutcome ∧
  source.caseReference = join.identityLink.caseReferenceInOutcome ∧
  source.caseReference = join.identityLink.caseReferenceInReturn ∧
  source.caseReference = join.identityLink.caseReferenceInCapture ∧
  source.serviceEventIdentity = join.identityLink.serviceEventIdentity ∧
  0 < source.serviceReturnDocumentIdentity ∧
  source.serviceReturnDocumentIdentity =
    source.serviceReturnDocumentIdentityInCourtRecord ∧
  0 < source.serviceReturnArtifactIdentity ∧
  source.serviceReturnArtifactIdentity =
    source.serviceReturnArtifactIdentityInCapture ∧
  source.serviceReturnEventIdentity =
    join.identityLink.serviceReturnEventIdentity ∧
  source.sourceOriginRecorded ∧
  source.authenticityAssessmentRecorded ∧
  source.serviceReturnSourceOriginRecorded ∧
  source.serviceReturnAuthenticityAssessmentRecorded ∧
  source.outcomeArtifactMatchesCourtRecord ∧
  source.serviceReturnArtifactMatchesCourtRecord ∧
  (join.serviceMode = .inPerson →
    (source.electronicProofDocumentIdentity = none ∧
     source.electronicProofDocumentIdentityInCourtRecord = none ∧
     source.electronicProofArtifactIdentity = none ∧
     source.electronicProofArtifactIdentityInCapture = none ∧
     join.identityLink.electronicProofServiceEventIdentity = none)) ∧
  (join.serviceMode = .electronic →
    (∃ documentIdentity artifactIdentity,
      source.electronicProofDocumentIdentity = some documentIdentity ∧
      source.electronicProofDocumentIdentityInCourtRecord = some documentIdentity ∧
      source.electronicProofArtifactIdentity = some artifactIdentity ∧
      source.electronicProofArtifactIdentityInCapture = some artifactIdentity ∧
      0 < documentIdentity ∧
      0 < artifactIdentity ∧
      join.identityLink.electronicProofServiceEventIdentity =
        some source.serviceEventIdentity ∧
      source.electronicProofSourceOriginRecorded ∧
      source.electronicProofAuthenticityAssessmentRecorded ∧
      source.electronicProofArtifactMatchesCourtRecord))

/-- Source-linked Regulation 17/Form 19 application and Regulation 19/Form 22
decision/service chain. The decision outcome is checked against the actual
Form 22 success/refusal result; filing alone cannot create an extension or
cancellation. -/
def Section5BProviderApplicationDecisionSourceLinked
    (decision : Section5BProviderApplicationDecisionIdentityLink)
    (filing : Regulation17FilingJoin)
    (applicationSource : Section5BProviderApplicationSourceEvidence)
    (outcomeService : Regulation19To32ServiceJoin)
    (outcomeSource : Section5BProviderOutcomeSourceEvidence) : Prop :=
  Section5BProviderApplicationDecisionIdentityLinked decision ∧
  Section5BProviderApplicationSourceEvidenceLinked
    decision filing applicationSource ∧
  Section5BProviderOutcomeSourceEvidenceLinked outcomeService outcomeSource ∧
  outcomeService.application.identityLink.applicationIdentity =
    filing.identityLink.applicationIdentity ∧
  outcomeService.application.requestedRelief = filing.requestedRelief ∧
  decision.directionIdentity = filing.identityLink.directionIdentity ∧
  decision.providerIdentity = filing.identityLink.providerIdentityInApplication ∧
  decision.applicationIdentity = filing.identityLink.applicationIdentity ∧
  decision.serviceEventIdentity = outcomeService.identityLink.serviceEventIdentity ∧
  decision.directionIdentity = outcomeService.identityLink.directionIdentityInOutcome ∧
  decision.providerIdentity = outcomeService.identityLink.providerIdentityInOutcome ∧
  decision.applicationIdentity =
    outcomeService.identityLink.applicationIdentityInOutcome ∧
  (match decision.outcome with
    | .extensionGranted =>
        filing.requestedRelief = .extension ∧
        outcomeService.outcome.requestedRelief = .extension ∧
        outcomeService.outcome.outcomeMarkedSuccessful ∧
        ¬ outcomeService.outcome.outcomeMarkedUnsuccessful
    | .extensionRefused =>
        filing.requestedRelief = .extension ∧
        outcomeService.outcome.requestedRelief = .extension ∧
        outcomeService.outcome.outcomeMarkedUnsuccessful ∧
        ¬ outcomeService.outcome.outcomeMarkedSuccessful
    | .directionCancelled =>
        filing.requestedRelief = .cancellation ∧
        outcomeService.outcome.requestedRelief = .cancellation ∧
        outcomeService.outcome.outcomeMarkedSuccessful ∧
        ¬ outcomeService.outcome.outcomeMarkedUnsuccessful
    | .cancellationRefused =>
        filing.requestedRelief = .cancellation ∧
        outcomeService.outcome.requestedRelief = .cancellation ∧
        outcomeService.outcome.outcomeMarkedUnsuccessful ∧
        ¬ outcomeService.outcome.outcomeMarkedSuccessful)

/-- Extension/cancellation evidence wrapper for s 5B(11)(a). Use this
stronger packet whenever an extension or cancellation is relied upon in the
response-clock assessment. -/
structure Section5BFailureToFurnishApplicationDecisionSourceLink where
  base : Section5BFailureToFurnishDocumentaryProvenanceLink
  decision : Section5BProviderApplicationDecisionIdentityLink
  applicationFiling : Regulation17FilingJoin
  applicationSource : Section5BProviderApplicationSourceEvidence
  outcomeService : Regulation19To32ServiceJoin
  outcomeSource : Section5BProviderOutcomeSourceEvidence

def Section5BFailureToFurnishApplicationDecisionSourceLinked
    (link : Section5BFailureToFurnishApplicationDecisionSourceLink) : Prop :=
  Section5BFailureToFurnishDocumentaryProvenanceLinked link.base ∧
  Section5BProviderApplicationDecisionSourceLinked
    link.decision link.applicationFiling link.applicationSource
    link.outcomeService link.outcomeSource ∧
  link.decision.directionIdentity =
    link.base.failure.failure.directionIdentity ∧
  link.decision.serviceEventIdentity =
    link.base.failure.failure.serviceEventIdentity ∧
  link.decision.providerIdentity =
    link.base.failure.assessedProviderIdentity ∧
  link.decision.response.responseTiming.extensionGranted =
    link.base.failure.failure.failure.response.responseTiming.extensionGranted ∧
  link.decision.response.responseTiming.cancellationRequested =
    link.base.failure.failure.failure.response.responseTiming.cancellationRequested ∧
  ((link.decision.outcome = .directionCancelled) ↔
    link.base.failure.failure.failure.directionCancelledByCourt)



/-- Evidence-grade s 5B(11)(a) offence projection when a Form 19/Form 22
extension or cancellation decision is relied upon. -/
def section5BFailureToFurnishApplicationDecisionSourceSection17OffenceFacts
    (link : Section5BFailureToFurnishApplicationDecisionSourceLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.base.failure.failure.failure.actor
    failure := .failureToProvideRequiredInformationInTime
    requiredInformationNotProvidedWithinFiveDaysOrExtension :=
      Section5BFailureToFurnishApplicationDecisionSourceLinked link
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }

end DomesticViolenceAct
