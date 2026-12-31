import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.Court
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
  directionCancelled : Prop
  informationFurnishedToCourt : Prop
  /-- Identity of the information record furnished in response to the direction. -/
  informationIdentity : Nat
  /-- Identity of the electronic communication described by the furnished particulars. -/
  communicationIdentity : Nat
  ordinaryCourtDaysFromService : Nat
  extensionGranted : Prop
  extensionAffidavitFiled : Prop
  cannotProvideWithinInitialPeriod : Prop
  furtherOrdinaryCourtDaysAllowed : Nat

def DVASection5BExtensionValid (f : DVASection5BResponseFacts) : Prop :=
  f.extensionGranted →
    (f.extensionAffidavitFiled ∧ f.cannotProvideWithinInitialPeriod ∧
      f.furtherOrdinaryCourtDaysAllowed = 5)

def DVASection5BResponseDeadlineSatisfied
    (f : DVASection5BResponseFacts) : Prop :=
  f.informationFurnishedToCourt ∧
    ((f.extensionGranted ∧ DVASection5BExtensionValid f ∧
        f.ordinaryCourtDaysFromService ≤ 5 + f.furtherOrdinaryCourtDaysAllowed) ∨
      (¬ f.extensionGranted ∧ f.ordinaryCourtDaysFromService ≤ 5))

def DVASection5BInformationResponseFailure
    (f : DVASection5BResponseFacts) : Prop :=
  f.directionServedOnProvider ∧
    ¬ f.directionCancelled ∧
    ¬ DVASection5BResponseDeadlineSatisfied f

theorem dva_s5b_response_failure_requires_service
    (f : DVASection5BResponseFacts)
    (h : DVASection5BInformationResponseFailure f) :
    f.directionServedOnProvider := h.1

theorem dva_s5b_response_failure_requires_uncancelled_direction
    (f : DVASection5BResponseFacts)
    (h : DVASection5BInformationResponseFailure f) :
    ¬ f.directionCancelled := by
  rcases h with ⟨_, hNotCancelled, _⟩
  exact hNotCancelled

theorem dva_s5b_response_failure_requires_missing_or_late_information
    (f : DVASection5BResponseFacts)
    (h : DVASection5BInformationResponseFailure f) :
    ¬ DVASection5BResponseDeadlineSatisfied f := by
  rcases h with ⟨_, _, hDeadline⟩
  exact hDeadline

theorem dva_s5b_response_deadline_is_five_ordinary_court_days_without_extension
    (f : DVASection5BResponseFacts)
    (hNoExtension : ¬ f.extensionGranted)
    (hDeadline : DVASection5BResponseDeadlineSatisfied f) :
    f.informationFurnishedToCourt ∧ f.ordinaryCourtDaysFromService ≤ 5 := by
  rcases hDeadline with ⟨hInformation,hWindow⟩
  rcases hWindow with hExtended | hDefault
  · exact False.elim (hNoExtension hExtended.1)
  · exact ⟨hInformation,hDefault.2⟩

theorem dva_s5b_extension_is_exactly_five_additional_ordinary_court_days
    (f : DVASection5BResponseFacts)
    (hValid : DVASection5BExtensionValid f)
    (hGranted : f.extensionGranted) :
    f.furtherOrdinaryCourtDaysAllowed = 5 :=
  (hValid hGranted).2.2

theorem dva_s5b_extension_cannot_exceed_five_additional_ordinary_court_days
    (f : DVASection5BResponseFacts)
    (hValid : DVASection5BExtensionValid f)
    (hGranted : f.extensionGranted) :
    f.furtherOrdinaryCourtDaysAllowed ≤ 5 := by
  rw [dva_s5b_extension_is_exactly_five_additional_ordinary_court_days f hValid hGranted]
  exact Nat.le_refl 5

/-- The four affidavit sources enumerated by s 5B(11)(b). -/
inductive DVASection5BFalseAffidavitSource
  | directionUnderSection5B1b
  | providerApplicationUnderSection5B3b
  | removalOrderChallengeUnderSection5B6b
  | additionalEvidenceUnderSection5B6c
  deriving DecidableEq, Repr

def dvaSection5BFalseAffidavitSources :
    List DVASection5BFalseAffidavitSource :=
  [ .directionUnderSection5B1b
  , .providerApplicationUnderSection5B3b
  , .removalOrderChallengeUnderSection5B6b
  , .additionalEvidenceUnderSection5B6c ]

