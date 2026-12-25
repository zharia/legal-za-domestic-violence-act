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


## Extension — other activated section 6 court powers

The same court-definition record now also composes with the activated s 6(2) opposed-hearing route, s 6(2A) interim-order non-appearance extension/discharge route, s 6(2B) no-interim new-date/discharge route, and s 6(3)(b) protected-questioning power. The court qualification is conditional on the corresponding hearing, non-appearance or questioning event; s 6(2A) retains the corrected discretionary-discharge polarity. Regressions exercise each route and a no-trigger s 6(2A) boundary with mismatched/unqualified court data, demonstrating that no court qualification is fabricated when that event does not occur.

The implementation now covers the identified court-definition uses in s 6(1), (1A), (2), (2A), (2B), (3)(b) and (4). It does not claim that every administrative act in s 6(5)–(6) is a judicial decision; those remain distinct clerk/service/capture duties.

**Expanded code head:** `eb55176700a621422919bcd640ecc62f3cdfb0b0`. Exact-head CI pending.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.


## Accepted bounded A5 link — all identified section 6 judicial routes

The combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed exact-head full CI [run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The accepted model binds the proceeding court, decision court and qualification record for s 6(1), (1A), (2), (2A), (2B), (3)(b) and (4), conditionally on the corresponding judicial event. Clerk/service/capture duties in s 6(5)–(6) remain distinct and are not misclassified as judicial decisions. This closes the identified s 6 court-definition consumer set; broader A5 reconciliation and real-world court/appointment/territorial evidence remain open.
