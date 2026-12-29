# Stage 1 — DVA section 13(1)(c) alternative-service order/execution link

**Date:** 29 December 2026  
**Source:** Act 14/2021 s 19, GG 45824, printed p. 54, substituting DVA s 13(1)(c).  
**Status:** accepted at code head `bb43a7c367c6f57d82e4eea149b21830424fa61c`; exact-head full CI [52552899600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52552899600) passed the DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The accepted model requires a court order whenever alternative service is effected and binds document, affected person, recipient and ordered alternative.

## Proposition and model correction

The existing `DVASection13AlternativeServiceOrderCompliant` model represented the judicial gateway: the court must be DVA-qualified, be satisfied that service cannot be effected in the prescribed manner, and specify the alternative form or manner in its order. It did not bind that order to the document/person actually served or test that an execution record matched the court's specification.

`DVAActOnly/Section13AlternativeServiceExecution.lean` adds `DVASection13AlternativeServiceExecutionCompliant`, joining the order to an execution record. It binds the same document and person affected, requires the actual recipient to be that person, and records that the executed alternative matches the court's specified form or manner. The content of the alternative remains opaque; no procedure or external source is imported.

## Regression evidence

- Positive: qualified court, inability finding, specified alternative, matching document/person and executed matching alternative.
- Negative: order-document mismatch.
- Negative: served-recipient mismatch.
- Negative: execution does not match the order specification.

The module is imported by `DomesticViolenceActCore.lean`.

## Acceptance

Not accepted until exact-head full CI passes, including DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## Court-order necessity and identity-bound execution refinement

The execution predicate now additionally requires that any alternative service actually effected must be preceded by a DVA-defined court's alternative-service order. The positive fixture and negative regressions cover order/document mismatch, recipient mismatch, departure from the order's specified alternative, and attempted execution without an order. The alternative remains opaque; the model does not invent a form or service method. **Exact-head full CI remains pending.**
