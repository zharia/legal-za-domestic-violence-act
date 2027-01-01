# Batch 16B — section 10(3) clerk notice joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 10(1)–(3)  
**Module:** `DVAActOnly/Section10Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

U-196 and U-197 joined the s 10 variation application and court decision to the actual s 6 final-order lifecycle. The s 10(3) clerk-notice model already bound the notice to the application/court-decision record and both parties, but the active core did not expose the complete s 6-to-s 10(3) notice chain.

## Correction

Added `DVASection10Section6ClerkNoticeLifecycleFacts` and its compliance predicate. It requires a compliant s 6 final-order lifecycle, compliant s 10 clerk-notice identity facts, an actual varied/set-aside outcome, and equality of the underlying s 10 application order/court/complainant/respondent identities with the s 6 lifecycle. Existing s 10(3) notice identity rules then prove the clerk court and both notice-recipient identities match the same s 6 order and parties. Added extraction and negative mismatch-rejection theorems for notice order and respondent. The active core exposes the joined notice result.

The composition preserves the statutory condition that the clerk-notice duty is triggered only when the protection order is varied or set aside; it does not require a notice where no such order is made.

## Verification

Code commits: `27c3c254138b4c958349db36f433b66fe8b86bcb` (clerk-notice composition) and `29385c099759303042c61be702a400a94ffd536e` (active-core projection). Exact-head full CI [53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed at code head `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-198 is closed** for this bounded s 10(3) clerk-notice continuity join.
