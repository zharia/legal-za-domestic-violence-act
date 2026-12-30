# Section 7(2) — additional condition requires a subsection (1) order

**Date:** 30 December 2026  
**Current statutory unit:** s 7(2); AR-050  
**Source:** Act 116 of 1998, s 7(2), current amended text in `source/domestic-violence-act-116-of-1998.md`.  
**Status:** accepted current-Act semantic correction.

## Statutory dependency

Section 7(2) authorises an additional condition **in addition to any order referred to in subsection (1)**. The additional condition is therefore not a free-standing order route. It must be attached to a qualifying subsection (1) protection-order context and to the same order, court, complainant and respondent.

## Defect in the prior model

`DVASection7_2AdditionalConditionFacts` carried a protection-order identity and a section 5/6 source, but did not carry a qualifying subsection (1) context or require that a subsection (1) order had actually been made. The model could therefore accept an additional condition without establishing the statutory “in addition to” dependency.

## Correction

The facts record now carries:
- `baseProhibitionContext : DVASection7_1ProhibitionContextFacts`;
- `baseSection7_1OrderMade : Prop`.

The permission predicate requires the base context to qualify and binds its protection-order identity, source, court, complainant and respondent to the additional-condition record. It also requires the subsection (1) order-made proposition. The reasonable-necessity and DVA-court projections were updated for the stronger conjunction. A new projection theorem exposes the base-order requirement.

## Regression coverage

- Existing positive paragraph (a) additional-condition order: same section 6 base context and affirmative subsection (1) order.
- Existing positive paragraph (b) recommendation route: same section 5 base context and affirmative subsection (1) order.
- New negative: additional condition rejected where no subsection (1) order was made.
- New negative: additional condition rejected where the base order identity differs from the additional-condition order identity.
- Existing branch, conjunction, identity and reasonable-necessity regressions remain.

The printed conjunction interpretation under U-108 remains separately parameterised. This note does not select either reading of s 7(2)(a)(i)–(ii).

**Accepted code head:** `20ab570fd7a96e9b5b9630fd3b223a33d270563c`. Exact-head full CI [52686699011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686699011) passed all gates, including executable model inventory. Core projection theorems expose the base-context, base-order, court, reasonable-necessity and condition-evidence requirements. U-109 is resolved.
