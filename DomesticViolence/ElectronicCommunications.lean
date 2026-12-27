import DomesticViolence.Section17ECSP
import DomesticViolence.Definitions
import DomesticViolence.ProceedingsAndCosts
import DomesticViolence.ProtectionOrders
import DomesticViolence.Reporting

namespace DomesticViolenceAct

/-- Section 5B(1): the disclosure-direction power is ancillary to a
section 4 application and is triggered by the need to determine whether
the respondent disclosed an electronic communication used in the act. -/
structure Section5BDirectionGateway where
  section4ApplicationMade : Prop
  electronicCommunicationUsedToCommitDomesticViolence : Prop
  necessaryToDetermineWhetherRespondentDisclosedCommunication : Prop
  providerBelievedAbleToFurnishParticulars : Prop

def Section5BDirectionPermitted (f : Section5BDirectionGateway) : Prop :=
  f.section4ApplicationMade ∧
    f.electronicCommunicationUsedToCommitDomesticViolence ∧
    f.necessaryToDetermineWhetherRespondentDisclosedCommunication ∧
    f.providerBelievedAbleToFurnishParticulars

/-- A section 5B disclosure-direction event joins the defined disclosure,
electronic-communication, service, network, provider and originating identity
number records. Numeric identities are correlation tokens, not authentication.
The originating identity number is deliberately origin-specific: the general
section 1 identity-number definition permits origin OR destination, while
s 5B(1)(b)(i) asks for the number from which the communication was disclosed. -/
structure Section5BDisclosureInfrastructureLink where
  gateway : Section5BDirectionGateway
  disclosure : ElectronicDisclosureFacts
  communication : ElectronicCommunicationQualification
  service : ElectronicServiceQualification
  network : ElectronicNetworkQualification
  provider : ElectronicCommunicationsProviderQualification
  originatingIdentityNumber : ElectronicCommunicationsIdentityNumber
  gatewayEventIdentity : Nat
  disclosureEventIdentity : Nat
  communicationEventIdentity : Nat
  disclosureServiceIdentity : Nat
  communicationServiceIdentity : Nat
  serviceIdentity : Nat
  serviceNetworkIdentity : Nat
  networkIdentity : Nat
  gatewayProviderIdentity : Nat
  providerIdentity : Nat
  providerServiceIdentity : Nat
  identityNumberEventIdentity : Nat
  section4ApplicationIdentity : Nat
  directionIdentity : Nat

/-- The s 5B composite path requires the statutory direction gateway and
each imported section 1 qualification, with event/service/network/provider
identity continuity. The provider's ability to furnish particulars remains
the separate judicial-belief input in the gateway. -/
def Section5BDisclosureInfrastructureLinkedPermitted
    (link : Section5BDisclosureInfrastructureLink) : Prop :=
  Section5BDirectionPermitted link.gateway ∧
  IsDvaElectronicDisclosure link.disclosure ∧
  IsDvaElectronicCommunication link.communication ∧
  IsDvaElectronicCommunicationsService link.service ∧
  IsDvaElectronicCommunicationsNetwork link.network ∧
  IsDvaElectronicCommunicationsServiceProvider link.provider ∧
  IsDvaElectronicCommunicationsIdentityNumber link.originatingIdentityNumber ∧
  link.originatingIdentityNumber.representsOrigin ∧
  link.gatewayEventIdentity = link.disclosureEventIdentity ∧
  link.disclosureEventIdentity = link.communicationEventIdentity ∧
  link.disclosureServiceIdentity = link.serviceIdentity ∧
  link.communicationServiceIdentity = link.serviceIdentity ∧
  link.serviceNetworkIdentity = link.networkIdentity ∧
  link.gatewayProviderIdentity = link.providerIdentity ∧
  link.providerServiceIdentity = link.serviceIdentity ∧
  link.identityNumberEventIdentity = link.disclosureEventIdentity

theorem section5b_infrastructure_link_requires_originating_identity_number
    (link : Section5BDisclosureInfrastructureLink)
    (h : Section5BDisclosureInfrastructureLinkedPermitted link) :
    link.originatingIdentityNumber.representsOrigin := by
  rcases h with ⟨_, _, _, _, _, _, _, hOrigin, _, _, _, _, _, _, _, _⟩
  exact hOrigin

theorem section5b_infrastructure_link_requires_same_provider
    (link : Section5BDisclosureInfrastructureLink)
    (h : Section5BDisclosureInfrastructureLinkedPermitted link) :
    link.gatewayProviderIdentity = link.providerIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hProvider, _, _⟩
  exact hProvider

theorem section5b_infrastructure_link_requires_same_service_network
    (link : Section5BDisclosureInfrastructureLink)
    (h : Section5BDisclosureInfrastructureLinkedPermitted link) :
    link.serviceNetworkIdentity = link.networkIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hNetwork, _, _, _⟩
  exact hNetwork

/-- The six information categories which a section 5B(1)(b) direction
may require. -/
inductive Section5BParticular
  | originatingElectronicIdentityNumber
  | assignedSubscriberNameIdentityAndAddress
  | transmissionOriginAndDestinationInformation
  | informationIdentifyingDiscloserOrTheirProvider
  | informationIdentifyingHostingOrDisclosureProvider
  | providerAssessmentOfRemovalOrDisablingCapability
  deriving DecidableEq, Repr

structure Section5BParticularsProvided where
  particulars : List Section5BParticular

def Section5BAllRequiredParticularsProvided
    (f : Section5BParticularsProvided) : Prop :=
  ∀ p, p ∈ [Section5BParticular.originatingElectronicIdentityNumber,
    .assignedSubscriberNameIdentityAndAddress,
    .transmissionOriginAndDestinationInformation,
    .informationIdentifyingDiscloserOrTheirProvider,
    .informationIdentifyingHostingOrDisclosureProvider,
    .providerAssessmentOfRemovalOrDisablingCapability] →
    p ∈ f.particulars

