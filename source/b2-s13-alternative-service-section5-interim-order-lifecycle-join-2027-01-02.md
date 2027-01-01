# Batch 16B/16C/16E — Section 13(1)(c) alternative service joined to the Section 5 interim-order lifecycle

**Date:** 2 January 2027  
**Provision:** DVA ss 5(2)–(3), 13(1)(c)  
**Modules:** `DVAActOnly/Section13Section5LifecycleJoin.lean`, `DVAActOnly/Section13AlternativeServiceExecution.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The s 5 interim-order capture/notification record identifies the issued interim order and both application-party identities. The s 13(1)(c) alternative-service execution and prescribed-use records separately bind the alternative-service order to a document and affected person. No composition required an effected alternative service of an s 5 interim order to concern the same s 5 order and one of its actual parties.

## Correction

Added `DVASection13Section5InterimAlternativeServiceLifecycleFacts` and its compliance predicate. It requires:
1. a compliant s 5 interim-order issuance/notification/capture lifecycle;
2. a compliant s 13(1)(c) alternative-service order and execution;
3. a compliant prescribed-use evidence link;
4. exact equality between the prescribed-link execution facts and the execution facts used by the composition;
5. actual effecting of alternative service;
6. the same s 5 interim-order document identity; and
7. the affected person to be the s 5 application respondent or complainant.

Added extraction and negative theorems for detached prescribed facts, wrong s 5 order document and wrong affected party. Added active-core projections.

The s 5 capture/notification record has no service-event field; this join therefore does not invent an equality to an unrelated event identity. The s 13 alternative-service execution retains its own positive event identity and its prescribed evidence remains bound to the court-order event and s 5 document. No same-court requirement is added.

## Implementation commits

- `7c9a8c9e33756d23f4d4fdf17e0976c66e9e525e` — add s 13 alternative service/s 5 interim-order composition.
- `e130df7fbb0a5a94199a54769057c59642bb012f` — expose the composition in the active core.

## Verification

Exact code head: `e130df7fbb0a5a94199a54769057c59642bb012f`. Exact-head full CI [53217353391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217353391) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-229 is accepted** for this bounded s 13(1)(c)/s 5 interim-order composition.

## Remaining scope

This is a bounded s 13(1)(c)/s 5 interim-order composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
