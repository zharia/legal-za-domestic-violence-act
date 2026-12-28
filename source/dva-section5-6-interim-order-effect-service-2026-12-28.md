# DVA section 5(6) — interim protection order effect upon service — 28 December 2026

## Statutory requirement

Section 5(6) provides that an interim protection order takes effect on the date on which the respondent is served with notice of the existence and content of that order.

## Act-only implementation

Added `DVASection5InterimOrderEffectFacts` and `DVASection5InterimOrderEffectQualifies` in `DVAActOnly/Section5And6ProtectionOrders.lean`, which is already integrated into `DomesticViolenceActCore.lean`.

The predicate composes the DVA s 5(2) interim-order gateway and issuance with identity continuity for the issued order, served order and respondent. Effectiveness is equivalent to issuance plus service on the respondent of notice of both existence and content, with the effective date equal to the service date. The model does not import service mechanics or external rules.

## Regression coverage

- Positive: the issued order is the same order served on the respondent; notice of existence and content is served; effectiveness begins on that service date.
- Negative: a different order identity is served.
- Negative: the order is marked effective without service of existence and content.
- Positive: where that notice has not been served, the order is not effective.

## Verification history

The first exact-head build identified an incorrect direction when projecting the equivalence from effectiveness to the statutory service conditions; corrected to use the forward implication. The subsequent build identified missing unfolding of the DVA coercive-behaviour predicate in the respondent evidence fixture; the four s 5(6) fixture simplifier sets now unfold that predicate explicitly.

Corrected code head: `6c26463adf4f4fe1677f8d13d11f76520dc28fef`. Exact-head full CI [52365352290](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365352290) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## Scope boundary

Only DVA s 5(6) is formalised. No regulations, prescribed forms, external statutes, directives or service instruments are imported.