/-- Section 5B(1)(b) and (2): the provider furnishes the particulars by
prescribed affidavit and service is prescribed, with court-directed
alternative service available if prescribed service cannot be effected. -/
structure Section5BDirectionServiceFacts where
  prescribedDirectionIssued : Prop
  providerCanBeServedInPrescribedManner : Prop
  servedInPrescribedManner : Prop
  courtOrdersAlternativeService : Prop
  alternativeServiceFormSpecifiedByCourt : Prop

def Section5BDirectionServiceCompliant
    (f : Section5BDirectionServiceFacts) : Prop :=
  f.prescribedDirectionIssued →
    (f.providerCanBeServedInPrescribedManner →
      f.servedInPrescribedManner) ∧
    (¬ f.providerCanBeServedInPrescribedManner →
      (f.courtOrdersAlternativeService →
        f.alternativeServiceFormSpecifiedByCourt))

/-- Section 5B's prescribed direction form and prescribed service manner
are distinct s 19 regulation-backed matters. Alternative service ordered by
the court remains a separate route and does not acquire the prescribed-
manner condition for ordinary provider service. -/
structure Section5BPrescribedDirectionDefinitionLink where
  facts : Section5BDirectionServiceFacts
  directionForm : PrescribedMatter
  serviceManner : PrescribedMatter
  directionIdentity : Nat
  formDirectionIdentity : Nat
  directionRegulationIdentity : Nat
  formRegulationIdentity : Nat
  serviceEventIdentity : Nat
  serviceMannerEventIdentity : Nat
  serviceRegulationIdentity : Nat
  mannerRegulationIdentity : Nat

def Section5BPrescribedDirectionDefinitionLinkedCompliant
    (link : Section5BPrescribedDirectionDefinitionLink) : Prop :=
  Section5BDirectionServiceCompliant link.facts ∧
  (link.facts.prescribedDirectionIssued →
    (IsDvaPrescribed link.directionForm ∧
      link.directionIdentity = link.formDirectionIdentity ∧
      link.directionRegulationIdentity = link.formRegulationIdentity)) ∧
  (link.facts.prescribedDirectionIssued ∧
      link.facts.providerCanBeServedInPrescribedManner →
    (IsDvaPrescribed link.serviceManner ∧
      link.serviceEventIdentity = link.serviceMannerEventIdentity ∧
      link.serviceRegulationIdentity = link.mannerRegulationIdentity))

theorem section5b_prescribed_direction_requires_s19_regulation_form
    (link : Section5BPrescribedDirectionDefinitionLink)
    (h : Section5BPrescribedDirectionDefinitionLinkedCompliant link)
    (hIssued : link.facts.prescribedDirectionIssued) :
    IsDvaPrescribed link.directionForm :=
  (h.2.1 hIssued).1

theorem section5b_prescribed_service_requires_s19_regulation_manner
    (link : Section5BPrescribedDirectionDefinitionLink)
    (h : Section5BPrescribedDirectionDefinitionLinkedCompliant link)
    (hIssued : link.facts.prescribedDirectionIssued)
    (hServable : link.facts.providerCanBeServedInPrescribedManner) :
    IsDvaPrescribed link.serviceManner :=
  (h.2.2 ⟨hIssued, hServable⟩).1

/-- Section 5B(3): five ordinary court days is the default; the court may
extend by a further period not exceeding five ordinary court days, or cancel on one of three grounds. -/
structure Section5BResponseTiming where
  ordinaryCourtDaysFromService : Nat
  extensionGranted : Prop
  furtherOrdinaryCourtDays : Nat
  affidavitForExtensionOrCancellation : Prop
  cannotProvideTimeously : Prop
  cancellationRequested : Prop
  noServiceToComplainantOrRespondent : Prop
  informationNotInProviderRecords : Prop
  providerNotHostOrDiscloser : Prop

def Section5BDefaultResponseInTime (f : Section5BResponseTiming) : Prop :=
  f.ordinaryCourtDaysFromService ≤ 5

def Section5BExtensionPermitted (f : Section5BResponseTiming) : Prop :=
  f.extensionGranted →
    (f.affidavitForExtensionOrCancellation ∧ f.cannotProvideTimeously ∧
      (0 < f.furtherOrdinaryCourtDays ∧ f.furtherOrdinaryCourtDays ≤ 5))

def Section5BCancellationPermitted (f : Section5BResponseTiming) : Prop :=
  f.cancellationRequested →
    (f.affidavitForExtensionOrCancellation ∧
      (f.noServiceToComplainantOrRespondent ∨
        f.informationNotInProviderRecords ∨
        f.providerNotHostOrDiscloser))

/-- Section 5B(4): the court must consider, decide and communicate the
outcome of a provider extension/cancellation application; further affidavit
evidence is discretionary. -/
structure Section5BProviderApplicationDecision where
  providerApplicationReceived : Prop
  courtConsidersApplication : Prop
  courtRequestsAdditionalAffidavitEvidence : Prop
  additionalEvidenceReceived : Prop
  additionalEvidenceFormsPartOfRecord : Prop
  courtDecidesApplication : Prop
  providerInformedOfOutcomeInPrescribedForm : Prop
  providerInformedOfOutcomeInPrescribedManner : Prop

def Section5BProviderApplicationDecisionCompliant
    (f : Section5BProviderApplicationDecision) : Prop :=
  f.providerApplicationReceived →
    (f.courtConsidersApplication ∧ f.courtDecidesApplication ∧
      f.providerInformedOfOutcomeInPrescribedForm ∧
      f.providerInformedOfOutcomeInPrescribedManner ∧
      (f.additionalEvidenceReceived →
        f.additionalEvidenceFormsPartOfRecord))

/-- Section 5B(5): information furnished under the direction becomes
evidence under section 5(1); after affidavit receipt, court may consider
interim relief on the adjourned date. -/
structure Section5BInformationEvidenceFacts where
  providerAffidavitReceived : Prop
  informationFormsPartOfSection5_1Evidence : Prop
  proceedingsAdjournedToSpecifiedDate : Prop
  courtConsidersInterimOrderOnAdjournedDate : Prop

