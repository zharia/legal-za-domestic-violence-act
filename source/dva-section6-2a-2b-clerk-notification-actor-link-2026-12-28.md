# DVA section 6(2A)(a) and 6(2B)(b) — clerk notification actor identity — 28 December 2026

## Statutory requirements

Section 6(2A)(a) requires the clerk of the court to notify the complainant of the extended date, and also the respondent where both parties were absent, on the s 5(3) interim-order return-date track. Section 6(2B)(b) requires the clerk to notify the parties of the new date only where the s 5(4) no-interim track disposition selects a new oral-evidence date. The discharge alternative does not trigger that notice duty.

## Act-only implementation

Added `DVASection6Section5_3NoShowClerkLinkFacts` / `DVASection6Section5_3NoShowClerkLinked` and `DVASection6Section5_4NoShowClerkLinkFacts` / `DVASection6Section5_4NoShowClerkLinked` to `DVAActOnly/Section5And6ProtectionOrders.lean`.

For s 6(2A), the notification actor is always bound to a DVA-defined clerk with matching person identity, while the existing lifecycle retains the mandatory notice recipients for each absence route.

For s 6(2B), the DVA-defined clerk and actor identity are required conditionally on the new-date decision. The discharge route remains valid without importing a notification requirement.

External clerk appointment qualification remains an opaque cross-reference as required by the scope boundary.

## Regression coverage

- Positive s 6(2A) clerk notification by the same DVA-defined clerk.
- Negative s 6(2A) substituted notification actor.
- Positive s 6(2B) new-date notice by the same DVA-defined clerk.
- Negative s 6(2B) substituted notification actor.
- Positive s 6(2B) discharge route without imposing clerk notification.

## Verification

Initial code commit `468a586c646c6009633d13451405a50d5fdbbb36` exposed two identity-theorem projection issues: the s 6(2A) proof needed the reverse of the notification-actor equality, and the s 6(2B) proof needed to compose the clerk identity equalities explicitly. Both corrected in code commit `b63520729912bd47cab48da6b2b5f234caf28e73`. Exact-head full CI [52389406918](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52389406918) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
