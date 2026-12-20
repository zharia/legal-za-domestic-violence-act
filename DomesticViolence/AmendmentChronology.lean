import DomesticViolence.WholeAct

namespace DomesticViolenceAct

/-!
# Primary Act enactment and amendment chronology

This is a source-anchored chronology of enactments that amended Act 116 of
1998. It distinguishes assent, Gazette publication and commencement. Where
the available official consolidation supplies only a commencement date or
general commencement rule, the record says so rather than manufacturing a
more precise effective interval.
-/

structure LegalDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

inductive CommencementMode
  | fixedDate
  | onPublication
  | splitCommencement
  | proclamationOutstanding
  deriving DecidableEq, Repr

inductive DVAAmendmentTarget
  | originalCommencement
  | section5_1A
  | section1CourtDefinition
  | section18_4DisciplinaryReferral
  | section18_5_cdParliamentaryReporting
  | provisionLevel2021AmendmentTargets
  | section19A
  | section6A
  | section17_1_d
  deriving DecidableEq, Repr


/-- Exact principal-Act provisions amended or inserted by sections 2–26 of
the Domestic Violence Amendment Act 14 of 2021. The Act's section 1 is its
arrangement-of-sections clause and is not a separate principal-Act target. -/
inductive DVA2021AffectedProvision
  | section1Definitions
  | section2Duties
  | section2AFunctionaryDuties
  | section2BMandatoryReporting
  | section3ArrestAndAssistance
  | section3AEntryForEvidence
  | section4ProtectionOrderApplication
  | section4ASafetyMonitoringNotice
  | section5InterimProtectionOrder
  | section5AWitnessSubpoenas
  | section5BECSPInformationAndRemoval
  | section5CExistingAndReciprocalOrders
  | section6FinalProtectionOrder
  | section6AIntegratedRepository
  | section7ProhibitionsAndConditions
  | section8WarrantOfArrest
  | section9Weapons
  | section10VariationAndSetAside
  | section11PublicationAndConfidentiality
  | section12Jurisdiction
  | section13Service
  | section15Costs
  | section16AppealReview
  | section20ScheduleAmendments
  | section17Offences
  | section18Reporting
  | section18ADirectivesForClerks
  | section18BDepartmentalDirectives
  | section19RegulationsAndPrescribedMatters
  | section19AParliamentarySubmissionAndFailureReports
  deriving DecidableEq, Repr

structure DVA2021AmendmentMapEntry where
  amendmentActSection : Nat
  principalActTargets : List DVA2021AffectedProvision
  deriving DecidableEq, Repr

def dva2021AmendmentMap : List DVA2021AmendmentMapEntry :=
  [ ⟨2,[.section1Definitions]⟩
  , ⟨3,[.section2Duties]⟩
  , ⟨4,[.section2AFunctionaryDuties,.section2BMandatoryReporting]⟩
  , ⟨5,[.section3ArrestAndAssistance]⟩
  , ⟨6,[.section3AEntryForEvidence]⟩
  , ⟨7,[.section4ProtectionOrderApplication]⟩
  , ⟨8,[.section4ASafetyMonitoringNotice]⟩
  , ⟨9,[.section5InterimProtectionOrder]⟩
  , ⟨10,[.section5AWitnessSubpoenas,.section5BECSPInformationAndRemoval,
        .section5CExistingAndReciprocalOrders]⟩
  , ⟨11,[.section6FinalProtectionOrder]⟩
  , ⟨12,[.section6AIntegratedRepository]⟩
  , ⟨13,[.section7ProhibitionsAndConditions]⟩
  , ⟨14,[.section8WarrantOfArrest]⟩
  , ⟨15,[.section9Weapons]⟩
  , ⟨16,[.section10VariationAndSetAside]⟩
  , ⟨17,[.section11PublicationAndConfidentiality]⟩
  , ⟨18,[.section12Jurisdiction]⟩
  , ⟨19,[.section13Service]⟩
  , ⟨20,[.section15Costs]⟩
  , ⟨21,[.section16AppealReview]⟩
  , ⟨22,[.section17Offences]⟩
  , ⟨23,[.section18Reporting]⟩
  , ⟨24,[.section18ADirectivesForClerks,.section18BDepartmentalDirectives]⟩
  , ⟨25,[.section19RegulationsAndPrescribedMatters]⟩
  , ⟨26,[.section19AParliamentarySubmissionAndFailureReports]⟩
  , ⟨27,[.section20ScheduleAmendments]⟩
  ]

