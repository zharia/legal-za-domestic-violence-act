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

Code commit: `18a98e242e7e5711ced868cacc5256c2e6cad495`. Exact-head full CI was queued at the time of this note. Acceptance is pending all gates, including executable model inventory.