def Section5BInformationEvidenceCompliant
    (f : Section5BInformationEvidenceFacts) : Prop :=
  (f.providerAffidavitReceived →
    f.informationFormsPartOfSection5_1Evidence) ∧
  (f.courtConsidersInterimOrderOnAdjournedDate →
    (f.providerAffidavitReceived ∧ f.proceedingsAdjournedToSpecifiedDate))

/-- Section 5B(6): if a protection order issues, the court must at the same
time issue the prescribed removal/disabling order to the hosting/disclosing
provider. -/
structure Section5BRemovalOrderFacts where
  protectionOrderIssued : Prop
  providerHostsOrDisclosesCommunication : Prop
  removalOrDisablingOrderIssuedAtSameTime : Prop
  providerServedWithOrder : Prop

def Section5BRemovalOrderDuty (f : Section5BRemovalOrderFacts) : Prop :=
  f.protectionOrderIssued ∧ f.providerHostsOrDisclosesCommunication →
    (f.removalOrDisablingOrderIssuedAtSameTime ∧ f.providerServedWithOrder)

/-- Section 5B(6)(b)-(d): provider may apply within fourteen days; court
considers as soon as reasonably possible, may request more evidence, and
may vary/set aside only on good cause, then informs provider of outcome. -/
structure Section5BRemovalChallengeFacts where
  removalOrderServedOnProvider : Prop
  daysFromService : Nat
  providerAppliesToVaryOrSetAside : Prop
  prescribedAffidavitFiled : Prop
  courtConsidersAsSoonAsReasonablyPossible : Prop
  courtRequestsAdditionalAffidavit : Prop
  additionalAffidavitReceived : Prop
  additionalAffidavitFormsPartOfRecord : Prop
  goodCauseAssessment : GoodCauseAssessment
  courtVariesOrSetsAside : Prop
  providerInformedOfOutcome : Prop

def Section5BRemovalChallengeInTime (f : Section5BRemovalChallengeFacts) : Prop :=
  f.providerAppliesToVaryOrSetAside →
    (f.removalOrderServedOnProvider ∧ f.daysFromService ≤ 14 ∧
      f.prescribedAffidavitFiled)

def Section5BRemovalChallengeCompliant (f : Section5BRemovalChallengeFacts) : Prop :=
  f.providerAppliesToVaryOrSetAside →
    (f.courtConsidersAsSoonAsReasonablyPossible ∧
      (f.additionalAffidavitReceived →
        f.additionalAffidavitFormsPartOfRecord) ∧
      (f.courtVariesOrSetsAside →
        (f.goodCauseAssessment.CourtDetermined ∧ f.providerInformedOfOutcome)))

/-- Section 5B(7): provider must electronically notify respondent within
48 hours of furnishing the information, including the information,
direction reference number and issuing court address. -/
structure Section5BRespondentNotification where
  informationFurnishedToCourtAtHour : Nat
  respondentNotifiedAtHour : Nat
  electronicCommunicationUsed : Prop
  informationProvidedToCourtDisclosed : Prop
  directionReferenceNumberIncluded : Prop
  issuingCourtAddressIncluded : Prop

def Section5BRespondentNotificationCompliant
    (f : Section5BRespondentNotification) : Prop :=
  f.informationFurnishedToCourtAtHour ≤ f.respondentNotifiedAtHour ∧
    f.respondentNotifiedAtHour ≤ f.informationFurnishedToCourtAtHour + 48 ∧
    f.electronicCommunicationUsed ∧
    f.informationProvidedToCourtDisclosed ∧
    f.directionReferenceNumberIncluded ∧ f.issuingCourtAddressIncluded

/-- Section 5B(8): provider-list governance and update obligations. -/
structure Section5BProviderListFacts where
  directorGeneralCompilesAndMaintainsList : Prop
  providerNameAndPhysicalPostalAddressesRecorded : Prop
  emailAddressRecorded : Prop
  telephoneAndFacsimileRecorded : Prop
  responsiblePersonsRecorded : Prop
  providerNotifiesChangesWithoutUndueDelay : Prop
  directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay : Prop

def Section5BProviderListCompliant (f : Section5BProviderListFacts) : Prop :=
  f.directorGeneralCompilesAndMaintainsList ∧
    f.providerNameAndPhysicalPostalAddressesRecorded ∧
    f.emailAddressRecorded ∧ f.telephoneAndFacsimileRecorded ∧
    f.responsiblePersonsRecorded ∧
    f.providerNotifiesChangesWithoutUndueDelay ∧
    f.directorGeneralMakesListAvailableToAllCourtsWithoutUndueDelay

/-- Section 5B(9): the three tariff events are separately identified. -/
inductive Section5BTariffEvent
  | furnishInformationToCourt
  | notifyRespondentOfInformation
  | removeOrDisableCommunication
  deriving DecidableEq, Repr

/-- Section 5B(10): complainant initially bears the tariff costs; the court
may inquire into means and other circumstances and may direct State payment
within available resources, with a refund direction. -/
structure Section5BCostsFacts where
  tariffCostsIncurred : Prop
  complainantInitiallyLiable : Prop
  courtHoldsMeansInquiry : Prop
  meansAndOtherCircumstancesConsidered : Prop
  statePaymentOrderedWithinAvailableResources : Prop
  refundPersonDirected : Prop

def Section5BCostsCompliant (f : Section5BCostsFacts) : Prop :=
  f.tariffCostsIncurred → f.complainantInitiallyLiable ∧
    (f.courtHoldsMeansInquiry →
      (f.meansAndOtherCircumstancesConsidered ∧
        (f.statePaymentOrderedWithinAvailableResources →
          f.refundPersonDirected)))

