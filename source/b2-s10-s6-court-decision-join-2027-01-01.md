# Batch 16B — section 10 court decision joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 10(1)–(2)  
**Module:** `DVAActOnly/Section10Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

U-196 joined the s 10 variation application to the actual s 6 final-order lifecycle. The subsequent s 10 court-decision model consumes the application and ties the court order to the application order identity, but the active core did not expose the complete s 6-to-s 10 court-decision chain. The court decision and resulting varied/set-aside order therefore lacked an explicit end-to-end join to the original s 6 final order and parties.

## Correction

Added `DVASection10Section6CourtDecisionLifecycleFacts` and its compliance predicate. It requires a compliant s 6 final-order lifecycle, a compliant s 10 court decision, an actually issued court order and application, and equality of the application order/court/complainant/respondent identities with the s 6 lifecycle. The resulting court-order protection-order identity is also required to equal the same s 6 final-order identity. Added extraction and negative mismatch-rejection theorems for the application order and resulting court-order identity. The active core exposes the complete joined result.

The composition preserves s 10(2)'s discretionary court power and the existing material-change, good-cause, proper-service and applicant-role conditions. It does not compel a court to grant variation or set-aside relief.

## Verification

Code commits: `a4cbfcb77690959760682dc39e34f0ba119d684f` (court-decision composition) and `d925f5b30aba41ef132deca70eea167bd4c2c6ba` (active-core projection). Exact-head full CI [53197364444](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53197364444) passed at code head `d925f5b30aba41ef132deca70eea167bd4c2c6ba`, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-197 is closed** for this bounded s 10 court-decision continuity join.
