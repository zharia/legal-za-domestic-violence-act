import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.ElectronicServiceProvider
import DVAActOnly.Minister
import DVAActOnly.Court
import DVAActOnly.Section5BProviderDuties
import DVAActOnly.Section5BRemovalOrderLink

namespace DomesticViolenceAct

/-!
# DVA section 5B(8)–(10): provider register, tariff categories and costs

Only the statutory duties and categories are represented. The contents of
prescribed manners, Gazette instruments, tariff schedules and external
resource rules are not imported or modelled.
-/

/-- Section 5B(8) names the Director-General: Communications and Digital
Technologies expressly. This is not the unqualified section 1
Director-General: Justice and Constitutional Development. -/
inductive DVASection5BRegisterDirectorGeneralOffice
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

def dvaSection5BRegisterDirectorGeneralOffice :
    DVASection5BRegisterDirectorGeneralOffice :=
  .communicationsAndDigitalTechnologies

inductive DVASection5BProviderRegisterParticular
  | providerName
  | physicalAddress
  | postalAddress
  | electronicMailAddress
  | telephoneNumber
  | facsimileNumber
  | responsiblePersons
  deriving DecidableEq, Repr

structure DVASection5BProviderRegisterEntryFacts where
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  canProvideInformationUnderSection5B1b : Prop
  /-- Ability to furnish the s 5B(1)(b) information to an individual
  DVA-defined court. -/
  canProvideInformationToCourt : DVASection1CourtFacts → Prop
  providerName : String
  physicalAddress : String
  postalAddress : String
  electronicMailAddress : String
  telephoneNumber : String
  facsimileNumber : String
  responsiblePersons : List Nat

def DVASection5BProviderRegisterEntryQualifies
    (f : DVASection5BProviderRegisterEntryFacts) : Prop :=
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  f.canProvideInformationUnderSection5B1b ∧
  (∀ courtFacts, DVASection1CourtQualifies courtFacts →
    f.canProvideInformationToCourt courtFacts) ∧
  f.providerName ≠ "" ∧
  f.physicalAddress ≠ "" ∧
  f.postalAddress ≠ "" ∧
  f.electronicMailAddress ≠ "" ∧
  f.telephoneNumber ≠ "" ∧
  f.facsimileNumber ≠ "" ∧
  f.responsiblePersons ≠ []

theorem dva_s5b8_register_entry_requires_information_for_every_DVA_court
    (entry : DVASection5BProviderRegisterEntryFacts)
    (h : DVASection5BProviderRegisterEntryQualifies entry)
    (courtFacts : DVASection1CourtFacts)
    (hCourt : DVASection1CourtQualifies courtFacts) :
    entry.canProvideInformationToCourt courtFacts :=
  h.2.2.1 courtFacts hCourt

structure DVASection5BProviderRegisterFacts where
  directorGeneralIdentity : Nat
  directorGeneralOffice : DVASection5BRegisterDirectorGeneralOffice
  listCompiledAndMaintained : Prop
  entries : List DVASection5BProviderRegisterEntryFacts
  /-- The Act's own eligibility class: providers able to furnish the
  information required under s 5B(1)(b). No external capability test is
  imported. -/
  providerCanProvideInformation :
    DVASection1ElectronicCommunicationsServiceProviderFacts → Prop

def DVASection5BProviderRegisterQualifies
    (f : DVASection5BProviderRegisterFacts) : Prop :=
  f.directorGeneralOffice = dvaSection5BRegisterDirectorGeneralOffice ∧
  f.listCompiledAndMaintained ∧
  (∀ entry, entry ∈ f.entries →
    DVASection5BProviderRegisterEntryQualifies entry ∧
      (entry.canProvideInformationUnderSection5B1b ↔
        f.providerCanProvideInformation entry.providerFacts)) ∧
  (∀ providerFacts,
    DVASection1ElectronicCommunicationsServiceProviderQualifies providerFacts →
    f.providerCanProvideInformation providerFacts →
    ∃ entry, entry ∈ f.entries ∧
      entry.providerFacts.providerIdentity = providerFacts.providerIdentity)


