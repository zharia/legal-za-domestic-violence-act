# Batch 16B — s 6(6)(a) forwarding clerk bound to the qualified lifecycle clerk

**Date:** 1 January 2027  
**Provision:** DVA s 6(6)(a).  
**Module:** `DVAActOnly/Section6CaptureLifecycle.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 6 lifecycle already qualified a forwarding clerk under the DVA s 1 clerk definition and bound that clerk to the capture clerk. The s 6(6)(a) forwarding record separately carried its own forwarding-clerk identity. The lifecycle did not bind the actual forwarding record's clerk to the qualified clerk, allowing a different or unset actor identity to sit on the forwarding record.

## Correction

The lifecycle now requires the forwarding record's `forwardingClerkIdentity` to equal the lifecycle's `forwardingClerkIdentity`, which is already bound to the qualified s 1 clerk facts and capture clerk. The forwarding duty requires a positive identity when the final order is issued. Added extraction and mismatch-rejection theorems and active-core projections. Positive and negative forwarding-duty fixtures now identify the forwarding clerk explicitly so the tests isolate the intended condition.

## Verification

Implementation commit: `4b90de10bdcd29dc70695bab595138e3de929f2a`; court-projection repair: `100d2f54cf2685f91aacec8f2095a752b1788be0`. Exact-head full CI is pending; close U-205 only after the DVA-only import boundary, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory pass.