/-- Section 5B(12): statutory meaning of "host". -/
structure Section5BHostFacts where
  storesElectronicCommunicationOnServiceNetwork : Prop
  communicationCanBeViewedCopiedOrDownloaded : Prop

def Section5BHost (f : Section5BHostFacts) : Prop :=
  f.storesElectronicCommunicationOnServiceNetwork ∧
    f.communicationCanBeViewedCopiedOrDownloaded

/-- Section 5C(1): before interim or final order, court must establish
whether a prior order against either party may bear on the application. -/
structure Section5CExistingOrderInquiry where
  beforeInterimOrFinalOrder : Prop
  courtEstablishesWhetherRelevantPriorOrderExists : Prop

def Section5CExistingOrderInquiryDuty (f : Section5CExistingOrderInquiry) : Prop :=
  f.beforeInterimOrFinalOrder →
    f.courtEstablishesWhetherRelevantPriorOrderExists

/-- Section 5C(2): pending cross-applications between the same parties
must be consolidated, adjourned for section 6 hearing and accompanied by
notification/service directions. -/
structure Section5CPendingApplications where
  anotherSection5_1ApplicationPendingBetweenSameParties : Prop
  bothApplicationsDealtWithTogether : Prop
  matterAdjournedForSection6Hearing : Prop
  directionsForPartyNotificationAndDocumentService : Prop

def Section5CPendingApplicationsDuty (f : Section5CPendingApplications) : Prop :=
  f.anotherSection5_1ApplicationPendingBetweenSameParties →
    (f.bothApplicationsDealtWithTogether ∧
      f.matterAdjournedForSection6Hearing ∧
      f.directionsForPartyNotificationAndDocumentService)

/-- Section 5C(3): existing orders are recorded and non-contradiction is
mandatory. Urgent relief may override another order for a limited period
to permit an amendment, variation or set-aside application. -/
structure Section5CExistingOrdersFacts where
  existingOrdersInPlace : Prop
  existingOrdersRecordedOnCourtFile : Prop
  newProtectionOrderOrSection7ConditionIssued : Prop
  newOrderDoesNotContradictExistingOrders : Prop
  urgentReliefNecessary : Prop
  reliefIssuedNotwithstandingOtherOrder : Prop
  limitedPeriodDeterminedByCourt : Prop
  opportunityToApplyToAmendVaryOrSetAsideOtherOrder : Prop

def Section5CExistingOrdersCompliant (f : Section5CExistingOrdersFacts) : Prop :=
  f.existingOrdersInPlace →
    (f.existingOrdersRecordedOnCourtFile ∧
      (f.newProtectionOrderOrSection7ConditionIssued →
        ((f.reliefIssuedNotwithstandingOtherOrder →
            (f.urgentReliefNecessary ∧ f.limitedPeriodDeterminedByCourt ∧
              f.opportunityToApplyToAmendVaryOrSetAsideOtherOrder)) ∧
          (¬ f.reliefIssuedNotwithstandingOtherOrder →
            f.newOrderDoesNotContradictExistingOrders))))


/-- Section 5C court-definition link. The same DVA proceeding court
must perform each activated s 5C inquiry/direction/disposition, and its
qualification must satisfy the section 1 "court" definition. The three
event routes remain independently conditional. -/
structure Section5CCourtDefinitionLink where
  inquiry : Section5CExistingOrderInquiry
  pendingApplications : Section5CPendingApplications
  existingOrders : Section5CExistingOrdersFacts
  applicationCourtIdentity : Nat
  inquiryCourtIdentity : Nat
  pendingDirectionCourtIdentity : Nat
  existingOrderDecisionCourtIdentity : Nat
  qualificationCourtIdentity : Nat
  courtQualification : CourtQualification

def Section5CCourtDefinitionLinkedCompliant
    (link : Section5CCourtDefinitionLink) : Prop :=
  Section5CExistingOrderInquiryDuty link.inquiry ∧
    Section5CPendingApplicationsDuty link.pendingApplications ∧
    Section5CExistingOrdersCompliant link.existingOrders ∧
    (link.inquiry.beforeInterimOrFinalOrder →
      (link.applicationCourtIdentity = link.inquiryCourtIdentity ∧
        link.inquiryCourtIdentity = link.qualificationCourtIdentity ∧
        IsDvaCourt link.courtQualification)) ∧
    (link.pendingApplications.anotherSection5_1ApplicationPendingBetweenSameParties →
      (link.applicationCourtIdentity = link.pendingDirectionCourtIdentity ∧
        link.pendingDirectionCourtIdentity = link.qualificationCourtIdentity ∧
        IsDvaCourt link.courtQualification)) ∧
    (link.existingOrders.existingOrdersInPlace →
      (link.applicationCourtIdentity = link.existingOrderDecisionCourtIdentity ∧
        link.existingOrderDecisionCourtIdentity = link.qualificationCourtIdentity ∧
        IsDvaCourt link.courtQualification))

theorem section5c_active_inquiry_requires_defined_court
    (link : Section5CCourtDefinitionLink)
    (h : Section5CCourtDefinitionLinkedCompliant link)
    (hBefore : link.inquiry.beforeInterimOrFinalOrder) :
    IsDvaCourt link.courtQualification :=
  (h.2.2.2.1 hBefore).2.2

theorem section5c_pending_application_direction_requires_same_defined_court
    (link : Section5CCourtDefinitionLink)
    (h : Section5CCourtDefinitionLinkedCompliant link)
    (hPending :
      link.pendingApplications.anotherSection5_1ApplicationPendingBetweenSameParties) :
    link.applicationCourtIdentity = link.pendingDirectionCourtIdentity ∧
      IsDvaCourt link.courtQualification := by
  rcases h.2.2.2.2.1 hPending with ⟨sameProceeding, sameQualification, qualified⟩
  exact ⟨sameProceeding, qualified⟩

