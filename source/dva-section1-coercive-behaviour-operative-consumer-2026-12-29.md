# DVA section 1 coercive behaviour — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “coercive behaviour”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 4. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition note: `source/dva-section1-coercive-behaviour-2026-12-27.md`.

## Source-first semantic check

The definition has two alternatives: compelling or forcing the complainant to abstain from doing something they have a lawful right to do; or compelling or forcing the complainant to do something they have a lawful right to abstain from doing. Each route requires both compulsion/force and the lawful-right condition corresponding to the selected alternative. The definition does not add repetition, a course-of-conduct or a separate effect requirement.

The typed facts carry no separate actor-identity field. The form therefore does not invent an actor/respondent identity equality; respondent attribution remains governed by the DVA's respondent and third-party actor provisions and the operative respondent evidence link.

## Act-only operative consumer

The typed predicate is consumed by the section 1 domestic-violence umbrella, which binds the form and complainant identity. It is also exercised in the s 5(2) interim-order gateway and s 6 capture lifecycle. The existing s 5 fixture covers the first lawful-choice alternative. Added a second positive s 5(2) regression for compelling the complainant to do something they have a lawful right to abstain from doing. Both alternatives are now exercised through the operative interim-order evidence gateway.

## Boundary

The lawful-right propositions remain explicit evidence inputs; no external statute, general legal test or case-law gloss is imported. No actor field is added to the typed definition.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `ae9c53b15a129201b86556bed7e7acec13916bcb`. Exact-head full CI pending.
