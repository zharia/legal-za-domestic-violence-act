# Batch 16B/16C/16E — Section 13(1)(c) alternative service joined to the Section 6 final-order lifecycle

**Date:** 2 January 2027  
**Provision:** DVA s 13(1)(c), applied to documents in the s 6 final-order service lifecycle  
**Modules:** `DVAActOnly/Section13Section6LifecycleJoin.lean`, `DVAActOnly/Section13AlternativeServiceExecution.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The s 13(1)(c) alternative-service order/execution model and prescribed-use link bound the court order to the actual document and affected person. Separately, the s 6 final-order lifecycle identified the respondent-side original order, complainant-side certified copy or warrant, the parties and the s 6 service event.

There was no composition requiring an effected s 13(1)(c) service of an s 6 document to be the same document, affected party and service event as the s 6 lifecycle. The prescribed evidence could also be supplied through a separate alternative-service execution record.

## Correction

Added `DVASection13Section6AlternativeServiceLifecycleFacts` and its compliance predicate. It requires:

1. a compliant s 6 final-order capture/service/forwarding lifecycle;
2. a compliant s 13(1)(c) alternative-service order and execution;
3. a compliant prescribed-manner evidence link;
4. exact equality between the prescribed-link execution facts and the execution facts used by the composition;
5. actual effecting of the alternative service;
6. equality between the alternative-service execution event and the s 6 service-event identity; and
7. the same document and affected person, selecting either the s 6 respondent-side original order/respondent or the complainant-side certified copy/warrant/complainant.

Added extraction and negative theorems for detached prescribed facts, wrong s 6 service event, and wrong document/party. Added active-core projections for the service-event/document/party join and prescribed evidence/order/document join.

No same-court requirement is added: s 13(1)(c) does not expressly require that the court making the alternative-service order be the same court that issued the s 6 final order. The order's own DVA-defined court qualification remains enforced by the existing s 13(1)(c) predicate.

The join applies only when alternative service is actually effected. It does not turn an unexecuted alternative-service order into proof of service.

## Implementation commits

- `de96ecfaf2264dedc6e2b61cafeb7b0df500b388` — add s 13 alternative-service/s 6 document lifecycle composition.
- `7c52cb2b2cf332abab829c7870db5ada73f1b3ac` — expose the composition in the active core.

## Verification

The first exact-head run [53216495372](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53216495372) caught incorrect field access on the prescribed-link wrapper. The next run [53216696628](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53216696628) caught a trigger mismatch: prescribed evidence is conditioned on the court having made the alternative-service order, not merely on service having been effected. Both defects were corrected. The final accepted code head is `d3d3766162381894de5832479eef10261e0b905a`; exact-head full CI [53216919709](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53216919709) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-228 is accepted** for this bounded s 13(1)(c)/s 6 composition.

## Remaining scope

This is a bounded s 13(1)(c)/s 6 final-order service composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
