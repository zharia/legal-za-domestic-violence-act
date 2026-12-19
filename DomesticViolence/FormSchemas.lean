import DomesticViolence.Regulations

namespace DomesticViolenceAct

/-- Form 1 (J471): rights/information notice delivered and explained by a
police official. This is a content inventory, not a substitute for the
prescribed wording or language-specific PDF. -/
inductive Form1Content
  | assistanceShelterReferralMedical
  | rightToLayCriminalComplaint
  | protectionOrderApplicationChannels
  | safetyMonitoringNoticeAvailability
  | interimOrderAndServiceEffectiveness
  | serviceActors
  | availableProtectionTerms
  | contactInformationConfidentiality
  | warrantAndBreachProcess
  | falseInformationWarning
  deriving DecidableEq, Repr

def form1ContentInventory : List Form1Content :=
  [ .assistanceShelterReferralMedical, .rightToLayCriminalComplaint,
    .protectionOrderApplicationChannels, .safetyMonitoringNoticeAvailability,
    .interimOrderAndServiceEffectiveness, .serviceActors,
    .availableProtectionTerms, .contactInformationConfidentiality,
    .warrantAndBreachProcess, .falseInformationWarning ]

theorem form1_content_inventory_count : form1ContentInventory.length = 10 := by decide

/-- Form 2 (J961): section 2A functionary report and risk assessment. -/
inductive Form2Field
  | recipientSocialWorkerOrSAPS
  | functionaryIdentityEmployerAndAddress
  | occupationAndDesignation
  | dateAndNatureOfProfessionalInteraction
  | evaluationAndReasonableGroundsBeliefOrSuspicion
  | protectedPersonClassAndDisabilityType
  | potentialVictimPersonalParticulars
  | reasonsForBeliefOrSuspicion
  | assessmentObservations
  | completedRiskAssessmentAndReasons
  | referralsAndServicesSuggested
  | datePlaceAndFunctionarySignature
  deriving DecidableEq, Repr

def form2Fields : List Form2Field :=
  [ .recipientSocialWorkerOrSAPS, .functionaryIdentityEmployerAndAddress,
    .occupationAndDesignation, .dateAndNatureOfProfessionalInteraction,
    .evaluationAndReasonableGroundsBeliefOrSuspicion,
    .protectedPersonClassAndDisabilityType, .potentialVictimPersonalParticulars,
    .reasonsForBeliefOrSuspicion, .assessmentObservations,
    .completedRiskAssessmentAndReasons, .referralsAndServicesSuggested,
    .datePlaceAndFunctionarySignature ]

theorem form2_field_inventory_count : form2Fields.length = 12 := by decide

/-- Form 3 (J962): adult section 2B report by affidavit. -/
inductive Form3Field
  | adultReporterIdentityAndContact
  | victimIdentityAndLocation
  | allegedPerpetratorIdentityAndLocation
  | knowledgeBeliefOrSuspicionDeclaration
  | reasonsForEpistemicTrigger
  | protectedVictimClassAndDisability
  | relationshipToVictim
  | falseStatementCriminalWarning
  | deponentSignatureOrMark
  | oathOrAffirmationCertificate
  | commissionerIdentityAndAuthority
  deriving DecidableEq, Repr

def form3Fields : List Form3Field :=
  [ .adultReporterIdentityAndContact, .victimIdentityAndLocation,
    .allegedPerpetratorIdentityAndLocation, .knowledgeBeliefOrSuspicionDeclaration,
    .reasonsForEpistemicTrigger, .protectedVictimClassAndDisability,
    .relationshipToVictim, .falseStatementCriminalWarning,
    .deponentSignatureOrMark, .oathOrAffirmationCertificate,
    .commissionerIdentityAndAuthority ]

theorem form3_field_inventory_count : form3Fields.length = 11 := by decide

/-- Form 4 (J963): accessible shelter and public health establishment list. -/
inductive Form4Field
  | shelterName
  | shelterTollFreeNumber
  | shelterEmail
  | shelterWebsite
  | healthEstablishmentName
  | healthEstablishmentPhysicalAddress
  | healthEstablishmentTelephone
  | healthEstablishmentEmail
  | healthEstablishmentWebsite
  | handOrElectronicDeliveryOrAccessLocation
  | localOfficialLanguageAvailability
  | stepsIfListNotReadilyAvailable
  deriving DecidableEq, Repr

def form4Fields : List Form4Field :=
  [ .shelterName, .shelterTollFreeNumber, .shelterEmail, .shelterWebsite,
    .healthEstablishmentName, .healthEstablishmentPhysicalAddress,
    .healthEstablishmentTelephone, .healthEstablishmentEmail,
    .healthEstablishmentWebsite, .handOrElectronicDeliveryOrAccessLocation,
    .localOfficialLanguageAvailability, .stepsIfListNotReadilyAvailable ]

theorem form4_field_inventory_count : form4Fields.length = 12 := by decide


/-- Form 5: peace-officer notice, including rights, application routes,
interim/final process, relief and warning content. -/
inductive Form5Content
  | assistanceShelterAndMedicalTreatment
  | criminalComplaintRightAndPoliceStation
  | protectionOrderAndJurisdictionRoutes
  | safetyMonitoringNoticeAndSharedResidence
  | interimOrderAndNoInterimOrderProcess
  | serviceActorsAndServiceEffectiveness
  | availableProhibitionsAndAdditionalConditions
  | contactInformationConfidentiality
  | emergencyMonetaryReliefAndMaintenance
  | animalAndWeaponProtection
  | personalPropertyCollection
  | falseStatementAndCostsWarnings
  deriving DecidableEq, Repr