/-- Section 5B(1)(b): the provider selected for a direction must be the
same provider the court believes can furnish the particulars. Identity is
kept explicit rather than inferred from the provider's role label. -/
structure Section5BDirectionProviderIdentityLink where
  gateway : Section5BDirectionGateway
  believedCapableProviderIdentity : Nat
  directionTargetProviderIdentity : Nat
  respondingProviderIdentity : Nat

def Section5BDirectionProviderIdentityLinked
    (link : Section5BDirectionProviderIdentityLink) : Prop :=
  Section5BDirectionPermitted link.gateway ∧
    link.believedCapableProviderIdentity = link.directionTargetProviderIdentity ∧
    link.directionTargetProviderIdentity = link.respondingProviderIdentity

theorem section5b_direction_provider_identity_is_continuous
    (link : Section5BDirectionProviderIdentityLink)
    (h : Section5BDirectionProviderIdentityLinked link) :
    link.believedCapableProviderIdentity = link.directionTargetProviderIdentity ∧
      link.directionTargetProviderIdentity = link.respondingProviderIdentity :=
  h.2

/-- Section 5B(6)(a): a removal/disable-access order is directed to the
provider whose service is actually used to host or disclose the relevant
communication. The order recipient must be that same provider. -/
structure Section5BRemovalOrderProviderIdentityLink where
  facts : Section5BRemovalOrderFacts
  hostingOrDisclosureProviderIdentity : Nat
  removalOrderRecipientIdentity : Nat

def Section5BRemovalOrderProviderIdentityLinked
    (link : Section5BRemovalOrderProviderIdentityLink) : Prop :=
  Section5BRemovalOrderDuty link.facts ∧
    link.facts.providerHostsOrDisclosesCommunication ∧
    link.hostingOrDisclosureProviderIdentity = link.removalOrderRecipientIdentity

theorem section5b_removal_order_targets_hosting_or_disclosing_provider
    (link : Section5BRemovalOrderProviderIdentityLink)
    (h : Section5BRemovalOrderProviderIdentityLinked link) :
    link.hostingOrDisclosureProviderIdentity = link.removalOrderRecipientIdentity :=
  h.2.2

/-- Section 5B(11)(c): the operative removal obligation may arise from the
original s 5B(6)(a) order or from a variation made under s 5B(6)(d).
A set-aside is not treated as an operative removal command. -/
inductive Section5BRemovalCommandSource
  | originalOrderUnder5B6a
  | variationOrderUnder5B6d
  deriving DecidableEq, Repr

structure Section5BRemovalCommandComplianceAssessment where
  actor : Section17ECSPActor
  commandSource : Section5BRemovalCommandSource
  protectionOrderIssued : Prop
  removalOrderIssued : Prop
  variationIssued : Prop
  variationSetsAsideOrder : Prop
  operativeRemovalCommand : Prop
  communicationIdentity : Nat
  orderIdentity : Nat
  providerIdentity : Nat
  orderRecipientIdentity : Nat
  actorIdentity : Nat
  actorProviderIdentity : Nat
  actorIsEmployeeOfProvider : Prop
  providerHostsOrDisclosesCommunication : Prop
  communicationRemovedOrAccessDisabled : Prop
  removalOrDisablementImmediate : Prop

def Section5BRemovalCommandNotCompliedWith
    (f : Section5BRemovalCommandComplianceAssessment) : Prop :=
  f.operativeRemovalCommand ∧
    (¬ f.communicationRemovedOrAccessDisabled ∨
      ¬ f.removalOrDisablementImmediate)

def Section5BRemovalCommandIdentityLinked
    (f : Section5BRemovalCommandComplianceAssessment) : Prop :=
  (match f.commandSource with
    | .originalOrderUnder5B6a =>
        f.protectionOrderIssued ∧ f.removalOrderIssued
    | .variationOrderUnder5B6d =>
        f.variationIssued ∧ ¬ f.variationSetsAsideOrder) ∧
  f.operativeRemovalCommand ∧
  f.providerHostsOrDisclosesCommunication ∧
  f.providerIdentity = f.orderRecipientIdentity ∧
  f.actorProviderIdentity = f.providerIdentity ∧
  (match f.actor with
    | .serviceProvider => f.actorIdentity = f.providerIdentity
    | .employee => f.actorIsEmployeeOfProvider) ∧
  Section5BRemovalCommandNotCompliedWith f

def section5BRemovalCommandSection17OffenceFacts
    (f : Section5BRemovalCommandComplianceAssessment) :
    Section17ECSPOffenceFacts :=
  { actor := f.actor
    failure := .failureToComplyWithRemovalOrDisablingOrder
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith :=
      Section5BRemovalCommandIdentityLinked f
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_removal_command_projects_to_section17
    (f : Section5BRemovalCommandComplianceAssessment) :
    Section17ECSPOffenceCommitted
      (section5BRemovalCommandSection17OffenceFacts f) ↔
        Section5BRemovalCommandIdentityLinked f := by
  rfl

/-- Failure to remove the identified communication under the original
order is a subsection (11)(c) route when the same provider received it. -/
def section5BOriginalRemovalFailureFixture :
    Section5BRemovalCommandComplianceAssessment :=
  { actor := .serviceProvider
    commandSource := .originalOrderUnder5B6a
    protectionOrderIssued := True
    removalOrderIssued := True
    variationIssued := False
    variationSetsAsideOrder := False
    operativeRemovalCommand := True
    communicationIdentity := 301
    orderIdentity := 401
    providerIdentity := 501
    orderRecipientIdentity := 501
    actorIdentity := 501
    actorProviderIdentity := 501
    actorIsEmployeeOfProvider := False
    providerHostsOrDisclosesCommunication := True
    communicationRemovedOrAccessDisabled := False
    removalOrDisablementImmediate := False }

example : Section5BRemovalCommandIdentityLinked
    section5BOriginalRemovalFailureFixture := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- A variation order is independently capable of grounding the offence. -/
example : Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      commandSource := .variationOrderUnder5B6d
      variationIssued := True
      protectionOrderIssued := False
      removalOrderIssued := False } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- A set-aside does not leave an operative removal command and cannot
