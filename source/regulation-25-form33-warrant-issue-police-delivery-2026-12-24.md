# Regulation 25 — Form 33 warrant and police-station delivery

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed p. 280.  
**Related rule:** Regulation 32(2)(b), forwarding documents.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `acee62273c4b68c252a0ca6baa6f663d9826240c`; exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed.

## Regulation 25(1) — court-authorised Form 33 warrant

The model now requires that the warrant be authorised and issued by the court and that it correspond substantially with Form 33. The prescribed form condition is separate from the underlying section 8(1)(a) legal gateway; this increment does not purport to prove the substantive statutory grounds for issuing a warrant.

## Regulation 25(2) — same-day capture and delivery

The clerk's duties are modelled as separate, same-day events:

1. Capture the issued warrant on ICMS on the day of issue.
2. Upload and capture the warrant with relevant information in the integrated electronic repository on the day of issue.
3. Submit to the police station chosen by the complainant:
   - a **certified copy of the warrant**; and
   - a **copy of the protection order**.

The submission may be by hand or electronically. The model uses an explicit submission-mode type. If hand-delivered, the protection-order copy must also be certified, reflecting Regulation 32(2)(b)(ii)'s rule for documents forwarded by hand. Electronic submission does not acquire an invented certification requirement.

## Identity and date continuity

`Regulation25WarrantJoin` links:
- the protection order to the warrant, repository record and police submission;
- the same warrant to ICMS, repository and police submission;
- the same case across the warrant, ICMS, repository and police bundle;
- the complainant's chosen police station to the submission destination; and
- the issue day to ICMS capture, repository upload and police submission.

The day values are explicit date identifiers; the predicate requires equality, not an elapsed-time approximation.

## Regression coverage

Positive cases cover hand delivery and electronic submission. Negative cases reject:
- delivery to a station other than the complainant's chosen station;
- a substituted warrant in the police bundle;
- a police submission on a different day from issue; and
- hand delivery without a certified copy of the protection order.

Exact-head full CI [51590502291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51590502291) passed against `acee62273c4b68c252a0ca6baa6f663d9826240c`, including Lean build, proof-hole checks and executable model inventory.

## Remaining limitations

The model does not establish actual warrant grounds, actual ICMS/repository operation, successful physical delivery, or the accuracy of real-world complainant/station records. The paragraph-level Form 33 field audit and full source-unit reconciliation remain open.

**Next:** Regulation 26 second/further warrant affidavit, capture, police-station delivery and electronic complainant notification, linked to the existing warrant/order/case/station identities.


## Source-key integrity refinement — 26 December 2026

The source predicate now rejects zero-valued issued-warrant and issue-day identities even where every copy in the source packet and transaction join agrees on zero. This avoids mistaking equality for identity validity. Negative regressions cover both cases. Code head `44876378f642fb66817bddbe563e8dde4812734e`; exact-head CI `51927184980` running.


### Regulation 25 destination-artifact provenance — 27 December 2026

Extended `Regulation25WarrantSourceEvidence` so the three downstream operations identify their own concrete artifacts, not merely their record IDs and the warrant identity: the ICMS capture artifact, repository-upload artifact and police-submission artifact each have a positive artifact identity and a separately recorded identity in the corresponding operation record. The linked predicate requires each pair to agree. This is distinct from the already-modelled warrant and protection-order source artifacts and from the three distinct operation-record identities.

Added negative regressions for a mismatched ICMS artifact/record, a zero repository artifact identity and a mismatched police-submission artifact/record. The positive source fixture supplies all three artifact identities. These checks establish model-level provenance joins; they do not prove that a real external system actually captured, uploaded or transmitted the stated artifact. Exact-head CI pending.


### Verification status — 27 December 2026

The complete Regulation 25 artifact-provenance change is verified: commit `33e11cbc40011ab3b3b0be31496cb3eccd305353` passed the pinned Lean build and executable model inventory in Actions run `52037961324`. The corresponding source-audit, subregulation-ledger and completion-ledger commits passed the same checks in runs `52038015761`, `52038032294` and `52038055210`, respectively. The intermediate semantics-only commit `d45ae86adcc84b52f9ff3c428d4ae7ebcd335c00` failed model inventory because its source structure had been extended before the positive fixture was updated; the immediately following fixture commit corrected the missing fields and passed. The failed intermediate run remains visible in Actions history. No admitted proof or proof-hole shortcut was introduced.