def form5ContentInventory : List Form5Content :=
  [ .assistanceShelterAndMedicalTreatment, .criminalComplaintRightAndPoliceStation,
    .protectionOrderAndJurisdictionRoutes, .safetyMonitoringNoticeAndSharedResidence,
    .interimOrderAndNoInterimOrderProcess, .serviceActorsAndServiceEffectiveness,
    .availableProhibitionsAndAdditionalConditions, .contactInformationConfidentiality,
    .emergencyMonetaryReliefAndMaintenance, .animalAndWeaponProtection,
    .personalPropertyCollection, .falseStatementAndCostsWarnings ]

theorem form5_content_inventory_count : form5ContentInventory.length = 12 := by decide

/-- Form 7: complainant's written consent for a representative application,
with limited-purpose personal-information disclosure consent. -/
inductive Form7Field
  | courtDistrictAndSeat
  | applicationNumber
  | applicantAndRespondentIdentity
  | victimIdentityAndConsentToNamedRepresentative
  | reasonsMedicalAccessSafetyOrOther
  | otherReasonDetails
  | limitedDisclosureOfRelevantPersonalInformation
  | placeDateAndVictimSignatureOrMark
  deriving DecidableEq, Repr

def form7Fields : List Form7Field :=
  [ .courtDistrictAndSeat, .applicationNumber, .applicantAndRespondentIdentity,
    .victimIdentityAndConsentToNamedRepresentative,
    .reasonsMedicalAccessSafetyOrOther, .otherReasonDetails,
    .limitedDisclosureOfRelevantPersonalInformation, .placeDateAndVictimSignatureOrMark ]

theorem form7_field_inventory_count : form7Fields.length = 8 := by decide

/-- Form 8: the 17 numbered information sections plus the separate receipt
confirmation placed on the court file. -/
inductive Form8Section
  | availableReliefAndCriminalComplaintRight
  | confirmationOfClerkDuties
  | applicationTimeAndJurisdiction
  | domesticRelationshipGrounds
  | legalRepresentationAndLegalAid
  | applicationFormAndNoCriminalChargeRequirement
  | domesticViolenceConductCategories
  | representativeApplicationAndConsent
  | childApplication
  | interimAndFinalOrderProcess
  | availableProhibitions
  | additionalSafetyConditions
  | complainantAddressConfidentiality
  | warrantAndBreachProcedure
  | safetyMonitoringNotice
  | criminalComplaintRightAndProcedure
  | falseStatementAndCostsWarnings
  deriving DecidableEq, Repr

def form8Sections : List Form8Section :=
  [ .availableReliefAndCriminalComplaintRight, .confirmationOfClerkDuties,
    .applicationTimeAndJurisdiction, .domesticRelationshipGrounds,
    .legalRepresentationAndLegalAid, .applicationFormAndNoCriminalChargeRequirement,
    .domesticViolenceConductCategories, .representativeApplicationAndConsent,
    .childApplication, .interimAndFinalOrderProcess, .availableProhibitions,
    .additionalSafetyConditions, .complainantAddressConfidentiality,
    .warrantAndBreachProcedure, .safetyMonitoringNotice,
    .criminalComplaintRightAndProcedure, .falseStatementAndCostsWarnings ]

theorem form8_section_inventory_count : form8Sections.length = 17 := by decide

structure Form8ReceiptConfirmation where
  applicationNumberAndDate : Prop
  complainantOrRepresentativeIdentity : Prop
  noticeGivenInChosenOfficialLanguage : Prop
  noticeReadByOrToRecipient : Prop
  understandingChecked : Prop
  unclearPartsExplained : Prop
  recipientSignatureThumbprintOrMark : Prop
  clerkIdentitySignatureAndStamp : Prop

def Form8ReceiptComplete (r : Form8ReceiptConfirmation) : Prop :=
  r.applicationNumberAndDate ∧ r.complainantOrRepresentativeIdentity ∧
  r.noticeGivenInChosenOfficialLanguage ∧ r.noticeReadByOrToRecipient ∧
  r.understandingChecked ∧ r.unclearPartsExplained ∧
  r.recipientSignatureThumbprintOrMark ∧ r.clerkIdentitySignatureAndStamp

/-- Form 9: safety-monitoring application, distinct from the underlying
protection-order application and including the shared-residence trigger. -/
inductive Form9Field
  | courtDistrictSeatAndApplicationNumber
  | complainantOrRepresentativeIdentity
  | respondentIdentityAndContactParticulars
  | respondentSocialMediaAccountsAndHandles
  | respondentResidenceWorkStudyAndOccupation
  | existingOrSimultaneousProtectionOrderStatus
  | sharedResidenceWithRespondent
  | reasonsForSafetyMonitoring
  | breachArrestBailThreatAndDetails
  | furtherReasonsAndParticulars
  | optionalSupportingAffidavitAndAnnexureIndex
  | applicantSignatureOrMark
  | oathOrAffirmationCertificate
  deriving DecidableEq, Repr

