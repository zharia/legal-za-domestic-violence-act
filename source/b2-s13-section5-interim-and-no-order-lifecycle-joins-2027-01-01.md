# Batch 16B — section 13 shared-residence service joined to the section 5 interim-order and no-order routes

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(3)(a), 5(4), 5(7)(c), 13(1)(b).  
**Module:** `DVAActOnly/Section13Section5LifecycleJoin.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

After U-207, the s 13 service record distinguished section 5 from section 6, and the s 6 join required section 6 provenance. The section 5 source value still conflated two materially different routes: an interim order issued (s 5(3)(a)/s 5(7)(c)) and no interim order issued (s 5(4)). The s 13 service facts therefore needed separate joins to the s 5 interim-order lifecycle and the s 5 no-order show-cause/return lifecycle.

## Correction

Refined `DVASection13DocumentSourceSection` into `.section5InterimOrder`, `.section5NoInterimOrder` and `.section6FinalOrder`. The s 6 join requires the specific `.section6FinalOrder` provenance. The base s 13 personal-service predicate also restricts `.section5NoInterimOrder` to the respondent-side document group; the s 5(7)(c) complainant-side group cannot be used when no interim order was issued.

Added two s 5 joins:

- **Interim-order route:** requires the full s 5 interim-order prescribed lifecycle and post-respondent service link. The respondent-side s 13 service binds to the s 5 order, respondent, service event and service actor. The complainant-side route binds to the same order, complainant, post-respondent service event and clerk.
- **No-interim-order route:** requires the s 5 no-order prescribed return lifecycle. The respondent-side s 13 service binds to the show-cause notice identity, service event, clerk and the primary respondent derived from the application evidence.

Both joins require the s 13 source-section discriminator and preserve the existing document-group and shared-residence rules.

## Verification

Implementation commit: `d3aaa2bcdae8097bccb7393025868c0ff3c48240`. Exact-head full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e`, [workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-208 is closed** for this bounded s 13 route-lifecycle integration.
