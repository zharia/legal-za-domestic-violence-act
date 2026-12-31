import DVAActOnly.Section5BProviderDuties

namespace DomesticViolenceAct

/-!
# Section 17(3) offence vocabulary used by the DVA s 5B model

These are the DVA's four express s 17(3) offence routes, linked to s 5B(11).
No commencement date is encoded here: Act 14 of 2021 s 28(1) requires a
proclamation, and the proclamation date is outside the permitted source corpus.
-/ 

inductive Section17ECSPFailure
  | failureToProvideRequiredInformationInTime
  | materiallyFalseAffidavitStatement
  | failureToComplyWithRemovalOrDisablingOrder
  | failureToNotifyRespondentWithin48Hours
  deriving DecidableEq, Repr

inductive Section17ECSPActor
  | serviceProvider
  | employee
  deriving DecidableEq, Repr

structure Section17ECSPOffenceFacts where
  actor : Section17ECSPActor
  failure : Section17ECSPFailure
  responseFacts : DVASection5BResponseFacts
  affidavitFacts : DVASection5BFalseAffidavitFacts
  removalOrderFacts : DVASection5BRemovalOrderFacts
  notificationFacts : DVASection5BRespondentNotificationFacts

def Section17ECSPOffenceCommitted
    (f : Section17ECSPOffenceFacts) : Prop :=
  match f.failure with
  | .failureToProvideRequiredInformationInTime =>
      DVASection5BInformationResponseFailure f.responseFacts
  | .materiallyFalseAffidavitStatement =>
      DVASection5BMateriallyFalseAffidavitOffence f.affidavitFacts
  | .failureToComplyWithRemovalOrDisablingOrder =>
      DVASection5BRemovalOrderFailure f.removalOrderFacts
  | .failureToNotifyRespondentWithin48Hours =>
      DVASection5BRespondentNotificationFailure f.notificationFacts

theorem section17_3_ecsp_failure_routes_count :
    ([
      Section17ECSPFailure.failureToProvideRequiredInformationInTime,
      .materiallyFalseAffidavitStatement,
      .failureToComplyWithRemovalOrDisablingOrder,
      .failureToNotifyRespondentWithin48Hours
    ] : List Section17ECSPFailure).length = 4 := by decide


/-! ## Exact s 17(3) to s 5B(11)(a)–(d) correspondence -/

inductive DVASection5B11Paragraph
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  deriving DecidableEq, Repr

def DVASection5B11Paragraph.failure :
    DVASection5B11Paragraph → Section17ECSPFailure
  | .paragraphA => .failureToProvideRequiredInformationInTime
  | .paragraphB => .materiallyFalseAffidavitStatement
  | .paragraphC => .failureToComplyWithRemovalOrDisablingOrder
  | .paragraphD => .failureToNotifyRespondentWithin48Hours

def dvaSection5B11Paragraphs : List DVASection5B11Paragraph :=
  [.paragraphA,.paragraphB,.paragraphC,.paragraphD]

theorem dva_s17_3_cross_references_four_s5b_paragraphs :
    dvaSection5B11Paragraphs.length = 4 := by decide

theorem dva_s17_3_s5b_failure_mapping_is_injective
    (left right : DVASection5B11Paragraph)
    (h : left.failure = right.failure) : left = right := by
  cases left <;> cases right <;>
    simp_all [DVASection5B11Paragraph.failure]


def DVASection5B11Paragraph.OffenceCommitted
    (paragraph : DVASection5B11Paragraph)
    (facts : Section17ECSPOffenceFacts) : Prop :=
  Section17ECSPOffenceCommitted
    { facts with failure := paragraph.failure }

theorem dva_s17_3_s5b_paragraph_selects_its_own_failure_predicate
    (paragraph : DVASection5B11Paragraph)
    (facts : Section17ECSPOffenceFacts) :
    DVASection5B11Paragraph.OffenceCommitted paragraph facts =
      Section17ECSPOffenceCommitted
        { facts with failure := paragraph.failure } := rfl

