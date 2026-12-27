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


### Consolidated CI verification — 27 December 2026

The following final code increments passed both the pinned Lean build and executable model inventory:
- Regulation 25 destination-artifact provenance: `33e11cbc40011ab3b3b0be31496cb3eccd305353`, run `52037961324`.
- Regulation 28 ICMS/docket artifact provenance: `94736f1457534c656b6f8b42385a376996887eab`, run `52038530277`.
- Regulation 29 ICMS capture artifact provenance: `69197084cc5e1c0e81569a353efdd24ed1d77562`, run `52038900250`.
- Regulation 30 Form 38 forwarded-copy origin: `30016ee931a73f970045469aea1371f72499978d`, run `52039163969`.
- Regulation 31 Form 39 party-copy origin: `52151788c1b7d337cc8937756a367291e385d006`, run `52039581080`.
- Regulation 33 register/system-capture artifact provenance: `d253d4dff8c65ae82218dc5f2f6c7df66c15f028`, run `52039717717`.

The corresponding source-note, ledger and completion-document commits also passed their recorded CI runs: Regulation 25 runs `52038015761`, `52038032294`, `52038055210`; Regulation 28 runs `52038584896`, `52038605347`, `52038628823`, `52038649714`; Regulation 29 runs `52038950617`, `52038971813`, `52038998800`; Regulations 30–33 runs `52039220662`, `52039238715`, `52039263951`, `52039769315`, `52039787860`, `52039814954`.

Intermediate semantics-only commits `d45ae86`, `da3b731`, `f1d181b`, `d06ecf3`, `b0c6c12` and `ac31b8f` were tested before their corresponding verification fixtures were added; their executable model-inventory failures were caused by the intentionally incomplete intermediate structures. The following fixture commits passed. In every case the Lean build passed, and the CI proof-shortcut scan passed; the intermediate inventory failures remain in Actions history. No `sorry`, admitted proof or proof-hole shortcut was added.


### Regulation 25 Form 33 field-level content formalisation — 27 December 2026

Added a typed `Regulation25Form33Content` model and made it a mandatory part of `Regulation25Compliant`; the prior `warrantCorrespondsSubstantiallyWithForm33` assertion remains as the separate substantial-correspondence judgement. The typed fields cover the court district and sitting place, application number, applicant/respondent identification (identity number or date of birth), the protection-order grant court/date, section 8(1)(a) authorisation, the suspension-until-breach-and-service wording, the complainant's breach affidavit and its nature/circumstances, police arrest authority upon receipt, immediate arrest under section 8(4)(b), the alleged section 17(1)(a) offence, issue place/date and magistrate signature. Positive fixtures updated. Regressions reject omission of the suspension condition, omission of both applicant identifiers, and omission of the prior-service condition; a positive regression confirms date of birth alone is accepted where the form permits ID number/date of birth. This formalises prescribed-form content, not the substantive evidential grounds for issuing or executing a warrant. Source: official Gazette 48428, Form 33, printed p. 348 (PDF page 83), and Regulation 25(1), printed p. 280. Exact-head CI pending.


### Form 33 party-identity binding — 27 December 2026

Refined the new typed Form 33 model to carry positive applicant and respondent identities, not merely booleans asserting that identifying particulars are present. The Regulation 25 source-evidence predicate now binds the Form 33 applicant identity to the complainant identity carried through the order and station-choice record, and binds the Form 33 respondent identity to the respondent identity carried through the protection order and warrant. Added negative regressions rejecting zero/unbound applicant and respondent identities. This is an identity-continuity invariant, separate from the form's alternative identifier particulars (identity number or date of birth). Exact-head CI pending.


### Form 33 source-packet party identity regressions — 27 December 2026

Added source-link negative cases that preserve the surrounding warrant and court-record packet but substitute the applicant identity recorded in Form 33, or the respondent identity recorded in Form 33. Both are rejected by `Regulation25WarrantSourceEvidenceLinked`. These regressions specifically exercise the new direct equality between Form 33's typed applicant/respondent identity fields and the complainant/respondent identities in the source packet; they are not merely tests of the independent positive-ID guards. Exact-head CI pending.


### Form 33 operative arrest-instruction regression coverage — 27 December 2026

