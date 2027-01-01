# Batch 16B — section 8 warrant lifecycle joined to the section 5(2) interim-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(2)–(3)(c), 8(1), 8(4)–(6)  
**Module:** `DVAActOnly/Section8Section5LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 8(1) warrant model supports both s 5(2) interim and s 6 final protection orders. The s 6 final-order route was joined to its actual s 6 lifecycle under U-193. The s 5(2) route still needed an equivalent identity join: the s 8 warrant authorisation's order/court identity and any later handover respondent were not bound to the actual s 5 interim-order issuance/capture/notification record.

## Correction

Added `DVASection8Section5InterimOrderLifecycleFacts` and `DVASection8Section5InterimOrderLifecycleCompliant`. The composition requires:

- a compliant s 5(2) interim-order issuance, clerk notification and capture lifecycle;
- a compliant s 8 warrant lifecycle and an actually issued s 5(2) protection order;
- exact equality of s 8 authorisation order identity and s 5 interim-order identity;
- exact equality of s 8 authorisation court and s 5 application/issuing court;
- the s 8 order source to be `.section5Interim` and the s 6 use-context flag to be false; and
- when a warrant is handed to a SAPS member, the handover order and respondent must match the s 5 lifecycle and the full s 8 breach-response predicate must hold.

Added extraction and negative mismatch-rejection theorems for order and court, plus conditional respondent extraction and mismatch rejection. The active core exposes order/court/context and conditional respondent continuity.

Together with U-193, this covers both express s 8(1) routes without conflating their statutory use-contexts.

## Verification

Code commits: `29a780a62356f253f1e6660258af893f7d0d0ed7` (s 5-to-s 8 join module) and `8d8b43cc0e1246f89c020232815f1b99cf5f445f` (active-core projection). Exact-head full CI [53196441514](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53196441514) passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-194 is closed** for this bounded s 5(2)-to-s 8 identity join.

This does not close the global Batch 16 audit, U-157 substantive assurance, statutory interpretation/commencement holds or independent South African legal review.
