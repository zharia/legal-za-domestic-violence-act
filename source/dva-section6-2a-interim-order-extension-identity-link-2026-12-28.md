# DVA section 6(2A)(a) — same interim-order extension and party continuity — 28 December 2026

## Statutory requirement

Under DVA s 6(2A)(a), where the respondent appears but the complainant does not, or both parties do not appear, on the s 5(3) return date, the court must extend the interim protection order and the return date. The clerk must notify the complainant, and must also notify the respondent where both parties were absent, in the prescribed form and manner. The notification content and form remain opaque.

## Act-only implementation

Added `DVASection6Section5_3NoShowLifecycleFacts` and `DVASection6Section5_3NoShowLifecycleCompliant` to `DVAActOnly/Section5And6ProtectionOrders.lean`.

The wrapper composes the existing s 6(2A) no-show duty with the DVA s 5(9) interim-order duration model, which itself composes s 5(6) service effectiveness and s 5(2) issuance. It binds:
- the interim order in the no-show record to the same order whose s 5(9) duration is established;
- the extended order to that same order identity;
- the complainant and respondent to the parties on the underlying s 5 application; and
- the no-show record's in-force condition to the order's established in-force state.

The existing distinction between respondent-appears/complainant-absent and both-absent is preserved. In the both-absent route, respondent notification remains mandatory; complainant notification, interim-order extension and return-date extension remain mandatory in both routes.

## Regression coverage

- Positive: both parties absent; same s 5 interim order extended, with both parties notified.
- Negative: extension substituted to a different interim-order identity.
- Negative: complainant identity substituted from the s 5 application.

## Scope boundary

Only DVA ss 5(2), 5(6), 5(9) and 6(2A)(a) are composed. Prescribed notice form/manner and content remain opaque. No external statute, regulation or prescribed form is imported.

## Verification

Code commit: `3bde826c475452bcbd02d67750ab5f19792b4f3a`. Exact-head full CI has not yet appeared in the Actions run listing. **Not accepted pending whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.**