theorem dva_s5b11_b_false_affidavit_has_four_enacted_sources :
    dvaSection5BFalseAffidavitSources.length = 4 := by decide

/-- Section 5B(11)(b): a materially false statement in an affidavit under
one of the four subsections expressly enumerated by the offence paragraph. -/
structure DVASection5BFalseAffidavitFacts where
  affidavitSource : DVASection5BFalseAffidavitSource
  statementFalseInMaterialRespect : Prop

def DVASection5BMateriallyFalseAffidavitOffence
    (f : DVASection5BFalseAffidavitFacts) : Prop :=
  f.affidavitSource ∈ dvaSection5BFalseAffidavitSources ∧
    f.statementFalseInMaterialRespect

/-- The two order sources expressly covered by s 5B(11)(c). -/
inductive DVASection5BRemovalOrderSource
  | initialOrderUnderSection5B6a
  | variationOrderUnderSection5B6d
  deriving DecidableEq, Repr

def dvaSection5BRemovalOrderSources :
    List DVASection5BRemovalOrderSource :=
  [ .initialOrderUnderSection5B6a
  , .variationOrderUnderSection5B6d ]

theorem dva_s5b11_c_removal_offence_has_two_enacted_order_sources :
    dvaSection5BRemovalOrderSources.length = 2 := by decide

/-- Section 5B(11)(c): failure to comply with a served original removal order
under s 5B(6)(a) or variation order under s 5B(6)(d). -/
structure DVASection5BRemovalOrderFacts where
  orderSource : DVASection5BRemovalOrderSource
  removalOrDisablingOrderServedOnProvider : Prop
  removalOrDisablingOrderCompliedWith : Prop

def DVASection5BRemovalOrderFailure
    (f : DVASection5BRemovalOrderFacts) : Prop :=
  f.orderSource ∈ dvaSection5BRemovalOrderSources ∧
    f.removalOrDisablingOrderServedOnProvider ∧
    ¬ f.removalOrDisablingOrderCompliedWith

/-- Section 5B(7): electronic notification to the respondent within 48 hours
after the provider furnishes information to the court, with the information,
direction reference number and issuing court address. -/
structure DVASection5BRespondentNotificationFacts where
  informationFurnishedToCourt : Prop
  /-- Identity of the direction under which the information was furnished. -/
  directionIdentity : Nat
  /-- Identity of the information furnished to the court. -/
  informationFurnishedIdentity : Nat
  /-- Identity of the information actually supplied to the respondent. -/
  informationProvidedIdentity : Nat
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
  /-- Identity of the information conveyed in the electronic notification. -/
  electronicCommunicationInformationIdentity : Nat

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
    f.informationProvidedIdentity = f.informationFurnishedIdentity ∧
    f.directionReferenceNumberIncluded ∧
    f.issuingCourtAddressIncluded ∧
    DVASection5BRespondentNotificationElectronicCommunicationQualifies f ∧
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      f.notificationProviderFacts ∧
    f.informationProviderIdentity =
      f.notificationProviderFacts.providerIdentity ∧
    f.electronicCommunicationInformationIdentity =
      f.informationProvidedIdentity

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
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1⟩

theorem dva_s5b_notification_requires_same_information_identity
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    f.informationProvidedIdentity = f.informationFurnishedIdentity :=
  h.2.2.2.2.1

theorem dva_s5b_notification_rejects_different_information_identity
    (f : DVASection5BRespondentNotificationFacts)
    (hMismatch : f.informationProvidedIdentity ≠ f.informationFurnishedIdentity) :
    ¬ DVASection5BRespondentNotificationDutySatisfied f := by
  intro h
  exact hMismatch (dva_s5b_notification_requires_same_information_identity f h)

theorem dva_s5b_notification_compliance_requires_typed_electronic_communication
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    DVASection5BRespondentNotificationElectronicCommunicationQualifies f :=
  h.2.2.2.2.2.2.2.1

example : DVASection5BMateriallyFalseAffidavitOffence
    { affidavitSource := .providerApplicationUnderSection5B3b
      statementFalseInMaterialRespect := True } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence,
    dvaSection5BFalseAffidavitSources]

