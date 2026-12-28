import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.ElectronicCommunication
import DVAActOnly.ElectronicServiceProvider

namespace DomesticViolenceAct

/-!
# DVA section 5B provider duties and section 5B(11) offence predicates

This module contains only duties and offence conditions enacted in DVA
section 5B. It does not import the Electronic Communications Act, regulations,
prescribed forms, tariff instruments or external provider definitions.
External qualifications referenced by the DVA remain opaque inputs.
-/

/-- Section 5B(2)–(3): provider response to a served direction. -/
structure DVASection5BResponseFacts where
  directionServedOnProvider : Prop
  informationFurnishedToCourt : Prop
  ordinaryCourtDaysFromService : Nat
  extensionGranted : Prop
  extensionAffidavitFiled : Prop
  cannotProvideWithinInitialPeriod : Prop
  furtherOrdinaryCourtDaysAllowed : Nat

def DVASection5BExtensionValid (f : DVASection5BResponseFacts) : Prop :=
  f.extensionGranted →
    (f.extensionAffidavitFiled ∧ f.cannotProvideWithinInitialPeriod ∧
      0 < f.furtherOrdinaryCourtDaysAllowed ∧
      f.furtherOrdinaryCourtDaysAllowed ≤ 5)

def DVASection5BResponseDeadlineSatisfied
    (f : DVASection5BResponseFacts) : Prop :=
  f.informationFurnishedToCourt ∧
    ((f.extensionGranted ∧ DVASection5BExtensionValid f ∧
        f.ordinaryCourtDaysFromService ≤ 5 + f.furtherOrdinaryCourtDaysAllowed) ∨
      (¬ f.extensionGranted ∧ f.ordinaryCourtDaysFromService ≤ 5))

def DVASection5BInformationResponseFailure
    (f : DVASection5BResponseFacts) : Prop :=
  f.directionServedOnProvider ∧
    ¬ DVASection5BResponseDeadlineSatisfied f

theorem dva_s5b_response_failure_requires_service
    (f : DVASection5BResponseFacts)
    (h : DVASection5BInformationResponseFailure f) :
    f.directionServedOnProvider := h.1

theorem dva_s5b_response_failure_requires_missing_or_late_information
    (f : DVASection5BResponseFacts)
    (h : DVASection5BInformationResponseFailure f) :
    ¬ DVASection5BResponseDeadlineSatisfied f := h.2

theorem dva_s5b_response_deadline_is_five_ordinary_court_days_without_extension
    (f : DVASection5BResponseFacts)
    (hNoExtension : ¬ f.extensionGranted)
    (hDeadline : DVASection5BResponseDeadlineSatisfied f) :
    f.informationFurnishedToCourt ∧ f.ordinaryCourtDaysFromService ≤ 5 := by
  rcases hDeadline with ⟨hInformation,hWindow⟩
  rcases hWindow with hExtended | hDefault
  · exact False.elim (hNoExtension hExtended.1)
  · exact ⟨hInformation,hDefault.2⟩

theorem dva_s5b_extension_cannot_exceed_five_additional_ordinary_court_days
    (f : DVASection5BResponseFacts)
    (hValid : DVASection5BExtensionValid f)
    (hGranted : f.extensionGranted) :
    f.furtherOrdinaryCourtDaysAllowed ≤ 5 :=
  (hValid hGranted).2.2.2

/-- Section 5B(2): materially false statement in the provider affidavit. -/
structure DVASection5BFalseAffidavitFacts where
  affidavitFurnishedUnderSection5B2 : Prop
  statementFalseInMaterialRespect : Prop

def DVASection5BMateriallyFalseAffidavitOffence
    (f : DVASection5BFalseAffidavitFacts) : Prop :=
  f.affidavitFurnishedUnderSection5B2 ∧ f.statementFalseInMaterialRespect

/-- Section 5B(6)(a): failure to comply with a served removal/disabling order. -/
structure DVASection5BRemovalOrderFacts where
  removalOrDisablingOrderServedOnProvider : Prop
  removalOrDisablingOrderCompliedWith : Prop

def DVASection5BRemovalOrderFailure
    (f : DVASection5BRemovalOrderFacts) : Prop :=
  f.removalOrDisablingOrderServedOnProvider ∧
    ¬ f.removalOrDisablingOrderCompliedWith

/-- Section 5B(7): electronic notification to the respondent within 48 hours
after the provider furnishes information to the court, with the information,
direction reference number and issuing court address. -/
structure DVASection5BRespondentNotificationFacts where
  informationFurnishedToCourt : Prop
  informationFurnishedToCourtAtHour : Nat
  respondentNotifiedAtHour : Option Nat
  respondentIdentity : Nat
  notificationProviderFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  /-- Identity of the provider that furnished the information to the court;
  s 5B(7) requires that same provider to notify the respondent. -/
  informationProviderIdentity : Nat
  electronicCommunicationRecipientIdentity : Nat
  electronicCommunicationUsed : Prop
  electronicCommunicationFacts : Option DVASection1ElectronicCommunicationFacts
  electronicCommunicationDisclosedToRespondent : Prop
  informationProvidedToRespondent : Prop
  directionReferenceNumberIncluded : Prop
  issuingCourtAddressIncluded : Prop

@[simp] def DVASection5BRespondentNotificationElectronicCommunicationQualifies
    (f : DVASection5BRespondentNotificationFacts) : Prop :=
  ∃ communicationFacts,
    f.electronicCommunicationFacts = some communicationFacts ∧
    DVASection1ElectronicCommunicationQualifies communicationFacts ∧
    f.electronicCommunicationRecipientIdentity = f.respondentIdentity ∧
    f.electronicCommunicationDisclosedToRespondent