theorem dva_s5b8_register_includes_every_eligible_provider
    (f : DVASection5BProviderRegisterFacts)
    (h : DVASection5BProviderRegisterQualifies f)
    (providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (hProvider : DVASection1ElectronicCommunicationsServiceProviderQualifies providerFacts)
    (hAble : f.providerCanProvideInformation providerFacts) :
    ∃ entry, entry ∈ f.entries ∧
      entry.providerFacts.providerIdentity = providerFacts.providerIdentity :=
  h.2.2.2 providerFacts hProvider hAble

structure DVASection5BProviderRegisterChangeFacts where
  directorGeneralOffice : DVASection5BRegisterDirectorGeneralOffice
  providerFacts : DVASection1ElectronicCommunicationsServiceProviderFacts
  changedParticular : DVASection5BProviderRegisterParticular
  /-- Identity of the provider's change-notification event. -/
  changeNotificationIdentity : Nat
  broughtToDirectorGeneralAttention : Prop
  inPrescribedManner : Prop
  withoutUndueDelay : Prop

def DVASection5BProviderRegisterChangeDutySatisfied
    (f : DVASection5BProviderRegisterChangeFacts) : Prop :=
  f.directorGeneralOffice = dvaSection5BRegisterDirectorGeneralOffice ∧
  DVASection1ElectronicCommunicationsServiceProviderQualifies f.providerFacts ∧
  f.broughtToDirectorGeneralAttention ∧
  f.inPrescribedManner ∧
  f.withoutUndueDelay

structure DVASection5BProviderRegisterAvailabilityFacts where
  directorGeneralIdentity : Nat
  directorGeneralOffice : DVASection5BRegisterDirectorGeneralOffice
  /-- Identity of the list/amendments provision event to all courts. -/
  listProvisionIdentity : Nat
  /-- Statutory summary assertion that the list and amendments are made
  available to all courts. -/
  listAndSubsequentAmendmentsAvailableToAllCourts : Prop
  /-- Availability evidence for an individual DVA-defined court. -/
  listAvailableToCourt : DVASection1CourtFacts → Prop
  /-- The universal recipient class is the set of courts qualified by the
  current DVA section 1 definition, not an untyped collection of institutions. -/
  allDvaCourtsHaveList :
    ∀ courtFacts, DVASection1CourtQualifies courtFacts →
      listAvailableToCourt courtFacts
  inPrescribedManner : Prop
  withoutUndueDelay : Prop

def DVASection5BProviderRegisterAvailabilityDutySatisfied
    (f : DVASection5BProviderRegisterAvailabilityFacts) : Prop :=
  f.directorGeneralOffice = dvaSection5BRegisterDirectorGeneralOffice ∧
  f.listAndSubsequentAmendmentsAvailableToAllCourts ∧
  f.inPrescribedManner ∧
  f.withoutUndueDelay

theorem dva_s5b8d_availability_requires_every_DVA_qualified_court
    (f : DVASection5BProviderRegisterAvailabilityFacts)
    (h : DVASection5BProviderRegisterAvailabilityDutySatisfied f)
    (courtFacts : DVASection1CourtFacts)
    (hCourt : DVASection1CourtQualifies courtFacts) :
    f.listAndSubsequentAmendmentsAvailableToAllCourts ∧
      f.listAvailableToCourt courtFacts :=
  ⟨h.2.1, f.allDvaCourtsHaveList courtFacts hCourt⟩

example (f : DVASection5BProviderRegisterAvailabilityFacts)
    (h : DVASection5BProviderRegisterAvailabilityDutySatisfied f)
    (courtFacts : DVASection1CourtFacts)
    (hCourt : DVASection1CourtQualifies courtFacts) :
    f.listAndSubsequentAmendmentsAvailableToAllCourts ∧
      f.listAvailableToCourt courtFacts :=
  dva_s5b8d_availability_requires_every_DVA_qualified_court f h courtFacts hCourt

example (f : DVASection5BProviderRegisterAvailabilityFacts)
    (courtFacts : DVASection1CourtFacts)
    (hNotCourt : ¬ DVASection1CourtQualifies courtFacts) :
    ¬ (DVASection1CourtQualifies courtFacts ∧
      f.listAvailableToCourt courtFacts) := by
  intro hUse
  exact hNotCourt hUse.1

inductive DVASection5BTariffCategory
  | informationUnderSection5B1b
  | informationUnderSection5B7
  | removalOrDisablingAccessUnderSection5B6a
  deriving DecidableEq, Repr

def dvaSection5BTariffCategories : List DVASection5BTariffCategory :=
  [ .informationUnderSection5B1b
  , .informationUnderSection5B7
  , .removalOrDisablingAccessUnderSection5B6a ]

theorem dva_s5b9_has_three_tariff_categories :
    dvaSection5BTariffCategories.length = 3 := by decide

structure DVASection5BTariffPrescriptionFacts where
  ministerFacts : DVASection1MinisterFacts
  noticePublishedInGazette : Prop
  reasonableTariffsPrescribed : Prop
  prescribedCategories : List DVASection5BTariffCategory

def DVASection5BTariffPrescriptionQualifies
    (f : DVASection5BTariffPrescriptionFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.noticePublishedInGazette ∧
  f.reasonableTariffsPrescribed ∧
  ∀ category, category ∈ dvaSection5BTariffCategories →
    category ∈ f.prescribedCategories

theorem dva_s5b9_tariff_prescription_requires_DVA_minister
    (f : DVASection5BTariffPrescriptionFacts)
    (h : DVASection5BTariffPrescriptionQualifies f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.1

theorem dva_s5b9_tariff_prescription_requires_Gazette_notice
    (f : DVASection5BTariffPrescriptionFacts)
    (h : DVASection5BTariffPrescriptionQualifies f) :
    f.noticePublishedInGazette :=
  h.2.1

structure DVASection5BCostLiabilityFacts where
  complainantIdentity : Nat
  directionFacts : DVASection5BDirectionGatewayFacts
  /-- The direction under which s 5B(1)(b) particulars were furnished. -/
  directionIdentity : Nat
  costDirectionIdentity : Nat
  /-- The distinct cost event for furnishing the s 5B(1)(b) particulars. -/
  informationProvisionCostEventIdentity : Nat
  costProviderIdentity : Nat
  costCommunicationIdentity : Nat
  informationProvisionCostsActuallyIncurred : Prop
  /-- The s 5B(7) notification is a separate event, even though it is
  performed by the provider that furnished the s 5B(1)(b) information. -/
  notificationCostEventIdentity : Nat
  notificationFacts : Option DVASection5BRespondentNotificationFacts
  notificationCostsActuallyIncurred : Prop
  /-- Removal costs attach to the provider and communication named by the
  s 5B(6)(a) order; this provider may be a hosting provider distinct from the
  provider directed to furnish particulars. -/
  removalCostEventIdentity : Nat
  removalOrderFacts : Option DVASection5BRemovalOrderTargetFacts
  removalCostOrderIdentity : Nat
  removalCostProviderIdentity : Nat
  removalCostCommunicationIdentity : Nat
  removalCostsActuallyIncurred : Prop
  complainantLiableForCosts : Prop
  costCategories : List DVASection5BTariffCategory

def DVASection5BCostDirectionContextQualifies
    (f : DVASection5BCostLiabilityFacts) : Prop :=
  DVASection5BDirectionGatewayQualifies f.directionFacts ∧
  0 < f.directionIdentity ∧
  f.costDirectionIdentity = f.directionIdentity ∧
  f.complainantIdentity = f.directionFacts.complainantIdentity

def DVASection5BCostLiabilityQualifies
    (f : DVASection5BCostLiabilityFacts) : Prop :=
  ((f.informationProvisionCostsActuallyIncurred ∨
      f.notificationCostsActuallyIncurred) →
    DVASection5BCostDirectionContextQualifies f) ∧
  (f.informationProvisionCostsActuallyIncurred →
    (0 < f.informationProvisionCostEventIdentity ∧
      f.costProviderIdentity =
        f.directionFacts.directedProviderFacts.providerIdentity ∧
      f.costCommunicationIdentity =
        f.directionFacts.communicationFacts.communicationIdentity)) ∧
  (f.notificationCostsActuallyIncurred →
    (0 < f.notificationCostEventIdentity ∧
      ∃ notificationFacts,
        f.notificationFacts = some notificationFacts ∧
        DVASection5BRespondentNotificationDutySatisfied notificationFacts ∧
        notificationFacts.directionIdentity = f.directionIdentity ∧
        notificationFacts.informationProviderIdentity =
          f.directionFacts.directedProviderFacts.providerIdentity)) ∧
  (f.removalCostsActuallyIncurred →
    (0 < f.removalCostEventIdentity ∧
      ∃ removalFacts,
        f.removalOrderFacts = some removalFacts ∧
        DVASection5BRemovalOrderTargetQualifies removalFacts ∧
        f.complainantIdentity = removalFacts.protectionOrderComplainantIdentity ∧
        f.removalCostOrderIdentity = removalFacts.removalOrderIdentity ∧
        f.removalCostProviderIdentity = removalFacts.orderedProviderIdentity ∧
        f.removalCostCommunicationIdentity =
          removalFacts.orderedCommunicationIdentity)) ∧
  (f.informationProvisionCostsActuallyIncurred ∨
    f.notificationCostsActuallyIncurred ∨ f.removalCostsActuallyIncurred) ∧
  (f.informationProvisionCostsActuallyIncurred ∧ f.notificationCostsActuallyIncurred →
    f.informationProvisionCostEventIdentity ≠ f.notificationCostEventIdentity) ∧
  (f.informationProvisionCostsActuallyIncurred ∧ f.removalCostsActuallyIncurred →
    f.informationProvisionCostEventIdentity ≠ f.removalCostEventIdentity) ∧
  (f.notificationCostsActuallyIncurred ∧ f.removalCostsActuallyIncurred →
    f.notificationCostEventIdentity ≠ f.removalCostEventIdentity) ∧
  f.complainantLiableForCosts ∧
  (∀ category, category ∈ dvaSection5BTariffCategories →
    (category ∈ f.costCategories ↔
      match category with
      | .informationUnderSection5B1b => f.informationProvisionCostsActuallyIncurred
      | .informationUnderSection5B7 => f.notificationCostsActuallyIncurred
      | .removalOrDisablingAccessUnderSection5B6a => f.removalCostsActuallyIncurred))

theorem dva_s5b10_a_complainant_is_liable_for_incurred_costs
    (f : DVASection5BCostLiabilityFacts)
    (h : DVASection5BCostLiabilityQualifies f) :
    f.complainantLiableForCosts := by
  exact h.2.2.2.2.2.2.2.2.1

theorem dva_s5b10_a_costs_bind_each_category_to_its_statutory_event
    (f : DVASection5BCostLiabilityFacts)
    (h : DVASection5BCostLiabilityQualifies f) :
    (f.informationProvisionCostsActuallyIncurred →
      f.costProviderIdentity =
        f.directionFacts.directedProviderFacts.providerIdentity ∧
      f.costCommunicationIdentity =
        f.directionFacts.communicationFacts.communicationIdentity) ∧
    (f.notificationCostsActuallyIncurred →
      ∃ notificationFacts,
        f.notificationFacts = some notificationFacts ∧
        notificationFacts.informationProviderIdentity =
          f.directionFacts.directedProviderFacts.providerIdentity) ∧
    (f.removalCostsActuallyIncurred →
      ∃ removalFacts,
        f.removalOrderFacts = some removalFacts ∧
        f.complainantIdentity = removalFacts.protectionOrderComplainantIdentity ∧
        f.removalCostOrderIdentity = removalFacts.removalOrderIdentity ∧
        f.removalCostProviderIdentity = removalFacts.orderedProviderIdentity ∧
        f.removalCostCommunicationIdentity =
          removalFacts.orderedCommunicationIdentity) := by
  have hProvision := h.2.1
  have hNotification := h.2.2.1
  have hRemoval := h.2.2.2.1
  refine ⟨?_,?_,?_⟩
  · intro hIncurred
    exact ⟨(hProvision hIncurred).2.1,(hProvision hIncurred).2.2⟩
  · intro hIncurred
    obtain ⟨_hEvent, hExists⟩ := hNotification hIncurred
    rcases hExists with ⟨notificationFacts,hSome,_hDuty,_hDirection,hProvider⟩
    exact ⟨notificationFacts,hSome,hProvider⟩
  · intro hIncurred
    obtain ⟨_hEvent, hExists⟩ := hRemoval hIncurred
    rcases hExists with
      ⟨removalFacts,hSome,_hTarget,hComplainant,hOrder,hProvider,hCommunication⟩
    exact ⟨removalFacts,hSome,hComplainant,hOrder,hProvider,hCommunication⟩

theorem dva_s5b10_a_cost_categories_exactly_track_incurred_events
    (f : DVASection5BCostLiabilityFacts)
    (h : DVASection5BCostLiabilityQualifies f) :
    ∀ category, category ∈ dvaSection5BTariffCategories →
      (category ∈ f.costCategories ↔
        match category with
        | .informationUnderSection5B1b => f.informationProvisionCostsActuallyIncurred
        | .informationUnderSection5B7 => f.notificationCostsActuallyIncurred
        | .removalOrDisablingAccessUnderSection5B6a => f.removalCostsActuallyIncurred) :=
  h.2.2.2.2.2.2.2.2.2

structure DVASection5BCostAbilityInquiryFacts where
  courtHoldsInquiry : Prop
  courtFacts : DVASection1CourtFacts
  inquiryCourtIdentity : Nat
  heldAtAnyTime : Prop
  inquiryDeterminesAbilityToPayCosts : Prop
  meansOfComplainantConsidered : Prop
  courtIdentifiedOtherRelevantCircumstances : Prop
  otherRelevantCircumstancesConsidered : Prop

def DVASection5BCostAbilityInquiryQualifies
    (f : DVASection5BCostAbilityInquiryFacts) : Prop :=
  f.courtHoldsInquiry →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.inquiryCourtIdentity = f.courtFacts.courtIdentity ∧
      f.heldAtAnyTime ∧
      f.inquiryDeterminesAbilityToPayCosts ∧
      f.meansOfComplainantConsidered ∧
      (f.courtIdentifiedOtherRelevantCircumstances →
        f.otherRelevantCircumstancesConsidered))

theorem dva_s5b10_b_inquiry_purpose_is_ability_to_pay_costs
    (f : DVASection5BCostAbilityInquiryFacts)
    (h : DVASection5BCostAbilityInquiryQualifies f)
    (hHeld : f.courtHoldsInquiry) :
    f.inquiryDeterminesAbilityToPayCosts :=
  (h hHeld).2.2.2.1


theorem dva_s5b10_b_inquiry_requires_current_DVA_court
    (f : DVASection5BCostAbilityInquiryFacts)
    (h : DVASection5BCostAbilityInquiryQualifies f)
    (hHeld : f.courtHoldsInquiry) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.inquiryCourtIdentity = f.courtFacts.courtIdentity :=
  ⟨(h hHeld).1,(h hHeld).2.1⟩

theorem dva_s5b10_b_inquiry_rejects_nonqualifying_court
    (f : DVASection5BCostAbilityInquiryFacts)
    (hNotCourt : ¬ DVASection1CourtQualifies f.courtFacts)
    (hHeld : f.courtHoldsInquiry) :
    ¬ DVASection5BCostAbilityInquiryQualifies f := by
  intro h
  exact hNotCourt ((dva_s5b10_b_inquiry_requires_current_DVA_court
    f h hHeld).1)

structure DVASection5BCostPaymentOrderFacts where
  paymentOrderIdentity : Nat
  inquiryFacts : DVASection5BCostAbilityInquiryFacts
  inquiryConcluded : Prop
  courtMakesPaymentOrder : Prop
  orderAsCourtDeemsFit : Prop
  stateDirectedToPayCosts : Prop
  subjectToSection15 : Prop
  withinAvailableResources : Prop

def DVASection5BCostPaymentOrderQualifies
    (f : DVASection5BCostPaymentOrderFacts) : Prop :=
  0 < f.paymentOrderIdentity ∧
  f.inquiryFacts.courtHoldsInquiry ∧
  DVASection5BCostAbilityInquiryQualifies f.inquiryFacts ∧
  f.inquiryConcluded ∧
  f.courtMakesPaymentOrder ∧
  f.orderAsCourtDeemsFit ∧
  (f.stateDirectedToPayCosts →
    (f.subjectToSection15 ∧ f.withinAvailableResources))

theorem dva_s5b10_c_payment_order_requires_concluded_inquiry
    (f : DVASection5BCostPaymentOrderFacts)
    (h : DVASection5BCostPaymentOrderQualifies f) :
    f.inquiryFacts.courtHoldsInquiry ∧ f.inquiryConcluded :=
  ⟨h.2.1,h.2.2.2.1⟩

theorem dva_s5b10_c_state_payment_is_subject_to_section15_and_resources
    (f : DVASection5BCostPaymentOrderFacts)
    (h : DVASection5BCostPaymentOrderQualifies f)
    (hState : f.stateDirectedToPayCosts) :
    f.subjectToSection15 ∧ f.withinAvailableResources := by
  exact h.2.2.2.2.2.2 hState

private def s5bRegisterProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 30
    providerKind := .entity
    authorisationRoute := .licensed
    licensedUnderChapter3ToProvideService := True
    exemptedFromChapter3LicensingToProvideService := False
    serviceFacts :=
      { serviceIdentity := 31
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }


private def s5bRegisterEntryFixture : DVASection5BProviderRegisterEntryFacts :=
  { providerFacts := s5bRegisterProviderFixture
    canProvideInformationUnderSection5B1b := True
    canProvideInformationToCourt := fun _ => True
    providerName := "Provider"
    physicalAddress := "Physical address"
    postalAddress := "Postal address"
    electronicMailAddress := "provider@example.invalid"
    telephoneNumber := "000"
    facsimileNumber := "001"
    responsiblePersons := [12] }

private def s5bRegisterFactsFixture : DVASection5BProviderRegisterFacts :=
  { directorGeneralIdentity := 1
    directorGeneralOffice := .communicationsAndDigitalTechnologies
    listCompiledAndMaintained := True
    entries := [s5bRegisterEntryFixture]
    providerCanProvideInformation := fun providerFacts =>
      providerFacts.providerIdentity = 30 }

example : DVASection5BProviderRegisterQualifies s5bRegisterFactsFixture := by
  refine ⟨rfl, True.intro, ?_, ?_⟩
  · intro entry hEntry
    simp only [s5bRegisterFactsFixture, List.mem_singleton] at hEntry
    subst entry
    constructor
    · simp [DVASection5BProviderRegisterEntryQualifies,
        s5bRegisterEntryFixture,s5bRegisterProviderFixture,
        DVASection1ElectronicCommunicationsServiceProviderQualifies,
        DVASection1ElectronicCommunicationsServiceQualifies]
    · simp [s5bRegisterFactsFixture,s5bRegisterEntryFixture,s5bRegisterProviderFixture]
  · intro providerFacts hProvider hAble
    have hIdentity : providerFacts.providerIdentity = 30 := hAble
    refine ⟨s5bRegisterEntryFixture, ?_, ?_⟩
    · simp [s5bRegisterFactsFixture,s5bRegisterEntryFixture]
    · simp [s5bRegisterEntryFixture,s5bRegisterProviderFixture,hIdentity]

example : ¬ DVASection5BProviderRegisterQualifies
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listCompiledAndMaintained := True
      entries := []
      providerCanProvideInformation := fun providerFacts =>
        providerFacts.providerIdentity = 30 } := by
  intro h
  have hIncluded :=
    dva_s5b8_register_includes_every_eligible_provider
      _ h s5bRegisterProviderFixture
      (by simp [s5bRegisterProviderFixture,
        DVASection1ElectronicCommunicationsServiceProviderQualifies,
        DVASection1ElectronicCommunicationsServiceQualifies])
      (by simp [s5bRegisterProviderFixture])
  simp at hIncluded

example : DVASection5BProviderRegisterChangeDutySatisfied
    { directorGeneralOffice := .communicationsAndDigitalTechnologies
      providerFacts := s5bRegisterProviderFixture
      changedParticular := .electronicMailAddress
      changeNotificationIdentity := 100
      broughtToDirectorGeneralAttention := True
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterChangeDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice, s5bRegisterProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : ¬ DVASection5BProviderRegisterChangeDutySatisfied
    { directorGeneralOffice := .communicationsAndDigitalTechnologies
      providerFacts := s5bRegisterProviderFixture
      changedParticular := .electronicMailAddress
      changeNotificationIdentity := 100
      broughtToDirectorGeneralAttention := True
      inPrescribedManner := True
      withoutUndueDelay := False } := by
  simp [DVASection5BProviderRegisterChangeDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice, s5bRegisterProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

example : DVASection5BProviderRegisterAvailabilityDutySatisfied
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listProvisionIdentity := 200
      listAndSubsequentAmendmentsAvailableToAllCourts := True
      listAvailableToCourt := fun _ => True
      allDvaCourtsHaveList := by intro courtFacts hCourt; exact True.intro
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterAvailabilityDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice]

example : ¬ DVASection5BProviderRegisterAvailabilityDutySatisfied
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listProvisionIdentity := 200
      listAndSubsequentAmendmentsAvailableToAllCourts := False
      listAvailableToCourt := fun _ => True
      allDvaCourtsHaveList := by intro courtFacts hCourt; exact True.intro
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterAvailabilityDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice]

example : DVASection5BProviderRegisterEntryQualifies
    { providerFacts :=
        { providerIdentity := 10
          providerKind := .entity
          authorisationRoute := .licensed
          licensedUnderChapter3ToProvideService := True
          exemptedFromChapter3LicensingToProvideService := False
          serviceFacts :=
            { serviceIdentity := 11
              whollyConsistsOfConveyance := True
              mainlyConsistsOfConveyance := False
              conveyanceByAnyMeans := True
              conveysElectronicCommunication := True
              overElectronicCommunicationNetwork := True
              isBroadcastingServiceUnderReferencedDefinition := False } }
      canProvideInformationUnderSection5B1b := True
      canProvideInformationToCourt := fun _ => True
      providerName := "Provider"
      physicalAddress := "Physical address"
      postalAddress := "Postal address"
      electronicMailAddress := "provider@example.invalid"
      telephoneNumber := "000"
      facsimileNumber := "001"
      responsiblePersons := [12] } := by
  simp [DVASection5BProviderRegisterEntryQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

private def s5bQualifiedCourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 900
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5bRegisterEntryWithoutAllCourtCapability :
    DVASection5BProviderRegisterEntryFacts :=
  { s5bRegisterEntryFixture with
    canProvideInformationToCourt := fun _ => False }

example : ¬ DVASection5BProviderRegisterEntryQualifies
    { s5bRegisterEntryFixture with
      canProvideInformationToCourt := fun _ => False } := by
  intro hEntry
  have hCourt : DVASection1CourtQualifies s5bQualifiedCourtFixture := by
    simp [DVASection1CourtQualifies, s5bQualifiedCourtFixture]
  have hAvailable :=
    dva_s5b8_register_entry_requires_information_for_every_DVA_court
      _ hEntry s5bQualifiedCourtFixture hCourt
  exact hAvailable

example : ¬ DVASection5BProviderRegisterEntryQualifies
    s5bRegisterEntryWithoutAllCourtCapability := by
  intro hEntry
  have hCourt : DVASection1CourtQualifies s5bQualifiedCourtFixture := by
    simp [DVASection1CourtQualifies, s5bQualifiedCourtFixture]
  have hAvailable :=
    dva_s5b8_register_entry_requires_information_for_every_DVA_court
      s5bRegisterEntryWithoutAllCourtCapability hEntry
      s5bQualifiedCourtFixture hCourt
  exact hAvailable

example : ¬ DVASection5BProviderRegisterEntryQualifies
    { providerFacts :=
        { providerIdentity := 10
          providerKind := .entity
          authorisationRoute := .licensed
          licensedUnderChapter3ToProvideService := True
          exemptedFromChapter3LicensingToProvideService := False
          serviceFacts :=
            { serviceIdentity := 11
              whollyConsistsOfConveyance := True
              mainlyConsistsOfConveyance := False
              conveyanceByAnyMeans := True
              conveysElectronicCommunication := True
              overElectronicCommunicationNetwork := True
              isBroadcastingServiceUnderReferencedDefinition := False } }
      canProvideInformationUnderSection5B1b := True
      canProvideInformationToCourt := fun _ => True
      providerName := "Provider"
      physicalAddress := "Physical address"
      postalAddress := "Postal address"
      electronicMailAddress := "provider@example.invalid"
      telephoneNumber := "000"
      facsimileNumber := "001"
      responsiblePersons := [] } := by
  simp [DVASection5BProviderRegisterEntryQualifies]

example : DVASection5BTariffPrescriptionQualifies
    { ministerFacts :=
        { personIdentity := 1
          isCabinetMember := True
          responsibleForAdministrationOfJustice := True }
      noticePublishedInGazette := True
      reasonableTariffsPrescribed := True
      prescribedCategories := dvaSection5BTariffCategories } := by
  simp [DVASection5BTariffPrescriptionQualifies,
    DVASection1MinisterQualifies,dvaSection5BTariffCategories]

example : ¬ DVASection5BTariffPrescriptionQualifies
    { ministerFacts :=
        { personIdentity := 1
          isCabinetMember := True
          responsibleForAdministrationOfJustice := True }
      noticePublishedInGazette := False
      reasonableTariffsPrescribed := True
      prescribedCategories := dvaSection5BTariffCategories } := by
  simp [DVASection5BTariffPrescriptionQualifies,
    DVASection1MinisterQualifies,dvaSection5BTariffCategories]

private def s5bCostLiabilityFixture : DVASection5BCostLiabilityFacts :=
  { complainantIdentity := 40
    directionFacts := dvaSection5BParticularsTestFixture.directionGateway
    directionIdentity := 80
    costDirectionIdentity := 80
    informationProvisionCostEventIdentity := 801
    costProviderIdentity := 10
    costCommunicationIdentity := 20
    informationProvisionCostsActuallyIncurred := True
    notificationCostEventIdentity := 802
    notificationFacts := none
    notificationCostsActuallyIncurred := False
    removalCostEventIdentity := 803
    removalOrderFacts := none
    removalCostOrderIdentity := 0
    removalCostProviderIdentity := 0
    removalCostCommunicationIdentity := 0
    removalCostsActuallyIncurred := False
    complainantLiableForCosts := True
    costCategories := [.informationUnderSection5B1b] }

@[simp] private theorem s5bCostLiabilityFixture_gateway_qualifies :
    DVASection5BDirectionGatewayQualifies s5bCostLiabilityFixture.directionFacts := by
  simpa [s5bCostLiabilityFixture] using
    dva_s5b_particulars_fixture_gateway_qualifies

@[simp] private theorem s5bCostLiabilityFixture_direction_context_qualifies :
    DVASection5BCostDirectionContextQualifies s5bCostLiabilityFixture := by
  unfold DVASection5BCostDirectionContextQualifies
  refine ⟨s5bCostLiabilityFixture_gateway_qualifies, ?_, ?_, ?_⟩
  · change 0 < 80
    decide
  · change 80 = 80
    rfl
  · change 40 = 40
    rfl

@[simp] private theorem s5bCostLiabilityFixture_information_costs :
    s5bCostLiabilityFixture.informationProvisionCostsActuallyIncurred := by
  change True
  exact True.intro

@[simp] private theorem s5bCostLiabilityFixture_notification_costs :
    ¬ s5bCostLiabilityFixture.notificationCostsActuallyIncurred := by
  change ¬ False
  intro hFalse; exact False.elim hFalse

@[simp] private theorem s5bCostLiabilityFixture_information_event_identity :
    s5bCostLiabilityFixture.informationProvisionCostEventIdentity = 801 := rfl

@[simp] private theorem s5bCostLiabilityFixture_cost_provider :
    s5bCostLiabilityFixture.costProviderIdentity = 10 := rfl

@[simp] private theorem s5bCostLiabilityFixture_cost_communication :
    s5bCostLiabilityFixture.costCommunicationIdentity = 20 := rfl

@[simp] private theorem s5bCostLiabilityFixture_removal_costs :
    ¬ s5bCostLiabilityFixture.removalCostsActuallyIncurred := by
  change ¬ False
  intro hFalse; exact False.elim hFalse

@[simp] private theorem s5bCostLiabilityFixture_categories :
    s5bCostLiabilityFixture.costCategories = [.informationUnderSection5B1b] := rfl

@[simp] private theorem s5bCostLiabilityFixture_complainant_liability :
    s5bCostLiabilityFixture.complainantLiableForCosts := by
  change True
  exact True.intro

@[simp] private theorem s5bCostLiabilityFixture_direction_provider_identity :
    s5bCostLiabilityFixture.directionFacts.directedProviderFacts.providerIdentity = 10 := by
  change 10 = 10
  rfl

@[simp] private theorem s5bCostLiabilityFixture_direction_communication_identity :
    s5bCostLiabilityFixture.directionFacts.communicationFacts.communicationIdentity = 20 := by
  change 20 = 20
  rfl

@[simp] private theorem s5bCostLiabilityFixture_provider_mismatch_context :
    DVASection5BCostDirectionContextQualifies
      { s5bCostLiabilityFixture with costProviderIdentity := 999 } := by
  change DVASection5BCostDirectionContextQualifies s5bCostLiabilityFixture
  exact s5bCostLiabilityFixture_direction_context_qualifies

@[simp] private theorem s5bCostLiabilityFixture_communication_mismatch_context :
    DVASection5BCostDirectionContextQualifies
      { s5bCostLiabilityFixture with costCommunicationIdentity := 999 } := by
  change DVASection5BCostDirectionContextQualifies s5bCostLiabilityFixture
  exact s5bCostLiabilityFixture_direction_context_qualifies

example : DVASection5BCostLiabilityQualifies s5bCostLiabilityFixture := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_direction_context_qualifies,s5bCostLiabilityFixture_provider_mismatch_context,s5bCostLiabilityFixture_communication_mismatch_context,s5bCostLiabilityFixture_direction_provider_identity,s5bCostLiabilityFixture_direction_communication_identity,s5bCostLiabilityFixture_complainant_liability,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with complainantLiableForCosts := False } := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_direction_context_qualifies,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costProviderIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_provider_mismatch_context,s5bCostLiabilityFixture_direction_provider_identity,s5bCostLiabilityFixture_direction_communication_identity,s5bCostLiabilityFixture_complainant_liability,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costDirectionIdentity := 999 } := by
  intro h
  have hInfo :
      ({ s5bCostLiabilityFixture with costDirectionIdentity := 999 } :
        DVASection5BCostLiabilityFacts).informationProvisionCostsActuallyIncurred := by
    change True
    exact True.intro
  have hContext := h.1 (Or.inl hInfo)
  have hMismatch : ¬ (999 = 80) := by decide
  exact hMismatch hContext.2.2.1

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costCommunicationIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_communication_mismatch_context,s5bCostLiabilityFixture_direction_provider_identity,s5bCostLiabilityFixture_direction_communication_identity,s5bCostLiabilityFixture_complainant_liability,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with informationProvisionCostsActuallyIncurred := False } := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costCategories :=
      [ .informationUnderSection5B1b, .informationUnderSection5B7 ] } := by
  simp [DVASection5BCostLiabilityQualifies,
    dvaSection5BTariffCategories,s5bCostLiabilityFixture_gateway_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

structure DVASection5BStateCostRefundFacts where
  stateWasOrderedToPayCosts : Prop
  paymentOrderFacts : DVASection5BCostPaymentOrderFacts
  paymentOrderIdentity : Nat
  refundPaymentOrderIdentity : Nat
  statePaymentOrderCourtIdentity : Nat
  stateActuallyPaidCosts : Prop
  refundDirectionIssued : Prop
  refundDirectionCourtIdentity : Nat
  refundingPartyIdentity : Option Nat

def DVASection5BStateCostRefundDecisionCompliant
    (f : DVASection5BStateCostRefundFacts) : Prop :=
  f.stateWasOrderedToPayCosts ∧
  DVASection5BCostPaymentOrderQualifies f.paymentOrderFacts ∧
  f.paymentOrderFacts.paymentOrderIdentity = f.paymentOrderIdentity ∧
  f.paymentOrderFacts.stateDirectedToPayCosts ∧
  0 < f.paymentOrderIdentity ∧
  f.refundPaymentOrderIdentity = f.paymentOrderIdentity ∧
  f.paymentOrderFacts.inquiryFacts.inquiryCourtIdentity =
    f.statePaymentOrderCourtIdentity ∧
  (f.refundDirectionIssued →
    (f.stateActuallyPaidCosts ∧
      f.refundDirectionCourtIdentity = f.statePaymentOrderCourtIdentity ∧
      f.refundingPartyIdentity.isSome))

theorem dva_s5b10_d_refund_direction_requires_prior_state_payment_order
    (f : DVASection5BStateCostRefundFacts)
    (h : DVASection5BStateCostRefundDecisionCompliant f) :
    f.stateWasOrderedToPayCosts := h.1


theorem dva_s5b10_d_refund_binds_same_qualifying_payment_order_and_court
    (f : DVASection5BStateCostRefundFacts)
    (h : DVASection5BStateCostRefundDecisionCompliant f) :
    f.paymentOrderFacts.paymentOrderIdentity = f.paymentOrderIdentity ∧
      f.refundPaymentOrderIdentity = f.paymentOrderIdentity ∧
      DVASection1CourtQualifies f.paymentOrderFacts.inquiryFacts.courtFacts ∧
      f.paymentOrderFacts.inquiryFacts.inquiryCourtIdentity =
        f.statePaymentOrderCourtIdentity := by
  rcases h with ⟨_,hOrder,hOrderIdentity,_,_,hRefundIdentity,hCourt,_⟩
  have hCourtQualified :=
    dva_s5b10_b_inquiry_requires_current_DVA_court
      f.paymentOrderFacts.inquiryFacts
      hOrder.2.2.1
      hOrder.2.1
  exact ⟨hOrderIdentity,hRefundIdentity,hCourtQualified.1,hCourt⟩


theorem dva_s5b10_d_refund_rejects_different_payment_order_identity
    (f : DVASection5BStateCostRefundFacts)
    (hMismatch :
      f.paymentOrderFacts.paymentOrderIdentity ≠ f.paymentOrderIdentity) :
    ¬ DVASection5BStateCostRefundDecisionCompliant f := by
  intro h
  exact hMismatch h.2.2.1

theorem dva_s5b10_d_refund_direction_binds_paid_costs_same_court_and_party
    (f : DVASection5BStateCostRefundFacts)
    (h : DVASection5BStateCostRefundDecisionCompliant f)
    (hRefund : f.refundDirectionIssued) :
    f.stateActuallyPaidCosts ∧
      f.refundDirectionCourtIdentity = f.statePaymentOrderCourtIdentity ∧
      f.refundingPartyIdentity.isSome :=
  by
    rcases h with ⟨_,_,_,_,_,_,_,hRefundable⟩
    exact hRefundable hRefund

private def s5bCostCourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 10
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5bCostInquiryFixture : DVASection5BCostAbilityInquiryFacts :=
  { courtHoldsInquiry := True
    courtFacts := s5bCostCourtFixture
    inquiryCourtIdentity := 10
    heldAtAnyTime := True
    inquiryDeterminesAbilityToPayCosts := True
    meansOfComplainantConsidered := True
    courtIdentifiedOtherRelevantCircumstances := False
    otherRelevantCircumstancesConsidered := False }

private def s5bCostPaymentOrderFixture :
    DVASection5BCostPaymentOrderFacts :=
  { paymentOrderIdentity := 100
    inquiryFacts :=
      { courtHoldsInquiry := True
        courtFacts :=
          { courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
        inquiryCourtIdentity := 10
        heldAtAnyTime := True
        inquiryDeterminesAbilityToPayCosts := True
        meansOfComplainantConsidered := True
        courtIdentifiedOtherRelevantCircumstances := False
        otherRelevantCircumstancesConsidered := False }
    inquiryConcluded := True
    courtMakesPaymentOrder := True
    orderAsCourtDeemsFit := True
    stateDirectedToPayCosts := True
    subjectToSection15 := True
    withinAvailableResources := True }

example : DVASection5BStateCostRefundDecisionCompliant
    { stateWasOrderedToPayCosts := True
      paymentOrderFacts := s5bCostPaymentOrderFixture
      paymentOrderIdentity := 100
      refundPaymentOrderIdentity := 100
      statePaymentOrderCourtIdentity := 10
      stateActuallyPaidCosts := False
      refundDirectionIssued := False
      refundDirectionCourtIdentity := 10
      refundingPartyIdentity := none } := by
  simp [DVASection5BStateCostRefundDecisionCompliant,
    DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,
    DVASection1CourtQualifies,s5bCostPaymentOrderFixture]

example : DVASection5BStateCostRefundDecisionCompliant
    { stateWasOrderedToPayCosts := True
      paymentOrderFacts := s5bCostPaymentOrderFixture
      paymentOrderIdentity := 100
      refundPaymentOrderIdentity := 100
      statePaymentOrderCourtIdentity := 10
      stateActuallyPaidCosts := True
      refundDirectionIssued := True
      refundDirectionCourtIdentity := 10
      refundingPartyIdentity := some 20 } := by
  simp [DVASection5BStateCostRefundDecisionCompliant,
    DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,
    DVASection1CourtQualifies,s5bCostPaymentOrderFixture]

example : ¬ DVASection5BStateCostRefundDecisionCompliant
    { stateWasOrderedToPayCosts := True
      paymentOrderFacts := s5bCostPaymentOrderFixture
      paymentOrderIdentity := 100
      refundPaymentOrderIdentity := 100
      statePaymentOrderCourtIdentity := 10
      stateActuallyPaidCosts := False
      refundDirectionIssued := True
      refundDirectionCourtIdentity := 10
      refundingPartyIdentity := some 20 } := by
  simp [DVASection5BStateCostRefundDecisionCompliant,
    DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,
    DVASection1CourtQualifies,s5bCostPaymentOrderFixture]

example : ¬ DVASection5BStateCostRefundDecisionCompliant
    { stateWasOrderedToPayCosts := True
      paymentOrderFacts := s5bCostPaymentOrderFixture
      paymentOrderIdentity := 100
      refundPaymentOrderIdentity := 100
      statePaymentOrderCourtIdentity := 10
      stateActuallyPaidCosts := True
      refundDirectionIssued := True
      refundDirectionCourtIdentity := 11
      refundingPartyIdentity := some 20 } := by
  simp [DVASection5BStateCostRefundDecisionCompliant,
    DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,
    DVASection1CourtQualifies,s5bCostPaymentOrderFixture]

example : ¬ DVASection5BStateCostRefundDecisionCompliant
    { stateWasOrderedToPayCosts := True
      paymentOrderFacts := s5bCostPaymentOrderFixture
      paymentOrderIdentity := 100
      refundPaymentOrderIdentity := 100
      statePaymentOrderCourtIdentity := 10
      stateActuallyPaidCosts := True
      refundDirectionIssued := True
      refundDirectionCourtIdentity := 10
      refundingPartyIdentity := none } := by
  simp [DVASection5BStateCostRefundDecisionCompliant,
    DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,
    DVASection1CourtQualifies,s5bCostPaymentOrderFixture]



private def s5bCostRemovalCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 600
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 600
        serviceFacts :=
          { serviceIdentity := 601
            whollyConsistsOfConveyance := True
            mainlyConsistsOfConveyance := False
            conveyanceByAnyMeans := True
            conveysElectronicCommunication := True
            overElectronicCommunicationNetwork := True
            isBroadcastingServiceUnderReferencedDefinition := False }
        route := .sentToPerson 700 .intendedRecipient } }

