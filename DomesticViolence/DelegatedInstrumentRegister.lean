import DomesticViolence.Instruments
import DomesticViolence.Sanctions
import DomesticViolence.AmendmentChronology
import DomesticViolence.Prosecution
import DomesticViolence.DepartmentalDirectives
import DomesticViolence.ClerkDirectives

namespace DomesticViolenceAct

/-!
# Domestic Violence Act delegated instrument register

This is a source-discovery register, not a claim that every instrument is
operative. "Not located" records a bounded search outcome and never means
non-existence. Commencement and parliamentary-submission gates remain
separate from Gazette publication.
-/

inductive DVAInstrument
  | proclamationR117Commencement
  | noticeR3281ECSPTariff
  | noticeR3282ClerkDirectives
  | noticeR3283WeaponValue
  | noticeR3289Regulations
  | noticeR3364NationalInstructionRevision
  | noticeR5966RegulationAndForm6Amendment
  | noticeR7372SignatureDefinition
  | section18ProsecutionPolicyDirectives
  | section18BDepartmentalDirectives
  | section2AFunctionaryDesignation
  | section6ADatabaseDirectives
  deriving DecidableEq, Repr

inductive DVAInstrumentEvidenceStatus
  | officialGazetteTextVerified
  | officialGazetteAndParliamentaryRecordVerified
  | ministerialTablingConfirmationOnly
  | draftOrDevelopmentEvidenceOnly
  | notLocatedInTargetedOfficialSearch
  | commencementAwaitingProclamation
  deriving DecidableEq, Repr

structure DVAInstrumentRegisterEntry where
  instrument : DVAInstrument
  status : DVAInstrumentEvidenceStatus
  sourceRecord : String
  note : String
  deriving Repr

def dvaDelegatedInstrumentRegister : List DVAInstrumentRegisterEntry :=
  [ ⟨.proclamationR117Commencement,.officialGazetteTextVerified,
      "https://www.justice.gov.za/legislation/notices/notice2023.html",
      "Most 2021 amendments commenced 14 April 2023; s 6A excluded."⟩
  , ⟨.noticeR3281ECSPTariff,.officialGazetteTextVerified,
      "source/r3281-ecsp-tariff-source-audit.md",
      "Three VAT-inclusive R150 tariff events."⟩
  , ⟨.noticeR3282ClerkDirectives,.officialGazetteTextVerified,
      "source/section-18a-r3282-clerk-directives.md",
      "Nine directives modelled; prior parliamentary submission and current currency evidence open."⟩
  , ⟨.noticeR3283WeaponValue,.officialGazetteTextVerified,
      "source/r3283-weapon-value-source-audit.md",
      "R200 value determination under s 9(3)."⟩
  , ⟨.noticeR3289Regulations,.officialGazetteTextVerified,
      "https://www.justice.gov.za/legislation/notices/notice2023.html",
      "Principal 2023 regulations; 37-heading inventory and partial semantics; parliamentary submission date under ss 19(2)(a)/19A(2)(a) and any failure report remain unverified."⟩
  , ⟨.noticeR3364NationalInstructionRevision,.officialGazetteTextVerified,
      "source/national-instruction-7-1999-v04-source-audit.md",
      "SAPS National Instruction 7/1999 V04.00, 57 pages."⟩
  , ⟨.noticeR5966RegulationAndForm6Amendment,.officialGazetteTextVerified,
      "https://www.gov.za/documents/notices",
      "Regulation 7 and Form 6 amendment; field-level reconciliation open."⟩
  , ⟨.noticeR7372SignatureDefinition,.officialGazetteAndParliamentaryRecordVerified,
      "source/r7372-parliamentary-submission-and-section19a-status.md",
      "R.7372 Gazette text verified; corrected ATC identifies the 12 March 2026 tabling entry, Gazette publication 17 April 2026, and 8 May committee referral. Underlying submission paper and s 19A(2)(b) failure report remain unverified."⟩
  , ⟨.section18ProsecutionPolicyDirectives,.ministerialTablingConfirmationOnly,
      "source/section-18-prosecution-policy-directives-status-2026-12-19.md",
      "Minister confirmed tabling during 2025; complete Part 28 text and official tabling record not located."⟩
  , ⟨.section18BDepartmentalDirectives,.draftOrDevelopmentEvidenceOnly,
      "source/section-18b-departmental-directives.md",
      "DBE draft approval evidence; final departmental instrument texts and prior parliamentary submission not located."⟩
  , ⟨.section2AFunctionaryDesignation,.notLocatedInTargetedOfficialSearch,
      "source/delegated-instrument-register-2026-12-19.md",
      "No separate s 2A(1) designation notice located in targeted official-source search."⟩
  , ⟨.section6ADatabaseDirectives,.commencementAwaitingProclamation,
      "source/delegated-instrument-register-2026-12-19.md",
      "Section 6A remains uncommenced; no s 6A(3) directives treated as operative."⟩
  ]