theorem dva_s17_3_paragraph_a_is_s5b_response_failure
    (facts : Section17ECSPOffenceFacts) :
    DVASection5B11Paragraph.OffenceCommitted .paragraphA facts =
      DVASection5BInformationResponseFailure facts.responseFacts := rfl

theorem dva_s17_3_paragraph_a_excludes_cancelled_direction
    (facts : Section17ECSPOffenceFacts)
    (hCancelled : facts.responseFacts.directionCancelled) :
    ¬ DVASection5B11Paragraph.OffenceCommitted .paragraphA facts := by
  intro h
  have hFailure : DVASection5BInformationResponseFailure facts.responseFacts := by
    simpa [DVASection5B11Paragraph.OffenceCommitted,
      Section17ECSPOffenceCommitted, DVASection5B11Paragraph.failure] using h
  rcases hFailure with ⟨_, hNotCancelled, _⟩
  exact hNotCancelled hCancelled

/-! ## Service-provider and employee actor identity -/

structure Section17ECSPActorIdentityLink where
  actor : Section17ECSPActor
  actorIdentity : Nat
  relevantServiceProviderIdentity : Nat
  relevantEmployeeIdentity : Nat
  employingServiceProviderIdentity : Nat

def Section17ECSPActorIdentityLinked
    (link : Section17ECSPActorIdentityLink) : Prop :=
  match link.actor with
  | .serviceProvider =>
      link.actorIdentity = link.relevantServiceProviderIdentity
  | .employee =>
      link.actorIdentity = link.relevantEmployeeIdentity ∧
        link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity

structure Section17ECSPOffenceActorRouteLink where
  offenceFacts : Section17ECSPOffenceFacts
  actorIdentity : Section17ECSPActorIdentityLink

def Section17ECSPOffenceActorRouteLinked
    (link : Section17ECSPOffenceActorRouteLink) : Prop :=
  Section17ECSPOffenceCommitted link.offenceFacts ∧
    link.actorIdentity.actor = link.offenceFacts.actor ∧
    Section17ECSPActorIdentityLinked link.actorIdentity ∧
    (match link.offenceFacts.failure with
    | .failureToNotifyRespondentWithin48Hours =>
        link.offenceFacts.notificationFacts.notificationProviderFacts.providerIdentity =
          link.actorIdentity.relevantServiceProviderIdentity
    | _ => True)

theorem dva_s17_3_employee_identity_is_distinct_from_employer
    (link : Section17ECSPActorIdentityLink)
    (h : Section17ECSPActorIdentityLinked link)
    (hEmployee : link.actor = .employee) :
    link.actorIdentity = link.relevantEmployeeIdentity ∧
      link.employingServiceProviderIdentity = link.relevantServiceProviderIdentity := by
  simp [Section17ECSPActorIdentityLinked,hEmployee] at h
  exact h

example : Section17ECSPActorIdentityLinked
    { actor := .serviceProvider
      actorIdentity := 41
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 0
      employingServiceProviderIdentity := 0 } := by
  simp [Section17ECSPActorIdentityLinked]

example : Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]

example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 99
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 42 } := by
  simp [Section17ECSPActorIdentityLinked]

example : ¬ Section17ECSPActorIdentityLinked
    { actor := .employee
      actorIdentity := 98
      relevantServiceProviderIdentity := 41
      relevantEmployeeIdentity := 99
      employingServiceProviderIdentity := 41 } := by
  simp [Section17ECSPActorIdentityLinked]



/-! ## Link the s 17(3) actor to the DVA-defined service provider

Section 17(3) names an electronic communications service provider and an
employee of that provider. The employee route therefore links the employee
identity to the employing provider, while both actor routes require that
provider to satisfy the DVA's own section 1 definition. The Chapter 3
licensing/exemption qualification remains opaque as required by the DVA-only
source boundary. -/

structure Section17ECSPDefinedProviderLink where
  offenceActorRoute : Section17ECSPOffenceActorRouteLink
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts

