# Batch 16B — section 9(4)(b) station-commander decision joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 9(4)(a)–(b)  
**Module:** `DVAActOnly/Section9Section6StationCommanderJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

U-189 joined the s 9(4)(a) clerk notification to the actual s 6 final-order lifecycle. The s 9(4)(b) station-commander decision consumes that notification, but there was no explicit end-to-end composition exposing the same order/respondent/court continuity through the station-commander decision itself. The decision predicate locally bound the station commander and respondent to the notification, but the active core did not prove the combined s 6-to-s 9(4)(b) chain.

## Correction

Added `DVASection9Section6StationCommanderDecisionLifecycleFacts` and its compliance predicate. It requires a compliant s 6 final-order lifecycle, a compliant s 9(4)(b) station-commander decision, and equality of notification order identity, respondent identity, issuing court and final-order trigger with the s 6 lifecycle. Added positive extraction and negative mismatch-rejection theorems for order, respondent and court. The active core exposes the joined result.

The existing s 9(4)(b) station-commander duties remain unchanged: receipt of notification, relevant station commander status, firearm-authorisation determination, s 102 fitness determination, notification to the National Commissioner and faithful reporting of the unfitness decision.

## Verification

Code commits: `82bb70c389c0748c6b7a87ae02b7c59e03ec8666` (s 9(4)(b) lifecycle join) and `578217bc5ced37f3d5f9086c413cbcc0b44bc2a7` (active-core projection). Exact-head full CI is pending; do not close U-195 until the DVA-only boundary, proof-hole scan, pinned toolchain, full Lean build and executable model inventory pass.
