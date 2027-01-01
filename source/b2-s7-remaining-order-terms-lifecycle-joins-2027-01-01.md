# Batch 16B — remaining section 7 order terms joined to the s 5/s 6 protection-order lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 5, 6 and 7(1)–(3), 7(5), 7(1)(gA).  
**Module:** `DVAActOnly/Section7ProtectionOrderLifecycleJoin.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

U-209 established the common source-sensitive s 5/s 6 protection-order lifecycle and joined the s 7(1) prohibition context and s 7(4) emergency relief. Other order-bearing s 7 components carried their own order/source/court/party fields or inherited a prohibition context, but did not yet expose a direct lifecycle join.

## Correction

Added a common `DVASection7ProtectionOrderIdentityContextMatchesLifecycle` predicate. Added lifecycle joins for:
- s 7(2) additional conditions through their base prohibition context;
- s 7(1)(c) shared-residence prohibitions;
- s 7(3) housing-payment terms through the shared-residence prohibition facts;
- s 7(5) protected-person safeguards, binding order identity, source and complainant;
- s 7(1)(gA) electronic-communication terms through their prohibition context.

These joins reuse the U-209 source-sensitive full s 5 interim-order or s 6 final-order lifecycle. Existing statutory tests and conditionality remain in the underlying section 7 predicates. Added extraction theorems and active-core projections.

## Verification

Implementation commit: `eec9cdabae82e60de0c7e09b6d0b96722f717117`. Exact-head full CI is pending; close U-210 only after the DVA-only import boundary, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory pass.
