# U-376 — conditional event-identity sentinel audit

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / unused-fact assurance  
**Status:** ACCEPTED — exact-head full CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed at `2d0aeb994347165fb62ca0e6d59ee6252c514b21`  
**Review denominator:** 11/11 high-risk event-identity families reviewed.

## Scope

Reviewed sentinel-zero event identity fields in five active DVA modules. The test was whether a default zero can survive when its corresponding statutory event is actually triggered, and whether the route-specific predicate and negative regression reject that state. Identity positivity is an internal record-correlation invariant, not an additional statutory condition.

| Module / provision | Conditional trigger | Required identity | Evidence |
|---|---|---|---|
| Module / provision | Conditional trigger | Required identity | Evidence |
|---|---|---|---|
| `Section4Applications.lean` — s 4(1)(a) | Direct application is permitted | Application identity must be positive | `dva_s4_1_a_application_requires_positive_identity` and `dva_s4_1_a_rejects_zero_application_identity`. |
| `Section3ArrestAssistance.lean` — s 3(3)(b) | No protection order has issued OR no application is pending; further sub-events depend on whether handover/explanation is reasonably possible | Prescribed-list identity positive on gateway; notice identity positive only on handover/explanation routes | Predicate guards list, notice and explanation identity requirements under their respective triggers; zero-list and zero-notice negative regressions are present. |
| `Section13AlternativeServiceExecution.lean` — s 13(1)(c) | Alternative service is actually effected | Service-attempt event identity must be positive | `dva_s13_1_c_effected_alternative_service_requires_positive_event_identity`; zero-event negative regression is present. |
| `Section8BreachResponse.lean` — s 8(4)(a) | Warrant and breach affidavit are handed to a SAPS member | Breach-affidavit identity must be positive | `dva_s8_4_a_handover_requires_positive_breach_affidavit_identity` and `dva_s8_4_a_handover_rejects_zero_breach_affidavit_identity`. |
| `Section4A10Execution.lean` — s 4A(10) | Monitoring action is actually executed | Execution-event identity must be positive | Existing positive projection; added `dva_s4a_10_rejects_zero_execution_event_identity`. |
| `ClerkConsumers.lean` / `Section4PrescribedLink.lean` — s 4(2) | Recipient is not legally represented | Information-event identity must be positive | `DVASection4ClerkInformationEventIdentityPositive`; prescribed-use link and active-core extraction/zero rejection are conditional on the same unrepresented-recipient trigger. |
| `ClerkConsumers.lean` / `Section4APrescribedLink.lean` — s 4A(9)(a) | Application outcome known; respondent served/return received; monitoring notice issued | Three distinct event identities, each positive only on its own event trigger | Three positive projections and three zero-identity negative regressions; each identity is tied to the relevant notification/forwarding event. |
| `Section2Assistance.lean` — s 2(b)–(c) | Notice handover or explanation is reasonably possible | Notice and explanation event identities positive only on their respective branches | Positive extraction and zero-identity rejection theorems for both branches. |
| `Section4AResidenceDefinitionLink.lean` — s 4A(6)(b) | Monitoring notice is issued | Notice identity must be positive | `dva_s4a_6_issued_notice_requires_positive_identity` and `dva_s4a_6_rejects_zero_notice_identity`. |
| `Section5And6ProtectionOrders.lean` — s 5(2) | The s 5(2) interim-order duty applies and issuance is compliant | Issued interim-order identity must be positive | Positive issuance projection retained; added `dva_s5_2_rejects_zero_interim_order_identity`. |
| `Section7EmergencyMonetaryRelief.lean` / `Section7ProtectionOrderLifecycleJoin.lean` — s 7(4) | Emergency relief is issued within a section 5/6 protection-order lifecycle | Relief order identity must equal the same underlying protection-order identity | Lifecycle requires full s 5/s 6 order lifecycle and same-order equality; wrong-order negative regression is present. No separate positive-ID condition is imposed on the discretionary “may be made” predicate before an order is issued. |


## Disposition

- **11/11** reviewed identity sentinels are conditional on their actual event/route.
- No default-zero field was found to bypass a triggered positive-identity requirement in these five reviewed families.
- Added explicit zero-identity negative regressions for s 4A(10) and s 5(2).
- No statutory predicate was broadened; no event identity is required on an untriggered route merely because its field exists.
- This is a bounded 11-family sample, not the complete audit of every default-zero field in all 201 reachable modules.

**Verification:** exact-head full DVA-only CI [53352266587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53352266587) passed the import-boundary, whitespace, proof-hygiene, pinned toolchain, full 408-target Lean build and executable model inventory stages with zero Lean compiler warnings.

**Remaining:** continue the same conditional-trigger review across the remaining active modules and complete U-157 source-to-consumer/proof/test/reverse-declaration closure. Batch 16E remains open.
