import DomesticViolence.WholeAct

namespace DomesticViolenceAct

/-!
# DVA amendment and commencement record — permitted-text only

This module records amendment links and commencement rules only where those
rules are stated in Act 116 of 1998 or in an Act that amends Act 116.

A commencement clause requiring a presidential proclamation is represented
as proclamation-required, with no date. The date of a proclamation is not
imported. Where the amending Act does not state a commencement rule for the
DVA amendment, the date remains unspecified by the permitted text. The only
explicit commencement date recorded here is the commencement of DVA s 19A
on publication, as stated in Act 14 of 2021 s 28(2).
-/ 

structure LegalDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

inductive CommencementMode
  | proclamationRequired
  | onPublication
  | notSpecifiedByPermittedText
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

/-- Exact principal-Act provisions amended or inserted by sections 2–27 of
the Domestic Violence Amendment Act 14 of 2021. Section 1 inserts the
Arrangement of Sections and is not a separate principal-Act provision. -/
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

/-- Act 14 of 2021 s 28(1) requires a presidential proclamation for the
amendments made by ss 2–25 and 27. Section 28(2) expressly brings s 19A
into operation on publication. No proclamation date is imported here. -/
structure DVA2021AmendmentCommencement where
  amendmentActSection : Nat
  commencementDate : Option LegalDate
  commencementMode : CommencementMode
  deriving DecidableEq, Repr

def dva2021AmendmentCommencements : List DVA2021AmendmentCommencement :=
  [ ⟨2,none,.proclamationRequired⟩
  , ⟨3,none,.proclamationRequired⟩
  , ⟨4,none,.proclamationRequired⟩
  , ⟨5,none,.proclamationRequired⟩
  , ⟨6,none,.proclamationRequired⟩
  , ⟨7,none,.proclamationRequired⟩
  , ⟨8,none,.proclamationRequired⟩
  , ⟨9,none,.proclamationRequired⟩
  , ⟨10,none,.proclamationRequired⟩
  , ⟨11,none,.proclamationRequired⟩
  , ⟨12,none,.proclamationRequired⟩
  , ⟨13,none,.proclamationRequired⟩
  , ⟨14,none,.proclamationRequired⟩
  , ⟨15,none,.proclamationRequired⟩
  , ⟨16,none,.proclamationRequired⟩
  , ⟨17,none,.proclamationRequired⟩
  , ⟨18,none,.proclamationRequired⟩
  , ⟨19,none,.proclamationRequired⟩
  , ⟨20,none,.proclamationRequired⟩
  , ⟨21,none,.proclamationRequired⟩
  , ⟨22,none,.proclamationRequired⟩
  , ⟨23,none,.proclamationRequired⟩
  , ⟨24,none,.proclamationRequired⟩
  , ⟨25,none,.proclamationRequired⟩
  , ⟨26,some ⟨2022,1,28⟩,.onPublication⟩
  , ⟨27,none,.proclamationRequired⟩
  ]

theorem dva2021_commencement_map_has_26_sections :
    dva2021AmendmentCommencements.length = 26 := by decide

theorem dva2021_commencement_map_aligns_with_amendment_map :
    dva2021AmendmentCommencements.map (fun e => e.amendmentActSection) =
      dva2021AmendmentMap.map (fun e => e.amendmentActSection) := by decide

theorem dva2021_section12_commencement_is_proclamation_required :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 12 ∧
      entry.commencementDate = none ∧
      entry.commencementMode = .proclamationRequired := by decide

theorem dva2021_section26_commenced_on_publication :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 26 ∧
      entry.commencementDate = some ⟨2022,1,28⟩ ∧
      entry.commencementMode = .onPublication := by decide

theorem dva2021_section27_commencement_is_proclamation_required :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 27 ∧
      entry.commencementDate = none ∧
      entry.commencementMode = .proclamationRequired := by decide

theorem dva2021_section21_maps_to_appeal_review :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 21)).map
      (fun e => e.principalActTargets) = some [.section16AppealReview] := by decide

theorem dva2021_section27_maps_to_section20_schedule :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 27)).map
      (fun e => e.principalActTargets) = some [.section20ScheduleAmendments] := by decide

theorem dva2021_section25_commencement_is_proclamation_required :
    ∃ entry ∈ dva2021AmendmentCommencements,
      entry.amendmentActSection = 25 ∧
      entry.commencementDate = none ∧
      entry.commencementMode = .proclamationRequired := by decide

theorem dva2021_amendment_map_has_26_amending_sections :
    dva2021AmendmentMap.length = 26 := by decide

theorem dva2021_amendment_map_covers_30_principal_act_targets :
    (dva2021AmendmentMap.flatMap (fun e => e.principalActTargets)).length = 30 := by decide

theorem dva2021_section10_inserts_5a_5b_5c :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 10)).map
      (fun e => e.principalActTargets) =
        some [.section5AWitnessSubpoenas,.section5BECSPInformationAndRemoval,
          .section5CExistingAndReciprocalOrders] := by decide

