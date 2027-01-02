# U-233 — Section 13 ordinary service of the Section 5 interim protection order

**Date:** 2 January 2027  
**Provisions:** DVA ss 5(2), 5(3)(a), 13(1)(a)  
**Module:** `DVAActOnly/Section13Section5LifecycleJoin.lean`

## Finding

The s 13/s 5 cross-section module joined the s 5 interim-order lifecycle to s 13 shared-residence hand service, and separately joined s 13 alternative service to the s 5 interim order. It did not provide a dedicated ordinary immediate-service composition under s 13(1)(a) for the s 5(2) interim order. The generic s 13 affected-recipient record could therefore be detached from the s 5 lifecycle's exact respondent-service event, document, respondent and actor.

## Correction

Added `DVASection13Section5OrdinaryServiceLifecycleFacts` and `DVASection13Section5OrdinaryServiceLifecycleCompliant`. The composition requires the complete s 5 interim-order issuance/notification/capture, prescribed-order/notification/respondent-service and effect lifecycle, plus a compliant s 13 ordinary-service affected-recipient record. It binds:
- the exact interim-order document identity;
- the affected and actually served respondent;
- the same respondent-service event identity;
- the same service-actor identity; and
- the corresponding clerk/sheriff/peace-officer route.

Extraction theorem: `dva_s13_s5_ordinary_service_uses_same_interim_order_respondent_event_and_actor`. Negative theorems reject a substituted order document, respondent, service event or actor. The active core exposes the result through `act_only_core_s13_s5_ordinary_service_uses_same_interim_order_respondent_event_and_actor`.

## Statutory boundary

This is the ordinary s 13(1)(a) respondent-service route for the s 5(2) interim order. It does not conflate that route with s 13(1)(b) shared-residence personal hand service, s 13(1)(c) court-authorised alternative service, or the separate no-interim-order s 5(4)(a) show-cause notice route. Prescribed manner and external statutory qualifications remain opaque under the DVA-only source boundary.

## Verification

Implementation commits:
- `0204f64af24fe35fb7f685a65fe04150b89ee40c` — lifecycle composition and negative regressions.
- `174050ade1fc0de2adf6fedf8590fa9d78c60cb9` — active-core projection.

Exact-head full CI passed at active-core head `174050ade1fc0de2adf6fedf8590fa9d78c60cb9` ([workflow 53219806612](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219806612)). The DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory all passed. **U-233 is accepted** for this bounded s 5/s 13 ordinary-service composition.

## Remaining scope

This is one bounded s 5/s 13 ordinary-service composition. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.

## Positive satisfiability witness

Added `u233PositiveFixture` and an executable positive example showing that the s 5 interim-order prescribed lifecycle and s 13 ordinary service can be jointly satisfied with the same sheriff identity/route, respondent, order document and event. The witness uses the same DVA qualification predicates on both sides; it does not assert any external sheriff appointment facts beyond the existing opaque evidence input. The positive-witness code head `d365e1a37a6946add7b73cb3dddce79c34238e92` passed exact-head full CI [53221398693](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221398693), including executable model inventory.