def DVASection5BRespondentNotificationDutySatisfied
    (f : DVASection5BRespondentNotificationFacts) : Prop :=
  f.informationFurnishedToCourt ∧
    (∃ notifiedAt, f.respondentNotifiedAtHour = some notifiedAt ∧
      f.informationFurnishedToCourtAtHour ≤ notifiedAt ∧
      notifiedAt ≤ f.informationFurnishedToCourtAtHour + 48) ∧
    f.electronicCommunicationUsed ∧
    f.informationProvidedToRespondent ∧
    f.directionReferenceNumberIncluded ∧
    f.issuingCourtAddressIncluded ∧
    DVASection5BRespondentNotificationElectronicCommunicationQualifies f ∧
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      f.notificationProviderFacts ∧
    f.informationProviderIdentity =
      f.notificationProviderFacts.providerIdentity

def DVASection5BRespondentNotificationFailure
    (f : DVASection5BRespondentNotificationFacts) : Prop :=
  f.informationFurnishedToCourt ∧
    ¬ DVASection5BRespondentNotificationDutySatisfied f

theorem dva_s5b_notification_failure_requires_information_furnished
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationFailure f) :
    f.informationFurnishedToCourt := h.1

theorem dva_s5b_notification_compliance_requires_48_hour_window
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    ∃ notifiedAt, f.respondentNotifiedAtHour = some notifiedAt ∧
      f.informationFurnishedToCourtAtHour ≤ notifiedAt ∧
      notifiedAt ≤ f.informationFurnishedToCourtAtHour + 48 :=
  h.2.1

theorem dva_s5b_notification_compliance_requires_electronic_notice_and_details
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    f.electronicCommunicationUsed ∧
      f.informationProvidedToRespondent ∧
      f.directionReferenceNumberIncluded ∧
      f.issuingCourtAddressIncluded :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1⟩

theorem dva_s5b_notification_compliance_requires_typed_electronic_communication
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    DVASection5BRespondentNotificationElectronicCommunicationQualifies f :=
  h.2.2.2.2.2.2.1

private def s5bRespondentNotificationProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 1510
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 1501
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5bRespondentNotificationCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 1500
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 1500
        serviceFacts :=
          { serviceIdentity := 1501
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 20 .intendedRecipient } }

theorem dva_s5b_notification_duty_requires_same_information_and_notification_provider
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    f.informationProviderIdentity =
      f.notificationProviderFacts.providerIdentity :=
  h.2.2.2.2.2.2.2.2

def dvaSection5BProviderOffenceRoutes : List String :=
  ["s5B(11)(a): response failure",
   "s5B(11)(b): materially false affidavit",
   "s5B(11)(c): removal/disabling order failure",
   "s5B(11)(d): respondent notification failure"]

theorem dva_s5b_provider_offence_has_four_routes :
    dvaSection5BProviderOffenceRoutes.length = 4 := by decide

example :
    DVASection5BInformationResponseFailure
      { directionServedOnProvider := True
        informationFurnishedToCourt := False
        ordinaryCourtDaysFromService := 6
        extensionGranted := False
        extensionAffidavitFiled := False
        cannotProvideWithinInitialPeriod := False
        furtherOrdinaryCourtDaysAllowed := 0 } := by
  simp [DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied]

example :
    ¬ DVASection5BInformationResponseFailure
      { directionServedOnProvider := True
        informationFurnishedToCourt := True
        ordinaryCourtDaysFromService := 5
        extensionGranted := False
        extensionAffidavitFiled := False
        cannotProvideWithinInitialPeriod := False
        furtherOrdinaryCourtDaysAllowed := 0 } := by
  simp [DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied]

example :
    DVASection5BRemovalOrderFailure
      { removalOrDisablingOrderServedOnProvider := True
        removalOrDisablingOrderCompliedWith := False } := by
  simp [DVASection5BRemovalOrderFailure]

example :
    DVASection5BRespondentNotificationFailure
      { informationFurnishedToCourt := True
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 149
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationFailure,
    DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s5bRespondentNotificationCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    s5bRespondentNotificationProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies]


example :
    DVASection5BResponseDeadlineSatisfied
      { directionServedOnProvider := True
        informationFurnishedToCourt := True
        ordinaryCourtDaysFromService := 10
        extensionGranted := True
        extensionAffidavitFiled := True
        cannotProvideWithinInitialPeriod := True
        furtherOrdinaryCourtDaysAllowed := 5 } := by
  simp [DVASection5BResponseDeadlineSatisfied,DVASection5BExtensionValid]

example :
    DVASection5BInformationResponseFailure
      { directionServedOnProvider := True
        informationFurnishedToCourt := True
        ordinaryCourtDaysFromService := 11
        extensionGranted := True
        extensionAffidavitFiled := True
        cannotProvideWithinInitialPeriod := True
        furtherOrdinaryCourtDaysAllowed := 6 } := by
  simp [DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,DVASection5BExtensionValid]

example :
    DVASection5BMateriallyFalseAffidavitOffence
      { affidavitFurnishedUnderSection5B2 := True
        statementFalseInMaterialRespect := True } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence]

example :
    DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s5bRespondentNotificationCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    s5bRespondentNotificationProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies]


example :
    ¬ DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := none
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies]

example :
    ¬ DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 21
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s5bRespondentNotificationCommunicationFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    s5bRespondentNotificationProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies]

example :
    ¬ DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 999
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies,
    s5bRespondentNotificationCommunicationFixture,
    s5bRespondentNotificationProviderFixture,
    DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies]

end DomesticViolenceAct