theorem dva2021_section24_inserts_18a_18b :
    (dva2021AmendmentMap.find? (fun e => e.amendmentActSection = 24)).map
      (fun e => e.principalActTargets) =
        some [.section18ADirectivesForClerks,.section18BDepartmentalDirectives] := by decide

/-- A provision-level amendment link. The date is optional because the
permitted Act text may require a proclamation without stating its date, or
may not state a commencement rule for that amendment at all. -/
structure DVAPrimaryAmendmentLink where
  amendingInstrument : String
  amendingProvision : String
  dvaProvision : String
  effectiveDate : Option LegalDate
  effectiveDateMode : CommencementMode
  effectiveUntilExclusive : Option LegalDate
  supersededBy : Option String
  officialSource : String
  deriving DecidableEq, Repr

def dvaPrimaryAmendmentLinks : List DVAPrimaryAmendmentLink :=
  [ ⟨"Judicial Matters Second Amendment Act 55 of 2003",
      "s 19", "DVA s 5(1A)", none,.proclamationRequired,
      none, some "Domestic Violence Amendment Act 14 of 2021, s 9",
      "https://www.justice.gov.za/legislation/acts/2003-055.pdf"⟩
  , ⟨"Jurisdiction of Regional Courts Amendment Act 31 of 2008",
      "Schedule 1, item 1", "DVA s 1, definition of court", none,.proclamationRequired,
      none, some "Domestic Violence Amendment Act 14 of 2021, s 2",
      "https://www.justice.gov.za/legislation/acts/2008-031.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(a)", "DVA s 18(4)(a)", none,.proclamationRequired,
      none, some "Domestic Violence Amendment Act 14 of 2021, s 23(b)",
      "https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(a)", "DVA s 18(4)(b)", none,.proclamationRequired,
      none, none,
      "https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011",
      "Schedule 1, item 1(b)", "DVA s 18(5)(c)–(d)", none,.proclamationRequired,
      none, none,
      "https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 19", "DVA s 13(1)", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 20", "DVA s 15", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 21", "DVA s 16", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 22", "DVA s 17(1)(a)-(c)", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 22", "DVA s 17(1)(d), affidavit-only text", none,.proclamationRequired,
      none, some "Judicial Matters Amendment Act 15 of 2023, s 19",
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 23(a)", "DVA s 18(1)-(2)", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 23(b)", "DVA s 18(4)(a)", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 24", "DVA ss 18A-18B", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 25", "DVA s 19", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 26", "DVA s 19A", some ⟨2022,1,28⟩,.onPublication,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021",
      "s 27", "DVA s 20 and Schedule", none,.proclamationRequired,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Judicial Matters Amendment Act 15 of 2023",
      "s 19", "DVA s 17(1)(d)", none,.notSpecifiedByPermittedText,
      none, none,
      "https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf"⟩
  ]

theorem dva_primary_amendment_link_count :
    dvaPrimaryAmendmentLinks.length = 17 := by decide

theorem dva_primary_amendment_links_have_one_explicit_effective_date :
    (dvaPrimaryAmendmentLinks.filter (fun link => link.effectiveDate.isSome)).length = 1 := by decide

theorem dva_2003_amendment_link_is_proclamation_gated :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 5(1A)" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2008_amendment_link_is_proclamation_gated :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 1, definition of court" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2011_amendment_link_is_proclamation_gated :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2011_section18_4b_link_retained :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(4)(b)" ∧
      link.effectiveDate = none ∧
      link.effectiveUntilExclusive = none ∧
      link.supersededBy = none := by decide

theorem dva_2011_section18_5_link_retained :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 18(5)(c)–(d)" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section13_service_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧ link.dvaProvision = "DVA s 13(1)" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section15_costs_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 20" ∧ link.dvaProvision = "DVA s 15" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section16_appeal_review_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 21" ∧ link.dvaProvision = "DVA s 16" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section17_affidavit_text_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.dvaProvision = "DVA s 17(1)(d), affidavit-only text" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .proclamationRequired ∧
      link.supersededBy = some "Judicial Matters Amendment Act 15 of 2023, s 19" := by decide

theorem dva_2021_section18_1_2_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 23(a)" ∧ link.dvaProvision = "DVA s 18(1)-(2)" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section18_4a_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 23(b)" ∧ link.dvaProvision = "DVA s 18(4)(a)" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section18a_18b_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 24" ∧ link.dvaProvision = "DVA ss 18A-18B" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section19_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 25" ∧ link.dvaProvision = "DVA s 19" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2021_section19a_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 26" ∧ link.dvaProvision = "DVA s 19A" ∧
      link.effectiveDate = some ⟨2022,1,28⟩ ∧
      link.effectiveDateMode = .onPublication := by decide

theorem dva_2021_section20_schedule_version_link :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 27" ∧ link.dvaProvision = "DVA s 20 and Schedule" ∧
      link.effectiveDate = none ∧ link.effectiveDateMode = .proclamationRequired := by decide

