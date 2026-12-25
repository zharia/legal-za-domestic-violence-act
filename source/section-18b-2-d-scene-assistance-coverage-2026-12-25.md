# Section 18B(2)(d) — typed scene-assistance coverage

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. Exact collation: `source/sections-18a-18b-exact-gazette-collation.md`.

## Enacted requirement

Section 18B(2)(d) requires directives to provide for assistance to complainants and affected children from SAPS members or peace officers attending a domestic-violence incident.

## Formalisation

Replaced four independent Boolean fields with a typed inventory over the two statutory responder classes (SAPS member, peace officer) and two recipient classes (complainant, affected child). The required set is the four Cartesian combinations.

The coverage predicate requires the route list to have the required cardinality, every required responder/recipient pair to occur, and every listed route to specify assistance. This makes route order irrelevant while rejecting omissions and duplicate substitutions. It does not invent the nature, level, timing or service standard of assistance beyond the enacted subject matter.

## Regression coverage

- Positive: all four combinations.
- Negative: missing peace-officer/affected-child route.
- Negative: duplicate route substituted for a missing combination.
- Negative: route present but assistance not specified.

The model concerns the contents required of directives, not proof that a responder attended a particular incident or that assistance was actually delivered. It does not assert that SAPS members and peace officers are the same legal class.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51696027034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696027034) for code head `031587fd94e7e69eac102558726f447b580f035e`.

## Executable simplification-set completion — 25 December 2026

The scene-assistance route model introduces a named finite four-pair requirement list. The operational-content and integrated-directive regression simplification sets now unfold that list wherever Section18BSceneAssistanceComplete is reduced. This ensures the positive fixture and all surrounding content tests evaluate the four combinations rather than leaving the required-list constant opaque. Exact-head CI pending.

## Scene-assistance positive-proof correction — 25 December 2026

The first scene-assistance inventory run compiled the model but left the positive four-route fixture's required-pair membership proposition opaque inside the generic List.all simplification. Added a named proof for the concrete four-route fixture that unfolds the required route list before decision, and exposed that proof to the broader operational-content regressions. The negative missing/duplicate/unspecified route cases remain independently tested. Exact-head CI pending.
