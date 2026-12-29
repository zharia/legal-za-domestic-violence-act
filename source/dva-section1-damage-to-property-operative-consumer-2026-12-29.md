# A5 Act-only consumer audit — damage to property operative link

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “damage to property”, as substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 6. Effective 14 April 2023 under Proclamation R.117 of 2023. Primary source/model reconciliation: `source/dva-section1-damage-to-property-2026-12-27.md`.

## Source-first semantic check

The definition has two alternatives: wilful damaging/destruction of property, OR threats to damage/destroy property. The property must belong to, be in the possession or under the control of the complainant, OR be property in which the complainant has a vested interest. The four property nexuses are alternatives, not cumulative. Actual wilful damage and threats remain distinct; the actual-damage wilfulness condition is not imported into the threat route. The actor is bound to the respondent, and property evidence is bound to the same complainant and property identities.

## Act-only operative consumer

The typed predicate in `DVAActOnly/DamageToProperty.lean` is composed by the section 1 domestic-violence umbrella. The umbrella preserves the form and same complainant identity. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression in `DVAActOnly/Section5And6ProtectionOrders.lean`: a threat to damage property in which the complainant has a vested interest, with the same complainant/property identities and actor/respondent identity, flows through the umbrella and respondent link into the interim-order prima-facie evidence gateway.

## Boundary

No external property-law, criminal-law or evidence definition is imported. The four property nexuses remain exactly the DVA's alternatives.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `a8af9d8345c27472bd59f2fe57264d51fa6d1df7`. Exact-head full CI [52414033278](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414033278) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `a8af9d8345c27472bd59f2fe57264d51fa6d1df7`. Accepted.
