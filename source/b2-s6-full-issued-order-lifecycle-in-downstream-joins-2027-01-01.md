# Batch 16B — require the complete s 6 issued-order/form/service/capture lifecycle in downstream joins

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(1), 6(1A), 4, 5(5)–(6) and the downstream s 8–10 and s 13 joins.  
**Modules:** `DVAActOnly/Section8Section6LifecycleJoin.lean`, `Section9WeaponSeizure.lean`, `Section9Section6StationCommanderJoin.lean`, `Section10Section6LifecycleJoin.lean`, `Section13Section6LifecycleJoin.lean`.

## Finding

The cross-section joins for s 8 warrant/breach response, s 9 notification and station-commander decision, s 10 variation/decision/clerk notice, and s 13 shared-residence service accepted the base `DVASection6FinalOrderCaptureLifecycleCompliant`. That base predicate established service, forwarding, repository capture and document identity continuity, but did not itself require the separately formalised route-specific s 6 final-order issuance/form lifecycle.

The repository already had `DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant`, which composes the s 6 base lifecycle with the s 6 final-order facts, route-specific prescribed-form evidence, service prescribed-manner evidence and forwarding prescribed-manner evidence, and binds the order's court, parties, identity and issuance status to the lifecycle. The downstream joins were not requiring this stronger composition.

## Correction

Each downstream cross-section join now carries the s 6 service-prescribed, forwarding-prescribed and final-order-prescribed link facts and requires `DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant` rather than the base lifecycle alone. This closes the detached-order path: a downstream s 8/9/10/13 event can no longer be joined merely to a service/capture record that asserts a final-order trigger without also satisfying the actual s 6 order issuance and route-specific prescribed-form/service/forwarding links.

## Verification

Implementation commit: `e863ddf27ead92ff3f901d4916e4dba0f1c2f48d`. Exact-head full CI passed at `e863ddf27ead92ff3f901d4916e4dba0f1c2f48d`, [workflow 53199425691](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53199425691), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete Lean build and executable model inventory. **U-203 is closed** for this bounded downstream lifecycle-strengthening gap.