def form9Fields : List Form9Field :=
  [ .courtDistrictSeatAndApplicationNumber, .complainantOrRepresentativeIdentity,
    .respondentIdentityAndContactParticulars, .respondentSocialMediaAccountsAndHandles,
    .respondentResidenceWorkStudyAndOccupation,
    .existingOrSimultaneousProtectionOrderStatus, .sharedResidenceWithRespondent,
    .reasonsForSafetyMonitoring, .breachArrestBailThreatAndDetails,
    .furtherReasonsAndParticulars, .optionalSupportingAffidavitAndAnnexureIndex,
    .applicantSignatureOrMark, .oathOrAffirmationCertificate ]

theorem form9_field_inventory_count : form9Fields.length = 13 := by decide

/-- Form 10: safety-monitoring order with operational directions and a
non-service annexure that must not be served on the respondent. -/
inductive Form10Field
  | courtDistrictSeatAndApplicationNumber
  | complainantAndRespondentIdentity
  | priorProtectionOrderDateAndCourt
  | sharedResidenceAndApplicationFinding
  | reasonableGroundsRespondentThreatFinding
  | safetyMonitoringNoticeAndStationCommanderDirection
  | memberAssignmentAnd24HourRespondentService
  | immediateComplainantContactAndPrivateVisit
  | entryAndReasonableForceIfPrevented
  | whereaboutsAssistanceIfUnserved
  | returnOfServiceOrNonServiceWithinSixHours
  | additionalConditionsAndValidityPeriod
  | stationCommanderReportWithin48HoursAfterExpiry
  | nonServiceAnnexureContactDetails
  deriving DecidableEq, Repr

def form10Fields : List Form10Field :=
  [ .courtDistrictSeatAndApplicationNumber, .complainantAndRespondentIdentity,
    .priorProtectionOrderDateAndCourt, .sharedResidenceAndApplicationFinding,
    .reasonableGroundsRespondentThreatFinding,
    .safetyMonitoringNoticeAndStationCommanderDirection,
    .memberAssignmentAnd24HourRespondentService,
    .immediateComplainantContactAndPrivateVisit,
    .entryAndReasonableForceIfPrevented, .whereaboutsAssistanceIfUnserved,
    .returnOfServiceOrNonServiceWithinSixHours, .additionalConditionsAndValidityPeriod,
    .stationCommanderReportWithin48HoursAfterExpiry, .nonServiceAnnexureContactDetails ]

theorem form10_field_inventory_count : form10Fields.length = 14 := by decide

/-- Form 12: interim order, prohibited conduct, additional remedies, warrant,
service directions and return-date notice. -/
inductive Form12Field
  | courtAndCaseAndPartyIdentity
  | respondentHomeWorkAndOccupation
  | applicationAndOralEvidenceReference
  | prohibitedDomesticViolenceConduct
  | enlistmentAndResidenceWorkStudyRestrictions
  | complainantAndChildSharedResidenceRights
  | otherSpecifiedProhibitions
  | interimMaintenanceAndRentMortgagePayments
  | propertyReturnAndWeaponSurrender
  | peaceOfficerPropertyCollectionAndSAPSWeaponSeizure
  | addressNonDisclosureAndChildContactDirections
  | suspendedWarrantOfArrest
  | respondentServiceAndSupportingDocuments
  | policeStationAndComplainantWarrantDelivery
  | returnDateAndEarlierHearingNotice
  | failureToAppearAndConfirmationWarning
  deriving DecidableEq, Repr

def form12Fields : List Form12Field :=
  [ .courtAndCaseAndPartyIdentity, .respondentHomeWorkAndOccupation,
    .applicationAndOralEvidenceReference, .prohibitedDomesticViolenceConduct,
    .enlistmentAndResidenceWorkStudyRestrictions,
    .complainantAndChildSharedResidenceRights, .otherSpecifiedProhibitions,
    .interimMaintenanceAndRentMortgagePayments, .propertyReturnAndWeaponSurrender,
    .peaceOfficerPropertyCollectionAndSAPSWeaponSeizure,
    .addressNonDisclosureAndChildContactDirections, .suspendedWarrantOfArrest,
    .respondentServiceAndSupportingDocuments, .policeStationAndComplainantWarrantDelivery,
    .returnDateAndEarlierHearingNotice, .failureToAppearAndConfirmationWarning ]

theorem form12_field_inventory_count : form12Fields.length = 16 := by decide

/-- Form 13: notice where no interim order was issued, with respondent
particulars, hearing date, earlier hearing option and audio-visual contact. -/
inductive Form13Field
  | courtCaseAndPartyIdentity
  | respondentContactAndAddress
  | applicationDateAndNoInterimOrderStatus
  | hearingDateTimeAndReasonsToShowCause
  | earlierHearingWith24HourWrittenNotice
  | failureToAppearConsequence
  | optionalAudiovisualHearingContact
  deriving DecidableEq, Repr

def form13Fields : List Form13Field :=
  [ .courtCaseAndPartyIdentity, .respondentContactAndAddress,
    .applicationDateAndNoInterimOrderStatus, .hearingDateTimeAndReasonsToShowCause,
    .earlierHearingWith24HourWrittenNotice, .failureToAppearConsequence,
    .optionalAudiovisualHearingContact ]

