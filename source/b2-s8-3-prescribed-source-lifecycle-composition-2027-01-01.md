# Batch 16A/16B/16C — section 8(3) source-specific further-warrant lifecycle composed with prescribed affidavit

**Date:** 1 January 2027  
**Provision:** DVA s 8(3)  
**Modules:** `DVAActOnly/Section8PrescribedLink.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

U-216 bound the prescribed s 8(3) affidavit to a compliant prior-warrant lifecycle. U-217 bound the prior-warrant lifecycle to the source-specific s 5(2) interim-order or s 6 final-order lifecycle. Those two compositions could still be instantiated with distinct further-warrant fact records; the complete prescribed-affidavit evidence was not yet required to be the same record used by the source-specific s 5/s 6 composition.

## Correction

Added separate complete compositions for the s 5(2) and s 6 branches:

- `DVASection8Section5FurtherWarrantPrescribedLifecycleCompliant`
- `DVASection8Section6FurtherWarrantPrescribedLifecycleCompliant`

Each requires the source-specific prior-warrant/order/party lifecycle, the U-216 prescribed-affidavit/prior-warrant lifecycle, and exact equality between their underlying prior-warrant/further-warrant facts. Added extraction, detached-facts rejection and active-core projections for both statutory routes. All s 8(3) requirements remain conditional on the existing affidavit trigger.

## Verification

Implementation commits:
- `7f39abcb5b6d84ef5ddd5f164ebeb73e9ca6da23` — complete s 5/s 6 composition and detached-facts regressions.
- `4465366b7bf7f4746c6f69daf5cab551b788ff77` — active-core projections.

Exact-head full CI [53207322066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53207322066) passed all gates, including executable model inventory. **U-218 is accepted** for this bounded source-specific prescribed-affidavit composition.

## Remaining work

This closes only the final composition gap among the accepted U-215/U-216 prior-warrant and prescribed-affidavit links and U-217 source-specific order lifecycle. The wider Batch 16A–16F and U-157 work, legal interpretation/commencement holds and independent qualified South African legal review remain open. Project status remains **IN PROGRESS — NOT COMPLETE**.
