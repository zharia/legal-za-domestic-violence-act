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

end DomesticViolenceAct