private def s5bCostRemovalProviderFixture :
    DVASection1ElectronicCommunicationsServiceProviderFacts :=
  { providerIdentity := 801
    providerKind := .person
    authorisationRoute := .exempted
    licensedUnderChapter3ToProvideService := False
    exemptedFromChapter3LicensingToProvideService := True
    serviceFacts :=
      { serviceIdentity := 602
        whollyConsistsOfConveyance := True
        mainlyConsistsOfConveyance := False
        conveyanceByAnyMeans := True
        conveysElectronicCommunication := True
        overElectronicCommunicationNetwork := True
        isBroadcastingServiceUnderReferencedDefinition := False } }

private def s5bCostRemovalHostFixture : DVASection5BHostFacts :=
  { communicationIdentity := 600
    hostingProviderIdentity := 801
    hostingServiceIdentity := 602
    networkFacts := { networkIdentity := 603, route := .computerSystem }
    canBeViewed := True
    canBeCopied := False
    canBeDownloaded := False
    networkUsedToProvideProviderService := True }

private def s5bCostRemovalTargetFixture :
    DVASection5BRemovalOrderTargetFacts :=
  { protectionOrderIssued := True
    removalOrDisablingOrderIssued := True
    removalOrderIssuedAtSameTimeAsProtectionOrder := True
    removalOrderIdentity := 901
    protectionOrderIdentity := 900
    protectionOrderComplainantIdentity := 40
    protectionOrderCourtFacts :=
      { courtIdentity := 900
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    removalOrderCourtIdentity := 900
    removalOrderProtectionOrderIdentity := 900
    orderRequiresImmediateRemovalOrDisablement := True
    orderedProviderIdentity := 801
    orderedCommunicationIdentity := 600
    communicationFacts := s5bCostRemovalCommunicationFixture
    providerFacts := s5bCostRemovalProviderFixture
    providerUse := .usedToHost s5bCostRemovalHostFixture }

private def s5bCostRemovalOnlyFixture : DVASection5BCostLiabilityFacts :=
  { s5bCostLiabilityFixture with
    directionIdentity := 0
    costDirectionIdentity := 0
    informationProvisionCostsActuallyIncurred := False
    notificationCostsActuallyIncurred := False
    removalOrderFacts := some s5bCostRemovalTargetFixture
    removalCostOrderIdentity := 901
    removalCostProviderIdentity := 801
    removalCostCommunicationIdentity := 600
    removalCostsActuallyIncurred := True
    costCategories := [.removalOrDisablingAccessUnderSection5B6a] }

example : DVASection5BCostLiabilityQualifies s5bCostRemovalOnlyFixture := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostRemovalOnlyFixture,
    s5bCostLiabilityFixture,
    s5bCostRemovalTargetFixture,s5bCostRemovalCommunicationFixture,
    s5bCostRemovalProviderFixture,s5bCostRemovalHostFixture,
    DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    DVASection1CourtQualifies,DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,DVASection1DisclosureCapability,
    dvaSection5BTariffCategories]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostRemovalOnlyFixture with complainantIdentity := 99 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostRemovalOnlyFixture,
    s5bCostLiabilityFixture,
    s5bCostRemovalTargetFixture,s5bCostRemovalCommunicationFixture,
    s5bCostRemovalProviderFixture,s5bCostRemovalHostFixture,
    DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    DVASection1CourtQualifies,DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,DVASection1DisclosureCapability,
    dvaSection5BTariffCategories]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostRemovalOnlyFixture with removalCostProviderIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostRemovalOnlyFixture,
    s5bCostLiabilityFixture,
    s5bCostRemovalTargetFixture,s5bCostRemovalCommunicationFixture,
    s5bCostRemovalProviderFixture,s5bCostRemovalHostFixture,
    DVASection5BRemovalOrderTargetQualifies,DVASection5BHostQualifies,
    DVASection1CourtQualifies,DVASection1ElectronicCommunicationQualifies,
    DVASection1DisclosureQualifies,DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,DVASection1DisclosureCapability,
    dvaSection5BTariffCategories]


