# Batch 16B — section 6 service record bound to the captured final-order identity

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)–(6)  
**Module:** `DVAActOnly/Section6CaptureLifecycle.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 6 final-order capture lifecycle bound the respondent-side service document, complainant-side service order, complainant-side warrant, police forwarding order and captured final order to the lifecycle's `finalOrderIdentity`. The underlying `DVASection6FinalOrderServiceFacts.finalOrderIdentity`, however, was not explicitly joined to that same identity. The s 6 prescribed-manner evidence link consumes the service facts' order identity, so a locally compliant service-manner record could refer to a different order from the lifecycle's captured/forwarded final order.

## Correction

The lifecycle predicate now requires `serviceFacts.finalOrderIdentity = finalOrderIdentity`. Added extraction and mismatch-rejection theorems and active-core projections. The existing positive lifecycle fixture already uses the same identity; no statutory service conditions or actor rules were changed.

## Source/model boundary

This is an internal record-continuity requirement between the s 6(5) service record and the s 6(6) forwarding/capture lifecycle. It does not add a new service duty, statutory numeric identifier or additional court procedure.

## Verification

Implementation commit: `f38b9b30b44aa4510d9516258a562a7943fcdcec`. Exact-head full CI passed at `f38b9b30b44aa4510d9516258a562a7943fcdcec`, [workflow 53198956564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198956564), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-202 is closed** for this bounded s 6 service-order continuity gap.
