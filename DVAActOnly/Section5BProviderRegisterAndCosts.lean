import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.ElectronicServiceProvider
import DVAActOnly.Minister
import DVAActOnly.Court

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
  f.providerName ≠ "" ∧
  f.physicalAddress ≠ "" ∧
  f.postalAddress ≠ "" ∧
  f.electronicMailAddress ≠ "" ∧
  f.telephoneNumber ≠ "" ∧
  f.facsimileNumber ≠ "" ∧
  f.responsiblePersons ≠ []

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
  listAndSubsequentAmendmentsAvailableToAllCourts : Prop
  inPrescribedManner : Prop
  withoutUndueDelay : Prop

def DVASection5BProviderRegisterAvailabilityDutySatisfied
    (f : DVASection5BProviderRegisterAvailabilityFacts) : Prop :=
  f.directorGeneralOffice = dvaSection5BRegisterDirectorGeneralOffice ∧
  f.listAndSubsequentAmendmentsAvailableToAllCourts ∧
  f.inPrescribedManner ∧
  f.withoutUndueDelay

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
  /-- The court direction under which the provider's cost-bearing work arose. -/
  directionIdentity : Nat
  /-- Direction identity recorded against the incurred-cost event. -/
  costDirectionIdentity : Nat
  /-- Provider identity recorded against the incurred-cost event. -/
  costProviderIdentity : Nat
  /-- Communication identity recorded against the incurred-cost event. -/
  costCommunicationIdentity : Nat
  costsActuallyIncurred : Prop
  complainantLiableForCosts : Prop
  costCategories : List DVASection5BTariffCategory

def DVASection5BCostLiabilityQualifies
    (f : DVASection5BCostLiabilityFacts) : Prop :=
  DVASection5BDirectionGatewayQualifies f.directionFacts ∧
  0 < f.directionIdentity ∧
  f.costDirectionIdentity = f.directionIdentity ∧
  f.complainantIdentity = f.directionFacts.complainantIdentity ∧
  f.costProviderIdentity =
    f.directionFacts.directedProviderFacts.providerIdentity ∧
  f.costCommunicationIdentity =
    f.directionFacts.communicationFacts.communicationIdentity ∧
  f.costsActuallyIncurred ∧
  f.complainantLiableForCosts ∧
  ∀ category, category ∈ dvaSection5BTariffCategories →
    category ∈ f.costCategories

theorem dva_s5b10_a_complainant_is_liable_for_enumerated_costs
    (f : DVASection5BCostLiabilityFacts)
    (h : DVASection5BCostLiabilityQualifies f) :
    f.complainantLiableForCosts := by
  rcases h with ⟨_,_,_,_,_,_,_,hLiable,_⟩
  exact hLiable

theorem dva_s5b10_a_costs_bind_same_direction_complainant_provider_and_communication
    (f : DVASection5BCostLiabilityFacts)
    (h : DVASection5BCostLiabilityQualifies f) :
    f.costDirectionIdentity = f.directionIdentity ∧
      f.complainantIdentity = f.directionFacts.complainantIdentity ∧
      f.costProviderIdentity =
        f.directionFacts.directedProviderFacts.providerIdentity ∧
      f.costCommunicationIdentity =
        f.directionFacts.communicationFacts.communicationIdentity ∧
      f.costsActuallyIncurred :=
  ⟨h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1⟩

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
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterAvailabilityDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice]

example : ¬ DVASection5BProviderRegisterAvailabilityDutySatisfied
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listProvisionIdentity := 200
      listAndSubsequentAmendmentsAvailableToAllCourts := False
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
    costProviderIdentity := 10
    costCommunicationIdentity := 20
    costsActuallyIncurred := True
    complainantLiableForCosts := True
    costCategories := dvaSection5BTariffCategories }

@[simp] private theorem s5bCostLiabilityFixture_gateway_qualifies :
    DVASection5BDirectionGatewayQualifies s5bCostLiabilityFixture.directionFacts := by
  simpa [s5bCostLiabilityFixture] using
    dva_s5b_particulars_fixture_gateway_qualifies

example : DVASection5BCostLiabilityQualifies s5bCostLiabilityFixture := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with complainantLiableForCosts := False } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costProviderIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costDirectionIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costCommunicationIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with costsActuallyIncurred := False } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : ¬ DVASection5BCostLiabilityQualifies
    { s5bCostLiabilityFixture with complainantIdentity := 999 } := by
  simp [DVASection5BCostLiabilityQualifies,s5bCostLiabilityFixture,
    dvaSection5BTariffCategories,dvaSection5BParticularsTestFixture,dva_s5b_particulars_fixture_gateway_qualifies]

