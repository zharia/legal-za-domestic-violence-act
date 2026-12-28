# DVA section 6(2B)(a)–(b) — no-interim-order disposition and party identity — 28 December 2026

## Statutory requirement

On the s 5(4) return-date track, where the complainant is absent but the respondent appears, or both are absent, s 6(2B)(a) permits the court, after due consideration of previously received s 5(1) evidence, either to set a new return date for an oral-evidence hearing or to discharge the matter. Under s 6(2B)(b), the clerk must notify the parties of the extended date only where the new-date option is selected.

## Act-only implementation

Added `DVASection6Section5_4NoShowApplicationLinkFacts` and `DVASection6Section5_4NoShowApplicationLinked` to `DVAActOnly/Section5And6ProtectionOrders.lean`.

The wrapper composes the existing s 6(2B) route predicate with the DVA section 1 respondent/domestic-violence evidence link. It binds the complainant and respondent identities in the no-show record to the same identities carried by the underlying application/evidence. The existing disposition alternatives remain intact: the new-date route requires the date, oral-evidence hearing and both-party notification in prescribed form/manner; the discharge route requires discharge but does not inherit the new-date notification duty.

## Regression coverage

- Positive: both parties absent; new oral-evidence date set and both parties notified.
- Positive: discharge route with no new-date notification.
- Negative: substituted complainant identity.
- Negative: substituted respondent identity.

## Scope boundary

Only DVA ss 5(1), 5(4), 6(2B)(a)–(b) and the DVA section 1 respondent/domestic-violence definitions are composed. Prescribed notification form and manner remain opaque. No external statutory tests or delegated instruments are imported.

## Verification

Initial code commit `53d4820f187bd671c98db5e3212957fe3370737c` exposed a theorem projection omission: the new-date notice theorem also needed to project the prior-evidence consideration conjunct. Corrected in code commit `25cf59aa59a1a1abdd75cbded9230ee87485b6ed`. Exact-head full CI [52388783825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52388783825) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
