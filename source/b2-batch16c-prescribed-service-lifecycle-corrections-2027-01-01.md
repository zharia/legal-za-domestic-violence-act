# Batch 16C — prescribed service lifecycle composition corrections

**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Scope:** DVA ss 5(7)(b)–(c) and 6(5)–(6)(a).  
**Status:** Accepted for these two focused cross-section integrity sub-gates.

## U-164 — s 5(7)(b)–(c)

### Source rule

The current consolidated Act, s 5(7)(b), requires the clerk, in the prescribed form and manner, to notify the complainant upon service on the respondent or receipt of the return of service. Section 5(7)(c) separately requires service on the complainant of the certified interim order and original warrant in the prescribed manner.

### Gap

The base `DVASection5ServiceReturnLifecycleCompliant` composed clerk service, return capture, forwarding, order/warrant and police-station identity, but it did not require the separate `DVASection5PostRespondentServicePrescribedLinked` evidence. A lifecycle could therefore be accepted without the notification-form/manner evidence.

### Correction and traceability

- Composite: `DVASection5ServiceReturnPrescribedLifecycleCompliant`.
- Requires the base lifecycle, the prescribed-use link, and equality between the prescribed-link service facts and the lifecycle's exact post-respondent-service facts.
- Notification form/manner is tied to the same notification event and interim-order identity; complainant-service manner is tied to the same service event and order.
- Positive regression: `DVASection5ServiceReturnPrescribedLifecycleCompliant` fixture.
- Negative boundary: `dva_s5_7_8_lifecycle_rejects_unprescribed_notification`.
- Active core: `act_only_core_s5_7_8_lifecycle_requires_prescribed_notification_and_service`.

## U-165 — s 6(5)–(6)(a)

### Source rule

The current consolidated Act, s 6(5), requires service of the original final order on the respondent and a certified copy plus original warrant on the complainant, in the prescribed manner. Section 6(6)(a) requires the clerk immediately, in the prescribed manner, to forward certified copies of the protection order and warrant to the complainant's chosen police station.

### Gap

The base `DVASection6FinalOrderCaptureLifecycleCompliant` composed service, forwarding, four repository captures and identity continuity, but did not require the separate prescribed-manner links for final-order service and police-station forwarding.

### Correction and traceability

- Composite: `DVASection6FinalOrderPrescribedCaptureLifecycleCompliant`.
- Requires the base lifecycle, `DVASection6FinalOrderServicePrescribedLinked`, `DVASection6PoliceForwardingPrescribedLinked`, and equality of both embedded records with the exact lifecycle service and forwarding records.
- Both prescribed-use records are tied to the same final-order identity; each also binds to its respective service/forwarding event identity.
- Positive regression: complete prescribed service/forwarding/capture fixture.
- Negative boundary: `dva_s6_5_6_lifecycle_rejects_wrong_service_event`.
- Active core: `act_only_core_s6_5_6_lifecycle_requires_prescribed_service_and_forwarding`.

## Verification

Exact-head full CI passed at `d35454c2cb997f5689ee0fb4c2483b29067f453c`: [workflow 53131794618](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131794618). The DVA-only import boundary, proof-hole scan, pinned toolchain, full Lean build and executable model inventory passed.

## Remaining Batch 16 work

These two sub-gates do not close Batch 16 overall. The remaining work packages are actor/protected-person continuity; order/court/proceeding continuity; incident, communication, document, service and notification chronology; statutory alternatives/conditions/exceptions/discretion; global semantic-vacuity/unused-fact review; and final cross-module acceptance. U-083/U-096, A1 source currency/effective intervals, commencement/external-law evidence and independent South African legal review remain separate gates.