theorem form13_field_inventory_count : form13Fields.length = 7 := by decide

/-- Forms 14 and 15 share subpoena identity, service, hearing and production
fields; Form 14 permits witness-only or witness-plus-production, Form 15 is
production-only. -/
inductive Form14Field
  | courtCaseAndAddress
  | identifiedServerAndPersonSubpoenaed
  | personIdentityAndContactParticulars
  | hearingCourtroomDateAndTime
  | witnessEvidenceOrWitnessAndProductionPurpose
  | productionListAndDescription
  | productionBeforeNoonPreviousDayAndPermittedChannels
  | audiovisualTestimonyContactIfAuthorised
  | duplicateAndProofOfServiceReturn
  | nonComplianceOffenceAndObjectionWarning
  deriving DecidableEq, Repr

def form14Fields : List Form14Field :=
  [ .courtCaseAndAddress, .identifiedServerAndPersonSubpoenaed,
    .personIdentityAndContactParticulars, .hearingCourtroomDateAndTime,
    .witnessEvidenceOrWitnessAndProductionPurpose, .productionListAndDescription,
    .productionBeforeNoonPreviousDayAndPermittedChannels,
    .audiovisualTestimonyContactIfAuthorised, .duplicateAndProofOfServiceReturn,
    .nonComplianceOffenceAndObjectionWarning ]

theorem form14_field_inventory_count : form14Fields.length = 10 := by decide

inductive Form15Field
  | courtCaseAndAddress
  | identifiedServerAndPersonSubpoenaed
  | personIdentityAndContactParticulars
  | hearingCourtroomDateAndTime
  | specifiedBookDocumentVideoPhotoAudioOrObject
  | productionBeforeNoonPreviousDayAndPermittedChannels
  | duplicateAndProofOfServiceReturn
  | nonProductionOffenceWarning
  | writtenObjectionBeforeNoonAndGrounds
  | attendanceToRaiseObjection
  deriving DecidableEq, Repr

def form15Fields : List Form15Field :=
  [ .courtCaseAndAddress, .identifiedServerAndPersonSubpoenaed,
    .personIdentityAndContactParticulars, .hearingCourtroomDateAndTime,
    .specifiedBookDocumentVideoPhotoAudioOrObject,
    .productionBeforeNoonPreviousDayAndPermittedChannels,
    .duplicateAndProofOfServiceReturn, .nonProductionOffenceWarning,
    .writtenObjectionBeforeNoonAndGrounds, .attendanceToRaiseObjection ]

theorem form15_field_inventory_count : form15Fields.length = 10 := by decide


/-- Forms 16–17 and 20–28: electronic-service-provider directions,
affidavits, outcomes, removal orders and tariff orders. -/
inductive Form16Field
  | courtCaseAndDirectionNumbers
  | complainantAndRespondentIdentity
  | electronicCommunicationsServiceProviderIdentityAndContact
  | complainantAddressIdentityAndContact
  | providerAndServiceTypeToComplainant
  | complainantIdentityNumbersAndReceivedCommunicationDateTimeDuration
  | originatingIdentityNumberAndAssignedProvider
  | providerRequestedIdentificationAndRemovalInformation
  | fiveOrdinaryCourtDayDeadlineAndOffenceWarning
  | confidentialAffidavitAndClerkServiceDetails
  deriving DecidableEq, Repr

def form16Fields : List Form16Field :=
  [ .courtCaseAndDirectionNumbers, .complainantAndRespondentIdentity,
    .electronicCommunicationsServiceProviderIdentityAndContact,
    .complainantAddressIdentityAndContact, .providerAndServiceTypeToComplainant,
    .complainantIdentityNumbersAndReceivedCommunicationDateTimeDuration,
    .originatingIdentityNumberAndAssignedProvider,
    .providerRequestedIdentificationAndRemovalInformation,
    .fiveOrdinaryCourtDayDeadlineAndOffenceWarning,
    .confidentialAffidavitAndClerkServiceDetails ]

theorem form16_field_inventory_count : form16Fields.length = 10 := by decide

inductive Form17Field
  | courtCaseAndPartyIdentity
  | inquiryDateAndComplainantAbilityToPay
  | payerSelectionComplainantOrState
  | providerCostsAmount
  | orderDateAndMagistrateSignature
  deriving DecidableEq, Repr

def form17Fields : List Form17Field :=
  [ .courtCaseAndPartyIdentity, .inquiryDateAndComplainantAbilityToPay,
    .payerSelectionComplainantOrState, .providerCostsAmount,
    .orderDateAndMagistrateSignature ]

theorem form17_field_inventory_count : form17Fields.length = 5 := by decide

inductive Form20Field
  | applicationAndDirectionNumbers
  | providerAndCourtContactParticulars
  | extensionOrCancellationGroundSelection
  | additionalEvidenceRequestedByCourt
  | submissionDeadlineAndConfidentiality
  | clerkServiceAndContactDetails
  deriving DecidableEq, Repr

def form20Fields : List Form20Field :=
  [ .applicationAndDirectionNumbers, .providerAndCourtContactParticulars,
    .extensionOrCancellationGroundSelection, .additionalEvidenceRequestedByCourt,
    .submissionDeadlineAndConfidentiality, .clerkServiceAndContactDetails ]

theorem form20_field_inventory_count : form20Fields.length = 6 := by decide

