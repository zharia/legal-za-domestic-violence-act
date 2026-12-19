import DomesticViolence.FormSchemas

namespace DomesticViolenceAct

/-!
# Current Form 6 (R.5966, 7 March 2025) — detailed field structure

This schema is transcribed from R.5966, GG 52228, printed pages 25–31.
It distinguishes the applicant-facing Form 6 from Form 6A. The form's
options are requests to the court; their presence does not itself grant
relief or establish facts.
-/

inductive Form6CurrentSection
  | complainant
  | applicantOnBehalf
  | respondent
  | actsOfDomesticViolence
  | urgency
  | requestedProtectionTerms
  | additionalConditions
  | personalProperty
  | breachPoliceStation
  | hearingCourt
  | annexureIndex
  | oathAndCommissionerCertificate
  deriving DecidableEq, Repr

def form6CurrentSections : List Form6CurrentSection :=
  [ .complainant, .applicantOnBehalf, .respondent,
    .actsOfDomesticViolence, .urgency, .requestedProtectionTerms,
    .additionalConditions, .personalProperty, .breachPoliceStation,
    .hearingCourt, .annexureIndex, .oathAndCommissionerCertificate ]

inductive Form6CurrentField
  | complainantSurname
  | complainantFullNames
  | applicantSurname
  | applicantFullNames
  | applicantCapacityOrRelationship
  | applicantFunctionaryOrRelationshipCategory
  | respondentRelationshipOptions
  | respondentSurname
  | respondentFullNamesOrKnownName
  | respondentIdentityBirthDateOrEstimatedAge
  | respondentHomeAddress
  | respondentHomeWorkOrOtherTelephone
  | respondentCellNumber
  | respondentEmail
  | respondentSocialMediaPlatforms
  | respondentSocialMediaHandles
  | respondentWorkSchoolOrStudyAddress
  | respondentOccupation
  | abuseHistoryDatesTimesPlacesTypesWeaponsInjuriesTreatment
  | recentIncidentDetailsGroup
  | incidentDate
  | incidentPlace
  | incidentNarrative
  | incidentInjuriesAndCause
  | incidentMedicalPsychologicalOrOtherTreatment
  | incidentHarmOrDamage
  | otherIncidentInformationForCourt
  | urgencyReasonsAndRiskOfDelay
  | otherReasonsForProtectionOrderToday
  | complainantAndRespondentStillShareResidence
  | weaponsInSharedHouse
  | respondentWorkRelatedFirearmAccess
  | fearForLifeOrSafetyOfComplainantChildrenOrOthers
  | respondentDrugUseAndTreatmentReferral
  | requestedProhibitionsAndDomesticViolenceCategories
  | prohibitionOnGettingAnotherPersonToCommitAbuse
  | exclusionFromSharedResidence
  | exclusionFromSpecifiedPartOfSharedResidence
  | exclusionFromComplainantResidence
  | exclusionFromWorkplaceOrPlaceOfStudy
  | prohibitionOnPreventingComplainantOrChildAccess
  | restrictionOnElectronicCommunicationDisclosure
  | otherRequestedProhibition
  | peaceOfficerPropertyCollectionAssistance
  | requestedWeaponSeizure
  | interimRentOrMortgage
  | interimMaintenance
  | interimEmergencyMonetaryRelief
  | refusalOfRespondentContactWithChild
  | permittedRespondentContactWithChild
  | nonDisclosureOfComplainantAddress
  | otherAdditionalConditions
  | personalPropertyDescriptionGroundsAndLocation
  | policeStationForReportingBreach
  | courtComplainantCanAttend
  | annexureIndexAtoE
  | complainantOrApplicantSignature
  | signatureDate
  | oathKnowledgeAndUnderstandingQuestion
  | oathObjectionQuestion
  | oathConscienceQuestion
  | deponentAcknowledgementOfOathOrAffirmation
  | placeAndDateOfOathOrAffirmation
  | commissionerSignature
  | commissionerFullNames
  | commissionerDesignation
  | commissionerAreaOfAppointment
  | commissionerWorkAddress
  | deleteInapplicableOathOptions
  deriving DecidableEq, Repr

