import DomesticViolence.Instruments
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
      "https://www.justice.gov.za/legislation/notices/2023/20230414-gg48419rg11571p117-DVAA-Commencement.pdf",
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
      "https://www.justice.gov.za/legislation/notices/notice2023.html#R3289",
      "Principal 2023 regulations; full 37-regulation semantic audit open."⟩
  , ⟨.noticeR3364NationalInstructionRevision,.officialGazetteTextVerified,
      "source/national-instruction-7-1999-v04-source-audit.md",
      "SAPS National Instruction 7/1999 V04.00, 57 pages."⟩
  , ⟨.noticeR5966RegulationAndForm6Amendment,.officialGazetteTextVerified,
      "https://www.gov.za/documents/notices/domestic-violence-act-regulations-amendment-7-mar-2025",
      "Regulation 7 and Form 6 amendment; field-level reconciliation open."⟩
  , ⟨.noticeR7372SignatureDefinition,.officialGazetteTextVerified,
      "source/regulation-7372-2026-signature-definition.md",
      "Definition of sign amendment modelled."⟩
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

theorem dva_delegated_register_has_twelve_entries :
    dvaDelegatedInstrumentRegister.length = 12 := by decide

theorem dva_delegated_register_records_uncommenced_6a :
    ∃ entry ∈ dvaDelegatedInstrumentRegister,
      entry.instrument = .section6ADatabaseDirectives := by decide

end DomesticViolenceAct