@[simp] private theorem s5bCostNotificationFixture_provider_qualifies :
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts :=
  dva_s5b_gateway_requires_DVA_service_provider
    dvaSection5BParticularsTestFixture.directionGateway
    dva_s5b_particulars_fixture_gateway_qualifies

private def s5bCostNotificationCommunicationFixture :
    DVASection1ElectronicCommunicationFacts :=
  { communicationIdentity := 901
    representationKind := .text
    representsInformation := True
    disclosureFacts :=
      { communicationIdentity := 901
        serviceFacts :=
          dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts.serviceFacts
        route := .sentToPerson 700 .intendedRecipient } }

private def s5bCostNotificationFactsFixture :
    DVASection5BRespondentNotificationFacts :=
  { informationFurnishedToCourt := True
    directionIdentity := 80
    informationFurnishedIdentity := 900
    informationProvidedIdentity := 900
    informationFurnishedToCourtAtHour := 100
    respondentNotifiedAtHour := some 148
    respondentIdentity := 700
    notificationProviderFacts :=
      dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts
    informationProviderIdentity := 10
    electronicCommunicationRecipientIdentity := 700
    electronicCommunicationUsed := True
    electronicCommunicationFacts := some s5bCostNotificationCommunicationFixture
    electronicCommunicationDisclosedToRespondent := True
    electronicCommunicationInformationIdentity := 900
    informationProvidedToRespondent := True
    directionReferenceNumberIncluded := True
    issuingCourtAddressIncluded := True }

