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

Code commits: `9681e55f29f75f1035644d58fe492700d5780d75` (initial link) and `0d277238d96f50ea1639e606204ce3e9d33c6bcb` (conditional-duty proof projection correction). Exact-head full CI [52345222099](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52345222099) was queued at the time of this note. Acceptance is pending full Lean build and executable model inventory.
