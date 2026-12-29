> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(4) — clerk submission bound to the monitoring application — 28 December 2026

## Statutory requirement

Section 4A(4) requires the clerk to submit the monitoring-application referred to in s 4A(2) to the court as soon as is reasonably possible.

## Act-only implementation

Added `DVASection4AClerkSubmissionApplicationLinked` to `DVAActOnly/Section4CaptureLifecycle.lean`.

The new link composes the existing s 4A(4) clerk duty with the s 4A(9)(b) capture lifecycle. It requires:
- the statutory referral trigger;
- the same application identity in the submission and capture records;
- the same DVA-defined clerk across submission and capture; and
- actual submission to court as soon as is reasonably possible.

The model does not invent a court identity field absent from the existing s 4A lodgement facts. No external court-law test, regulation, prescribed form or directive content is imported.

## Regression coverage

- Positive: same application and clerk; submission to court as soon as reasonably possible.
- Negative: submission names a different application identity.
- Negative: submission misses the statutory timing standard.

## Verification

Code commits: `9681e55f29f75f1035644d58fe492700d5780d75` (initial link), `0d277238d96f50ea1639e606204ce3e9d33c6bcb` (first proof projection adjustment), and `f6c4a9a272e26353c3ae46cce498db0cca388200` (explicit conjunction elimination). Initial CI [52345222099](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345222099) passed the Lean build but executable inventory rejected the implication projection. The theorem now destructures the conjunction and applies the statutory referral implication explicitly. Corrected code head `f6c4a9a272e26353c3ae46cce498db0cca388200`; exact-head full CI [52345545274](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345545274) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