ground a failure-to-comply offence under this model. -/
example : ¬ Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      commandSource := .variationOrderUnder5B6d
      variationIssued := True
      variationSetsAsideOrder := True
      protectionOrderIssued := False
      removalOrderIssued := False } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- Compliance by immediate removal defeats the offence predicate. -/
example : ¬ Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      communicationRemovedOrAccessDisabled := True
      removalOrDisablementImmediate := True } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- A different order recipient cannot be silently substituted for the
provider whose service hosts or discloses the communication. -/
example : ¬ Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      orderRecipientIdentity := 502 } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- An employee route requires the employee-to-provider relationship. -/
example : Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      actor := .employee
      actorIdentity := 601
      actorIsEmployeeOfProvider := True } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

example : ¬ Section5BRemovalCommandIdentityLinked
    { section5BOriginalRemovalFailureFixture with
      actor := .employee
      actorIdentity := 601
      actorIsEmployeeOfProvider := False } := by
  simp [Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BOriginalRemovalFailureFixture]

/-- Section 5B(6)(b)-(d): the provider challenging a removal order, the
provider on whom it was served, and the provider notified of the outcome
must be the same provider to whom the order was directed. The challenge
must also satisfy the statutory time and decision conditions. -/
structure Section5BRemovalChallengeProviderIdentityLink where
  facts : Section5BRemovalChallengeFacts
  removalOrderRecipientIdentity : Nat
  providerServedWithOrderIdentity : Nat
  challengeApplicantProviderIdentity : Nat
  outcomeNotifiedProviderIdentity : Nat

def Section5BRemovalChallengeProviderIdentityLinked
    (link : Section5BRemovalChallengeProviderIdentityLink) : Prop :=
  Section5BRemovalChallengeInTime link.facts ∧
    Section5BRemovalChallengeCompliant link.facts ∧
    (link.facts.providerAppliesToVaryOrSetAside →
      (link.removalOrderRecipientIdentity = link.providerServedWithOrderIdentity ∧
        link.removalOrderRecipientIdentity = link.challengeApplicantProviderIdentity ∧
        (link.facts.courtVariesOrSetsAside →
          link.removalOrderRecipientIdentity = link.outcomeNotifiedProviderIdentity)))

theorem section5b_removal_challenge_preserves_provider_identity
    (link : Section5BRemovalChallengeProviderIdentityLink)
    (h : Section5BRemovalChallengeProviderIdentityLinked link)
    (hApplies : link.facts.providerAppliesToVaryOrSetAside) :
    link.removalOrderRecipientIdentity = link.providerServedWithOrderIdentity ∧
      link.removalOrderRecipientIdentity = link.challengeApplicantProviderIdentity :=
  ⟨(h.2.2 hApplies).1, (h.2.2 hApplies).2.1⟩

/-- Section 5B(6)(c): where further affidavit evidence is received on a
provider's challenge, the record entry must identify that same affidavit.
This identity contract does not establish authorship, authenticity or
truth. -/
structure Section5BRemovalChallengeEvidenceLink where
  facts : Section5BRemovalChallengeFacts
  additionalAffidavitIdentity : Nat
  recordEvidenceIdentity : Nat

def Section5BRemovalChallengeEvidenceLinkedCompliant
    (link : Section5BRemovalChallengeEvidenceLink) : Prop :=
  Section5BRemovalChallengeCompliant link.facts ∧
    (link.facts.providerAppliesToVaryOrSetAside ∧
      link.facts.additionalAffidavitReceived →
      (link.facts.additionalAffidavitFormsPartOfRecord ∧
        link.additionalAffidavitIdentity = link.recordEvidenceIdentity))

theorem section5b_removal_challenge_evidence_requires_same_record_item
    (link : Section5BRemovalChallengeEvidenceLink)
    (h : Section5BRemovalChallengeEvidenceLinkedCompliant link)
    (hApplies : link.facts.providerAppliesToVaryOrSetAside)
    (hReceived : link.facts.additionalAffidavitReceived) :
    link.facts.additionalAffidavitFormsPartOfRecord ∧
      link.additionalAffidavitIdentity = link.recordEvidenceIdentity :=
  h.2 ⟨hApplies, hReceived⟩

/-- The s 5B(6) challenge is the continuation of the same provider-specific
removal process: the service hosting/disclosing the communication, removal
order recipient, provider served, and challenge applicant must remain one
provider identity. The challenge branch remains inactive unless an
application is actually made. -/
structure Section5BRemovalChallengeContinuityLink where
  removalOrderLink : Section5BRemovalOrderProviderIdentityLink
  challengeLink : Section5BRemovalChallengeProviderIdentityLink

def Section5BRemovalChallengeContinuityLinked
    (link : Section5BRemovalChallengeContinuityLink) : Prop :=
  Section5BRemovalOrderProviderIdentityLinked link.removalOrderLink ∧
    Section5BRemovalChallengeProviderIdentityLinked link.challengeLink ∧
    link.removalOrderLink.removalOrderRecipientIdentity =
      link.challengeLink.removalOrderRecipientIdentity

theorem section5b_removal_challenge_continues_host_provider_identity
    (link : Section5BRemovalChallengeContinuityLink)
    (h : Section5BRemovalChallengeContinuityLinked link)
    (hApplies : link.challengeLink.facts.providerAppliesToVaryOrSetAside) :
    link.removalOrderLink.hostingOrDisclosureProviderIdentity =
      link.challengeLink.challengeApplicantProviderIdentity := by
  calc
    link.removalOrderLink.hostingOrDisclosureProviderIdentity =
        link.removalOrderLink.removalOrderRecipientIdentity := h.1.2.2
    _ = link.challengeLink.removalOrderRecipientIdentity := h.2.2
    _ = link.challengeLink.challengeApplicantProviderIdentity :=
      (h.2.1.2.2 hApplies).2.1