def form6CurrentFieldInventory : List Form6CurrentField :=
  [ .complainantSurname, .complainantFullNames,
    .applicantSurname, .applicantFullNames,
    .applicantCapacityOrRelationship,
    .applicantFunctionaryOrRelationshipCategory,
    .respondentRelationshipOptions, .respondentSurname,
    .respondentFullNamesOrKnownName,
    .respondentIdentityBirthDateOrEstimatedAge, .respondentHomeAddress,
    .respondentHomeWorkOrOtherTelephone, .respondentCellNumber,
    .respondentEmail, .respondentSocialMediaPlatforms,
    .respondentSocialMediaHandles, .respondentWorkSchoolOrStudyAddress,
    .respondentOccupation,
    .abuseHistoryDatesTimesPlacesTypesWeaponsInjuriesTreatment,
    .recentIncidentDetailsGroup, .incidentDate, .incidentPlace,
    .incidentNarrative, .incidentInjuriesAndCause,
    .incidentMedicalPsychologicalOrOtherTreatment, .incidentHarmOrDamage,
    .otherIncidentInformationForCourt, .urgencyReasonsAndRiskOfDelay,
    .otherReasonsForProtectionOrderToday,
    .complainantAndRespondentStillShareResidence, .weaponsInSharedHouse,
    .respondentWorkRelatedFirearmAccess,
    .fearForLifeOrSafetyOfComplainantChildrenOrOthers,
    .respondentDrugUseAndTreatmentReferral,
    .requestedProhibitionsAndDomesticViolenceCategories,
    .prohibitionOnGettingAnotherPersonToCommitAbuse,
    .exclusionFromSharedResidence,
    .exclusionFromSpecifiedPartOfSharedResidence,
    .exclusionFromComplainantResidence,
    .exclusionFromWorkplaceOrPlaceOfStudy,
    .prohibitionOnPreventingComplainantOrChildAccess,
    .restrictionOnElectronicCommunicationDisclosure,
    .otherRequestedProhibition, .peaceOfficerPropertyCollectionAssistance,
    .requestedWeaponSeizure, .interimRentOrMortgage, .interimMaintenance,
    .interimEmergencyMonetaryRelief, .refusalOfRespondentContactWithChild,
    .permittedRespondentContactWithChild, .nonDisclosureOfComplainantAddress,
    .otherAdditionalConditions, .personalPropertyDescriptionGroundsAndLocation,
    .policeStationForReportingBreach, .courtComplainantCanAttend,
    .annexureIndexAtoE, .complainantOrApplicantSignature, .signatureDate,
    .oathKnowledgeAndUnderstandingQuestion, .oathObjectionQuestion,
    .oathConscienceQuestion, .deponentAcknowledgementOfOathOrAffirmation,
    .placeAndDateOfOathOrAffirmation, .commissionerSignature,
    .commissionerFullNames, .commissionerDesignation,
    .commissionerAreaOfAppointment, .commissionerWorkAddress,
    .deleteInapplicableOathOptions ]

/-- These field groups have repeatable content in the prescribed layout:
incident narratives may be supplied for multiple incidents, and the personal
property table has multiple rows. -/
def form6RepeatedFieldGroups : List Form6CurrentField :=
  [ .recentIncidentDetailsGroup, .personalPropertyDescriptionGroundsAndLocation ]

/-- Annexure index is a fixed A–E set; it is not conflated with unlimited
repeatability of the incident and property groups. -/
def form6AnnexureLabels : List Char := ['A','B','C','D','E']

theorem form6_current_section_count : form6CurrentSections.length = 12 := by decide

theorem form6_current_field_inventory_exceeds_sixty :
    form6CurrentFieldInventory.length > 60 := by decide

theorem form6_repeated_groups_are_distinct :
    form6RepeatedFieldGroups.length = 2 ∧
    form6RepeatedFieldGroups[0]? ≠ form6RepeatedFieldGroups[1]? := by decide