example : DVASection5BMateriallyFalseAffidavitOffence
    { affidavitSource := .removalOrderChallengeUnderSection5B6b
      statementFalseInMaterialRespect := True } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence,
    dvaSection5BFalseAffidavitSources]

example : DVASection5BMateriallyFalseAffidavitOffence
    { affidavitSource := .additionalEvidenceUnderSection5B6c
      statementFalseInMaterialRespect := True } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence,
    dvaSection5BFalseAffidavitSources]

example : ¬ DVASection5BMateriallyFalseAffidavitOffence
    { affidavitSource := .directionUnderSection5B1b
      statementFalseInMaterialRespect := False } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence,
    dvaSection5BFalseAffidavitSources]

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
  h.2.2.2.2.2.2.2.2.2.1

theorem dva_s5b_notification_channel_carries_the_provided_information
    (f : DVASection5BRespondentNotificationFacts)
    (h : DVASection5BRespondentNotificationDutySatisfied f) :
    f.electronicCommunicationInformationIdentity = f.informationProvidedIdentity :=
  h.2.2.2.2.2.2.2.2.2.2

theorem dva_s5b_notification_rejects_channel_with_different_information
    (f : DVASection5BRespondentNotificationFacts)
    (hMismatch :
      f.electronicCommunicationInformationIdentity ≠ f.informationProvidedIdentity) :
    ¬ DVASection5BRespondentNotificationDutySatisfied f := by
  intro h
  exact hMismatch
    (dva_s5b_notification_channel_carries_the_provided_information f h)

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
        directionCancelled := False
        informationFurnishedToCourt := False
        informationIdentity := 500
        communicationIdentity := 20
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
        directionCancelled := False
        informationFurnishedToCourt := True
        informationIdentity := 500
        communicationIdentity := 20
        ordinaryCourtDaysFromService := 5
        extensionGranted := False
        extensionAffidavitFiled := False
        cannotProvideWithinInitialPeriod := False
        furtherOrdinaryCourtDaysAllowed := 0 } := by
  simp [DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied]

example :
    DVASection5BRemovalOrderFailure
      { orderSource := .initialOrderUnderSection5B6a
        removalOrDisablingOrderServedOnProvider := True
        removalOrDisablingOrderCompliedWith := False } := by
  simp [DVASection5BRemovalOrderFailure,dvaSection5BRemovalOrderSources]

example :
    DVASection5BRemovalOrderFailure
      { orderSource := .variationOrderUnderSection5B6d
        removalOrDisablingOrderServedOnProvider := True
        removalOrDisablingOrderCompliedWith := False } := by
  simp [DVASection5BRemovalOrderFailure,dvaSection5BRemovalOrderSources]

example :
    ¬ DVASection5BRemovalOrderFailure
      { orderSource := .variationOrderUnderSection5B6d
        removalOrDisablingOrderServedOnProvider := True
        removalOrDisablingOrderCompliedWith := True } := by
  simp [DVASection5BRemovalOrderFailure,dvaSection5BRemovalOrderSources]

example :
    DVASection5BRespondentNotificationFailure
      { informationFurnishedToCourt := True
        directionIdentity := 100
        informationFurnishedIdentity := 500
        informationProvidedIdentity := 500
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 149
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationInformationIdentity := 500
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
        directionCancelled := False
        informationFurnishedToCourt := True
        informationIdentity := 500
        communicationIdentity := 20
        ordinaryCourtDaysFromService := 10
        extensionGranted := True
        extensionAffidavitFiled := True
        cannotProvideWithinInitialPeriod := True
        furtherOrdinaryCourtDaysAllowed := 5 } := by
  simp [DVASection5BResponseDeadlineSatisfied,DVASection5BExtensionValid]

example :
    DVASection5BInformationResponseFailure
      { directionServedOnProvider := True
        directionCancelled := False
        informationFurnishedToCourt := True
        informationIdentity := 500
        communicationIdentity := 20
        ordinaryCourtDaysFromService := 11
        extensionGranted := True
        extensionAffidavitFiled := True
        cannotProvideWithinInitialPeriod := True
        furtherOrdinaryCourtDaysAllowed := 6 } := by
  simp [DVASection5BInformationResponseFailure,
    DVASection5BResponseDeadlineSatisfied,DVASection5BExtensionValid]