/-- Parliamentary/Gazette chronology for R.7372. The 21 April ATC entry
expressly replaces the Minister's 12 March tabling entry; the 8 May ATC
refers the Gazette notice to the Justice Committee. -/
def r7372ParliamentarySubmissionDate : LegalDate := ⟨2026,3,12⟩
def r7372AtcCorrectionDate : LegalDate := ⟨2026,4,21⟩
def r7372GazettePublicationDate : LegalDate := ⟨2026,4,17⟩
def r7372CommitteeReferralDate : LegalDate := ⟨2026,5,8⟩

def dvaLegalDateBefore (a b : LegalDate) : Prop :=
  a.year < b.year ∨
  (a.year = b.year ∧ a.month < b.month) ∨
  (a.year = b.year ∧ a.month = b.month ∧ a.day < b.day)

theorem r7372_parliamentary_submission_precedes_gazette_publication :
    dvaLegalDateBefore r7372ParliamentarySubmissionDate
      r7372GazettePublicationDate := by
  unfold dvaLegalDateBefore
  decide

theorem r7372_atc_correction_follows_original_entry :
    dvaLegalDateBefore r7372ParliamentarySubmissionDate
      r7372AtcCorrectionDate := by
  unfold dvaLegalDateBefore
  decide

theorem r7372_committee_referral_follows_gazette :
    dvaLegalDateBefore r7372GazettePublicationDate
      r7372CommitteeReferralDate := by
  unfold dvaLegalDateBefore
  decide

def r7372Section19ADeadlineAsLegalDate : LegalDate :=
  ⟨section19ASubmissionDeadline.year,
    section19ASubmissionDeadline.month,
    section19ASubmissionDeadline.day⟩

theorem r7372_section19a_deadline_is_25_january_2023 :
    r7372Section19ADeadlineAsLegalDate = ⟨2023,1,25⟩ := by decide

theorem r7372_submission_is_after_section19a_deadline :
    dvaLegalDateBefore r7372Section19ADeadlineAsLegalDate
      r7372ParliamentarySubmissionDate := by
  unfold dvaLegalDateBefore
  decide

def r3289GazettePublicationDate : LegalDate := ⟨2023,4,14⟩

theorem r3289_gazette_publication_follows_section19a_twelve_month_date :
    dvaLegalDateBefore r7372Section19ADeadlineAsLegalDate
      r3289GazettePublicationDate := by
  unfold dvaLegalDateBefore
  decide


/-- This record keeps the underlying submission document and the separate
Ministerial failure-report obligation open even though the corrected ATC
provides evidence of a late parliamentary tabling event. -/
structure Section19ARegulationsReportingEvidence where
  correctedAtcEntryIdentifiesR7372 : Prop
  underlyingR7372SubmissionPaperAndReceiptObtained : Prop
  initialNecessaryRegulationsSubmissionDateVerified : Prop
  ministerFailureReportBy28February2023Obtained : Prop
  ministerFailureReportReasonsVerified : Prop
  subsequentReportsAtParliamentDeterminedIntervalsObtained : Prop

def Section19ARegulationsReportingEvidenceComplete
    (e : Section19ARegulationsReportingEvidence) : Prop :=
  e.correctedAtcEntryIdentifiesR7372 ∧
  e.underlyingR7372SubmissionPaperAndReceiptObtained ∧
  e.initialNecessaryRegulationsSubmissionDateVerified ∧
  e.ministerFailureReportBy28February2023Obtained ∧
  e.ministerFailureReportReasonsVerified ∧
  e.subsequentReportsAtParliamentDeterminedIntervalsObtained

theorem r7372_corrected_atc_record_is_required
    (e : Section19ARegulationsReportingEvidence)
    (h : Section19ARegulationsReportingEvidenceComplete e) :
    e.correctedAtcEntryIdentifiesR7372 := h.1

theorem r7372_section19a_failure_report_is_separate
    (e : Section19ARegulationsReportingEvidence)
    (h : Section19ARegulationsReportingEvidenceComplete e) :
    e.ministerFailureReportBy28February2023Obtained := h.2.2.2.1

theorem r7372_initial_regulations_submission_date_is_required
    (e : Section19ARegulationsReportingEvidence)
    (h : Section19ARegulationsReportingEvidenceComplete e) :
    e.initialNecessaryRegulationsSubmissionDateVerified := h.2.2.1


theorem dva_delegated_register_has_twelve_entries :
    dvaDelegatedInstrumentRegister.length = 12 := by decide

theorem dva_delegated_register_records_uncommenced_6a :
    ∃ entry ∈ dvaDelegatedInstrumentRegister,
      entry.instrument = .section6ADatabaseDirectives := by decide

end DomesticViolenceAct