theorem form6_annexure_index_has_five_slots :
    form6AnnexureLabels.length = 5 := by decide

theorem form6_current_schema_is_distinct_from_form6a :
    form6Fields.length = 23 ∧ form6AFields.length = 53 := by decide


/-- Gazette section locator for each detailed Form 6 field group (R.5966,
printed pages 25–31). This is a source locator, not a validation rule. -/
def Form6CurrentField.section : Form6CurrentField → Form6CurrentSection
  | .complainantSurname => .complainant
  | .complainantFullNames => .complainant
  | .applicantSurname => .applicantOnBehalf
  | .applicantFullNames => .applicantOnBehalf
  | .applicantCapacityOrRelationship => .applicantOnBehalf
  | .applicantFunctionaryOrRelationshipCategory => .applicantOnBehalf
  | .respondentRelationshipOptions => .respondent
  | .respondentSurname => .respondent
  | .respondentFullNamesOrKnownName => .respondent
  | .respondentIdentityBirthDateOrEstimatedAge => .respondent
  | .respondentHomeAddress => .respondent
  | .respondentHomeWorkOrOtherTelephone => .respondent
  | .respondentCellNumber => .respondent
  | .respondentEmail => .respondent
  | .respondentSocialMediaPlatforms => .respondent
  | .respondentSocialMediaHandles => .respondent
  | .respondentWorkSchoolOrStudyAddress => .respondent
  | .respondentOccupation => .respondent
  | .abuseHistoryDatesTimesPlacesTypesWeaponsInjuriesTreatment => .actsOfDomesticViolence
  | .recentIncidentDetailsGroup => .actsOfDomesticViolence
  | .incidentDate => .actsOfDomesticViolence
  | .incidentPlace => .actsOfDomesticViolence
  | .incidentNarrative => .actsOfDomesticViolence
  | .incidentInjuriesAndCause => .actsOfDomesticViolence
  | .incidentMedicalPsychologicalOrOtherTreatment => .actsOfDomesticViolence
  | .incidentHarmOrDamage => .actsOfDomesticViolence
  | .otherIncidentInformationForCourt => .actsOfDomesticViolence
  | .urgencyReasonsAndRiskOfDelay => .urgency
  | .otherReasonsForProtectionOrderToday => .urgency
  | .complainantAndRespondentStillShareResidence => .urgency
  | .weaponsInSharedHouse => .urgency
  | .respondentWorkRelatedFirearmAccess => .urgency
  | .fearForLifeOrSafetyOfComplainantChildrenOrOthers => .urgency
  | .respondentDrugUseAndTreatmentReferral => .urgency
  | .requestedProhibitionsAndDomesticViolenceCategories => .requestedProtectionTerms
  | .prohibitionOnGettingAnotherPersonToCommitAbuse => .requestedProtectionTerms
  | .exclusionFromSharedResidence => .requestedProtectionTerms
  | .exclusionFromSpecifiedPartOfSharedResidence => .requestedProtectionTerms
  | .exclusionFromComplainantResidence => .requestedProtectionTerms
  | .exclusionFromWorkplaceOrPlaceOfStudy => .requestedProtectionTerms
  | .prohibitionOnPreventingComplainantOrChildAccess => .requestedProtectionTerms
  | .restrictionOnElectronicCommunicationDisclosure => .requestedProtectionTerms
  | .otherRequestedProhibition => .requestedProtectionTerms
  | .peaceOfficerPropertyCollectionAssistance => .additionalConditions
  | .requestedWeaponSeizure => .additionalConditions
  | .interimRentOrMortgage => .additionalConditions
  | .interimMaintenance => .additionalConditions
  | .interimEmergencyMonetaryRelief => .additionalConditions
  | .refusalOfRespondentContactWithChild => .additionalConditions
  | .permittedRespondentContactWithChild => .additionalConditions
  | .nonDisclosureOfComplainantAddress => .additionalConditions
  | .otherAdditionalConditions => .additionalConditions
  | .personalPropertyDescriptionGroundsAndLocation => .personalProperty
  | .policeStationForReportingBreach => .breachPoliceStation
  | .courtComplainantCanAttend => .hearingCourt
  | .annexureIndexAtoE => .annexureIndex
  | .complainantOrApplicantSignature => .annexureIndex
  | .signatureDate => .annexureIndex
  | .oathKnowledgeAndUnderstandingQuestion => .oathAndCommissionerCertificate
  | .oathObjectionQuestion => .oathAndCommissionerCertificate
  | .oathConscienceQuestion => .oathAndCommissionerCertificate
  | .deponentAcknowledgementOfOathOrAffirmation => .oathAndCommissionerCertificate
  | .placeAndDateOfOathOrAffirmation => .oathAndCommissionerCertificate
  | .commissionerSignature => .oathAndCommissionerCertificate
  | .commissionerFullNames => .oathAndCommissionerCertificate
  | .commissionerDesignation => .oathAndCommissionerCertificate
  | .commissionerAreaOfAppointment => .oathAndCommissionerCertificate
  | .commissionerWorkAddress => .oathAndCommissionerCertificate
  | .deleteInapplicableOathOptions => .oathAndCommissionerCertificate