/-- Commencement is recorded against each operative amendment section,
rather than inferred from the Act-wide event. Section 26 (inserting DVA
s 19A) commenced on publication; section 12 (inserting DVA s 6A) remains
proclamation-gated; the other 24 provisions commenced on 14 April 2023. -/
structure DVA2021AmendmentCommencement where
  amendmentActSection : Nat
  commencementDate : Option LegalDate
  commencementMode : CommencementMode
  deriving DecidableEq, Repr

def dva2021AmendmentCommencements : List DVA2021AmendmentCommencement :=
  [ ⟨2,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨3,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨4,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨5,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨6,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨7,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨8,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨9,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨10,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨11,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨12,none,.proclamationOutstanding⟩
  , ⟨13,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨14,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨15,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨16,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨17,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨18,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨19,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨20,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨21,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨22,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨23,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨24,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨25,some ⟨2023,4,14⟩,.fixedDate⟩
  , ⟨26,some ⟨2022,1,28⟩,.onPublication⟩
  , ⟨27,some ⟨2023,4,14⟩,.fixedDate⟩
  ]

theorem dva2021_commencement_map_has_26_sections :
    dva2021AmendmentCommencements.length = 26 := by decide

theorem dva2021_commencement_map_aligns_with_amendment_map :
    dva2021AmendmentCommencements.map (fun e => e.amendmentActSection) =
      dva2021AmendmentMap.map (fun e => e.amendmentActSection) := by decide

theorem dva2021_section12_remains_uncommenced :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 12 ∧
      entry.commencementDate = none ∧
      entry.commencementMode = .proclamationOutstanding := by decide

theorem dva2021_section26_commenced_on_publication :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 26 ∧
      entry.commencementDate = some ⟨2022,1,28⟩ ∧
      entry.commencementMode = .onPublication := by decide

theorem dva2021_section27_commenced_on_general_date :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 27 ∧
      entry.commencementDate = some ⟨2023,4,14⟩ ∧
      entry.commencementMode = .fixedDate := by decide

theorem dva2021_section21_maps_to_appeal_review :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 21)).map
      (fun e => e.principalActTargets) = some [.section16AppealReview] := by decide

theorem dva2021_section27_maps_to_section20_schedule :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 27)).map
      (fun e => e.principalActTargets) = some [.section20ScheduleAmendments] := by decide

theorem dva2021_section25_commenced_on_general_date :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 25 ∧
      entry.commencementDate = some ⟨2023,4,14⟩ ∧
      entry.commencementMode = .fixedDate := by decide

theorem dva2021_amendment_map_has_26_amending_sections :
    dva2021AmendmentMap.length = 26 := by decide

theorem dva2021_amendment_map_covers_30_principal_act_targets :
    (dva2021AmendmentMap.flatMap (fun e => e.principalActTargets )).length = 30 := by decide

theorem dva2021_section10_inserts_5a_5b_5c :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 10)).map
      (fun e => e.principalActTargets) =
        some [.section5AWitnessSubpoenas,.section5BECSPInformationAndRemoval,
          .section5CExistingAndReciprocalOrders] := by decide

theorem dva2021_section24_inserts_18a_18b :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 24)).map
      (fun e => e.principalActTargets) =
        some [.section18ADirectivesForClerks,.section18BDepartmentalDirectives] := by decide

/-- Provision-level links for the pre-2021 amendments and the 2023 Act
15 amendment. The source locator names the amending Act provision or
Schedule item; the DVA locator names the exact affected provision. -/
structure DVAPrimaryAmendmentLink where
  amendingInstrument : String
  amendingProvision : String
  dvaProvision : String
  effectiveDate : LegalDate
  /-- Exclusive end of this text version; none means no later substitution is recorded. -/
  effectiveUntilExclusive : Option LegalDate
  supersededBy : Option String
  officialSource : String
  deriving DecidableEq, Repr

