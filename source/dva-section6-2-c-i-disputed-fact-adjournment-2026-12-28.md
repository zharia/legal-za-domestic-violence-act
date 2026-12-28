# DVA section 6(2)(c)(i) — disputed-fact adjournment — 28 December 2026

## Statutory requirement

Where a dispute of fact arises during the opposed hearing under s 6(2), the court may, on application by the complainant or respondent, adjourn the proceedings to any time and date, on terms and conditions the court deems appropriate, to afford the party concerned an opportunity to adduce further evidence.

## Act-only implementation

Added `DVASection6DisputedFactAdjournmentFacts`, `DVASection6DisputedFactAdjournmentPermitted` and `DVASection6DisputedFactAdjournmentCompliant` in `DVAActOnly/Section5And6ProtectionOrders.lean`.

The applicant is explicitly distinguished as complainant or respondent. The applicant's identity must match the corresponding DVA proceeding-party identity. The model requires the respondent to appear to oppose and a dispute of fact to exist before an adjournment is permitted. It preserves discretion: a valid application does not compel the court to adjourn. If an adjournment is made, it must identify a new time/date, record the court's terms and conditions, and afford the applicant party the opportunity to adduce further evidence.

## Regression coverage

- Positive complainant-application route.
- Positive respondent-application route.
- Positive exercise of discretion not to adjourn despite a valid application.
- Negative substituted applicant identity.
- Negative adjournment without a party application.
- Negative adjournment without a new time/date.
- Negative adjournment that does not afford the further-evidence opportunity.

## Scope boundary

This increment models only DVA s 6(2)(c)(i), within the Act 14 of 2021 s 11 substitution of s 6. It does not import the Magistrates' Courts Act 1944 content, procedural rules, prescribed forms or external evidentiary tests.

## Verification

Code commit: `ca235a72bf4403c6514efae3c37f5a682775ea20`. Exact-head full CI [52371456278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52371456278) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `ca235a72bf4403c6514efae3c37f5a682775ea20`. **Accepted.**