Expanded the Form 33 field-level negative suite beyond the suspension and service preconditions. It now independently rejects omission of the complainant's obligation to submit a breach affidavit, omission of the affidavit's required nature/circumstances description, omission of the police authority to arrest immediately upon receipt, omission of the section 8(4)(b) arrest reference, omission of the alleged section 17(1)(a) offence reference, and omission of the magistrate's issue signature. This makes the typed predicate exercise the operative instructions in the prescribed warrant, rather than treating the statutory text as one indivisible checkbox. Exact-head CI pending.


### Exact-head verification — Form 33 typed content and party identity — 27 December 2026

The Form 33 typed-content model, its applicant/respondent identity continuity, and the expanded negative regressions passed exact-head CI at code commit `72ffda7859d145dbce0ee3dee9de0b4617fb49f1`, Actions run [52074246222](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52074246222). All required stages passed: patch checks, admitted-proof/proof-hole scan, pinned Lean build and executable model inventory. The suite now rejects omissions of the suspension condition, prior service, affidavit requirement and contents, immediate-arrest instruction, sections 8(4)(b) and 17(1)(a) references, magistrate signature, applicant/respondent identifiers, and mismatches between Form 33 party identities and the source packet. Positive cases include date-of-birth substitution for applicant ID number. Earlier fixture and simp-normalisation failures remain in Actions history; the final exact code head passes. The next source-unit target is a proportionate review of Regulation 26/Form 34 for any remaining field-to-identity or conditional-content gaps, not a repetition of the completed broad affidavit model.


### Regulation 25 Form 33 party-identity join — 27 December 2026

Strengthened `Regulation25WarrantIdentityLinked` so the complainant identity already joined across the protection order and chosen-station instruction must equal the applicant identity carried inside `Form33Content`; likewise, the respondent identity joined across the protection order and warrant must equal the respondent identity inside Form 33. Previously, the source-evidence predicate linked these identities, but the ordinary warrant-join predicate could be evaluated without source evidence and did not itself enforce the Form 33 party match. Added two negative regressions that independently substitute the applicant or respondent identity in the identity link. This makes the invariant hold at the warrant-join level, not only when source provenance is supplied. Exact-head CI pending.


### Regulation 25 Form 33 — enumerated suspended-warrant breach trigger — 27 December 2026

The official Form 33 wording does not merely say that execution is suspended until an unspecified breach. It says execution is suspended until the respondent has breached a **prohibition, condition, obligation or any other order** in the protection order, and that the respondent was served with the protection order. Added `statesSuspensionNamesProhibitionConditionObligationOrOtherOrder` to `Regulation25Form33Content` and made it mandatory alongside the existing suspension and prior-service fields. Updated the positive Form 33 fixtures and added a negative regression rejecting a generic breach statement that omits the enumerated categories. Source: Government Gazette 48428, Form 33, printed p. 348 / PDF page 83, lines 3823–3825 in the extracted official PDF. This is a prescribed-wording check, not a finding that the underlying breach has occurred or that the substantive section 8 execution conditions are factually satisfied. Exact-head CI pending.


### Exact-head verification — Regulations 25 and 26 form-field refinements — 27 December 2026

- **Regulation 25 / Form 33:** typed content now includes the enumerated protection-order breach trigger, and the ordinary warrant-join predicate directly binds Form 33 applicant/respondent identities to the complainant/respondent identities already linked through the protection order and station choice. The positive join and negative identity-substitution/wording regressions passed at code head `15aaeb3578d456f0c7f71c7829adf79e1cddc81f`, Actions run [52077434481](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077434481). The earlier run `52077019999` built Lean but failed inventory because the Form 33 completeness predicate was not unfolded in the join proofs; this was corrected and the subsequent run passed.
- **Regulation 26 / Form 34:** the typed form now requires the court district, court sitting place and application number as distinct prescribed heading fields, independently of internal case/court identities. Three omission regressions passed at code head `b8f24ccb7df352db28dabebf37152d3f7239baee`, Actions run [52077883392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52077883392). The earlier semantics-only run `52077731229` failed inventory because the existing positive fixture had not yet been updated; the immediately following fixture commit passed.

Both successful code runs passed the pinned Lean build, proof-hole checks and executable model inventory. Intermediate failures remain in the Actions history and are not represented as accepted states. The later documentation commits are being verified separately.