inductive Form21Field
  | applicationDirectionAndClerkIdentity
  | providerAndDesignatedDeponentIdentity
  | responseToRequestedEvidence
  | providerRecordSearchAndAvailableInformation
  | otherIdentificationAndHostingProviderInformation
  | removalOrDisablingCapabilityAssessment
  | respondentNotificationWithin48Hours
  | additionalPartBInformation
  | authorisationDeclarationAndOath
  deriving DecidableEq, Repr

def form21Fields : List Form21Field :=
  [ .applicationDirectionAndClerkIdentity, .providerAndDesignatedDeponentIdentity,
    .responseToRequestedEvidence, .providerRecordSearchAndAvailableInformation,
    .otherIdentificationAndHostingProviderInformation,
    .removalOrDisablingCapabilityAssessment, .respondentNotificationWithin48Hours,
    .additionalPartBInformation, .authorisationDeclarationAndOath ]

theorem form21_field_inventory_count : form21Fields.length = 9 := by decide

inductive Form22Field
  | applicationDirectionAndProviderIdentity
  | extensionOrCancellationGrounds
  | successfulOrUnsuccessfulOutcome
  | reasonsForUnsuccessfulOutcome
  | clerkServiceInstructionAndContactDetails
  | magistrateSignatureAndDate
  deriving DecidableEq, Repr

def form22Fields : List Form22Field :=
  [ .applicationDirectionAndProviderIdentity, .extensionOrCancellationGrounds,
    .successfulOrUnsuccessfulOutcome, .reasonsForUnsuccessfulOutcome,
    .clerkServiceInstructionAndContactDetails, .magistrateSignatureAndDate ]

theorem form22_field_inventory_count : form22Fields.length = 6 := by decide

inductive Form23Field
  | applicationDirectionAndProviderContact
  | communicationOrLinkIdentification
  | removalOrDisableAccessInstruction
  | requiredActionAndComplianceTime
  | magistrateOrderAndDate
  deriving DecidableEq, Repr

def form23Fields : List Form23Field :=
  [ .applicationDirectionAndProviderContact, .communicationOrLinkIdentification,
    .removalOrDisableAccessInstruction, .requiredActionAndComplianceTime,
    .magistrateOrderAndDate ]

theorem form23_field_inventory_count : form23Fields.length = 5 := by decide

inductive Form24Field
  | applicationDirectionAndProviderIdentity
  | originalRemovalOrderAndServiceDate
  | setAsideOrAmendmentElection
  | factualAndLegalGroundsForChallenge
  | supportingAffidavitAndProviderAuthorisation
  | deponentDeclarationAndOath
  deriving DecidableEq, Repr

def form24Fields : List Form24Field :=
  [ .applicationDirectionAndProviderIdentity, .originalRemovalOrderAndServiceDate,
    .setAsideOrAmendmentElection, .factualAndLegalGroundsForChallenge,
    .supportingAffidavitAndProviderAuthorisation, .deponentDeclarationAndOath ]

theorem form24_field_inventory_count : form24Fields.length = 6 := by decide

inductive Form25Field
  | applicationDirectionAndProviderIdentity
  | additionalEvidenceRequired
  | reasonsEvidenceRequired
  | submissionDeadlineAndClerkServiceDetails
  deriving DecidableEq, Repr

def form25Fields : List Form25Field :=
  [ .applicationDirectionAndProviderIdentity, .additionalEvidenceRequired,
    .reasonsEvidenceRequired, .submissionDeadlineAndClerkServiceDetails ]

theorem form25_field_inventory_count : form25Fields.length = 4 := by decide

inductive Form26Field
  | applicationDirectionAndProviderIdentity
  | designatedDeponentAndAuthority
  | evidenceRequestedAndProvided
  | recordSearchAndUnavailabilityExplanation
  | supportingDocumentsAndOtherInformation
  | declarationAndOath
  deriving DecidableEq, Repr

def form26Fields : List Form26Field :=
  [ .applicationDirectionAndProviderIdentity, .designatedDeponentAndAuthority,
    .evidenceRequestedAndProvided, .recordSearchAndUnavailabilityExplanation,
    .supportingDocumentsAndOtherInformation, .declarationAndOath ]

theorem form26_field_inventory_count : form26Fields.length = 6 := by decide

inductive Form27Field
  | applicationDirectionAndProviderIdentity
  | originalOrderAndReliefSought
  | goodCauseFinding
  | variationOrSetAsideTerms
  | clerkServiceInstructionAndDate
  deriving DecidableEq, Repr

def form27Fields : List Form27Field :=
  [ .applicationDirectionAndProviderIdentity, .originalOrderAndReliefSought,
    .goodCauseFinding, .variationOrSetAsideTerms,
    .clerkServiceInstructionAndDate ]

theorem form27_field_inventory_count : form27Fields.length = 5 := by decide

inductive Form28Field
  | courtCaseAndPartyIdentity
  | inquiryDateAndComplainantMeansAssessment
  | stateOrComplainantPayerSelection
  | providerTariffRefundAmount
  | magistrateOrderDateAndSignature
  deriving DecidableEq, Repr

def form28Fields : List Form28Field :=
  [ .courtCaseAndPartyIdentity, .inquiryDateAndComplainantMeansAssessment,
    .stateOrComplainantPayerSelection, .providerTariffRefundAmount,
    .magistrateOrderDateAndSignature ]

