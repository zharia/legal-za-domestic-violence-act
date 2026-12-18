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
  trigger : String
  action : StatutoryAction
  anchor : SectionRef

def coreRules : List NormativeRule :=
  [ ⟨.sapsMember, .must, "incident attended or reported; assist and explain rights as soon as reasonably possible", .assistAndInformComplainant, sectionRef 2⟩,
    ⟨.functionary, .must, "reasonable belief or suspicion that a child, person with disability or older person may be a complainant", .assessRisk, ⟨2, some 1, none⟩⟩,
    ⟨.functionary, .must, "sectionRef 2A reporting trigger is met", .reportSuspectedAbuse, ⟨2, some 1, none⟩⟩,
    ⟨.adultReporter, .must, "knows, believes or reasonably suspects domestic violence against a child, person with disability or older person", .reportSuspectedAbuse, ⟨2, some 2, none⟩⟩,
    ⟨.clerkOfCourt, .must, "application and required accompanying material received", .receiveAndSubmitApplication, sectionRef 4⟩,
    ⟨.court, .must, "application placed before court; consider as soon as reasonably possible", .considerAndDetermineApplication, sectionRef 5⟩,
    ⟨.court, .must, "interim-order statutory threshold is satisfied", .issueProtectionOrder, sectionRef 5⟩,
    ⟨.sheriff, .must, "service required and directed under the Act", .serveDocuments, sectionRef 13⟩,
    ⟨.clerkOfCourt, .must, "repository provision is in force and record is prescribed", .captureRepositoryRecords, ⟨6, some 1, none⟩⟩,
    ⟨.sapsMember, .must, "warrant and complainant affidavit presented and statutory harm-risk threshold met", .respondToAllegedBreach, sectionRef 8⟩,
    ⟨.court, .must, "one of the sectionRef 9 weapon-seizure grounds is established", .seizeWeapon, sectionRef 9⟩,
    ⟨.ecsp, .must, "court directs provider to furnish specified particulars", .furnishProviderParticulars, ⟨5, some 2, none⟩⟩,
    ⟨.ecsp, .must, "provider has furnished information under sectionRef 5B", .notifyRespondent, ⟨5, some 2, none⟩⟩,
    ⟨.ecsp, .must, "protection order issues and court simultaneously makes removal/access-disabling order", .removeOrDisableAccess, ⟨5, some 2, none⟩⟩,
    ⟨.directorGeneral, .must, "sectionRef 6A is commenced and statutory repository duty applies", .establishAndMaintainRepository, ⟨6, some 1, none⟩⟩,
    ⟨.ndpp, .must, "prosecution policy required under sectionRef 18", .issueProsecutionPolicy, sectionRef 18⟩,
    ⟨.nationalCommissioner, .must, "national instructions required under sectionRef 18", .issuePoliceInstructions, sectionRef 18⟩,
    ⟨.directorGeneral, .must, "directives for clerks required under sectionRef 18A", .issueClerkDirectives, ⟨18, some 1, none⟩⟩,
    ⟨.healthDepartment, .must, "section 18B joint departmental directives; prescribed consultations completed", .issueDepartmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨.socialDevelopmentDepartment, .must, "section 18B joint departmental directives; prescribed consultations completed", .issueDepartmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨.basicEducationDepartment, .must, "section 18B joint departmental directives; prescribed consultations completed", .issueDepartmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨.higherEducationDepartment, .must, "section 18B joint departmental directives; prescribed consultations completed", .issueDepartmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨.communicationsDepartment, .must, "section 18B joint departmental directives; prescribed consultations completed", .issueDepartmentalDirectives, ⟨18, some 2, none⟩⟩,
    ⟨.minister, .may, "regulations considered necessary or expedient under sectionRef 19", .makeRegulations, sectionRef 19⟩,
    ⟨.civilianSecretariat, .must, "statutory reporting and oversight trigger arises", .reportToParliament, sectionRef 18⟩ ]

/-- Section number to legal subject map; sectionRef 6A remains separately flagged. -/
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

def domainForInsertedLabel : String → Option StatutoryDomain
  | "2A" => some .functionaryDuties
  | "2B" => some .publicReporting
  | "3A" => some .dwellingEvidenceEntry
  | "4A" => some .safetyMonitoring
  | "5A" => some .witnesses
  | "5B" => some .electronicProviderEvidence
  | "5C" => some .existingOrders
  | "6A" => some .integratedRepository
  | "18A" => some .clerkDirectives
  | "18B" => some .departmentalDirectives
  | "19A" => some .parliamentaryTimelines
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


/-- The executive office responsible for administration of the Act is
versioned separately from statutory offices expressly named by the Act. -/
inductive DomesticViolenceActMinister
  | justiceAndCorrectionalServices
  | justiceAndConstitutionalDevelopment
  deriving DecidableEq, Repr

/-- Proclamation 199 of 2024 transferred administration and statutory
ministerial powers/functions. These are responsibility intervals, not
amendments to the Act's substantive provisions. Dates are ISO calendar labels
whose provenance is the cited Gazette record. -/
structure MinisterialResponsibilityInterval where
  minister : DomesticViolenceActMinister
  effectiveFrom : Option String
  effectiveUntil : Option String
  source : String
  deriving DecidableEq, Repr

def ministerialResponsibilityHistory : List MinisterialResponsibilityInterval :=
  [ ⟨.justiceAndCorrectionalServices, none, some "2024-06-18",
      "Domestic Violence Act 116 of 1998; Proclamation 199 of 2024 transfer baseline"⟩,
    ⟨.justiceAndConstitutionalDevelopment, some "2024-06-19", none,
      "Proclamation 199 of 2024, GG 51368, 11 October 2024; transfer effective from assumption of office on 19 June 2024"⟩ ]

theorem ministerial_responsibility_history_has_two_intervals :
    ministerialResponsibilityHistory.length = 2 := by decide

theorem post_2024_responsible_minister_is_justice_constitutional_development :
    ministerialResponsibilityHistory[1]?.map
      MinisterialResponsibilityInterval.minister =
        some .justiceAndConstitutionalDevelopment := by decide


/-- Typed civil-calendar date for effective-dated portfolio responsibility. -/
structure ResponsibilityDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

/-- Lexicographic Gregorian date encoding; comparisons are only used for
known valid dates in the official transfer record. -/
def ResponsibilityDate.code (d : ResponsibilityDate) : Nat :=
  d.year * 10000 + d.month * 100 + d.day

def ministerialTransferEffectiveDate : ResponsibilityDate :=
  ⟨2024, 6, 19⟩

/-- The portfolio transfer took effect when the President assumed office,
not on the later Gazette publication date. -/
def ministerResponsibleOn (date : ResponsibilityDate) :
    DomesticViolenceActMinister :=
  if date.code < ministerialTransferEffectiveDate.code then
    .justiceAndCorrectionalServices
  else
    .justiceAndConstitutionalDevelopment

theorem minister_before_transfer_retains_prior_portfolio :
    ministerResponsibleOn ⟨2024,6,18⟩ =
      .justiceAndCorrectionalServices := by
  decide

theorem minister_on_transfer_date_has_new_portfolio :
    ministerResponsibleOn ministerialTransferEffectiveDate =
      .justiceAndConstitutionalDevelopment := by
  decide

theorem minister_after_transfer_has_new_portfolio :
    ministerResponsibleOn ⟨2026,12,19⟩ =
      .justiceAndConstitutionalDevelopment := by
  decide

end DomesticViolenceAct