private def s5bCostNotificationOnlyFixture : DVASection5BCostLiabilityFacts :=
  { s5bCostLiabilityFixture with
    informationProvisionCostsActuallyIncurred := False
    notificationCostEventIdentity := 802
    notificationFacts := some s5bCostNotificationFactsFixture
    notificationCostsActuallyIncurred := True
    removalCostsActuallyIncurred := False
    costCategories := [.informationUnderSection5B7] }

@[simp] private theorem s5bCostNotificationOnlyFixture_direction_context_qualifies :
    DVASection5BCostDirectionContextQualifies s5bCostNotificationOnlyFixture := by
  change DVASection5BCostDirectionContextQualifies s5bCostLiabilityFixture
  exact s5bCostLiabilityFixture_direction_context_qualifies

@[simp] private theorem s5bCostNotificationOnlyFixture_information_costs :
    ¬ s5bCostNotificationOnlyFixture.informationProvisionCostsActuallyIncurred := by
  change ¬ False
  intro hFalse; exact False.elim hFalse

@[simp] private theorem s5bCostNotificationOnlyFixture_notification_costs :
    s5bCostNotificationOnlyFixture.notificationCostsActuallyIncurred := by
  change True
  exact True.intro

@[simp] private theorem s5bCostNotificationOnlyFixture_notification_event_identity :
    s5bCostNotificationOnlyFixture.notificationCostEventIdentity = 802 := rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_notification_facts :
    s5bCostNotificationOnlyFixture.notificationFacts =
      some s5bCostNotificationFactsFixture := rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_removal_costs :
    ¬ s5bCostNotificationOnlyFixture.removalCostsActuallyIncurred := by
  change ¬ False
  intro hFalse; exact False.elim hFalse

