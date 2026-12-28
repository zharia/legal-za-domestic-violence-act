# A5 Act-only consumer audit — related person abuse operative link

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definitions of “related person” and “related person abuse”, as inserted/substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 14–16. Effective 14 April 2023 under Proclamation R.117 of 2023. Source hierarchy and four-route semantics are reconciled in `source/b1-primary-source-reconciliation-section-1-related-person-abuse-2026-12-27.md` and `source/dva-section1-related-person-abuse-2026-12-27.md`.

## Source-first semantic check

The related-person-abuse definition has four routes:
- threat to the complainant with physical violence to, or property damage of, a related person;
- threat to a related person with physical violence or damage to that person's property;
- threat to a related person with physical violence to, or damage to property of, the complainant; and
- completed physical violence against, or property damage to, a related person.

Threat is required for the first three routes, not the completed-act route. The violence/property-damage alternatives are disjunctive. The concluding condition that the actions can in the circumstances be regarded as causing harm to the complainant is common to all four routes.

The related-person qualification is separately defined by the DVA: family member OR household member OR court-assessed close relationship. The close-relationship route requires the valid assessment and same parties; it does not inherit the separate domestic-relationship shared/formerly-shared-residence condition. The related-person-abuse predicate binds the same complainant and related person identities and binds the actor to the respondent.

## Act-only operative consumer

The typed predicate in `DVAActOnly/RelatedPersonAbuse.lean` is composed by `DVAActOnly/DomesticViolenceUmbrella.lean`. The umbrella preserves the form, complainant identity and typed predicate. Generic statutory consumers are the DVA complainant/respondent qualification, s 4 application qualification and ss 5–6 interim/final protection-order evidence.

Added a positive s 5(2) regression in `DVAActOnly/Section5And6ProtectionOrders.lean`: a threat to the complainant involving violence to a family-related person, with the same actor/respondent and related-person/complainant identities and the common harm-capability condition, flows through the section 1 umbrella and respondent link into the interim-order prima-facie evidence gateway.

The separate “related person” defined term also has its own identified consumers (harassment, sexual harassment, s 7(5), s 8(5), s 9(1) and s 18(1)); those are not misclassified as consumers of the “related person abuse” form itself.

## Boundary

No external criminal-law definition of violence, property damage, threat or harm is imported. The common harm-capability assessment remains an explicit fact. No shared-residence requirement is added to the related-person definition.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`. Exact-head full CI [52412743964](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412743964) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `0dfbed77c803eb8cd6eb881eff7c77f110069575`. Accepted.
