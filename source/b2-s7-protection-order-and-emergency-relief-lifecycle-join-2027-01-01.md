# Batch 16B — section 7 protection-order context and emergency relief joined to the s 5/s 6 lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 5, 6 and 7(1)–(4).  
**Module:** `DVAActOnly/Section7ProtectionOrderLifecycleJoin.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

Section 7 prohibition context already carried a protection-order identity, source section, court and parties. Section 7(4) emergency monetary-relief facts carried court and party identities but no protection-order identity. Neither context was required to resolve to the actual s 5 interim-order or s 6 final-order lifecycle, so a locally compliant s 7 context/relief record could remain detached from the protection order that carries it.

## Correction

Added a source-sensitive `DVASection7ProtectionOrderLifecycleFacts` that selects either the full s 5 interim-order prescribed lifecycle or the full s 6 final-order form/service/forwarding/capture lifecycle and binds protection-order identity, court, complainant and respondent. Added a prohibition-context lifecycle join. Added `protectionOrderIdentity` to s 7(4) emergency monetary-relief facts and a join requiring the relief order to use the same protection order, court and parties. Added extraction and wrong-order rejection theorems and active-core projections.

## Source boundary

The source discriminator remains the existing s 7 distinction between s 5 and s 6 protection orders. The new joins do not change the s 7(4) financial-needs test, relief categories, court discretion or civil-judgment effect.

## Verification

Implementation commit: `09fadc30beb09337050fcf44d64b08c46f065e33`. Exact-head full CI passed at `09fadc30beb09337050fcf44d64b08c46f065e33`, [workflow 53202589563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202589563), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 is closed** for this bounded s 7 context/emergency-relief lifecycle link.
