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
