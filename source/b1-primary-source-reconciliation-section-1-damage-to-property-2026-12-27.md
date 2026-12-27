# B1 primary-source reconciliation — DVA section 1 "damage to property"

**DVA anchor:** s 1(1), definition of "damage to property"  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 6  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** exact original/replacement collation and Act-only semantic model accepted in exact-head full CI 52170531182.

## Source hierarchy

One unnumbered definition parent beneath s 1(1), with two top-level alternatives (a) and (b), followed by one shared property-nexus continuation applying to both.

## Semantic structure

- (a) wilful damaging or destruction of property;
- (b) threats to damage or destroy property;
- shared nexus: property belonging to, in the possession or under the control of the complainant, OR property in which the complainant has a vested interest.

The actual-damage route retains wilfulness. The threat route does not acquire a wilfulness condition. The four property relationships are alternatives and must be tied to the same complainant and property item.

## Act-only boundary

No criminal-law, property-law or other external definition is imported. The factual proposition establishing each statutory property relationship remains an evidence input. The model does not infer ownership, possession, control or vested interest from an external legal classification.

## Formalisation and tests

See `DVAActOnly/DamageToProperty.lean` and `source/dva-section1-damage-to-property-2026-12-27.md`. Tests cover both statutory mechanisms, each property nexus, actual-damage wilfulness, threat occurrence and same-complainant/same-property/actor identity links.
