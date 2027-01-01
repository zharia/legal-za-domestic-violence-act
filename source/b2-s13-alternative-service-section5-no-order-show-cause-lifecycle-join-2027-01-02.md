# Batch 16B/16C/16E — Section 13(1)(c) alternative service of the s 5(4)(a) show-cause notice

**Date:** 2 January 2027  
**Provisions:** DVA ss 5(4)(a)–(c), 13(1)(c)  
**Modules:** `DVAActOnly/Section13Section5LifecycleJoin.lean`, `DVAActOnly/Section13AlternativeServiceExecution.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The s 5 no-interim-order lifecycle records the application, clerk notification, return of service and the s 5(4)(a) show-cause service facts. The s 13(1)(c) alternative-service model separately records the court order, execution, affected person, document and prescribed-use evidence. No composition joined an effected alternative service to the exact s 5 show-cause notice, respondent and s 5 service event.

The ordinary s 5 prescribed-service predicate requires `serviceEffectedInPrescribedManner`. Requiring that proposition together with an alternative-service route would collapse the statutory distinction between prescribed service and a court-ordered alternative. The new branch therefore models the alternative route explicitly rather than asserting ordinary prescribed manner.

## Correction

Added `DVASection13Section5NoOrderAlternativeServiceLifecycleFacts` and its compliance predicate. It requires:
1. the s 5 no-interim-order notification/return-capture lifecycle;
2. the same application identity in the s 5(4)(a) service record;
3. a qualified clerk and an actual court direction to cause respondent service;
4. positive service-event and show-cause-notice identities;
5. service of the application/supporting affidavits and the prescribed show-cause notice;
6. prescribed-form evidence for the show-cause notice itself;
7. a compliant s 13(1)(c) alternative-service order and execution;
8. a compliant prescribed-use record for that alternative order, attached to the same execution facts;
9. actual effecting of the alternative service;
10. equality between the alternative-service execution event and the s 5 service-event identity;
11. equality between the alternative-service document and the s 5 show-cause notice; and
12. the affected person to be the DVA-defined primary respondent in the same application.

The ordinary `serviceEffectedInPrescribedManner` proposition is intentionally not required on this alternative route. The court-ordered alternative execution is the service-manner basis. The prescribed notice-form requirement and the other s 5 service items remain required.

Added positive extraction for same notice/respondent/event and positive event identity; negative theorems reject detached execution facts, wrong show-cause notice, wrong service event and wrong respondent. Added active-core projections.

## Implementation commits

- `3977408f0fbe4398a9208fdf24716e16ca5550b6` — add s 5 no-order alternative-service lifecycle.
- `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45` — expose the composition in the active core.

## Verification

Exact code head: `1230ea51de431a3ddfaefebd7f5971d0a7d2cd45`. Exact-head full CI [53217904181](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53217904181) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-230 is accepted** for this bounded s 5(4)(a)/s 13(1)(c) alternative-service composition.

## Remaining scope

This is a bounded s 5(4)(a)/s 13(1)(c) alternative-service composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
