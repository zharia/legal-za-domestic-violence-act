# Section 1 “court” definition → section 6 final-order decisions

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 6(1), (1A) and (4).  
**Primary source:** Act 14 of 2021 s 11, GG 45824, printed pp. 40–42 (whole-section substitution of s 6); commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact replacement text and page-image disposition: `source/section-6-exact-gazette-collation.md`.

## Gap

The final-order routes were modelled in `FinalOrders.lean`, but the court that issues a final order was not joined to the s 1 DVA-court qualification. This left the three mandatory final-order routes without a definition-use link.

## Implementation

`Section6FinalOrderCourtDefinitionLink` and `Section6FinalOrderCourtDefinitionLinked` bind the court conducting the proceeding, the final-order decision-maker and the qualification record to one court identity, and require `IsDvaCourt`.

Three route-specific wrappers preserve the distinct statutory thresholds without merging them:

- s 6(1): respondent non-appearance after an interim order, proper service and prima facie evidence;
- s 6(1A): respondent non-appearance on the no-interim route, proper service, hearing, consideration of prior/further evidence and a balance-of-probabilities finding;
- s 6(4): completed opposed hearing and a balance-of-probabilities finding.

The wrappers do not alter the underlying statutory thresholds. They bind the final-order decision to the defined court only for these positive mandatory-issue routes.

## Regressions

Positive examples cover all three routes. Negative examples reject a non-Magistrates' Court and a final-order decision attributed to a different court from the proceeding.

Identity values are model correlation tokens, not authentication of a real court, proof of territorial jurisdiction or proof of judicial appointment.

## Verification

Code head: `e180623560b7bc69c45290f1b7667b7beb94ca0c`. Exact-head CI pending. This closes only the s 6(1), (1A) and (4) final-order court-definition link; other s 6 court powers and the broader A5 audit remain open.
