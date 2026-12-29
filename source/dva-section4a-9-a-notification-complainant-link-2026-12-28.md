> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(9)(a) — clerk notifications linked to the DVA complainant and captured records — 28 December 2026

## Statutory requirement

Section 4A(9)(a) requires the clerk to notify the complainant of the monitoring-application outcome; where a monitoring notice is issued, the clerk must forward a certified copy and notify the complainant on service of the notice on the respondent or receipt of the respondent's return of service. The form and manner remain the DVA's opaque prescribed cross-reference.

## Act-only implementation

Added `DVASection4AClerkNotificationComplainantLinked` to `DVAActOnly/Section4CaptureLifecycle.lean`.

The link:
- consumes the existing s 4A(9)(a) clerk notification duty;
- requires the notification recipient to be the actual DVA section 1 complainant, not merely an untyped recipient;
- binds the notification clerk to the same clerk used by the s 4A(9)(b) capture lifecycle;
- binds an issued monitoring notice to an identity in the notice capture inventory; and
- binds the service/return notification trigger to a respondent return in that lifecycle's capture inventory.

The model retains the prescribed form/manner as opaque and imports no external legal tests or instrument content.

## Regression coverage

- Positive: the child-in-care complainant identity is used consistently for outcome and service notifications; the notice and respondent return are present in the captured inventories.
- Negative: substituting the primary complainant for the child complainant is rejected.
- Negative: a notice identity absent from the captured notice inventory is rejected.

## Verification

Code commit: `5f5aaec410be858457dbba280f3e24aac1603e0f`. Exact-head full CI [52344823812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344823812) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