def dvaPrimaryAmendmentLinks : List DVAPrimaryAmendmentLink :=
  [ ⟨"Judicial Matters Second Amendment Act 55 of 2003",
      "s 19", "DVA s 5(1A)", ⟨2005,3,31⟩,
      some ⟨2023,4,14⟩,
      some "Domestic Violence Amendment Act 14 of 2021, s 9",
      "https://www.justice.gov.za/legislation/acts/2003-055.pdf"⟩
  , ⟨"Jurisdiction of Regional Courts Amendment Act 31 of 2008",
      "Schedule 1, item 1", "DVA s 1, definition of court", ⟨2010,8,9⟩,
      some ⟨2023,4,14⟩,
      some "Domestic Violence Amendment Act 14 of 2021, s 2",
      "https://www.justice.gov.za/legislation/acts/2008-031.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(a)", "DVA s 18(4)(a)", ⟨2012,4,1⟩,
      some ⟨2023,4,14⟩,
      some "Domestic Violence Amendment Act 14 of 2021, s 23(b)",
      "https://www.ipid.gov.za/sites/default/files/IPID%20Act.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(a)", "DVA s 18(4)(b)", ⟨2012,4,1⟩,
      none, none,
      "https://www.ipid.gov.za/sites/default/files/IPID%20Act.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(b)", "DVA s 18(5)(c)–(d)", ⟨2012,4,1⟩,
      none, none,
      "https://www.ipid.gov.za/sites/default/files/IPID%20Act.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 19", "DVA s 13(1)", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 20", "DVA s 15", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 21", "DVA s 16", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 22", "DVA s 17(1)(a)-(c)", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 22", "DVA s 17(1)(d), affidavit-only version", ⟨2023,4,14⟩,
      some ⟨2024,4,3⟩,
      some "Judicial Matters Amendment Act 15 of 2023, s 19",
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 23(a)", "DVA s 18(1)-(2)", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 23(b)", "DVA s 18(4)(a)", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 24", "DVA ss 18A-18B", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 25", "DVA s 19", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 26", "DVA s 19A", ⟨2022,1,28⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 27", "DVA s 20 and Schedule", ⟨2023,4,14⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Judicial Matters Amendment Act 15 of 2023",
      "s 19", "DVA s 17(1)(d)", ⟨2024,4,3⟩,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf"⟩
  ]

theorem dva_primary_amendment_link_count :
    dvaPrimaryAmendmentLinks.length = 17 := by decide

theorem dva_2003_amendment_links_family_advocate_investigation :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 5(1A)" ∧
      link.effectiveDate = ⟨2005,3,31⟩ := by decide

theorem dva_2008_amendment_links_court_definition :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1" ∧
      link.dvaProvision = "DVA s 1, definition of court" ∧
      link.effectiveDate = ⟨2010,8,9⟩ := by decide

theorem dva_2011_amendment_links_section18_4a :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1(a)" ∧
      link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ := by decide

theorem dva_2011_amendment_links_section18_4b_retained :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(b)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ ∧
      link.effectiveUntilExclusive = none ∧
      link.supersededBy = none := by decide

theorem dva_2011_amendment_links_section18_5 :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "Schedule 1, item 1(b)" ∧
      link.dvaProvision = "DVA s 18(5)(c)–(d)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ := by decide

theorem dva_2003_section5_1a_historical_interval :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 5(1A)" ∧
      link.effectiveDate = ⟨2005,3,31⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 9" := by decide

theorem dva_2008_court_definition_historical_interval :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 1, definition of court" ∧
      link.effectiveDate = ⟨2010,8,9⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 2" := by decide

theorem dva_2011_section18_4a_historical_interval :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = ⟨2012,4,1⟩ ∧
      link.effectiveUntilExclusive = some ⟨2023,4,14⟩ ∧
      link.supersededBy = some "Domestic Violence Amendment Act 14 of 2021, s 23(b)" := by decide

theorem dva_2021_section13_service_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧ link.dvaProvision = "DVA s 13(1)" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section15_costs_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 20" ∧ link.dvaProvision = "DVA s 15" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section16_appeal_review_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 21" ∧ link.dvaProvision = "DVA s 16" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section17_affidavit_only_interval :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 17(1)(d), affidavit-only version" ∧
      link.effectiveDate = ⟨2023,4,14⟩ ∧
      link.effectiveUntilExclusive = some ⟨2024,4,3⟩ ∧
      link.supersededBy = some "Judicial Matters Amendment Act 15 of 2023, s 19" := by decide

theorem dva_2021_section18_1_2_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 23(a)" ∧ link.dvaProvision = "DVA s 18(1)-(2)" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section18_4a_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 23(b)" ∧ link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section18a_18b_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 24" ∧ link.dvaProvision = "DVA ss 18A-18B" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section19_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 25" ∧ link.dvaProvision = "DVA s 19" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2021_section19a_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 26" ∧ link.dvaProvision = "DVA s 19A" ∧
      link.effectiveDate = ⟨2022,1,28⟩ := by decide