example :
    DVASection5BMateriallyFalseAffidavitOffence
      { affidavitSource := .directionUnderSection5B1b
        statementFalseInMaterialRespect := True } := by
  simp [DVASection5BMateriallyFalseAffidavitOffence,
    dvaSection5BFalseAffidavitSources]

example :
    DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        directionIdentity := 100
        informationFurnishedIdentity := 500
        informationProvidedIdentity := 500
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationInformationIdentity := 500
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
        directionIdentity := 100
        informationFurnishedIdentity := 500
        informationProvidedIdentity := 500
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := none
        electronicCommunicationInformationIdentity := 0
        electronicCommunicationDisclosedToRespondent := True
        informationProvidedToRespondent := True
        directionReferenceNumberIncluded := True
        issuingCourtAddressIncluded := True } := by
  simp [DVASection5BRespondentNotificationDutySatisfied,
    DVASection5BRespondentNotificationElectronicCommunicationQualifies]

example :
    ¬ DVASection5BRespondentNotificationDutySatisfied
      { informationFurnishedToCourt := True
        directionIdentity := 100
        informationFurnishedIdentity := 500
        informationProvidedIdentity := 500
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 1510
        electronicCommunicationRecipientIdentity := 21
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationInformationIdentity := 500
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
        directionIdentity := 100
        informationFurnishedIdentity := 500
        informationProvidedIdentity := 500
        informationFurnishedToCourtAtHour := 100
        respondentNotifiedAtHour := some 148
        respondentIdentity := 20
        notificationProviderFacts := s5bRespondentNotificationProviderFixture
        informationProviderIdentity := 999
        electronicCommunicationRecipientIdentity := 20
        electronicCommunicationUsed := True
        electronicCommunicationFacts := some s5bRespondentNotificationCommunicationFixture
        electronicCommunicationInformationIdentity := 500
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


/-! ## Sections 5B(3)(b)–(4) — provider extension/cancellation applications -/

inductive DVASection5BProviderApplicationKind
  | extension
  | cancellation
  deriving DecidableEq, Repr

structure DVASection5BProviderApplicationFacts where
  directionServedOnProvider : Prop
  directionIdentity : Nat
  servedDirectionIdentity : Nat
  /-- Identity of this particular provider application, distinct from the direction it concerns. -/
  applicationIdentity : Nat
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  applicationProviderIdentity : Nat
  applicationInPrescribedManner : Prop
  applicationAffidavitInPrescribedForm : Prop
  applicationKind : DVASection5BProviderApplicationKind
  cannotProvideInformationTimeously : Prop
  extensionPeriodRequestedInOrdinaryCourtDays : Nat
  providesServiceToComplainant : Prop
  providesServiceToRespondent : Prop
  requestedInformationAvailableInRecords : Prop
  serviceUsedToHostCommunication : Prop
  serviceUsedToDiscloseCommunication : Prop

/-- A provider application under s 5B(3)(b) must be made by the directed
provider, in the prescribed manner and by prescribed-form affidavit. The
extension route requires inability to provide timeously and a further period
of exactly five ordinary court days. The cancellation route requires at least
one of the three enacted grounds. -/
def DVASection5BProviderApplicationQualifies
    (f : DVASection5BProviderApplicationFacts) : Prop :=
  f.directionServedOnProvider ∧
  f.directionIdentity = f.servedDirectionIdentity ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  f.applicationProviderIdentity = f.providerFacts.providerIdentity ∧
  f.applicationInPrescribedManner ∧
  f.applicationAffidavitInPrescribedForm ∧
  (match f.applicationKind with
    | .extension =>
        f.cannotProvideInformationTimeously ∧
          f.extensionPeriodRequestedInOrdinaryCourtDays = 5
    | .cancellation =>
        (¬ f.providesServiceToComplainant ∨
          ¬ f.providesServiceToRespondent) ∨
        ¬ f.requestedInformationAvailableInRecords ∨
        ¬ f.serviceUsedToHostCommunication ∨
        ¬ f.serviceUsedToDiscloseCommunication)

theorem dva_s5b_provider_application_binds_same_served_direction_and_provider
    (f : DVASection5BProviderApplicationFacts)
    (h : DVASection5BProviderApplicationQualifies f) :
    f.directionIdentity = f.servedDirectionIdentity ∧
      f.applicationProviderIdentity = f.providerFacts.providerIdentity := by
  rcases h with ⟨_, hDirection, _, hProvider, _, _, _⟩
  exact ⟨hDirection, hProvider⟩

theorem dva_s5b_extension_application_requires_inability_and_five_days
    (f : DVASection5BProviderApplicationFacts)
    (h : DVASection5BProviderApplicationQualifies f)
    (hExtension : f.applicationKind = .extension) :
    f.cannotProvideInformationTimeously ∧
      f.extensionPeriodRequestedInOrdinaryCourtDays = 5 := by
  unfold DVASection5BProviderApplicationQualifies at h
  rw [hExtension] at h
  exact h.2.2.2.2.2.2

theorem dva_s5b_cancellation_application_requires_enacted_ground
    (f : DVASection5BProviderApplicationFacts)
    (h : DVASection5BProviderApplicationQualifies f)
    (hCancellation : f.applicationKind = .cancellation) :
    (¬ f.providesServiceToComplainant ∨
      ¬ f.providesServiceToRespondent) ∨
    ¬ f.requestedInformationAvailableInRecords ∨
    ¬ f.serviceUsedToHostCommunication ∨
    ¬ f.serviceUsedToDiscloseCommunication := by
  unfold DVASection5BProviderApplicationQualifies at h
  rw [hCancellation] at h
  exact h.2.2.2.2.2.2

structure DVASection5BProviderApplicationDecisionFacts where
  applicationFacts : DVASection5BProviderApplicationFacts
  decisionKind : DVASection5BProviderApplicationKind
  decisionDirectionIdentity : Nat
  decisionProviderIdentity : Nat
  courtConsideredApplication : Prop
  additionalEvidenceRequested : Prop
  additionalEvidenceRequestInPrescribedManner : Prop
  additionalEvidenceProvidedByAffidavit : Prop
  courtDecisionGiven : Prop
  courtGrantedRequestedRelief : Prop
  providerInformedOfOutcomeInPrescribedFormAndManner : Prop
  providerInformedOutcomeMatchesDecision : Prop

/-- Section 5B(4): after receipt of an extension/cancellation application the
court must consider it, decide it and notify the same provider of the outcome.
Any additional evidence requested is requested in the prescribed manner and
provided by affidavit. -/
def DVASection5BProviderApplicationDecisionCompliant
    (f : DVASection5BProviderApplicationDecisionFacts) : Prop :=
  DVASection5BProviderApplicationQualifies f.applicationFacts ∧
  f.decisionKind = f.applicationFacts.applicationKind ∧
  f.decisionDirectionIdentity = f.applicationFacts.directionIdentity ∧
  f.decisionProviderIdentity = f.applicationFacts.applicationProviderIdentity ∧
  f.courtConsideredApplication ∧
  (f.additionalEvidenceRequested →
    f.additionalEvidenceRequestInPrescribedManner ∧
      f.additionalEvidenceProvidedByAffidavit) ∧
  f.courtDecisionGiven ∧
  f.providerInformedOfOutcomeInPrescribedFormAndManner ∧
  f.providerInformedOutcomeMatchesDecision

theorem dva_s5b_provider_application_decision_requires_consideration_decision_and_notice
    (f : DVASection5BProviderApplicationDecisionFacts)
    (h : DVASection5BProviderApplicationDecisionCompliant f) :
    f.courtConsideredApplication ∧
      f.courtDecisionGiven ∧
      f.providerInformedOfOutcomeInPrescribedFormAndManner ∧
      f.providerInformedOutcomeMatchesDecision := by
  rcases h with ⟨_, _, _, _, hConsidered, _, hDecision, hNotice, hMatches⟩
  exact ⟨hConsidered, hDecision, hNotice, hMatches⟩

theorem dva_s5b_provider_application_additional_evidence_is_conditional_affidavit
    (f : DVASection5BProviderApplicationDecisionFacts)
    (h : DVASection5BProviderApplicationDecisionCompliant f)
    (hRequested : f.additionalEvidenceRequested) :
    f.additionalEvidenceRequestInPrescribedManner ∧
      f.additionalEvidenceProvidedByAffidavit := by
  rcases h with ⟨_, _, _, _, _, hEvidence, _, _, _⟩
  exact hEvidence hRequested

/-! ## Section 5B(5) — information is evidence available under s 5(1) -/

structure DVASection5BInformationEvidenceFacts where
  informationFurnishedUnderSection5B1b : Prop
  informationIdentity : Nat
  evidenceItemIdentity : Nat
  originatingSection4ApplicationIdentity : Nat
  section5_1ApplicationIdentity : Nat
  evidenceAvailableForSection5_1Consideration : Prop

def DVASection5BInformationEvidenceLinked
    (f : DVASection5BInformationEvidenceFacts) : Prop :=
  f.informationFurnishedUnderSection5B1b →
    f.informationIdentity = f.evidenceItemIdentity ∧
      f.originatingSection4ApplicationIdentity =
        f.section5_1ApplicationIdentity ∧
      f.evidenceAvailableForSection5_1Consideration

theorem dva_s5b_5_furnished_information_forms_part_of_section5_1_evidence
    (f : DVASection5BInformationEvidenceFacts)
    (h : DVASection5BInformationEvidenceLinked f)
    (hFurnished : f.informationFurnishedUnderSection5B1b) :
    f.informationIdentity = f.evidenceItemIdentity ∧
      f.originatingSection4ApplicationIdentity =
        f.section5_1ApplicationIdentity ∧
      f.evidenceAvailableForSection5_1Consideration :=
  h hFurnished


/-! ## Section 5B(2) — prescribed service and alternative service -/

structure DVASection5BDirectionServiceFacts where
  courtFacts : DVASection1CourtFacts
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  directionIdentity : Nat
  directionIssued : Prop
  directionServedOnProvider : Prop
  directionIssuerCourtIdentity : Nat
  prescribedServiceMethodUsed : Prop
  courtSatisfiedPrescribedServiceNotPossible : Prop
  alternativeServiceAuthorisedByCourt : Prop
  alternativeServiceOrderCourtIdentity : Nat
  alternativeServiceFormAndMannerSpecifiedInOrder : Prop
  alternativeServiceEffectedAsSpecified : Prop

def DVASection5BDirectionServiceCompliant
    (f : DVASection5BDirectionServiceFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  f.directionIssued ∧
  f.directionServedOnProvider ∧
  f.directionIssuerCourtIdentity = f.courtFacts.courtIdentity ∧
  (f.prescribedServiceMethodUsed ∨
    (f.courtSatisfiedPrescribedServiceNotPossible ∧
      f.alternativeServiceAuthorisedByCourt ∧
      f.alternativeServiceOrderCourtIdentity = f.courtFacts.courtIdentity ∧
      f.alternativeServiceFormAndMannerSpecifiedInOrder ∧
      f.alternativeServiceEffectedAsSpecified))

theorem dva_s5b_2_service_requires_same_qualified_court_and_provider
    (f : DVASection5BDirectionServiceFacts)
    (h : DVASection5BDirectionServiceCompliant f) :
    DVASection1CourtQualifies f.courtFacts ∧
      DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts :=
  ⟨h.1, h.2.1⟩

theorem dva_s5b_2_alternative_service_requires_court_authorisation_and_order_specification
    (f : DVASection5BDirectionServiceFacts)
    (h : DVASection5BDirectionServiceCompliant f)
    (hNotPrescribed : ¬ f.prescribedServiceMethodUsed) :
    f.courtSatisfiedPrescribedServiceNotPossible ∧
      f.alternativeServiceAuthorisedByCourt ∧
      f.alternativeServiceOrderCourtIdentity = f.courtFacts.courtIdentity ∧
      f.alternativeServiceFormAndMannerSpecifiedInOrder ∧
      f.alternativeServiceEffectedAsSpecified := by
  rcases h with ⟨_, _, _, _, _, hService⟩
  rcases hService with hPrescribed | hAlternative
  · exact False.elim (hNotPrescribed hPrescribed)
  · exact hAlternative

structure DVASection5BResponseServiceLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat

def DVASection5BResponseServiceLinked
    (f : DVASection5BResponseServiceLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity

theorem dva_s5b_3_response_clock_is_bound_to_lawful_service
    (f : DVASection5BResponseServiceLinkFacts)
    (h : DVASection5BResponseServiceLinked f) :
    f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
      f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity :=
  ⟨h.2.2.1, h.2.2.2⟩

structure DVASection5BProviderApplicationServiceLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  applicationFacts : DVASection5BProviderApplicationFacts

def DVASection5BProviderApplicationServiceLinked
    (f : DVASection5BProviderApplicationServiceLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  DVASection5BProviderApplicationQualifies f.applicationFacts ∧
  f.applicationFacts.directionIdentity = f.serviceFacts.directionIdentity ∧
  f.applicationFacts.applicationProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity

theorem dva_s5b_3_provider_application_binds_same_served_direction_and_provider
    (f : DVASection5BProviderApplicationServiceLinkFacts)
    (h : DVASection5BProviderApplicationServiceLinked f) :
    f.applicationFacts.directionIdentity = f.serviceFacts.directionIdentity ∧
      f.applicationFacts.applicationProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity :=
  ⟨h.2.2.1, h.2.2.2⟩


/-! ## Sections 5B(3)–(4) — extension/cancellation outcome linked to response duty -/

/-- A granted cancellation removes the response duty; if cancellation is not
granted, the provider remains subject to the ordinary/validly extended
response deadline. -/
def DVASection5BResponseOrCancellationSatisfied
    (f : DVASection5BResponseFacts) : Prop :=
  f.directionCancelled ∨ DVASection5BResponseDeadlineSatisfied f

structure DVASection5BExtensionResponseLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  applicationDecisionFacts : DVASection5BProviderApplicationDecisionFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat

def DVASection5BExtensionResponseLinked
    (f : DVASection5BExtensionResponseLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  DVASection5BProviderApplicationDecisionCompliant f.applicationDecisionFacts ∧
  f.applicationDecisionFacts.applicationFacts.applicationKind = .extension ∧
  f.applicationDecisionFacts.applicationFacts.directionIdentity =
    f.serviceFacts.directionIdentity ∧
  f.applicationDecisionFacts.applicationFacts.applicationProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity ∧
  ¬ f.responseFacts.directionCancelled ∧
  f.responseFacts.extensionGranted =
    f.applicationDecisionFacts.courtGrantedRequestedRelief ∧
  f.responseFacts.extensionAffidavitFiled =
    f.applicationDecisionFacts.applicationFacts.applicationAffidavitInPrescribedForm ∧
  f.responseFacts.cannotProvideWithinInitialPeriod =
    f.applicationDecisionFacts.applicationFacts.cannotProvideInformationTimeously ∧
  (f.responseFacts.extensionGranted →
    f.responseFacts.furtherOrdinaryCourtDaysAllowed =
      f.applicationDecisionFacts.applicationFacts.extensionPeriodRequestedInOrdinaryCourtDays) ∧
  DVASection5BResponseDeadlineSatisfied f.responseFacts

theorem dva_s5b_extension_response_link_requires_deadline_compliance
    (f : DVASection5BExtensionResponseLinkFacts)
    (h : DVASection5BExtensionResponseLinked f) :
    DVASection5BResponseDeadlineSatisfied f.responseFacts :=
  h.2.2.2.2.2.2.2.2.2.2.2.2.2

structure DVASection5BCancellationResponseLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  applicationDecisionFacts : DVASection5BProviderApplicationDecisionFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat

def DVASection5BCancellationResponseLinked
    (f : DVASection5BCancellationResponseLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  DVASection5BProviderApplicationDecisionCompliant f.applicationDecisionFacts ∧
  f.applicationDecisionFacts.applicationFacts.applicationKind = .cancellation ∧
  f.applicationDecisionFacts.applicationFacts.directionIdentity =
    f.serviceFacts.directionIdentity ∧
  f.applicationDecisionFacts.applicationFacts.applicationProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity ∧
  f.responseFacts.directionCancelled =
    f.applicationDecisionFacts.courtGrantedRequestedRelief ∧
  DVASection5BResponseOrCancellationSatisfied f.responseFacts

theorem dva_s5b_cancelled_direction_is_not_provider_response_failure
    (f : DVASection5BResponseFacts)
    (hCancelled : f.directionCancelled) :
    ¬ DVASection5BInformationResponseFailure f := by
  intro hFailure
  rcases hFailure with ⟨_, hNotCancelled, _⟩
  exact hNotCancelled hCancelled

end DomesticViolenceAct
