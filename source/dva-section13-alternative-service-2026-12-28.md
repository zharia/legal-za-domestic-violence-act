# DVA section 13(1)(c) — court-authorised alternative service

**Date:** 28 December 2026  
**Provision:** DVA s 13(1)(c), substituted by Domestic Violence Amendment Act 14 of 2021, s 19; retained s 13(2)  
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

## Retained section 13(2) — financial-assistance requirement

The retained subsection 13(2) requires the regulations contemplated in DVA s 19 to make provision for State financial assistance to either a complainant or respondent who lacks the means to pay fees for any service under the Act.

Added `DVAActOnly/Section13ServiceAndFees.lean` and integrated it into the Act-only core. The model requires the scheme to cover both statutory beneficiary classes and, for any service under the Act with a payable fee and a beneficiary lacking means, requires coverage for the relevant party class. It models the statutory requirement for the regulations to make provision; it does not assert that assistance is automatically paid to every qualifying person, and does not model regulations, procedures or fee schedules.

Positive/negative regressions cover both recipient classes, the lack-means trigger and the required regulatory provision. Exact-head full CI pending.
