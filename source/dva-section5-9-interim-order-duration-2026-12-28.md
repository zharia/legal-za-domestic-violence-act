# DVA section 5(9) — interim order duration until competent set-aside — 28 December 2026

## Statutory requirement

Section 5(9) provides that an interim protection order remains in force until set aside by a competent court.

## Act-only implementation

Added `DVASection5InterimOrderDurationFacts` and `DVASection5InterimOrderDurationQualifies` in `DVAActOnly/Section5And6ProtectionOrders.lean`.

The model composes the s 5(6) service-effect predicate: the same interim order must have been issued and notice of its existence and content served on the respondent before it can be effective. The duration predicate binds any set-aside event to that same order and makes the order remain in force exactly while it is effective and has not been set aside by a competent court. The competence requirement remains an opaque DVA qualification; no external court-law test is imported.

## Regression coverage

- Positive: an issued and served order remains in force while not set aside.
- Negative: a set-aside record naming a different order.
- Negative: the order is still marked in force after competent set-aside.
- Positive: after set-aside, the order is no longer in force.

## Scope boundary

Only DVA ss 5(6) and 5(9), together with the DVA s 5(2) order gateway, are consumed. External court legislation, procedure, regulations and prescribed forms remain excluded.

## Verification

Initial CI [52366391664](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366391664) found the final set-aside contradiction applied in the wrong direction; corrected to apply the derived negation to the set-aside fact. Corrected code head `c04f53c95404d3c2fdb6d36d5de616d897b3b1b5`; exact-head full CI [52366662374](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52366662374) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**