@[simp] private theorem s5bCostNotificationOnlyFixture_categories :
    s5bCostNotificationOnlyFixture.costCategories = [.informationUnderSection5B7] := rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_direction_identity :
    s5bCostNotificationOnlyFixture.directionIdentity = 80 := rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_direction_provider_identity :
    s5bCostNotificationOnlyFixture.directionFacts.directedProviderFacts.providerIdentity = 10 := by
  change 10 = 10
  rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_complainant_liability :
    s5bCostNotificationOnlyFixture.complainantLiableForCosts := by
  change True
  exact True.intro

@[simp] private theorem s5bCostNotificationFactsFixture_provider_identity :
    s5bCostNotificationFactsFixture.notificationProviderFacts.providerIdentity = 10 := by
  change 10 = 10
  rfl

@[simp] private theorem s5bCostNotificationFactsFixture_provider_qualifies :
    DVASection1ElectronicCommunicationsServiceProviderQualifies
      s5bCostNotificationFactsFixture.notificationProviderFacts := by
  change DVASection1ElectronicCommunicationsServiceProviderQualifies
    dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts
  exact s5bCostNotificationFixture_provider_qualifies

@[simp] private theorem s5bCostNotificationFactsFixture_service_qualifies :
    DVASection1ElectronicCommunicationsServiceQualifies
      s5bCostNotificationFactsFixture.notificationProviderFacts.serviceFacts := by
  change DVASection1ElectronicCommunicationsServiceQualifies
    dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts.serviceFacts
  exact s5bCostNotificationFixture_provider_qualifies.2