/-- First-class s 5B(6)(a) order-issuance event. It records the statutory
duty facts and the identifiers of the order, communication, hosting provider
and served recipient as one typed evidence object. -/
structure Section5BRemovalOrderIssuanceEvent where
  facts : Section5BRemovalOrderFacts
  orderIdentity : Nat
  communicationIdentity : Nat
  removalTermsIdentity : Nat
  hostingOrDisclosureProviderIdentity : Nat
  removalOrderRecipientIdentity : Nat

def Section5BRemovalOrderIssuanceEventLinked
    (event : Section5BRemovalOrderIssuanceEvent) : Prop :=
  event.facts.protectionOrderIssued ∧
    event.facts.providerHostsOrDisclosesCommunication ∧
    Section5BRemovalOrderDuty event.facts ∧
    event.hostingOrDisclosureProviderIdentity =
      event.removalOrderRecipientIdentity

/-- A s 5B(6)(d) variation is a distinct typed instrument. It records
the parent order, its own order identity, whether it sets the original aside,
and the operative removal terms. -/
structure Section5BRemovalOrderVariationEvent where
  variationIssued : Prop
  setsAsideOriginalOrder : Prop
  originalOrderIdentity : Nat
  variationOrderIdentity : Nat
  originalRemovalTermsIdentity : Nat
  operativeRemovalTermsIdentity : Nat
  challengeLink : Section5BRemovalChallengeProviderIdentityLink

def Section5BRemovalOrderVariationEventLinked
    (variation : Section5BRemovalOrderVariationEvent) : Prop :=
  variation.variationIssued ∧ ¬ variation.setsAsideOriginalOrder ∧
    variation.challengeLink.facts.providerAppliesToVaryOrSetAside ∧
    variation.challengeLink.facts.courtVariesOrSetsAside ∧
    Section5BRemovalChallengeProviderIdentityLinked variation.challengeLink

/-- Section 5B(11)(c): join the first-class s 5B(6)(a) issuance event to the
s 17(3) compliance assessment. A variation must identify that original
order as its parent, carry its own operative order identity, and supply the
same operative removal terms used by the compliance assessment. -/
structure Section5BRemovalCommandEventIdentityLink where
  issuanceEvent : Section5BRemovalOrderIssuanceEvent
  assessment : Section5BRemovalCommandComplianceAssessment
  operativeOrderIdentity : Nat
  variationEvent : Option Section5BRemovalOrderVariationEvent
  assessedRemovalTermsIdentity : Nat

def Section5BRemovalCommandEventIdentityLinked
    (link : Section5BRemovalCommandEventIdentityLink) : Prop :=
  Section5BRemovalOrderIssuanceEventLinked link.issuanceEvent ∧
    link.assessment.orderIdentity = link.operativeOrderIdentity ∧
    link.assessment.communicationIdentity =
      link.issuanceEvent.communicationIdentity ∧
    link.assessment.providerIdentity =
      link.issuanceEvent.hostingOrDisclosureProviderIdentity ∧
    link.assessment.orderRecipientIdentity =
      link.issuanceEvent.removalOrderRecipientIdentity ∧
    (match link.assessment.commandSource with
      | .originalOrderUnder5B6a =>
          link.variationEvent = none ∧
            link.operativeOrderIdentity = link.issuanceEvent.orderIdentity ∧
            link.assessedRemovalTermsIdentity =
              link.issuanceEvent.removalTermsIdentity
      | .variationOrderUnder5B6d =>
          ∃ variation,
            link.variationEvent = some variation ∧
            Section5BRemovalOrderVariationEventLinked variation ∧
            variation.originalOrderIdentity = link.issuanceEvent.orderIdentity ∧
            variation.variationOrderIdentity = link.operativeOrderIdentity ∧
            variation.originalRemovalTermsIdentity =
              link.issuanceEvent.removalTermsIdentity ∧
            variation.operativeRemovalTermsIdentity =
              link.assessedRemovalTermsIdentity ∧
            variation.challengeLink.removalOrderRecipientIdentity =
              link.issuanceEvent.removalOrderRecipientIdentity ∧
            link.assessment.variationIssued = variation.variationIssued ∧
            link.assessment.variationSetsAsideOrder =
              variation.setsAsideOriginalOrder) ∧
    Section5BRemovalCommandIdentityLinked link.assessment

def section5BRemovalCommandEventSection17OffenceFacts
    (link : Section5BRemovalCommandEventIdentityLink) :
    Section17ECSPOffenceFacts :=
  { actor := link.assessment.actor
    failure := .failureToComplyWithRemovalOrDisablingOrder
    requiredInformationNotProvidedWithinFiveDaysOrExtension := False
    materiallyFalseStatementInSpecifiedAffidavit := False
    removalOrDisablingOrderNotCompliedWith :=
      Section5BRemovalCommandEventIdentityLinked link
    respondentNotNotifiedWithin48Hours := False }

theorem section5b_removal_command_event_projects_to_section17
    (link : Section5BRemovalCommandEventIdentityLink) :
    Section17ECSPOffenceCommitted
      (section5BRemovalCommandEventSection17OffenceFacts link) ↔
        Section5BRemovalCommandEventIdentityLinked link := by
  rfl

theorem section5b_removal_command_event_preserves_issued_communication
    (link : Section5BRemovalCommandEventIdentityLink)
    (h : Section5BRemovalCommandEventIdentityLinked link) :
    link.assessment.communicationIdentity =
      link.issuanceEvent.communicationIdentity :=
  h.2.2.1

theorem section5b_removal_command_event_preserves_host_provider
    (link : Section5BRemovalCommandEventIdentityLink)
    (h : Section5BRemovalCommandEventIdentityLinked link) :
    link.assessment.providerIdentity =
      link.issuanceEvent.hostingOrDisclosureProviderIdentity :=
  h.2.2.2.1

