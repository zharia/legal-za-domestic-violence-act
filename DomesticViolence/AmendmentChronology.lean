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
  | section18SecretariatAndReporting
  | remaining2021AmendmentsExcept6AAnd19A
  | section19A
  | section6A
  | section17_1_d
  deriving DecidableEq, Repr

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
      .fixedDate,[.section18SecretariatAndReporting],
      "https://www.gov.za/documents/acts/independent-police-investigative-directorate-act-1-2011-16-may-2011"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021","GG 45824",
      ⟨2022,1,28⟩,some ⟨2022,1,25⟩,some ⟨2022,1,28⟩,
      .splitCommencement,[.section19A],
      "https://www.justice.gov.za/legislation/acts/2021-014.pdf"⟩
  , ⟨"Domestic Violence Amendment Act 14 of 2021 (general commencement)","GG 48419",
      ⟨2023,4,14⟩,some ⟨2022,1,25⟩,some ⟨2023,4,14⟩,
      .splitCommencement,[.remaining2021AmendmentsExcept6AAnd19A],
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

theorem dva_amendment_general_commencement_excludes_s19a :
    ∃ event ∈ dvaEnactmentChronology,
      event.commencementDate = some ⟨2023,4,14⟩ ∧
      event.targets = [.remaining2021AmendmentsExcept6AAnd19A] := by decide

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