/-- Printed Gazette page(s) containing each field group. Repeated layouts
spanning a page break are represented by both pages. -/
def Form6CurrentField.printedPages : Form6CurrentField → List Nat
  | .complainantSurname => [25]
  | .complainantFullNames => [25]
  | .applicantSurname => [25]
  | .applicantFullNames => [25]
  | .applicantCapacityOrRelationship => [25]
  | .applicantFunctionaryOrRelationshipCategory => [25]
  | .respondentRelationshipOptions => [25]
  | .respondentSurname => [26]
  | .respondentFullNamesOrKnownName => [26]
  | .respondentIdentityBirthDateOrEstimatedAge => [26]
  | .respondentHomeAddress => [26]
  | .respondentHomeWorkOrOtherTelephone => [26]
  | .respondentCellNumber => [26]
  | .respondentEmail => [26]
  | .respondentSocialMediaPlatforms => [26]
  | .respondentSocialMediaHandles => [26]
  | .respondentWorkSchoolOrStudyAddress => [26]
  | .respondentOccupation => [26]
  | .abuseHistoryDatesTimesPlacesTypesWeaponsInjuriesTreatment => [26, 27]
  | .recentIncidentDetailsGroup => [27, 28]
  | .incidentDate => [27, 28]
  | .incidentPlace => [27, 28]
  | .incidentNarrative => [27, 28]
  | .incidentInjuriesAndCause => [27, 28]
  | .incidentMedicalPsychologicalOrOtherTreatment => [27, 28]
  | .incidentHarmOrDamage => [27, 28]
  | .otherIncidentInformationForCourt => [28]
  | .urgencyReasonsAndRiskOfDelay => [28]
  | .otherReasonsForProtectionOrderToday => [28]
  | .complainantAndRespondentStillShareResidence => [28]
  | .weaponsInSharedHouse => [28]
  | .respondentWorkRelatedFirearmAccess => [29]
  | .fearForLifeOrSafetyOfComplainantChildrenOrOthers => [29]
  | .respondentDrugUseAndTreatmentReferral => [29]
  | .requestedProhibitionsAndDomesticViolenceCategories => [29]
  | .prohibitionOnGettingAnotherPersonToCommitAbuse => [29]
  | .exclusionFromSharedResidence => [29]
  | .exclusionFromSpecifiedPartOfSharedResidence => [29]
  | .exclusionFromComplainantResidence => [29]
  | .exclusionFromWorkplaceOrPlaceOfStudy => [29]
  | .prohibitionOnPreventingComplainantOrChildAccess => [29]
  | .restrictionOnElectronicCommunicationDisclosure => [29]
  | .otherRequestedProhibition => [29]
  | .peaceOfficerPropertyCollectionAssistance => [30]
  | .requestedWeaponSeizure => [30]
  | .interimRentOrMortgage => [30]
  | .interimMaintenance => [30]
  | .interimEmergencyMonetaryRelief => [30]
  | .refusalOfRespondentContactWithChild => [30]
  | .permittedRespondentContactWithChild => [30]
  | .nonDisclosureOfComplainantAddress => [30]
  | .otherAdditionalConditions => [30]
  | .personalPropertyDescriptionGroundsAndLocation => [30]
  | .policeStationForReportingBreach => [30]
  | .courtComplainantCanAttend => [31]
  | .annexureIndexAtoE => [31]
  | .complainantOrApplicantSignature => [31]
  | .signatureDate => [31]
  | .oathKnowledgeAndUnderstandingQuestion => [31]
  | .oathObjectionQuestion => [31]
  | .oathConscienceQuestion => [31]
  | .deponentAcknowledgementOfOathOrAffirmation => [31]
  | .placeAndDateOfOathOrAffirmation => [31]
  | .commissionerSignature => [31]
  | .commissionerFullNames => [31]
  | .commissionerDesignation => [31]
  | .commissionerAreaOfAppointment => [31]
  | .commissionerWorkAddress => [31]
  | .deleteInapplicableOathOptions => [31]