def Section17ECSPDefinedProviderLinked
    (link : Section17ECSPDefinedProviderLink) : Prop :=
  Section17ECSPOffenceActorRouteLinked link.offenceActorRoute ∧
    link.providerFacts.providerIdentity =
      link.offenceActorRoute.actorIdentity.relevantServiceProviderIdentity ∧
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      link.providerFacts

theorem dva_s17_3_notification_failure_binds_actor_to_notification_provider
    (link : Section17ECSPOffenceActorRouteLink)
    (h : Section17ECSPOffenceActorRouteLinked link)
    (hFailure :
      link.offenceFacts.failure = .failureToNotifyRespondentWithin48Hours) :
    link.offenceFacts.notificationFacts.notificationProviderFacts.providerIdentity =
      link.actorIdentity.relevantServiceProviderIdentity := by
  simpa [Section17ECSPOffenceActorRouteLinked,hFailure] using h.2.2.2

theorem dva_s17_3_actor_route_requires_same_DVA_defined_service_provider
    (link : Section17ECSPDefinedProviderLink)
    (h : Section17ECSPDefinedProviderLinked link) :
    link.providerFacts.providerIdentity =
        link.offenceActorRoute.actorIdentity.relevantServiceProviderIdentity ∧
      DVASection1ElectronicCommunicationsServiceProviderQualifies
        link.providerFacts :=
  ⟨h.2.1,h.2.2⟩

private def s17ProviderFixture (identity : Nat)
    (licensed : Prop) (broadcasting : Prop) :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := identity
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := licensed
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := identity + 100
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := broadcasting } }

private def s17ProviderOffenceFacts (actor : Section17ECSPActor) :
    Section17ECSPOffenceFacts :=
  { actor := actor
    failure := .failureToProvideRequiredInformationInTime
    responseFacts :=
      { directionServedOnProvider := True
        directionCancelled := False
        informationFurnishedToCourt := False
        informationIdentity := 0
        communicationIdentity := 0
        ordinaryCourtDaysFromService := 6
        extensionGranted := False
        extensionAffidavitFiled := False
        cannotProvideWithinInitialPeriod := False
        furtherOrdinaryCourtDaysAllowed := 0 }
    affidavitFacts :=
      { affidavitSource := .directionUnderSection5B1b
        statementFalseInMaterialRespect := False }
    removalOrderFacts :=
      { orderSource := .initialOrderUnderSection5B6a
        removalOrDisablingOrderServedOnProvider := False
        removalOrDisablingOrderCompliedWith := True }
    notificationFacts :=
      { informationFurnishedToCourt := False
        directionIdentity := 0
        informationFurnishedIdentity := 0
        informationProvidedIdentity := 0
        informationFurnishedToCourtAtHour := 0
        respondentNotifiedAtHour := none
        respondentIdentity := 0
        notificationProviderFacts :=
          { providerIdentity := 0
            providerKind := .entity
            authorisationRoute := .licensed
            licensedUnderChapter3ToProvideService := True
            exemptedFromChapter3LicensingToProvideService := False
            serviceFacts :=
              { serviceIdentity := 0
                whollyConsistsOfConveyance := True
                mainlyConsistsOfConveyance := False
                conveyanceByAnyMeans := True
                conveysElectronicCommunication := True
                overElectronicCommunicationNetwork := True
                isBroadcastingServiceUnderReferencedDefinition := False } }
        informationProviderIdentity := 0
        electronicCommunicationRecipientIdentity := 0
        electronicCommunicationUsed := False
        electronicCommunicationFacts := none
        electronicCommunicationInformationIdentity := 0
        electronicCommunicationDisclosedToRespondent := False
        informationProvidedToRespondent := False
        directionReferenceNumberIncluded := False
        issuingCourtAddressIncluded := False } }

private def s17NotificationOffenceFacts
    (actor : Section17ECSPActor) (providerIdentity : Nat) :
    Section17ECSPOffenceFacts :=
  let base := s17ProviderOffenceFacts actor
  { base with
    failure := .failureToNotifyRespondentWithin48Hours
    notificationFacts :=
      { base.notificationFacts with
        informationFurnishedToCourt := True
        informationFurnishedIdentity := 1
        informationProvidedIdentity := 1
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := none
        respondentIdentity := 20
        notificationProviderFacts := s17ProviderFixture providerIdentity True False
        informationProviderIdentity := providerIdentity
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := False
        electronicCommunicationFacts := none
        electronicCommunicationInformationIdentity := 0
        electronicCommunicationDisclosedToRespondent := False
        informationProvidedToRespondent := False
        directionReferenceNumberIncluded := False
        issuingCourtAddressIncluded := False } }