theorem dva_2024_amendment_link_commencement_not_specified :
    ∃ link ∈ dvaPrimaryAmendmentLinks,
      link.amendingProvision = "s 19" ∧
      link.dvaProvision = "DVA s 17(1)(d)" ∧
      link.effectiveDate = none ∧
      link.effectiveDateMode = .notSpecifiedByPermittedText := by decide

structure DVAEnactmentEvent where
  instrument : String
  gazette : String
  publicationDate : LegalDate
  assentDate : Option LegalDate
  commencementDate : Option LegalDate
  commencementMode : CommencementMode
  targets : List DVAAmendmentTarget
  officialSource : String
  deriving DecidableEq, Repr

def dvaEnactmentChronology : List DVAEnactmentEvent :=
  [ ⟨"Domestic Violence Act 116 of 1998","GG 19537",
      ⟨1998,12,2⟩,some ⟨1998,11,20⟩,none,
      .proclamationRequired,[.originalCommencement],
      "https://www.justice.gov.za/legislation/acts/1998-116.pdf"⟩
  , ⟨"Judicial Matters Second Amendment Act 55 of 2003","GG 26206",
      ⟨2004,3,31⟩,some ⟨2004,3,25⟩,none,
      .proclamationRequired,[.section5_1A],
      "https://www.justice.gov.za/legislation/acts/2003-055.pdf"⟩
  , ⟨"Jurisdiction of Regional Courts Amendment Act 31 of 2008","GG 31579",
      ⟨2008,11,5⟩,some ⟨2008,11,1⟩,none,
      .proclamationRequired,[.section1CourtDefinition],
      "https://www.justice.gov.za/legislation/acts/2008-031.pdf"⟩
  , ⟨"Independent Police Investigative Directorate Act 1 of 2011","GG 34298",
      ⟨2011,5,16⟩,some ⟨2011,5,12⟩,none,
      .proclamationRequired,[.section18_4DisciplinaryReferral,.section18_5_cdParliamentaryReporting],
      "https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021 — section 19A","GG 45824",
      ⟨2022,1,28⟩,some ⟨2022,1,25⟩,some ⟨2022,1,28⟩,
      .onPublication,[.section19A],
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021 — general commencement rule","GG 45824",
      ⟨2022,1,28⟩,some ⟨2022,1,25⟩,none,
      .proclamationRequired,[.provisionLevel2021AmendmentTargets],
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Judicial Matters Amendment Act 15 of 2023","GG 50430",
      ⟨2024,4,3⟩,some ⟨2024,3,26⟩,none,
      .notSpecifiedByPermittedText,[.section17_1_d],
      "https://www.justice.gov.za/legislation/acts/2023-015-Judicial-Matters-Amendment-Act.pdf"⟩
  ]

theorem dva_amendment_chronology_has_seven_events :
    dvaEnactmentChronology.length = 7 := by decide

theorem dva_amendment_2021_s19a_commenced_on_publication :
    ∃ event ∈ dvaEnactmentChronology,
      event.assentDate = some ⟨2022,1,25⟩ ∧
      event.publicationDate = ⟨2022,1,28⟩ ∧
      event.commencementDate = some ⟨2022,1,28⟩ ∧
      event.targets = [.section19A] := by decide

theorem dva_amendment_2021_general_commencement_requires_proclamation :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementMode = .proclamationRequired ∧
      event.commencementDate = none ∧
      event.targets = [.provisionLevel2021AmendmentTargets] := by decide

theorem judicial_matters_2024_dva_amendment_date_not_specified :
    ∃ event ∈ dvaEnactmentChronology,
      event.publicationDate = ⟨2024,4,3⟩ ∧
      event.commencementDate = none ∧
      event.commencementMode = .notSpecifiedByPermittedText ∧
      event.targets = [.section17_1_d] := by decide

theorem original_dva_commencement_requires_proclamation :
    ∃ event ∈ dvaEnactmentChronology,
      event.instrument = "Domestic Violence Act 116 of 1998" ∧
      event.commencementDate = none ∧
      event.commencementMode = .proclamationRequired := by decide

theorem judicial_matters_second_amendment_commencement_requires_proclamation :
    ∃ event ∈ dvaEnactmentChronology,
      event.instrument = "Judicial Matters Second Amendment Act 55 of 2003" ∧
      event.commencementDate = none ∧
      event.commencementMode = .proclamationRequired := by decide

theorem regional_courts_amendment_publication_and_commencement_rule :
    ∃ event ∈ dvaEnactmentChronology,
      event.gazette = "GG 31579" ∧
      event.publicationDate = ⟨2008,11,5⟩ ∧
      event.commencementDate = none ∧
      event.commencementMode = .proclamationRequired := by decide

theorem ipid_amendment_commencement_requires_proclamation :
    ∃ event ∈ dvaEnactmentChronology,
      event.gazette = "GG 34298" ∧
      event.publicationDate = ⟨2011,5,16⟩ ∧
      event.commencementDate = none ∧
      event.commencementMode = .proclamationRequired := by decide

end DomesticViolenceAct
