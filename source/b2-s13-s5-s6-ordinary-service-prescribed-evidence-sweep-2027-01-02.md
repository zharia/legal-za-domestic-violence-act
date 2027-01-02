# Batch 16B/16E — U-243–U-246: prescribed evidence for s 5/s 6 ordinary service

**Date:** 2 January 2027  
**Provisions:** DVA ss 5(2), 5(3)(a), 5(4)(a), 6(5)(a), 13(1)(a)  
**Module:** `DVAActOnly/Section13OrdinaryServicePrescribedLifecycleSweep.lean`

## Finding

The existing s 5/s 6 ordinary-service lifecycle compositions bound the service document, affected party, service event and actor to their originating application/order lifecycle. They used `DVASection13AffectedRecipientFacts`, however, and did not compose the typed section 1 prescribed-manner evidence wrapper. U-239/U-240 and the s 5(7)(c) U-241 path already did so; the earlier s 5/s 6 ordinary-service joins were asymmetric.

## Corrections

Added four wrappers which preserve the original lifecycle predicates and require a separate `DVASection13OrdinaryServicePrescribedLinkFacts` record to refer to exactly the same service facts:

- **U-243:** s 6(5)(a) respondent-side original final-order service.
- **U-244:** s 5(2)/(3)(a) respondent-side interim-order service.
- **U-245:** s 5(4)(a) clerk-directed show-cause notice service.
- **U-246:** s 5(4)(a) application/affidavit packet service.

The two unconditional service paths require the prescribed evidence wrapper directly. The s 5(4)(a) notice and packet paths require it only when the court-directed clerk-service trigger is present; the no-service branch remains valid without fabricated evidence. Extraction theorems bind the prescribed-use site, event and matter/document identity. Negative theorems reject detached prescribed-link records. The active core exposes the four evidence projections.

No same-actor or distinct-event rule is introduced. The existing source-specific actor, party, document and event constraints remain intact.

## Verification

Implementation:
- `220384dc` — four lifecycle/prescribed-evidence wrappers and negative detached-facts regressions.
- `e442ec32` — active-core projections.

Exact-head full CI [53239381599](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53239381599) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-243–U-246 are ACCEPTED** for these bounded prescribed-evidence compositions.

## Remaining scope

This is a bounded s 5/s 6/s 13 prescribed-evidence sweep. Global Batch 16A–16F, A5/U-157 semantic and reverse mapping, statutory interpretation/commencement holds, U-177 legal interpretation and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
