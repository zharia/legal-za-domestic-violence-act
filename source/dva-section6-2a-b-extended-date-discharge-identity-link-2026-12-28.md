# DVA section 6(2A)(b) — extended-date discharge linked to same order and complainant — 28 December 2026

## Statutory requirement

Under s 6(2A)(b), the court may discharge the interim protection order if the complainant does not appear on the extended return date. The power is discretionary; it is not an automatic consequence of absence.

## Act-only implementation

Added `DVASection6ExtendedDateDischargeLifecycleFacts` and `DVASection6ExtendedDateDischargeLifecycleCompliant` to `DVAActOnly/Section5And6ProtectionOrders.lean`.

The discharge is composed with the s 6(2A)(a) extension lifecycle. The discharged order is bound to the same interim order previously extended; the absent complainant is bound to the same complainant identity carried by the s 5 application and s 6(2A) lifecycle. The existing permission predicate continues to require complainant absence and an actual court discharge, preserving the discretionary character.

## Regression coverage

- Positive: discharge of the same extended interim order after complainant absence.
- Negative: discharge identity substituted to a different order.
- Negative: absent complainant identity substituted.

## Verification history

Initial code head `bf321ea1418c0ee44d31163d2dde3b593493e7c5` exposed incorrect theorem projections in the identity-continuity theorem. Corrected in code head `d42df4a392aa113498a682c625d9f05ccc598aea`. The subsequent exact-head full CI [52388783825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52388783825), at code head `25cf59aa59a1a1abdd75cbded9230ee87485b6ed`, passed all full gates, including executable model inventory. **Accepted.**

## Scope boundary

Only DVA ss 5(2), 5(6), 5(9), 6(2A)(a) and 6(2A)(b) are composed. External court competence, prescribed forms and notice content remain outside the model.
