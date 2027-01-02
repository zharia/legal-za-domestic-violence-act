# U-376 — conditional event-identity sentinel audit

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / unused-fact assurance  
**Status:** IMPLEMENTED; exact-head full CI pending  
**Review denominator:** 5/5 high-risk event-identity families reviewed.

## Scope

Reviewed sentinel-zero event identity fields in five active DVA modules. The test was whether a default zero can survive when its corresponding statutory event is actually triggered, and whether the route-specific predicate and negative regression reject that state. Identity positivity is an internal record-correlation invariant, not an additional statutory condition.

| Module / provision | Conditional trigger | Required identity | Evidence |
|---|---|---|---|
| `Section4Applications.lean` — s 4(1)(a) | Direct application is permitted | Application identity must be positive | `dva_s4_1_a_application_requires_positive_identity` and `dva_s4_1_a_rejects_zero_application_identity`. |
| `Section3ArrestAssistance.lean` — s 3(3)(b) | No protection order has issued OR no application is pending; further sub-events depend on whether handover/explanation is reasonably possible | Prescribed-list identity positive on gateway; notice identity positive only on handover/explanation routes | Predicate guards list, notice and explanation identity requirements under their respective triggers; zero-list and zero-notice negative regressions are present. |
| `Section13AlternativeServiceExecution.lean` — s 13(1)(c) | Alternative service is actually effected | Service-attempt event identity must be positive | `dva_s13_1_c_effected_alternative_service_requires_positive_event_identity` and `dva_s13_1_c_alternative_execution_binds_document_and_person`; zero-event negative fixture is present. |
| `Section8BreachResponse.lean` — s 8(4)(a) | Warrant and breach affidavit are handed to a SAPS member | Breach-affidavit identity must be positive | `dva_s8_4_a_handover_requires_positive_breach_affidavit_identity` and `dva_s8_4_a_handover_rejects_zero_breach_affidavit_identity`. |
| `Section4A10Execution.lean` — s 4A(10) | Monitoring action is actually executed | Execution-event identity must be positive | Existing positive projection retained; added `dva_s4a_10_rejects_zero_execution_event_identity` to make the negative case explicit. |

## Disposition

- **5/5** reviewed identity sentinels are conditional on their actual event/route.
- No default-zero field was found to bypass a triggered positive-identity requirement in these five reviewed families.
- Added one missing explicit negative theorem for s 4A(10).
- No statutory predicate was broadened; no event identity is required on an untriggered route merely because its field exists.
- This is a bounded sample, not the complete audit of every default-zero field in all 201 reachable modules.

**Remaining:** continue the same conditional-trigger review across the remaining active modules and complete U-157 source-to-consumer/proof/test/reverse-declaration closure. Batch 16E remains open.
