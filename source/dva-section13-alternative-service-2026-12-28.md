# DVA section 13(1)(c) — court-authorised alternative service

**Date:** 28 December 2026  
**Provision:** DVA s 13(1)(c), substituted by Domestic Violence Amendment Act 14 of 2021, s 19  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 13; amendment collation: `source/section-13-exact-gazette-collation.md`.

## Statutory rule

Where the court is satisfied that service of any document cannot be effected in the prescribed manner, it may make an order allowing service to be effected in the form or manner specified in that order.

This is a conditional discretionary power. It is distinct from the ordinary service-agent/location/timing rule in s 13(1)(a) and the mandatory shared-residence personal hand-service rules in s 13(1)(b).

## Lean implementation

Added `DVAActOnly/Section13AlternativeService.lean` and integrated it into `DomesticViolenceActCore.lean`.

If an alternative-service order is made, the predicate requires:
- a court qualifying under the DVA's section 1 definition;
- the court's satisfaction that prescribed-manner service cannot be effected; and
- an alternative form or manner specified in the order.

The prescribed manner itself and the content of any prescribed service instrument remain opaque. The model does not import regulations or add an actor qualification to the alternative-service route.

## Regressions

Positive case: qualifying court, inability satisfaction and specified alternative form/manner. Negative cases: missing inability satisfaction and no alternative form/manner specified.

## Verification

The module and core integration are committed on `main`. Exact-head full CI is pending; this increment is not yet accepted.
