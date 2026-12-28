# A5 Act-only consumer audit — economic abuse open-texture completion

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “economic abuse”, as substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 8. Effective 14 April 2023 under Proclamation R.117 of 2023. The original/current wording, nested paragraph hierarchy and “includes” wording are recorded in `source/section-1-damage-to-property-economic-abuse-exact-collation.md` and `source/b1-primary-source-reconciliation-section-1-economic-abuse-2026-12-25.md`.

## Finding

The Act-only module `DVAActOnly/EconomicAbuse.lean` previously represented the four top-level paragraph routes (a)–(d), with paragraph (d)'s two alternatives represented by a target type inside the coercion constructor. It preserved each explicit route's conjunctions/disjunctions and permission/necessity conditions, but it did not preserve the definition's non-exhaustive opening word **“includes”**.

The broader legacy model in `DomesticViolence/Definitions.lean` already had an `otherIncludedEconomicAbuse` constructor, but that mixed-scope model did not close the gap in the DVA-only core. The Act-only evidence union therefore required its own open route.

## Act-only correction

Added `DVASection1EconomicOtherIncludedFacts` and the `.otherIncluded` constructor to `DVASection1EconomicAbuseEvidence`. Its only substantive input is `otherConductFallsWithinEconomicAbuseMeaning`, an explicit externally supported characterisation. The model does not invent an additional element or allow the residual route to relax the explicit paragraph (a)–(d)(ii) conditions.

Updated `DVAActOnly/DomesticViolenceUmbrella.lean` so the open route:
- maps to the economic-abuse domestic-violence form;
- carries the same complainant identity into the umbrella; and
- delegates qualification to the explicit external-characterisation input.

Added positive and negative umbrella regressions: the open route qualifies when the characterisation is supported, fails when it is absent, and cannot be used with a mismatched umbrella complainant identity.

## Operative consumer disposition

The Act-only source/code search found direct calls to `DVASection1EconomicAbuseQualifies` in the typed module and the section 1 domestic-violence umbrella; no separate economic-abuse-specific downstream statutory predicate was identified. The umbrella itself is consumed by the DVA's generic operative domestic-violence pathways, including:
- s 1 complainant qualification, which requires the complainant's DVA domestic relationship and typed domestic-violence evidence;
- s 1 respondent/typed-evidence attribution, which binds the same complainant and any actor identity supplied by the selected form;
- s 4 application/complainant qualification; and
- ss 5–6 interim/final protection-order evidence pathways.

Added a specific positive s 5(2) regression in `DVAActOnly/Section5And6ProtectionOrders.lean` proving that the open economic-abuse route composes through the typed umbrella and respondent link into the interim-order prima-facie evidence gateway. This verifies the residual route is not merely declared but is carried to an operative DVA consumer.

## Scope boundary

The open route does not decide whether particular conduct legally falls within “economic abuse”; that remains an evidential/interpretive input. No regulations, prescribed forms, external statutes or case-law tests are imported. The five explicit statutory subroutes (a), (b), (c), (d)(i), (d)(ii) remain distinct and retain their own internal qualifiers. No general “unreasonableness” element is added.

## Verification

Code changes: `DVAActOnly/EconomicAbuse.lean`, `DVAActOnly/DomesticViolenceUmbrella.lean`, `DVAActOnly/Section5And6ProtectionOrders.lean`. Exact-head full CI [52411522322](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52411522322) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `2827de4e1a608a5c9e7653202f4793faa738f425`. Accepted.
