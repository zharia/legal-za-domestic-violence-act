# Section 1 “court” definition → section 8(1) warrant authorisation

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 8(1).  
**Primary source:** Act 14 of 2021 s 14(a), GG 45824, printed p. 48; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact operative wording is in `source/domestic-violence-act-116-of-1998.md` and `source/section-8-exact-gazette-collation.md`.

## Gap

The s 8(1) warrant-issue duty was represented by `Section8WarrantIssueFacts` and `Section8WarrantIssueDuty`, but did not link the court issuing the underlying s 5(2) or s 6 protection order, the court making the warrant authorisation/suspension order and the section 1 court qualification.

## Implementation

`Section8WarrantCourtDefinitionLink` and `Section8WarrantCourtDefinitionLinkedCompliant` now join those three court references by identity and require `IsDvaCourt`. The qualification is activated only when a s 5(2) or s 6 protection order has issued. The existing requirements that the warrant authorisation be in prescribed form and that execution be suspended subject to compliance are preserved unchanged.

## Regressions

- positive qualified DVA court and same-identity path;
- rejection of a non-Magistrates' Court;
- rejection of a warrant authorisation attributed to a different court; and
- no-order boundary: no qualification/identity event is fabricated when neither triggering protection order has issued.

The identity values are model correlation tokens, not authentication of a real court or proof of jurisdiction.

## Verification

Code head: `18a29631d45da9b3635c15695227812640f092cb`. Exact-head CI pending. This closes only s 8(1)'s court-definition use; s 8(3)'s clerk link remains a distinct actor qualification and s 8(4)–(6) SAPS-member duties are not court powers.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