@[simp] private theorem s5bCostNotificationFactsFixture_duty_satisfied :
    DVASection5BRespondentNotificationDutySatisfied
      s5bCostNotificationFactsFixture := by
  unfold DVASection5BRespondentNotificationDutySatisfied
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · change True
    exact True.intro
  · exact ⟨148, rfl, by decide, by decide⟩
  · change True
    exact True.intro
  · change True
    exact True.intro
  · rfl
  · change True
    exact True.intro
  · change True
    exact True.intro
  · refine ⟨s5bCostNotificationCommunicationFixture, rfl, ?_, rfl, ?_⟩
    · refine ⟨by change True; exact True.intro, ?_, rfl⟩
      have hService :
          DVASection1ElectronicCommunicationsServiceQualifies
            dvaSection5BParticularsTestFixture.directionGateway.directedProviderFacts.serviceFacts :=
        s5bCostNotificationFixture_provider_qualifies.2
      change DVASection1ElectronicCommunicationsServiceQualifies
        s5bCostNotificationCommunicationFixture.disclosureFacts.serviceFacts ∧ True
      exact ⟨hService, True.intro⟩
    · change True
      exact True.intro
  · exact s5bCostNotificationFixture_provider_qualifies
  · change 10 = 10
    rfl
  · rfl

@[simp] private theorem s5bCostNotificationFactsFixture_wrong_provider_not_duty :
    ¬ DVASection5BRespondentNotificationDutySatisfied
      { s5bCostNotificationFactsFixture with informationProviderIdentity := 999 } := by
  intro h
  have hProvider :=
    dva_s5b_notification_duty_requires_same_information_and_notification_provider
      _ h
  have hIdentity :
      ({ s5bCostNotificationFactsFixture with informationProviderIdentity := 999 } :
        DVASection5BRespondentNotificationFacts).notificationProviderFacts.providerIdentity = 10 := by
    change 10 = 10
    rfl
  change 999 = 10 at hProvider
  have hNe : (999 : Nat) ≠ 10 := by decide
  exact hNe hProvider

@[simp] private theorem s5bCostNotificationFactsFixture_direction_identity :
    s5bCostNotificationFactsFixture.directionIdentity = 80 := rfl

@[simp] private theorem s5bCostNotificationFactsFixture_information_provider_identity :
    s5bCostNotificationFactsFixture.informationProviderIdentity = 10 := rfl

@[simp] private theorem s5bCostNotificationOnlyFixture_wrong_provider_context :
    DVASection5BCostDirectionContextQualifies
      { s5bCostNotificationOnlyFixture with
        notificationFacts := some
          { s5bCostNotificationFactsFixture with informationProviderIdentity := 999 } } := by
  change DVASection5BCostDirectionContextQualifies s5bCostNotificationOnlyFixture
  exact s5bCostNotificationOnlyFixture_direction_context_qualifies

@[simp] private theorem s5bCostNotificationOnlyFixture_wrong_direction_context :
    DVASection5BCostDirectionContextQualifies
      { s5bCostNotificationOnlyFixture with
        notificationFacts := some
          { s5bCostNotificationFactsFixture with directionIdentity := 999 } } := by
  change DVASection5BCostDirectionContextQualifies s5bCostNotificationOnlyFixture
  exact s5bCostNotificationOnlyFixture_direction_context_qualifies