theorem form28_field_inventory_count : form28Fields.length = 5 := by decide


/-- Forms 29–30: final protection-order outcomes for the interim-issued and
no-interim/Criminal Procedure Act s 60(12) routes. -/
inductive Form29Field
  | courtCaseAndPartyIdentity
  | interimOrderIssueDate
  | evidenceConsideredAndOutcome
  | confirmationAmendmentOrSetAsideElection
  | amendedFinalOrderTerms
  | policeStationForOrderAndWarrantDelivery
  | magistrateDateAndSignature
  deriving DecidableEq, Repr

def form29Fields : List Form29Field :=
  [ .courtCaseAndPartyIdentity, .interimOrderIssueDate,
    .evidenceConsideredAndOutcome, .confirmationAmendmentOrSetAsideElection,
    .amendedFinalOrderTerms, .policeStationForOrderAndWarrantDelivery,
    .magistrateDateAndSignature ]

theorem form29_field_inventory_count : form29Fields.length = 7 := by decide

inductive Form30Field
  | courtCaseAndPartyIdentity
  | respondentHomeWorkAndContact
  | applicationAndCriminalCourtRoute
  | evidenceAndDismissalOrGrantDecision
  | prohibitedConductCategories
  | sharedResidenceWorkStudyAndContactRestrictions
  | maintenanceRentMortgageAndPropertyRelief
  | weaponSurrenderChildAndOtherConditions
  | warrantAndServiceDirections
  | magistrateDateAndSignature
  deriving DecidableEq, Repr

def form30Fields : List Form30Field :=
  [ .courtCaseAndPartyIdentity, .respondentHomeWorkAndContact,
    .applicationAndCriminalCourtRoute, .evidenceAndDismissalOrGrantDecision,
    .prohibitedConductCategories, .sharedResidenceWorkStudyAndContactRestrictions,
    .maintenanceRentMortgageAndPropertyRelief, .weaponSurrenderChildAndOtherConditions,
    .warrantAndServiceDirections, .magistrateDateAndSignature ]

theorem form30_field_inventory_count : form30Fields.length = 10 := by decide

inductive Form31Field
  | courtCaseAndPartyIdentity
  | interimOrderDateAndReturnDate
  | extensionOrDischargeElection
  | extendedReturnDateAndReasons
  | magistrateDateAndSignature
  deriving DecidableEq, Repr

def form31Fields : List Form31Field :=
  [ .courtCaseAndPartyIdentity, .interimOrderDateAndReturnDate,
    .extensionOrDischargeElection, .extendedReturnDateAndReasons,
    .magistrateDateAndSignature ]

theorem form31_field_inventory_count : form31Fields.length = 5 := by decide

inductive Form32Field
  | courtCaseAndPartyIdentity
  | nextHearingDateAndTime
  | extensionOrDischargeStatus
  | earlierDateWith24HourNotice
  | clerkServiceAndDate
  deriving DecidableEq, Repr

def form32Fields : List Form32Field :=
  [ .courtCaseAndPartyIdentity, .nextHearingDateAndTime,
    .extensionOrDischargeStatus, .earlierDateWith24HourNotice,
    .clerkServiceAndDate ]

theorem form32_field_inventory_count : form32Fields.length = 5 := by decide

inductive Form33Field
  | courtCaseAndPartyIdentity
  | respondentIdentityAndAddress
  | protectionOrderAndBreachReference
  | warrantAuthorisationAndIssueDate
  | executingPoliceStationAndMember
  | warrantReturnAndExecutionStatus
  deriving DecidableEq, Repr

def form33Fields : List Form33Field :=
  [ .courtCaseAndPartyIdentity, .respondentIdentityAndAddress,
    .protectionOrderAndBreachReference, .warrantAuthorisationAndIssueDate,
    .executingPoliceStationAndMember, .warrantReturnAndExecutionStatus ]

theorem form33_field_inventory_count : form33Fields.length = 6 := by decide

inductive Form34Field
  | complainantAndRespondentIdentity
  | protectionOrderAndExistingWarrantDetails
  | needForFurtherWarrantForComplainantProtection
  | existingWarrantExecutedCancelledLostOrDestroyed
  | supportingFactsAndAnnexures
  | deponentSignatureAndOath
  deriving DecidableEq, Repr

def form34Fields : List Form34Field :=
  [ .complainantAndRespondentIdentity, .protectionOrderAndExistingWarrantDetails,
    .needForFurtherWarrantForComplainantProtection,
    .existingWarrantExecutedCancelledLostOrDestroyed,
    .supportingFactsAndAnnexures, .deponentSignatureAndOath ]

theorem form34_field_inventory_count : form34Fields.length = 6 := by decide

inductive Form35Field
  | complainantAndRespondentIdentity
  | protectionOrderAndIssueDate
  | contravenedProhibitionConditionObligationOrOrder
  | dateTimeAndPlaceOfContravention
  | mannerAndExtentOfContravention
  | supportingEvidenceAndWitnesses
  | deponentSignatureAndOath
  deriving DecidableEq, Repr