def section5BValidRemovalChallengeProviderLink :
    Section5BRemovalChallengeProviderIdentityLink :=
  { facts := {
      removalOrderServedOnProvider := True
      daysFromService := 10
      providerAppliesToVaryOrSetAside := True
      prescribedAffidavitFiled := True
      courtConsidersAsSoonAsReasonablyPossible := True
      courtRequestsAdditionalAffidavit := False
      additionalAffidavitReceived := False
      additionalAffidavitFormsPartOfRecord := False
      goodCauseAssessment := {
        basis := {
          evidenceSourceIdentified := True
          factsAvailableAtDecision := True
          relevantFactorsConsidered := True
          reasonsRecorded := True }
        decisionMaker := .court
        goodCauseFound := True }
      courtVariesOrSetsAside := True
      providerInformedOfOutcome := True }
    removalOrderRecipientIdentity := 501
    providerServedWithOrderIdentity := 501
    challengeApplicantProviderIdentity := 501
    outcomeNotifiedProviderIdentity := 501 }

def section5BRemovalCommandEventFixture :
    Section5BRemovalCommandEventIdentityLink :=
  { issuanceEvent := {
      facts := {
        protectionOrderIssued := True
        providerHostsOrDisclosesCommunication := True
        removalOrDisablingOrderIssuedAtSameTime := True
        providerServedWithOrder := True }
      orderIdentity := 401
      communicationIdentity := 301
      removalTermsIdentity := 701
      hostingOrDisclosureProviderIdentity := 501
      removalOrderRecipientIdentity := 501 }
    assessment := section5BOriginalRemovalFailureFixture
    operativeOrderIdentity := 401
    variationEvent := none
    assessedRemovalTermsIdentity := 701 }

example : Section5BRemovalCommandEventIdentityLinked
    section5BRemovalCommandEventFixture := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

example : Section17ECSPOffenceCommitted
    (section5BRemovalCommandEventSection17OffenceFacts
      section5BRemovalCommandEventFixture) := by
  exact (section5b_removal_command_event_projects_to_section17
    section5BRemovalCommandEventFixture).2
      (by
        simp [Section5BRemovalCommandEventIdentityLinked,
          Section5BRemovalOrderIssuanceEventLinked,
          Section5BRemovalOrderDuty,
          Section5BRemovalCommandIdentityLinked,
          Section5BRemovalCommandNotCompliedWith,
          section5BRemovalCommandEventFixture,
          section5BOriginalRemovalFailureFixture])

/-- A variation remains attached to the original order and communication,
but its own instrument identity is the operative order identity. -/
example : Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      issuanceEvent := {
        section5BRemovalCommandEventFixture.issuanceEvent with
        communicationIdentity := 302 } } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      issuanceEvent := {
        section5BRemovalCommandEventFixture.issuanceEvent with
        hostingOrDisclosureProviderIdentity := 502 } } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 499
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]


/-- A variation cannot be used to assess compliance against terms other
than the operative terms recorded in that variation instrument. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 703 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- A set-aside variation cannot be treated as an operative removal
command for the subsection (11)(c) failure route. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        variationSetsAsideOrder := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := True
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]


/-- A variation cannot be assessed as operative when the event record is
missing, even if the detached assessment says that a variation was issued. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- A variation that sets the original order aside is not a live variation
command for this subsection (11)(c) route. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        variationSetsAsideOrder := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := True
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- The operative variation instrument identity must be the instrument
whose terms are assessed; a different variation cannot be substituted. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 403
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- A variation cannot silently change the original order's term identity. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 799
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- The assessment must consume the operative variation terms, not another
term set that happens to belong to the same variation. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := section5BValidRemovalChallengeProviderLink }
      assessedRemovalTermsIdentity := 799 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- The original-order route must consume the terms of the original issued
instrument; it cannot import a term identity from a later variation. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]


/-- A variation cannot enter the offence chain through an application
outside the statutory fourteen-day period after service. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := {
          section5BValidRemovalChallengeProviderLink with
          facts := {
            section5BValidRemovalChallengeProviderLink.facts with
            daysFromService := 15 } } }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

/-- A variation requires a court-determined good-cause finding; the
existence of a provider application alone is insufficient. -/
example : ¬ Section5BRemovalCommandEventIdentityLinked
    { section5BRemovalCommandEventFixture with
      assessment := {
        section5BOriginalRemovalFailureFixture with
        commandSource := .variationOrderUnder5B6d
        variationIssued := True
        orderIdentity := 402 }
      operativeOrderIdentity := 402
      variationEvent := some {
        variationIssued := True
        setsAsideOriginalOrder := False
        originalOrderIdentity := 401
        variationOrderIdentity := 402
        originalRemovalTermsIdentity := 701
        operativeRemovalTermsIdentity := 702
        challengeLink := {
          section5BValidRemovalChallengeProviderLink with
          facts := {
            section5BValidRemovalChallengeProviderLink.facts with
            goodCauseAssessment := {
              section5BValidRemovalChallengeProviderLink.facts.goodCauseAssessment with
              goodCauseFound := False } } } }
      assessedRemovalTermsIdentity := 702 } := by
  simp [Section5BRemovalCommandEventIdentityLinked,
    Section5BRemovalOrderIssuanceEventLinked,
    Section5BRemovalOrderVariationEventLinked,
    Section5BRemovalChallengeProviderIdentityLinked,
    Section5BRemovalChallengeInTime,
    Section5BRemovalChallengeCompliant,
    GoodCauseAssessment.CourtDetermined,
    section5BValidRemovalChallengeProviderLink,
    Section5BRemovalOrderDuty,
    Section5BRemovalCommandIdentityLinked,
    Section5BRemovalCommandNotCompliedWith,
    section5BValidRemovalChallengeProviderLink,
    section5BValidRemovalChallengeProviderLink,
    section5BRemovalCommandEventFixture,
    section5BOriginalRemovalFailureFixture]

end DomesticViolenceAct
