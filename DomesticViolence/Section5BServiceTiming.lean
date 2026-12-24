import DomesticViolence.ElectronicCommunications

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
  requiredInformationFurnished : Prop
  directionCancelledByCourt : Prop

def Section5BFailureToFurnishInTime
    (f : Section5BFailureToFurnishAssessment) : Prop :=
  Section5BDirectionServed f.response.serviceCompletion ∧
    ¬ f.requiredInformationFurnished ∧
    ¬ f.directionCancelledByCourt ∧
    ((f.response.responseTiming.ordinaryCourtDaysFromService > 5 ∧
        ¬ Section5BServiceLinkedExtensionPermitted f.response) ∨
      (f.response.responseTiming.ordinaryCourtDaysFromService > 10 ∧
        Section5BServiceLinkedExtensionPermitted f.response))

/-- The s 5B(11)(a) assessment projects into the existing s 17(3) actor- and
failure-specific offence interface without collapsing the other three routes. -/
def section5BSection17OffenceFacts
    (f : Section5BFailureToFurnishAssessment) : Section17ECSPOffenceFacts :=
  { actor := f.actor
    failure := .failureToProvideRequiredInformationInTime
    requiredInformationNotProvidedWithinFiveDaysOrExtension :=
      Section5BFailureToFurnishInTime f
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith := False
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_failure_to_furnish_projects_to_section17
    (f : Section5BFailureToFurnishAssessment) :
    Section17ECSPOffenceCommitted (section5BSection17OffenceFacts f) ↔
      Section5BFailureToFurnishInTime f := by
  rfl

/-- Five ordinary court days from completed service is not yet a failure. -/
example :
    ¬ Section5BFailureToFurnishInTime
      { response := section5BResponseFixture 5 False False False False
        actor := .serviceProvider
        requiredInformationFurnished := False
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
        requiredInformationFurnished := False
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
        requiredInformationFurnished := False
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
        requiredInformationFurnished := False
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
        requiredInformationFurnished := False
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
        requiredInformationFurnished := False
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
        requiredInformationFurnished := True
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

end DomesticViolenceAct
