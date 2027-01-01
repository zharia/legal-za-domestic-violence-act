# U-232 — Section 13 ordinary service of the Section 6 respondent-side original order

**Date:** 2 January 2027  
**Provisions:** DVA ss 6(5)(a), 13(1)(a)  
**Module:** `DVAActOnly/Section13Section6LifecycleJoin.lean`

## Finding

The existing s 13/s 6 composition covered the s 13(1)(b) shared-residence document route and the s 13(1)(c) alternative-service route. It did not provide a dedicated composition for ordinary immediate service under s 13(1)(a) of the respondent-side original s 6 final protection order. As a result, the s 13 ordinary affected-recipient record could be detached from the final-order lifecycle's actual order, respondent, service event and service actor.

## Correction

Added `DVASection13Section6OrdinaryServiceLifecycleFacts` and `DVASection13Section6OrdinaryServiceLifecycleCompliant`. The composition requires:
- the complete s 6 final-order prescribed/capture/service/forwarding lifecycle;
- a compliant s 13(1)(a) ordinary-service affected-recipient record;
- the exact respondent-side original-order document identity;
- the affected and actually served person to be the s 6 respondent;
- the same service-event identity; and
- the same service-actor identity and corresponding actor route (clerk, sheriff or peace officer).

Extraction theorem: `dva_s13_s6_ordinary_service_uses_same_original_order_recipient_event_and_actor`. Negative theorems reject substituted service event, document, recipient and actor. The active core exposes the result through `act_only_core_s13_s6_ordinary_service_uses_same_original_order_recipient_event_and_actor`.

## Statutory boundary

This composition is deliberately limited to the respondent-side original s 6 order served under s 6(5)(a). It does not conflate that route with the complainant-side certified copy/original warrant under s 6(5)(b), nor with shared-residence hand service under s 13(1)(b) or court-authorised alternative service under s 13(1)(c). The s 13 service-location field is a closed four-constructor type (residence, business, employment, study); no invented location or prescribed procedure is added. External sheriff qualifications and prescribed service details remain governed by their existing opaque references.

## Verification

Implementation commits:
- `9187fc0e66069f70f85844b17a48579b5d981f2d` — lifecycle composition and negative regressions.
- `db96693d98a139183ff09aabf9a87f8dfc3480cd` — active-core projection.

Exact-head full CI passed at active-core head `db96693d98a139183ff09aabf9a87f8dfc3480cd` ([workflow 53219431882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53219431882)). The DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory all passed. **U-232 is accepted** for this bounded s 6/s 13 ordinary-service composition.

## Remaining scope

This is one bounded s 6/s 13 ordinary-service composition. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
