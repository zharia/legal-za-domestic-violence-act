# Batch 16B — disambiguate the underlying section for s 13 shared-residence service documents

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(3)(a), 5(4), 5(7)(c), 6(5)(a)–(b), 13(1)(b).  
**Modules:** `DVAActOnly/ClerkConsumersSections7To13.lean`, `Section13Section6LifecycleJoin.lean`, active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 13 shared-residence document-group constructors intentionally cover paired alternatives across sections 5 and 6: respondent-side documents under s 5(3)(a)/5(4) or s 6(5)(a), and complainant-side documents under s 5(7)(c) or s 6(5)(b). The s 13-to-s 6 lifecycle join selected the appropriate party/document branch but had no explicit field identifying which underlying section supplied the document. A section 5 record could therefore be presented to the s 6 join if its numeric document identity happened to coincide with an s 6 identity.

## Correction

Added `DVASection13DocumentSourceSection` and `documentSourceSection` to the shared-residence service facts. Existing base fixtures explicitly identify their documents as section 5. The s 6 lifecycle join now requires `.section6` in addition to the full s 6 issued-order/form/service/capture lifecycle and the existing same-document/recipient constraints. Added source extraction, non-s 6 rejection and active-core projections. The existing statutory document-group/recipient rules are unchanged.

## Source boundary

The new field is internal provenance metadata distinguishing the underlying section 5 or section 6 route. It does not alter the statutory document groups or add a service duty. The s 5 branch remains available in the base s 13 model; it is no longer eligible to satisfy an s 6-specific join solely through coincident numeric identities.

## Verification

Implementation commit: `18d6f072c3ad8d615f4df6ae4e24301ba563c87c`. Exact-head full CI passed at `18d6f072c3ad8d615f4df6ae4e24301ba563c87c`, [workflow 53201201795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53201201795), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-207 is closed** for this bounded s 13 source-section disambiguation.


## Follow-on route refinement — U-208

The initial section 5/section 6 discriminator was refined into three routes, and the s 5 interim-order and no-interim-order lifecycle joins were added. See `source/b2-s13-section5-interim-and-no-order-lifecycle-joins-2027-01-01.md`. Full CI passed at `d174268b04bfcd61fbf2da8ce66a3d2a6736665e` ([workflow 53202249541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202249541)).
