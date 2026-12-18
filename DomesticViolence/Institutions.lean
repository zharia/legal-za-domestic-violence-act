import DomesticViolence.Procedure

namespace DomesticViolenceAct

inductive InstitutionalActor
  | court
  | magistrate
  | clerkOfCourt
  | sheriff
  | peaceOfficer
  | sapsMember
  | functionary
  | adultReporter
  | ecsp
  | directorGeneral
  | administrator
  | minister
  | ndpp
  | nationalCommissioner
  | civilianSecretariat
  | healthDepartment
  | socialDevelopmentDepartment
  | basicEducationDepartment
  | higherEducationDepartment
  | communicationsDepartment
  | informationRegulator
  | parliament
  | legalAidSouthAfrica
  deriving DecidableEq, Repr

inductive StatutoryAction
  | assistAndInformComplainant
  | assessRisk
  | reportSuspectedAbuse
  | receiveAndSubmitApplication
  | considerAndDetermineApplication
  | issueProtectionOrder
  | serveDocuments
  | captureRepositoryRecords
  | conductSafetyMonitoring
  | arrestWithoutWarrant
  | respondToAllegedBreach
  | seizeWeapon
  | furnishProviderParticulars
  | notifyRespondent
  | removeOrDisableAccess
  | issueProsecutionPolicy
  | issuePoliceInstructions
  | issueClerkDirectives
  | issueDepartmentalDirectives
  | establishAndMaintainRepository
  | makeRegulations
  | reportToParliament
  deriving DecidableEq, Repr

/-- A rule records actor, modality, trigger, action and its statutory anchor. -/
structure NormativeRule where
  actor : InstitutionalActor
  modality : Modality
  trigger : Prop
  action : StatutoryAction
  anchor : SectionRef

def coreRules : List NormativeRule :=
  [ ⟨.sapsMember, .must, True, .assistAndInformComplainant, section 2⟩,
    ⟨.functionary, .must, True, .assessRisk, section 2⟩,
    ⟨.functionary, .must, True, .reportSuspectedAbuse, section 2⟩,
    ⟨.adultReporter, .must, True, .reportSuspectedAbuse, section 2⟩,
    ⟨.clerkOfCourt, .must, True, .receiveAndSubmitApplication, section 4⟩,
    ⟨.court, .must, True, .considerAndDetermineApplication, section 5⟩,
    ⟨.court, .must, True, .issueProtectionOrder, section 5⟩,
    ⟨.sheriff, .must, True, .serveDocuments, section 13⟩,
    ⟨.clerkOfCourt, .must, True, .captureRepositoryRecords, section 6A⟩,
    ⟨.sapsMember, .must, True, .respondToAllegedBreach, section 8⟩,
    ⟨.court, .must, True, .seizeWeapon, section 9⟩,
    ⟨.ecsp, .must, True, .furnishProviderParticulars, section 5⟩,
    ⟨.ecsp, .must, True, .notifyRespondent, section 5⟩,
    ⟨.ecsp, .must, True, .removeOrDisableAccess, section 5⟩,
    ⟨.directorGeneral, .must, True, .establishAndMaintainRepository, section 6A⟩,
    ⟨.ndpp, .must, True, .issueProsecutionPolicy, section 18⟩,
    ⟨.nationalCommissioner, .must, True, .issuePoliceInstructions, section 18⟩,
    ⟨.directorGeneral, .must, True, .issueClerkDirectives, section 18A⟩,
    ⟨.healthDepartment, .must, True, .issueDepartmentalDirectives, section 18B⟩,
    ⟨.minister, .may, True, .makeRegulations, section 19⟩,
    ⟨.civilianSecretariat, .must, True, .reportToParliament, section 18⟩ ]

/-- Section number to legal subject map; section 6A remains separately flagged. -/
inductive StatutoryDomain
  | definitions
  | assistance
  | functionaryDuties
  | publicReporting
  | warrantlessArrest
  | dwellingEvidenceEntry
  | protectionApplication
  | safetyMonitoring
  | interimOrder
  | witnesses
  | electronicProviderEvidence
  | existingOrders
  | finalOrder
  | integratedRepository
  | orderTerms
  | warrantAndBreach
  | weapons
  | variationAndSetAside
  | attendanceAndPublication
  | jurisdiction
  | service
  | representation
  | costs
  | appealAndReview
  | offences
  | prosecutionAndPolice
  | clerkDirectives
  | departmentalDirectives
  | regulations
  | parliamentaryTimelines
  | consequentialAmendments
  | repealAndSavings
  | shortTitleAndCommencement
  | scheduleAmendments
  deriving DecidableEq, Repr

def domainForSection : Nat → Option StatutoryDomain
  | 1 => some .definitions
  | 2 => some .assistance
  | 3 => some .warrantlessArrest
  | 4 => some .protectionApplication
  | 5 => some .interimOrder
  | 6 => some .finalOrder
  | 7 => some .orderTerms
  | 8 => some .warrantAndBreach
  | 9 => some .weapons
  | 10 => some .variationAndSetAside
  | 11 => some .attendanceAndPublication
  | 12 => some .jurisdiction
  | 13 => some .service
  | 14 => some .representation
  | 15 => some .costs
  | 16 => some .appealAndReview
  | 17 => some .offences
  | 18 => some .prosecutionAndPolice
  | 19 => some .regulations
  | 20 => some .consequentialAmendments
  | 21 => some .repealAndSavings
  | 22 => some .shortTitleAndCommencement
  | _ => none

def domainForInsertedSection : Nat → Option StatutoryDomain
  | 2 => some .functionaryDuties
  | 3 => some .publicReporting
  | 4 => some .dwellingEvidenceEntry
  | 5 => some .safetyMonitoring
  | 6 => some .witnesses
  | 7 => some .electronicProviderEvidence
  | 8 => some .existingOrders
  | 9 => some .integratedRepository
  | 10 => some .parliamentaryTimelines
  | 11 => some .clerkDirectives
  | 12 => some .departmentalDirectives
  | _ => none

/-- Main and inserted sections are keyed separately because decimal labels overlap. -/
structure SectionCoverage where
  statutoryLabel : String
  domain : StatutoryDomain
  anchor : SectionRef

def insertedSectionCoverage : List SectionCoverage :=
  [ ⟨"2A", .functionaryDuties, ⟨2, some 1, none⟩⟩,
    ⟨"2B", .publicReporting, ⟨2, some 2, none⟩⟩,
    ⟨"3A", .dwellingEvidenceEntry, ⟨3, some 1, none⟩⟩,
    ⟨"4A", .safetyMonitoring, ⟨4, some 1, none⟩⟩,
    ⟨"5A", .witnesses, ⟨5, some 1, none⟩⟩,
    ⟨"5B", .electronicProviderEvidence, ⟨5, some 2, none⟩⟩,
    ⟨"5C", .existingOrders, ⟨5, some 3, none⟩⟩,
    ⟨"6A", .integratedRepository, ⟨6, some 1, none⟩⟩,
    ⟨"18A", .clerkDirectives, ⟨18, some 1, none⟩⟩,
    ⟨"18B", .departmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨"19A", .parliamentaryTimelines, ⟨19, some 1, none⟩⟩ ]

theorem inserted_section_coverage_count :
    insertedSectionCoverage.length = 11 := by decide

theorem section_6A_has_dedicated_domain :
    domainForSection 6 = some .finalOrder ∧
    insertedSectionCoverage.any (fun c => c.statutoryLabel == "6A") = true := by
  decide

theorem rule_inventory_nonempty : coreRules.length > 0 := by decide

end DomesticViolenceAct