def form35Fields : List Form35Field :=
  [ .complainantAndRespondentIdentity, .protectionOrderAndIssueDate,
    .contravenedProhibitionConditionObligationOrOrder, .dateTimeAndPlaceOfContravention,
    .mannerAndExtentOfContravention, .supportingEvidenceAndWitnesses,
    .deponentSignatureAndOath ]

theorem form35_field_inventory_count : form35Fields.length = 7 := by decide

inductive Form36Field
  | courtCaseAndRespondentIdentity
  | noticeToAppearDateTimeAndCourt
  | reasonForAppearanceAndOrderReference
  | failureToAppearOrRemainOffenceWarning
  | serviceAndReturnDetails
  deriving DecidableEq, Repr

def form36Fields : List Form36Field :=
  [ .courtCaseAndRespondentIdentity, .noticeToAppearDateTimeAndCourt,
    .reasonForAppearanceAndOrderReference, .failureToAppearOrRemainOffenceWarning,
    .serviceAndReturnDetails ]

theorem form36_field_inventory_count : form36Fields.length = 5 := by decide

inductive Form37Field
  | finalOrderAndCaseDetails
  | respondentIdentityAndResidenceStudyBusinessEmployment
  | relevantStationCommanderAndArea
  | nationalCommissionerNotification
  | issueDateAnd24HourNotificationDeadline
  | serviceAndReturnDetails
  deriving DecidableEq, Repr

def form37Fields : List Form37Field :=
  [ .finalOrderAndCaseDetails, .respondentIdentityAndResidenceStudyBusinessEmployment,
    .relevantStationCommanderAndArea, .nationalCommissionerNotification,
    .issueDateAnd24HourNotificationDeadline, .serviceAndReturnDetails ]

theorem form37_field_inventory_count : form37Fields.length = 6 := by decide

inductive Form38Field
  | applicantAndRespondentIdentity
  | existingProtectionOrderAndCourt
  | variationOrSetAsideElection
  | groundsAndSupportingFacts
  | requestedAmendmentsOrRelief
  | supportingAffidavitAndAnnexures
  | applicantSignatureAndOath
  deriving DecidableEq, Repr

def form38Fields : List Form38Field :=
  [ .applicantAndRespondentIdentity, .existingProtectionOrderAndCourt,
    .variationOrSetAsideElection, .groundsAndSupportingFacts,
    .requestedAmendmentsOrRelief, .supportingAffidavitAndAnnexures,
    .applicantSignatureAndOath ]

theorem form38_field_inventory_count : form38Fields.length = 7 := by decide

inductive Form39Field
  | courtCaseAndPartyIdentity
  | existingOrderAndVariationApplicationDetails
  | hearingDateTimeAndCourt
  | complainantAndRespondentNotice
  | clerkServiceAndReturnDetails
  deriving DecidableEq, Repr

def form39Fields : List Form39Field :=
  [ .courtCaseAndPartyIdentity, .existingOrderAndVariationApplicationDetails,
    .hearingDateTimeAndCourt, .complainantAndRespondentNotice,
    .clerkServiceAndReturnDetails ]

theorem form39_field_inventory_count : form39Fields.length = 5 := by decide

inductive Form40Field
  | serverAndAuthorityIdentity
  | documentServedAndCaseReference
  | intendedRecipientAndAddress
  | actualRecipientIdentityAgeAndRelationship
  | serviceMethodDateTimeAndPlace
  | electronicDestinationAndDeliveryProof
  | nonServiceReasonAndAttempts
  | serverSignatureAndDate
  deriving DecidableEq, Repr

def form40Fields : List Form40Field :=
  [ .serverAndAuthorityIdentity, .documentServedAndCaseReference,
    .intendedRecipientAndAddress, .actualRecipientIdentityAgeAndRelationship,
    .serviceMethodDateTimeAndPlace, .electronicDestinationAndDeliveryProof,
    .nonServiceReasonAndAttempts, .serverSignatureAndDate ]

theorem form40_field_inventory_count : form40Fields.length = 8 := by decide

inductive Form41Field
  | courtCaseAndPersonToBeServed
  | documentsAndPriorServiceAttempts
  | reasonOrdinaryServiceNotPossible
  | proposedAlternativeServiceMethod
  | reasonsMethodLikelyToAchieveSuccessfulService
  | supportingInformationAndEvidence
  | clerkOrApplicantSignatureAndDate
  deriving DecidableEq, Repr

def form41Fields : List Form41Field :=
  [ .courtCaseAndPersonToBeServed, .documentsAndPriorServiceAttempts,
    .reasonOrdinaryServiceNotPossible, .proposedAlternativeServiceMethod,
    .reasonsMethodLikelyToAchieveSuccessfulService,
    .supportingInformationAndEvidence, .clerkOrApplicantSignatureAndDate ]

theorem form41_field_inventory_count : form41Fields.length = 7 := by decide

inductive Form42Field
  | courtCaseAndPersonToBeServed
  | alternativeServiceApplicationAndReasons
  | courtAuthorisedAlternativeMethod
  | conditionsAndProofOfService
  | orderDateAndJudicialSignature
  deriving DecidableEq, Repr

def form42Fields : List Form42Field :=
  [ .courtCaseAndPersonToBeServed, .alternativeServiceApplicationAndReasons,
    .courtAuthorisedAlternativeMethod, .conditionsAndProofOfService,
    .orderDateAndJudicialSignature ]

theorem form42_field_inventory_count : form42Fields.length = 5 := by decide

