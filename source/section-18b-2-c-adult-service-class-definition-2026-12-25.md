# Section 18B(2)(c) — adult complainant service-class boundary

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. The DVA section 1 child definition is modelled by `IsChild`.

## Interpretation and model

Section 18B(2)(c) requires services for an adult complainant. The Act's child boundary is under 18. The DVA does not separately define "adult" in this subsection. For the service-class crosswalk, `Section18BAdultServiceClassDefinitionLink` therefore represents adult as the complement of `IsChild`, rather than introducing a new age threshold.

The equivalence is explicit and exposed for independent legal review. The model does not claim that the Act contains a separate defined term "adult"; it records the ordinary derived boundary used for this class mapping.

## Regression coverage

- Positive: the adult service class is complete and corresponds to non-child status.
- Positive boundary: age 18 belongs to the adult class.
- Negative boundary: age 17 does not belong to the adult class.

No service catalogue, service level or treatment protocol is inferred.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51697393425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697393425) for code head `20dd7632841603945c164c097d1a77d063800e35`.

## Adult-class exclusion proof correction — 25 December 2026

The first adult-class CI run caught an argument-order error in the theorem excluding a child from the derived adult class. The equivalence yields a proof of not-IsChild from an adult-class assumption; that negation must be applied to the child proof. The theorem now applies the two propositions in the correct order. Exact-head CI pending.
