# Batch 16C/16D — section 8(3) prescribed affidavit bound to the existing-warrant lifecycle

**Date:** 1 January 2027  
**Provision:** DVA s 8(3)  
**Modules:** `DVAActOnly/Section8PrescribedLink.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 8(3) prescribed-affidavit link and the further-warrant-to-existing-warrant lifecycle composition were separate predicates. The prescribed link could therefore refer to a different further-warrant fact record from the one whose existing warrant was shown to have been issued and remained connected to the s 8(1)/(2) lifecycle.

## Correction

Added `DVASection8FurtherWarrantPrescribedExistingLifecycleCompliant`, composing the accepted U-215 prior-warrant lifecycle with the existing s 8(3) prescribed-affidavit link and requiring exact equality of their underlying further-warrant facts. The existing prescribed-link predicate preserves the s 8(3) trigger, so the prescribed affidavit requirement remains conditional. Added an extraction theorem, a negative theorem rejecting detached facts, and an active-core projection.

## Verification

Implementation commits:
- `ee055efc1a9a24a73d426045edad1639c4294442` — prescribed-affidavit/prior-lifecycle composition and mismatch rejection.
- `2f980515bc4c47ea313dd640ccef7ba77ef7b2c9` — active-core projection.

Exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859) passed all gates, including the executable model inventory. **U-216 is accepted** for this bounded prescribed-affidavit/lifecycle composition.

## Remaining work

This closes only the detached prescribed-affidavit facts path. The further-warrant lifecycle still needs source-sensitive joins to the actual s 5(2) interim or s 6 final-order lifecycle and a complete Act-wide Batch 16/U-157 review. Statutory interpretation/commencement holds and independent qualified South African legal review remain open. Project status remains **IN PROGRESS — NOT COMPLETE**.
