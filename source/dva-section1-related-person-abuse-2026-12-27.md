# DVA section 1 related person abuse — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "related person abuse" in section 1(1), substituted by Act 14 of 2021, section 2. The exact Gazette wording is collated in `source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md`, Act 14/2021 s 2, GG 45824, printed page 14. The current working DVA text reproduces that definition and its final harm condition.

The module imports only the DVA-only domestic-violence form inventory and DVA section 1 related-person definition. It does not import or formalise any external enactment.

## Four statutory routes

The definition has four routes:

- (a) threaten the complainant with causing physical violence to, or damage to property of, a related person;
- (b) threaten a related person with physical violence or causing damage to that person's property;
- (c) threaten a related person with causing physical violence to, or damage to property of, the complainant; or
- (d) commit physical violence against, or cause damage to property of, a related person.

The concluding condition is common to all four: the actions must be such that, in the circumstances, they can be regarded as causing harm to the complainant.

## Formalisation

Added `DVAActOnly/RelatedPersonAbuse.lean`. Each route is represented separately. Threat routes require a threat and preserve the statutory physical-violence OR property-damage alternatives. The completed-act route preserves physical violence OR property damage without imposing a threat condition. The shared concluding harm condition is applied once across all four routes.

The facts record binds:
- the actor to the respondent identity;
- the related-person evidence to the same complainant identity; and
- the related-person evidence to the same related-person identity named in the route facts.

The DVA section 1 related-person definition remains the three-route union: family member, household member or a person in a close relationship with the complainant. No shared-residence requirement is added to the related-person definition.

## Regressions

Positive regressions cover each of the four routes, including the physical-violence and property-damage alternatives. Negative regressions reject:
- a threat route with neither threatened physical violence nor property damage;
- a completed-act route with neither physical violence nor property damage;
- failure of the common complainant-harm condition;
- related-person evidence for a different complainant; and
- actor/respondent identity mismatch.

## Verification

The module, core import and executable route inventory are under exact-head full CI. No completion claim is made until the full DVA-only build and executable inventory pass at the exact current code head.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports four route kinds. Exact-head full CI [52169554951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52169554951) passed at code head `a21c3121f38603a4dea10304d1a4625f4babb617`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