/-- Fields belonging to the representative block expressly headed "if
applicable". This does not decide whether statutory representative-application
conditions are met. -/
def form6RepresentativeConditionalFields : List Form6CurrentField :=
  [ .applicantSurname, .applicantFullNames, .applicantCapacityOrRelationship,
    .applicantFunctionaryOrRelationshipCategory ]

/-- Respondent particulars are expressly qualified by availability in Form 6. -/
def form6RespondentAvailabilityQualifiedFields : List Form6CurrentField :=
  [ .respondentSurname, .respondentFullNamesOrKnownName,
    .respondentIdentityBirthDateOrEstimatedAge, .respondentHomeAddress,
    .respondentHomeWorkOrOtherTelephone, .respondentCellNumber,
    .respondentEmail, .respondentSocialMediaPlatforms,
    .respondentSocialMediaHandles, .respondentWorkSchoolOrStudyAddress,
    .respondentOccupation ]

/-- Requested prohibitions and additional conditions are applicant selections,
not findings or orders. -/
def form6RequestedReliefFields : List Form6CurrentField :=
  [ .requestedProhibitionsAndDomesticViolenceCategories, .prohibitionOnGettingAnotherPersonToCommitAbuse, .exclusionFromSharedResidence, .exclusionFromSpecifiedPartOfSharedResidence, .exclusionFromComplainantResidence, .exclusionFromWorkplaceOrPlaceOfStudy, .prohibitionOnPreventingComplainantOrChildAccess, .restrictionOnElectronicCommunicationDisclosure, .otherRequestedProhibition, .peaceOfficerPropertyCollectionAssistance, .requestedWeaponSeizure, .interimRentOrMortgage, .interimMaintenance, .interimEmergencyMonetaryRelief, .refusalOfRespondentContactWithChild, .permittedRespondentContactWithChild, .nonDisclosureOfComplainantAddress, .otherAdditionalConditions ]

theorem form6_every_field_has_a_source_page :
    form6CurrentFieldInventory.all
      (fun f => f.printedPages ≠ [] ∧
        f.printedPages.all (fun p => 25 ≤ p ∧ p ≤ 31)) := by decide

theorem form6_every_field_has_a_section_locator :
    form6CurrentFieldInventory.all
      (fun f => form6CurrentSections.contains f.section) := by decide

theorem form6_representative_fields_are_conditional :
    form6RepresentativeConditionalFields.length = 4 ∧
    form6RepresentativeConditionalFields.all
      (fun f => f.section = .applicantOnBehalf) := by decide

theorem form6_respondent_particulars_availability_qualified :
    form6RespondentAvailabilityQualifiedFields.length = 11 ∧
    form6RespondentAvailabilityQualifiedFields.all
      (fun f => f.section = .respondent) := by decide

theorem form6_requested_relief_not_findings :
    form6RequestedReliefFields.length = 18 ∧
    form6RequestedReliefFields.all
      (fun f => f.section = .requestedProtectionTerms ∨
        f.section = .additionalConditions) := by decide



