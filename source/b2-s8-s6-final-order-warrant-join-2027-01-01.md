# Batch 16B — section 8 warrant lifecycle joined to the section 6 final-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6), 8(1), 8(4)–(6)  
**Module:** `DVAActOnly/Section8Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

After correcting the s 8(1) statutory route, a separate cross-section identity gap remained. The s 8 warrant lifecycle carried its own protection-order and court identities, while the s 6 final-order lifecycle carried the final-order, respondent and issuing-court identities. The s 8 warrant model did not prove that its section 6 warrant authorisation concerned the same final order and court as the s 6 lifecycle. When the warrant was handed to a SAPS member, the handover respondent was not joined to the respondent in the s 6 service lifecycle.

## Correction

Added `DVASection8Section6FinalOrderLifecycleFacts` and `DVASection8Section6FinalOrderLifecycleCompliant`. The composition requires:

- a compliant s 6 final-order lifecycle;
- a compliant s 8 warrant lifecycle and an actually issued s 6 protection order;
- exact equality of s 8 authorisation order identity and s 6 final-order identity;
- exact equality of s 8 authorisation court and s 6 issuing court;
- the s 8 order source to be `.section6Final` and the s 8 use-context flag to be true; and
- when a warrant is handed to a SAPS member, the handover order and respondent to match the s 6 lifecycle and the full s 8 breach-response predicate to hold.

Added extraction and negative mismatch-rejection theorems for order and court, plus conditional respondent extraction and mismatch rejection. The active core exposes order/court/context and conditional respondent continuity.

The join does not impose the s 6 route on s 5(2) interim orders. It is a dedicated section 6 branch; the s 5(2) route remains separately represented in the s 8(1) model.

## Verification

Code commits: `7235994e06ae56bac696c5012460c965f336c89d` (join module), `11f30a49c89e8cbc7564d35cf4933891573f964d` (active-core projection), and `d30edd4d1baa33e38a8418d04df74ca559f6a086` (negative respondent mismatch theorem). Exact-head full CI [53196258747](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196258747) passed at code head `d30edd4d1baa33e38a8418d04df74ca559f6a086`, including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-193 is closed** for this bounded s 6-to-s 8 identity join.

This bounded composition does not close the global Batch 16 audit, U-157 substantive assurance, statutory interpretation/commencement holds or independent South African legal review.