example : DVASection5BCostAbilityInquiryQualifies
    { courtHoldsInquiry := True
      courtFacts := {
            courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      inquiryCourtIdentity := 10
      heldAtAnyTime := True

      inquiryDeterminesAbilityToPayCosts := True
      meansOfComplainantConsidered := True
      courtIdentifiedOtherRelevantCircumstances := True
      otherRelevantCircumstancesConsidered := True } := by
  simp [DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : DVASection5BCostPaymentOrderQualifies
    { paymentOrderIdentity := 100
      inquiryFacts :=
        { courtHoldsInquiry := True
          courtFacts := {
            courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
          inquiryCourtIdentity := 10
          heldAtAnyTime := True

          inquiryDeterminesAbilityToPayCosts := True
          meansOfComplainantConsidered := True
          courtIdentifiedOtherRelevantCircumstances := True
          otherRelevantCircumstancesConsidered := True }
      inquiryConcluded := True
      courtMakesPaymentOrder := True
      orderAsCourtDeemsFit := True
      stateDirectedToPayCosts := True
      subjectToSection15 := True
      withinAvailableResources := True } := by
  simp [DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : DVASection5BCostPaymentOrderQualifies
    { paymentOrderIdentity := 100
      inquiryFacts :=
        { courtHoldsInquiry := True
          courtFacts := {
            courtIdentity := 10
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
      stateDirectedToPayCosts := False
      subjectToSection15 := False
      withinAvailableResources := False } := by
  simp [DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : ¬ DVASection5BCostPaymentOrderQualifies
    { paymentOrderIdentity := 100
      inquiryFacts :=
        { courtHoldsInquiry := True
          courtFacts := {
            courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
          inquiryCourtIdentity := 10
          heldAtAnyTime := True

          inquiryDeterminesAbilityToPayCosts := True
          meansOfComplainantConsidered := True
          courtIdentifiedOtherRelevantCircumstances := False
          otherRelevantCircumstancesConsidered := False }
      inquiryConcluded := False
      courtMakesPaymentOrder := True
      orderAsCourtDeemsFit := True
      stateDirectedToPayCosts := False
      subjectToSection15 := False
      withinAvailableResources := False } := by
  simp [DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : ¬ DVASection5BCostPaymentOrderQualifies
    { paymentOrderIdentity := 100
      inquiryFacts :=
        { courtHoldsInquiry := True
          courtFacts := {
            courtIdentity := 10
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
      withinAvailableResources := False } := by
  simp [DVASection5BCostPaymentOrderQualifies,
    DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : ¬ DVASection5BCostAbilityInquiryQualifies
    { courtHoldsInquiry := True
      courtFacts := {
            courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      inquiryCourtIdentity := 10
      heldAtAnyTime := True

      inquiryDeterminesAbilityToPayCosts := True
      meansOfComplainantConsidered := False
      courtIdentifiedOtherRelevantCircumstances := False
      otherRelevantCircumstancesConsidered := False } := by
  simp [DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

example : ¬ DVASection5BCostAbilityInquiryQualifies
    { courtHoldsInquiry := True
      courtFacts := {
            courtIdentity := 10
            magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      inquiryCourtIdentity := 10
      heldAtAnyTime := True
      inquiryDeterminesAbilityToPayCosts := False
      meansOfComplainantConsidered := True
      courtIdentifiedOtherRelevantCircumstances := False
      otherRelevantCircumstancesConsidered := False } := by
  simp [DVASection5BCostAbilityInquiryQualifies,DVASection1CourtQualifies]

/-- The register duty requires the expressly named s 5B(8) office. -/
example : ¬ DVASection5BProviderRegisterQualifies
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listCompiledAndMaintained := False
      entries := []
      providerCanProvideInformation := fun _ => False } := by
  simp [DVASection5BProviderRegisterQualifies,
    dvaSection5BRegisterDirectorGeneralOffice]

/-- A provider's update is routed to the named Communications and Digital
Technologies office. -/
example : ¬ DVASection5BProviderRegisterChangeDutySatisfied
    { directorGeneralOffice := .communicationsAndDigitalTechnologies
      providerFacts := s5bRegisterProviderFixture
      changedParticular := .electronicMailAddress
      changeNotificationIdentity := 100
      broughtToDirectorGeneralAttention := False
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterChangeDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice,
    s5bRegisterProviderFixture,
    DVASection1ElectronicCommunicationsServiceProviderQualifies,
    DVASection1ElectronicCommunicationsServiceQualifies]

/-- Availability of the list and amendments is assigned to the named office. -/
example : ¬ DVASection5BProviderRegisterAvailabilityDutySatisfied
    { directorGeneralIdentity := 1
      directorGeneralOffice := .communicationsAndDigitalTechnologies
      listProvisionIdentity := 200
      listAndSubsequentAmendmentsAvailableToAllCourts := False
      inPrescribedManner := True
      withoutUndueDelay := True } := by
  simp [DVASection5BProviderRegisterAvailabilityDutySatisfied,
    dvaSection5BRegisterDirectorGeneralOffice]

/-! Section 5B(10)(d): the court's discretionary refund direction after
State payment under subsection (10)(c). -/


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

end DomesticViolenceAct