theorem dva_2021_section20_schedule_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 27" ∧ link.dvaProvision = "DVA s 20 and Schedule" ∧
      link.effectiveDate = ⟨2023,4,14⟩ := by decide

theorem dva_2024_amendment_links_section17_false_statement :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 17(1)(d)" ∧
      link.effectiveDate = ⟨2024,4,3⟩ := by decide

structure DVAEnactmentEvent where
  instrument : String
  gazette : String
  publicationDate : LegalDate
  assentDate : Option LegalDate
  commencementDate : Option LegalDate
  commencementMode : CommencementMode
  targets : List DVAAmendmentTarget
  officialSource : String
  deriving Repr

def dvaEnactmentChronology : List DVAEnactmentEvent :=
  [ ⟨"Domestic Violence Act 116 of 1998","GG 19537",
      ⟨1998,12,2⟩,some ⟨1998,11,20⟩,some ⟨1999,12,15⟩,
      .fixedDate,[.originalCommencement],
      "https://justice.gov.za/legislation/acts/1998-116.pdf"⟩
  , ⟨"Judicial Matters Second Amendment Act 55 of 2003","GG 26206",
      ⟨2004,3,31⟩,some ⟨2004,3,25⟩,some ⟨2005,3,31⟩,
      .fixedDate,[.section5_1A],
      "https://www.justice.gov.za/legislation/acts/2003-055.pdf"⟩
  , ⟨"Jurisdiction of Regional Courts Amendment Act 31 of 2008","GG 31579",
      ⟨2008,11,5⟩,some ⟨2008,11,1⟩,some ⟨2010,8,9⟩,
      .fixedDate,[.section1CourtDefinition],
      "https://www.justice.gov.za/legislation/acts/2008-031.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011","GG 34298",
      ⟨2011,5,16⟩,some ⟨2011,5,12⟩,some ⟨2012,4,1⟩,
      .fixedDate,[.section18_4DisciplinaryReferral,.section18_5_cdParliamentaryReporting],
      "https://www.gov.za/documents/acts/independent-police-investigative-directorate-act-1-2011-16-may-2011"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021","GG 45824",
      ⟨2022,1,28⟩,some ⟨2022,1,25⟩,some ⟨2022,1,28⟩,
      .splitCommencement,[.section19A],
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021 (general commencement)","GG 48419",
      ⟨2023,4,14⟩,some ⟨2022,1,25⟩,some ⟨2023,4,14⟩,
      .splitCommencement,[.provisionLevel2021AmendmentTargets],
      "https://www.justice.gov.za/legislation/notices/notice2023.html"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021 (uncommenced repository provisions)","GG 45824",
      ⟨2022,1,28⟩,some ⟨2022,1,25⟩,none,
      .proclamationOutstanding,[.section6A],
      "https://www.justice.gov.za/legislation/notices/notice2023.html"⟩
  , ⟨"Judicial Matters Amendment Act 15 of 2023","GG 50430",
      ⟨2024,4,3⟩,some ⟨2024,3,26⟩,some ⟨2024,4,3⟩,
      .onPublication,[.section17_1_d],
      "https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf"⟩
  ]

theorem dva_amendment_chronology_has_eight_events :
    dvaEnactmentChronology.length = 8 := by decide

theorem dva_amendment_2021_s19a_commenced_on_publication :
    ∃ event ∈ dvaEnactmentChronology,
      event.assentDate = some ⟨2022,1,25⟩ ∧
      event.publicationDate = ⟨2022,1,28⟩ ∧
      event.commencementDate = some ⟨2022,1,28⟩ ∧
      event.targets = [.section19A] := by decide

theorem dva_amendment_2021_s6a_remains_proclamation_gated :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementMode = .proclamationOutstanding ∧
      event.commencementDate = none ∧
      event.targets = [.section6A] := by decide

theorem dva_amendment_general_commencement_targets_are_mapped :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementDate = some ⟨2023,4,14⟩ ∧
      event.targets = [.provisionLevel2021AmendmentTargets] := by decide

theorem judicial_matters_2024_amends_false_declaration_offence :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementDate = some ⟨2024,4,3⟩ ∧
      event.targets = [.section17_1_d] := by decide

theorem regional_courts_act_2008_publication_and_commencement :
    ∃ event ∈ dvaEnactmentChronology,
      event.gazette = "GG 31579" ∧
      event.publicationDate = ⟨2008,11,5⟩ ∧
      event.commencementDate = some ⟨2010,8,9⟩ ∧
      event.targets = [.section1CourtDefinition] := by decide


end DomesticViolenceAct