/-- Explicit qualifiers used by the prescribed Form 6 text. A field with
.noExpressQualifier is not thereby declared legally mandatory or optional;
the form alone does not settle that question. -/
inductive Form6FieldCompletionQualifier
  | noExpressQualifier
  | ifApplicable
  | ifKnownOrAvailable
  | urgencyContext
  | applicantSelectionWhereNecessary
  | fixedAnnexureIndex
  | repeatableContent
  | deleteInapplicableOptions
  deriving DecidableEq, Repr

def Form6CurrentField.completionQualifier :
    Form6CurrentField → Form6FieldCompletionQualifier
  | .applicantSurname | .applicantFullNames |
    .applicantCapacityOrRelationship |
    .applicantFunctionaryOrRelationshipCategory => .ifApplicable
  | .respondentSurname | .respondentFullNamesOrKnownName |
    .respondentIdentityBirthDateOrEstimatedAge | .respondentHomeAddress |
    .respondentHomeWorkOrOtherTelephone | .respondentCellNumber |
    .respondentEmail | .respondentSocialMediaPlatforms |
    .respondentSocialMediaHandles | .respondentWorkSchoolOrStudyAddress |
    .respondentOccupation => .ifKnownOrAvailable
  | .urgencyReasonsAndRiskOfDelay |
    .otherReasonsForProtectionOrderToday => .urgencyContext
  | .requestedProhibitionsAndDomesticViolenceCategories |
    .prohibitionOnGettingAnotherPersonToCommitAbuse |
    .exclusionFromSharedResidence |
    .exclusionFromSpecifiedPartOfSharedResidence |
    .exclusionFromComplainantResidence |
    .exclusionFromWorkplaceOrPlaceOfStudy |
    .prohibitionOnPreventingComplainantOrChildAccess |
    .restrictionOnElectronicCommunicationDisclosure |
    .otherRequestedProhibition |
    .peaceOfficerPropertyCollectionAssistance |
    .requestedWeaponSeizure | .interimRentOrMortgage |
    .interimMaintenance | .interimEmergencyMonetaryRelief |
    .refusalOfRespondentContactWithChild |
    .permittedRespondentContactWithChild |
    .nonDisclosureOfComplainantAddress |
    .otherAdditionalConditions => .applicantSelectionWhereNecessary
  | .annexureIndexAtoE => .fixedAnnexureIndex
  | .recentIncidentDetailsGroup |
    .personalPropertyDescriptionGroundsAndLocation => .repeatableContent
  | .deleteInapplicableOathOptions => .deleteInapplicableOptions
  | _ => .noExpressQualifier

def form6UrgencyContextFields : List Form6CurrentField :=
  [ .urgencyReasonsAndRiskOfDelay, .otherReasonsForProtectionOrderToday ]

theorem form6_representative_qualifier_is_explicit :
    form6RepresentativeConditionalFields.all
      (fun f => f.completionQualifier = .ifApplicable) := by decide

theorem form6_respondent_qualifier_is_explicit :
    form6RespondentAvailabilityQualifiedFields.all
      (fun f => f.completionQualifier = .ifKnownOrAvailable) := by decide

theorem form6_urgency_is_context_not_general_requiredness :
    form6UrgencyContextFields.length = 2 ∧
    form6UrgencyContextFields.all
      (fun f => f.completionQualifier = .urgencyContext) := by decide

theorem form6_requested_relief_is_applicant_selection :
    form6RequestedReliefFields.all
      (fun f => f.completionQualifier = .applicantSelectionWhereNecessary) := by decide

theorem form6_annexure_and_repeatability_qualifiers :
    Form6CurrentField.annexureIndexAtoE.completionQualifier =
      .fixedAnnexureIndex ∧
    Form6CurrentField.recentIncidentDetailsGroup.completionQualifier =
      .repeatableContent ∧
    Form6CurrentField.personalPropertyDescriptionGroundsAndLocation.completionQualifier =
      .repeatableContent := by decide

end DomesticViolenceAct
