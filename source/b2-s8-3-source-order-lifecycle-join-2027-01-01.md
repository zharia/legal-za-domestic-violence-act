# Batch 16A/16B — section 8(3) further-warrant prior order joined to the source-specific s 5/s 6 lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(2), 6 and 8(3)  
**Module:** `DVAActOnly/Section8PrescribedLink.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

U-215 bound the s 8(3) further-warrant record to an actually issued s 8(1)/(2) warrant lifecycle, including its protection order and court. That warrant lifecycle could still be detached from the actual source-specific s 5(2) interim-order or s 6 final-order lifecycle. The s 8(3) complainant/respondent identities could likewise be unrelated to the actual parties in the selected s 5/s 6 order lifecycle.

## Correction

Added separate source-sensitive compositions:

- `DVASection8Section5FurtherWarrantLifecycleCompliant` for the s 5(2) interim-order route.
- `DVASection8Section6FurtherWarrantLifecycleCompliant` for the s 6 final-order route.

When the s 8(3) affidavit trigger is satisfied, each composition requires the relevant complete order lifecycle, matches the existing warrant's authorisation order and court, checks the correct s 1 source/use-context, and binds the further-warrant protection-order, complainant and respondent identities to the same source lifecycle. The trigger remains conditional; no further-warrant linkage is imposed when s 8(3)'s trigger is absent.

Added extraction theorems, wrong-order rejection theorems and active-core projections for both routes. The underlying U-215 requirement that the prior warrant was actually issued remains in force.

## Verification

Implementation commits:
- `8c2b40366334a271550f74f8ef123603c8572377` — source-specific s 5/s 6 composition.
- `111f9139cceb9583a02dddbbeb57fcb803ee83a3` — active-core projections.

Exact-head full CI [53206997115](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206997115) passed every gate, including executable model inventory. **U-217 is accepted** for this bounded source-specific s 5(2)/s 6 order and party composition.

## Remaining work

This closes only the source-specific prior-warrant/order/party composition if accepted by CI. Continue the full Act-wide Batch 16A–16F audit and U-157 reverse traceability. Statutory interpretation/commencement holds and independent qualified South African legal review remain open. Project status remains **IN PROGRESS — NOT COMPLETE**.
