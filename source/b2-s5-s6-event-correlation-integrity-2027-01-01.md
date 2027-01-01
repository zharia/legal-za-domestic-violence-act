# s 5–6 event-correlation and application-continuity audit (U-185)

**Date:** 1 January 2027  
**Code head:** `c9c49fc2addb0fc56962bd53fa5253492b771340`  
**Exact-head full CI:** workflow [53188536560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53188536560) — passed all gates, including the executable model inventory.

## Scope

This increment addresses internal correlation integrity for triggered duties in DVA ss 5 and 6. It does not add statutory numeric-identifier requirements, event distinctness, real-world authentication or identity verification.

| Provision | Trigger | Correlation integrity |
|---|---|---|
| s 5(7)(b)–(c) | Respondent served or return of service received | Positive notification-event, service-event and interim-order identities. |
| s 5(8)(b) | Complainant served or return received | Positive forwarding-event and interim-order identities. |
| s 6(2A) | Either statutory non-appearance branch applies | Positive notification-event and extended-return-date identities. |
| s 6(2B) | New return date set for oral evidence | Positive notification-event and new-return-date identities. |
| s 6(6)(a) | Final protection order issued | Positive forwarding-event and final-order identities. |

All positive identity requirements are conditional on their statutory trigger. The s 6(2A) alternative branches remain separate. A single event token may satisfy multiple duties where the Act does not require distinct events.

## s 5(4)(a)–(c) same-application lifecycle

The no-interim-order lifecycle now composes the following identities:
1. the lifecycle application identity equals the underlying s 4 direct-application record identity;
2. the prescribed service link's application identity equals the lifecycle application identity;
3. the s 5(4)(b) notification facts are the same notification record consumed by the lifecycle, and that record's application identity equals the lifecycle application identity.

The prescribed notification form/manner evidence is tied to the notification event and application matter identity. The model does not impose a standalone statutory positive-number condition on the application token; the existing s 4 application qualification and same-record/same-application joins supply the integrity constraint.

Positive fixture: application identity `500`, notification event identity `521`. Negative regressions reject (i) a notification linked to another application and (ii) a lifecycle application identity detached from its underlying s 4 application record. The active core exposes the application-record, service and notification identity projections.

## Implementation locations

- `DVAActOnly/ClerkConsumersSections5And6.lean`: s 5–6 fact structures, triggered predicates, positive extraction and zero-sentinel rejection theorems.
- `DVAActOnly/Section5CaptureLifecycle.lean`: same-application lifecycle composition and cross-application negative regressions.
- `DomesticViolenceActCore.lean`: active-core projections for the triggered identity and same-application invariants.

## Verification

Exact-head full CI passed at code head `c9c49fc2addb0fc56962bd53fa5253492b771340`, workflow 53188536560:
- DVA-only import boundary — passed;
- whitespace validation — passed;
- admitted-proof/proof-hole scan — passed;
- pinned Lean/Lake resolution — passed;
- full formalisation build — passed;
- executable model inventory — passed;
- no Lean warnings reported.

## Disposition

**U-185 closed** for this bounded s 5–6 event-correlation and same-application integrity increment. This does not close Batch 16A–16F globally, U-157 substantive assurance, commencement/source holds, independent South African legal review or the project release gate.
