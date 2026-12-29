> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(7)(b) — clerk submission linked to the lodged application — 28 December 2026

## Statutory requirement

Section 4(7)(b) requires the clerk to submit immediately to the court an application referred to in s 4(1)(b)(i) and its supporting affidavits.

## Act-only implementation

`DVASection4ClerkSubmissionApplicationLinked` composes the existing DVA-defined clerk submission duty with the s 4(1)(b) lodgement/jurisdiction link. It binds the submission record to the same application identity and destination court, requires the statutory referral trigger, and retains the requirement that all supporting affidavits in the application record are included in the submission.

The clerk qualification remains the DVA's own section 1 definition, with external appointment qualification opaque. No prescribed-form, affidavit-content, or external court-law requirements are imported.

## Regression coverage

- Positive: an electronically lodged application with s 12 jurisdiction is submitted immediately by a qualified clerk, with all supporting affidavits.
- Negative: submission names a different application identity.
- Negative: submission names a different court identity.

## Verification

Initial run [52341654319](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341654319) caught an incorrect projection of the conditional immediate-submission duty: the proof attempted to apply the conjunction containing the duty rather than the duty implication itself. Corrected by projecting the implication explicitly. Corrected code commit: `b93c7e1ac3cde9ae74f0daebc8580ffaaae99084`. Exact-head full CI [52341921383](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52341921383) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