/-- Form 6 (J480): main protection-order application, excluding its
separately classified office-use-only Form 6A attachment. -/
inductive Form6Field
  | complainantIdentity
  | representativeIdentityAndCapacity
  | respondentIdentityAndDomesticRelationship
  | domesticViolenceHistoryAndIncidentDetails
  | urgencyAndHarmIfNotImmediate
  | sharedResidenceAndWeaponsRisk
  | respondentFirearmAccessAndSubstanceUse
  | requestedProhibitions
  | sharedResidenceAndPremisesTerms
  | electronicCommunicationRestrictions
  | additionalConditions
  | peaceOfficerPropertyCollection
  | weaponSeizureRequest
  | interimRentMortgageMaintenance
  | emergencyMonetaryRelief
  | childContactConditions
  | addressConfidentialityRequest
  | otherConditions
  | personalPropertyInventoryAndLocation
  | chosenPoliceStation
  | courtAttendanceLocation
  | annexureIndexAndSignature
  | oathOrAffirmationCertificate
  deriving DecidableEq, Repr

def form6Fields : List Form6Field :=
  [ .complainantIdentity, .representativeIdentityAndCapacity,
    .respondentIdentityAndDomesticRelationship,
    .domesticViolenceHistoryAndIncidentDetails,
    .urgencyAndHarmIfNotImmediate, .sharedResidenceAndWeaponsRisk,
    .respondentFirearmAccessAndSubstanceUse, .requestedProhibitions,
    .sharedResidenceAndPremisesTerms, .electronicCommunicationRestrictions,
    .additionalConditions, .peaceOfficerPropertyCollection,
    .weaponSeizureRequest, .interimRentMortgageMaintenance,
    .emergencyMonetaryRelief, .childContactConditions,
    .addressConfidentialityRequest, .otherConditions,
    .personalPropertyInventoryAndLocation, .chosenPoliceStation,
    .courtAttendanceLocation, .annexureIndexAndSignature,
    .oathOrAffirmationCertificate ]

theorem form6_field_inventory_count : form6Fields.length = 23 := by decide

/-- Form 6A remains a separate office-use-only attachment. It is not served
on the respondent; the existing 53-entry field inventory is in Regulations. -/
def Form6AAttachmentIsSeparateOfficeUseOnly : Prop :=
  form6AFields.length = 53 ∧
    formPublicationClass "Form 6A" = some .officeUseOnlyAttachment

/-- Form 11 (J968): SAPS member report to court following a safety-monitoring
notice, including actions and observations. -/
inductive Form11Field
  | courtAndCaseReference
  | complainantAndRespondentParticulars
  | safetyMonitoringNoticeAndPeriod
  | contactAndVisitActions
  | observationsAndInformationGiven
  | outcomeAndRisk
  | memberIdentitySignatureAndDate
  deriving DecidableEq, Repr

def form11Fields : List Form11Field :=
  [ .courtAndCaseReference, .complainantAndRespondentParticulars,
    .safetyMonitoringNoticeAndPeriod, .contactAndVisitActions,
    .observationsAndInformationGiven, .outcomeAndRisk,
    .memberIdentitySignatureAndDate ]

theorem form11_field_inventory_count : form11Fields.length = 7 := by decide

/-- Form 18 (J973): provider affidavit to furnish court-directed information. -/
inductive Form18Field
  | providerAndResponsiblePersonIdentity
  | courtDirectionAndReference
  | informationParticularsFurnished
  | informationSourceAndRecords
  | providerHostingOrDisclosureStatus
  | removalOrDisablingCapabilityAssessment
  | oathOrAffirmationAndCommissionerCertificate
  deriving DecidableEq, Repr

def form18Fields : List Form18Field :=
  [ .providerAndResponsiblePersonIdentity, .courtDirectionAndReference,
    .informationParticularsFurnished, .informationSourceAndRecords,
    .providerHostingOrDisclosureStatus, .removalOrDisablingCapabilityAssessment,
    .oathOrAffirmationAndCommissionerCertificate ]

theorem form18_field_inventory_count : form18Fields.length = 7 := by decide

/-- Form 19 (J974): provider extension/cancellation application. -/
inductive Form19Field
  | providerAndDirectionIdentity
  | requestedExtensionOrCancellation
  | inabilityToProvideWithinTime
  | statutoryCancellationGround
  | supportingAffidavit
  | dateAndSignature
  deriving DecidableEq, Repr

def form19Fields : List Form19Field :=
  [ .providerAndDirectionIdentity, .requestedExtensionOrCancellation,
    .inabilityToProvideWithinTime, .statutoryCancellationGround,
    .supportingAffidavit, .dateAndSignature ]

theorem form19_field_inventory_count : form19Fields.length = 6 := by decide

/-- Forms 2 and 3 route to either a social worker or SAPS; Form 4 is a
service/list document; Form 6 is the applicant's protection-order request.
This preserves the difference between form purpose and user-facing class. -/
inductive FormPurpose
  | functionaryReportAndRiskAssessment
  | adultReportAffidavit
  | shelterAndHealthDirectory
  | protectionOrderApplication
  | safetyMonitoringCourtReport
  | providerDisclosureAffidavit
  | providerExtensionOrCancellation
  deriving DecidableEq, Repr

end DomesticViolenceAct