example : DVASection5BCostLiabilityQualifies s5bCostNotificationOnlyFixture := by
  simp [DVASection5BCostLiabilityQualifies,
    s5bCostNotificationOnlyFixture_wrong_provider_context,s5bCostNotificationFactsFixture_wrong_provider_not_duty,s5bCostNotificationOnlyFixture_wrong_direction_context,
    
    
    
    
    
    dvaSection5BTariffCategories,s5bCostNotificationOnlyFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostNotificationFactsFixture_information_provider_identity,s5bCostNotificationOnlyFixture_notification_event_identity,s5bCostNotificationOnlyFixture_notification_facts,s5bCostNotificationOnlyFixture_complainant_liability,
    s5bCostNotificationFixture_provider_qualifies,s5bCostNotificationOnlyFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostNotificationFactsFixture_information_provider_identity,s5bCostNotificationOnlyFixture_wrong_direction_context,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostNotificationOnlyFixture with
      notificationFacts := some
        { s5bCostNotificationFactsFixture with informationProviderIdentity := 999 } } := by
  simp [DVASection5BCostLiabilityQualifies,
    s5bCostNotificationOnlyFixture_wrong_provider_context,s5bCostNotificationFactsFixture_wrong_provider_not_duty,s5bCostNotificationOnlyFixture_wrong_direction_context,
    
    
    
    
    
    dvaSection5BTariffCategories,s5bCostNotificationOnlyFixture_wrong_provider_context,s5bCostNotificationFactsFixture_wrong_provider_not_duty,s5bCostNotificationOnlyFixture_wrong_direction_context,
    s5bCostNotificationFixture_provider_qualifies,s5bCostNotificationOnlyFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostNotificationFactsFixture_information_provider_identity,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostNotificationOnlyFixture with
      notificationFacts := some
        { s5bCostNotificationFactsFixture with directionIdentity := 999 } } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostNotificationOnlyFixture_wrong_direction_context,
    
    
    
    
    
    
    dvaSection5BTariffCategories,
    s5bCostNotificationFixture_provider_qualifies,s5bCostNotificationOnlyFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostNotificationFactsFixture_information_provider_identity,dva_s5b_particulars_fixture_gateway_qualifies]


private def s5bCostInformationAndNotificationFixture :
    DVASection5BCostLiabilityFacts :=
  { s5bCostNotificationOnlyFixture with
    informationProvisionCostsActuallyIncurred := True
    costCategories := [.informationUnderSection5B1b, .informationUnderSection5B7] }

@[simp] private theorem s5bCostInformationAndNotificationFixture_direction_context_qualifies :
    DVASection5BCostDirectionContextQualifies s5bCostInformationAndNotificationFixture := by
  change DVASection5BCostDirectionContextQualifies s5bCostNotificationOnlyFixture
  exact s5bCostNotificationOnlyFixture_direction_context_qualifies

@[simp] private theorem s5bCostInformationAndNotificationFixture_information_costs :
    s5bCostInformationAndNotificationFixture.informationProvisionCostsActuallyIncurred := by
  change True
  exact True.intro

@[simp] private theorem s5bCostInformationAndNotificationFixture_notification_costs :
    s5bCostInformationAndNotificationFixture.notificationCostsActuallyIncurred := by
  change True
  exact True.intro

@[simp] private theorem s5bCostInformationAndNotificationFixture_information_event_identity :
    s5bCostInformationAndNotificationFixture.informationProvisionCostEventIdentity = 801 := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_notification_event_identity :
    s5bCostInformationAndNotificationFixture.notificationCostEventIdentity = 802 := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_cost_provider :
    s5bCostInformationAndNotificationFixture.costProviderIdentity = 10 := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_cost_communication :
    s5bCostInformationAndNotificationFixture.costCommunicationIdentity = 20 := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_removal_costs :
    ¬ s5bCostInformationAndNotificationFixture.removalCostsActuallyIncurred := by
  change ¬ False
  intro hFalse; exact False.elim hFalse

@[simp] private theorem s5bCostInformationAndNotificationFixture_categories :
    s5bCostInformationAndNotificationFixture.costCategories =
      [.informationUnderSection5B1b, .informationUnderSection5B7] := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_complainant_liability :
    s5bCostInformationAndNotificationFixture.complainantLiableForCosts := by
  change True
  exact True.intro

@[simp] private theorem s5bCostInformationAndNotificationFixture_notification_facts :
    s5bCostInformationAndNotificationFixture.notificationFacts =
      some s5bCostNotificationFactsFixture := rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_direction_identity :
    s5bCostInformationAndNotificationFixture.directionIdentity = 80 := rfl


@[simp] private theorem s5bCostInformationAndNotificationFixture_direction_provider_identity :
    s5bCostInformationAndNotificationFixture.directionFacts.directedProviderFacts.providerIdentity = 10 := by
  change 10 = 10
  rfl

@[simp] private theorem s5bCostInformationAndNotificationFixture_direction_communication_identity :
    s5bCostInformationAndNotificationFixture.directionFacts.communicationFacts.communicationIdentity = 20 := by
  change 20 = 20
  rfl

example : DVASection5BCostLiabilityQualifies
    s5bCostInformationAndNotificationFixture := by
  simp [DVASection5BCostLiabilityQualifies,
    
    
    
    
    
    
    dvaSection5BTariffCategories,s5bCostInformationAndNotificationFixture_information_event_identity,s5bCostInformationAndNotificationFixture_notification_event_identity,s5bCostInformationAndNotificationFixture_cost_provider,s5bCostInformationAndNotificationFixture_cost_communication,s5bCostInformationAndNotificationFixture_notification_facts,s5bCostInformationAndNotificationFixture_direction_identity,s5bCostNotificationFactsFixture_information_provider_identity,s5bCostInformationAndNotificationFixture_direction_provider_identity,s5bCostInformationAndNotificationFixture_direction_communication_identity,s5bCostInformationAndNotificationFixture_categories,s5bCostInformationAndNotificationFixture_complainant_liability,s5bCostInformationAndNotificationFixture_removal_costs,s5bCostInformationAndNotificationFixture_information_costs,s5bCostInformationAndNotificationFixture_notification_costs,s5bCostInformationAndNotificationFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostInformationAndNotificationFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,
    s5bCostInformationAndNotificationFixture_direction_context_qualifies,s5bCostNotificationFactsFixture_duty_satisfied,s5bCostNotificationFactsFixture_direction_identity,s5bCostNotificationFixture_provider_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostInformationAndNotificationFixture with
      notificationCostEventIdentity := 801 } := by
  simp [DVASection5BCostLiabilityQualifies,
    
    
    
    
    
    
    dvaSection5BTariffCategories,
    s5bCostNotificationFixture_provider_qualifies,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostRemovalOnlyFixture with removalCostOrderIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostRemovalOnlyFixture,
    s5bCostLiabilityFixture,s5bCostRemovalTargetFixture,
    s5bCostRemovalCommunicationFixture,s5bCostRemovalProviderFixture,
    s5bCostRemovalHostFixture,DVASection5BRemovalOrderTargetQualifies,
    DVASection5BHostQualifies,DVASection1CourtQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,DVASection1DisclosureCapability,
    dvaSection5BTariffCategories]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostRemovalOnlyFixture with removalCostCommunicationIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostRemovalOnlyFixture,
    s5bCostLiabilityFixture,s5bCostRemovalTargetFixture,
    s5bCostRemovalCommunicationFixture,s5bCostRemovalProviderFixture,
    s5bCostRemovalHostFixture,DVASection5BRemovalOrderTargetQualifies,
    DVASection5BHostQualifies,DVASection1CourtQualifies,
    DVASection1ElectronicCommunicationQualifies,DVASection1DisclosureQualifies,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies,
    DVASection1ElectronicCommunicationsNetworkQualifies,DVASection1DisclosureCapability,
    dvaSection5BTariffCategories]

end DomesticViolenceAct
