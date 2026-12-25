# Section 18B(2)(h) — risk-assessment route regressions

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(h), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; enacted wording is collated in `source/sections-18a-18b-exact-gazette-collation.md`.

## Formalisation refinement

The existing `Section18BRiskAssessmentComplete` predicate requires three cumulative features:
1. the manner of risk assessment is specified;
2. the assessment is specified as being in respect of a complainant; and
3. the further-services objective is expressed through direct provision or referral.

The statutory final limb is disjunctive. It permits direct provision, referral, or both; it does not require both routes and does not make them mutually exclusive.

## Regression coverage added

`DomesticViolence/Verification.lean` now explicitly tests:
- referral alone is sufficient when the assessment manner and complainant scope are specified;
- direct provision alone is sufficient on the same conditions;
- both routes are permitted;
- a named service route cannot cure omission of the assessment manner; and
- a named service route cannot cure omission of the complainant-specific scope.

The existing integrated-content negative test continues to reject omission of both further-service routes.

## Boundary

These tests formalise the enacted content categories only. They do not prescribe a clinical or actuarial risk instrument, scoring scale, mandatory risk factors, reassessment interval, referral destination, response deadline or service outcome. Those details cannot be inferred from s 18B(2)(h) without the actual directive text.

## Verification

Code commit: `85b18755255c279fce2001ec87ab34426a3230ad`. Exact-head workflow [51755782170](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51755782170) was queued at documentation time. No pass is claimed until the complete workflow, including the executable model inventory, succeeds.