example : Section17ECSPOffenceActorRouteLinked
    { offenceFacts := s17NotificationOffenceFacts .serviceProvider 41
      actorIdentity :=
        { actor := .serviceProvider
          actorIdentity := 41
          relevantServiceProviderIdentity := 41
          relevantEmployeeIdentity := 0
          employingServiceProviderIdentity := 0 } } := by
  simp [Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BRespondentNotificationFailure,
    DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s17NotificationOffenceFacts,s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : Section17ECSPOffenceActorRouteLinked
    { offenceFacts := s17NotificationOffenceFacts .employee 41
      actorIdentity :=
        { actor := .employee
          actorIdentity := 99
          relevantServiceProviderIdentity := 41
          relevantEmployeeIdentity := 99
          employingServiceProviderIdentity := 41 } } := by
  simp [Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BRespondentNotificationFailure,
    DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s17NotificationOffenceFacts,s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ Section17ECSPOffenceActorRouteLinked
    { offenceFacts := s17NotificationOffenceFacts .serviceProvider 42
      actorIdentity :=
        { actor := .serviceProvider
          actorIdentity := 41
          relevantServiceProviderIdentity := 41
          relevantEmployeeIdentity := 0
          employingServiceProviderIdentity := 0 } } := by
  simp [Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BRespondentNotificationFailure,
    DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s17NotificationOffenceFacts,s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : Section17ECSPDefinedProviderLinked
    { offenceActorRoute :=
        { offenceFacts := s17ProviderOffenceFacts .serviceProvider
          actorIdentity :=
            { actor := .serviceProvider
              actorIdentity := 41
              relevantServiceProviderIdentity := 41
              relevantEmployeeIdentity := 0
              employingServiceProviderIdentity := 0 } }
      providerFacts := s17ProviderFixture 41 True False } := by
  simp [Section17ECSPDefinedProviderLinked,
    Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,
    s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : Section17ECSPDefinedProviderLinked
    { offenceActorRoute :=
        { offenceFacts := s17ProviderOffenceFacts .employee
          actorIdentity :=
            { actor := .employee
              actorIdentity := 99
              relevantServiceProviderIdentity := 41
              relevantEmployeeIdentity := 99
              employingServiceProviderIdentity := 41 } }
      providerFacts := s17ProviderFixture 41 True False } := by
  simp [Section17ECSPDefinedProviderLinked,
    Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,
    s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ Section17ECSPDefinedProviderLinked
    { offenceActorRoute :=
        { offenceFacts := s17ProviderOffenceFacts .employee
          actorIdentity :=
            { actor := .employee
              actorIdentity := 99
              relevantServiceProviderIdentity := 41
              relevantEmployeeIdentity := 99
              employingServiceProviderIdentity := 41 } }
      providerFacts := s17ProviderFixture 42 True False } := by
  simp [Section17ECSPDefinedProviderLinked,
    Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,
    s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ Section17ECSPDefinedProviderLinked
    { offenceActorRoute :=
        { offenceFacts := s17ProviderOffenceFacts .serviceProvider
          actorIdentity :=
            { actor := .serviceProvider
              actorIdentity := 41
              relevantServiceProviderIdentity := 41
              relevantEmployeeIdentity := 0
              employingServiceProviderIdentity := 0 } }
      providerFacts := s17ProviderFixture 41 False False } := by
  simp [Section17ECSPDefinedProviderLinked,
    Section17ECSPOffenceActorRouteLinked,
    Section17ECSPActorIdentityLinked,
    Section17ECSPOffenceCommitted,
    DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,
    s17ProviderOffenceFacts,s17ProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

end DomesticViolenceAct
