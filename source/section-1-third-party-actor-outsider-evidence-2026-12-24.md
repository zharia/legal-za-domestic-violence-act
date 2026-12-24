# Section 1 third-party actor — outsider relationship evidence

**Date:** 24 December 2026  
**Statutory anchor:** Domestic Violence Act 116 of 1998, s 1(1), definition of “third-party actor”.  
**Issue:** U-086.

## Enacted structure

The definition requires the third-party actor not to be or have been in a domestic relationship with the complainant. That outsider condition is distinct from the respondent's involvement (conspired with, procured or used) and the actor's conduct (committed, allegedly committed or aided). The latter two groups remain alternatives.

The domestic-relationship definition contains six routes. A negative outsider conclusion cannot be inferred from the absence of a positive relationship record, nor from checking only one route.

## Model change

`DomesticRelationshipOutsiderEvidence` in `DomesticViolence/Definitions.lean` carries the actor and complainant identities and six separate negative route propositions:

1. marriage/civil union under law, custom or religion;
2. cohabitation in the nature of marriage;
3. parenthood or parental responsibility;
4. family relationship by consanguinity, affinity or adoption;
5. engagement, dating, customary or actual/perceived intimate relationship;
6. court-assessed close relationship with shared/formerly shared residence.

`DomesticRelationshipOutsiderEstablished` requires all six exclusions conjunctively. `ThirdPartyActorOutsiderDefinitionLink` and `ThirdPartyAttributionOutsiderLink` bind the evidence to the relevant actor and complainant identities and preserve the existing qualification/attribution predicates.

## Regression coverage

`DomesticViolence/Verification.lean` now includes:
- positive route-complete outsider evidence;
- independent rejection when each of the six route exclusions is absent;
- rejection of actor-identity mismatch;
- rejection of complainant-identity mismatch;
- positive linked definition-level and attribution-level examples.

The attribution example uses the conspiracy and aiding alternatives; the existing disjunctions for procurement/use and commission remain unchanged in the underlying predicate.

## Evidential and interpretive boundary

The Lean propositions are formal evidence inputs, not a claim that the repository authenticates real-world facts or that a court has made findings. The six-route contract makes the required evidential completeness explicit; the provenance, admissibility, standard of proof and actual factual assessment remain matters for the applicable proceedings and legal review. The close-relationship route is kept conjunctive with shared/formerly-shared residence, as required by the DVA domestic-relationship definition.

## Verification

Implementation commits:
- `46c390165428e81f4b478a13f2ab27c2626f503c` — model definitions.
- `1406b02b5a8813fc23fa1bb625d2dbd9e32e2563` — initial regression suite.
- `262702dd5de9a2b6cb21efb7a7950f2d3e95953c` — corrected outsider fixture polarity.
- `a121292ab100ba58976346fad91c53b5d07cce02` — independent negative regressions for all six routes.

Exact-head CI for the final code head is pending. Do not close U-086 until the full Lean build and executable model inventory pass.

## Remaining work

- Confirm exact-head CI for `a121292ab100ba58976346fad91c53b5d07cce02`.
- Review the section 1 definition-use audit for other consumers that still rely on abstract route or status propositions.
- Keep A1 source-authority reconciliation, A3 commencement evidence, the wider A5 consumer audit and independent South African legal review open.


**Verification correction (24 December 2026):** initial CI exposed a namespace-placement error in the appended definitions; the Lean build also confirmed that the model additions must reside inside `DomesticViolenceAct`. The verification examples were likewise moved into that namespace. The full Lean build had passed before the namespace correction was identified as the build blocker. Corrected code head: `6e78a2820de497e853e61c113f2641cfe416dcbd`. Exact-head CI is pending; do not treat earlier failures as acceptance.


**Verification progress (24 December 2026):** corrected core implementation and initial regression suite at code head `6e78a2820de497e853e61c113f2641cfe416dcbd` passed exact-head CI [51652148213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652148213), including full Lean build and executable model inventory. Additional independent regressions were then added to demonstrate that each respondent-involvement limb (conspiracy, procurement, use) and each actor-conduct limb (commission, aiding) remains independently available. The final expanded code head is `d2b939206c1468cf29d05c7616a6e544f6852459`; its build stage has passed and executable inventory is still running in [51652300281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652300281). U-086 remains open pending that exact-head result.


## Final exact-head acceptance — 24 December 2026

The expanded code head `d2b939206c1468cf29d05c7616a6e544f6852459` passed exact-head full CI [51652300281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51652300281), including Lean build and executable model inventory. This accepts the bounded definition-level and attribution-level links and the expanded regressions preserving all five attribution/conduct alternatives. U-086 is resolved within that scope. The six exclusion propositions remain formal evidence inputs; provenance, admissibility, factual assessment and judicial findings are not supplied by Lean.
