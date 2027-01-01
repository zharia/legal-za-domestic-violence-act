# Batch 16B — s 6(6)(a) forwarding clerk bound to the qualified lifecycle clerk

**Date:** 1 January 2027  
**Provision:** DVA s 6(6)(a).  
**Module:** `DVAActOnly/Section6CaptureLifecycle.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 6 lifecycle predicate already carried the equality between the forwarding record's clerk identity and the qualified lifecycle clerk identity, and the forwarding duty had a positive-identity guard. However, the active core did not expose the whole-lifecycle equality as an explicit extraction/rejection pair, and the negative forwarding-station fixture also lacked an explicit clerk identity, so that regression did not isolate the station mismatch.

## Correction

Added whole-lifecycle extraction and mismatch-rejection theorems and active-core projections for the existing equality between the forwarding record's clerk and the qualified/capture clerk. The positive and negative forwarding-duty fixtures now identify the forwarding clerk explicitly where appropriate, so the zero-identity and wrong-station regressions isolate their intended conditions. No new actor qualification rule was introduced.

## Verification

Implementation commit: `4b90de10bdcd29dc70695bab595138e3de929f2a`; court-projection repair: `100d2f54cf2685f91aacec8f2095a752b1788be0`. Exact-head full CI passed at `2a0a7b1bd5e17ca760f0945d9a887d1f576aa8cb`, [workflow 53200217900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200217900), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-205 is closed** for this bounded s 6(6)(a) clerk-identity traceability/regression increment.
