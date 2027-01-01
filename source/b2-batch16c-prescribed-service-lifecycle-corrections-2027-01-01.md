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


## U-164 extension — s 5(8)(b) police-station forwarding

The final U-164 composite includes not only s 5(7)(b)–(c) notification and complainant service, but also the separate s 5(8)(b) prescribed-manner forwarding to the complainant's chosen police station. The forwarding prescribed-link facts must equal the lifecycle forwarding facts. Positive fixture and wrong-forwarding-event theorem are included.

## U-166 — s 5(2)–(3)(c) interim-order form/notification/capture

The prescribed interim-order form and complainant notification form/manner links are now composed with the exact order and notification records in the capture lifecycle. The composite binds order identity and notification event identity. A positive composed fixture, wrong-notification-event theorem and active-core projection are included.

## U-167 — s 5(4)(a)–(c) no-order route

The no-order route now composes the clerk's prescribed show-cause service, complainant no-order notification and return-of-service capture. The service link and notification link share the same application identity; the notification record is exactly the one used by the capture lifecycle. The service and notification clerk actors are separately qualified; the model does not assert that the same natural person must perform both duties. Positive fixture, wrong-notification-event regression and active-core projection are included.

## U-168/U-169 — s 5 respondent service and order effect

The full interim-order lifecycle now joins order issuance/form, respondent service/manner, complainant notification/capture and s 5(6) effectiveness. Directed service is tied to the exact order, directing court and respondent. The effect facts are tied to the same order and respondent and preserve the service-date rule. The generic directed-service facts now include `servedRespondentIdentity`. Positive fixture and negative wrong-event/wrong-respondent theorems are included.

## U-170 — s 6 final-order form

The s 6 final-order prescribed-form link is now composed with final-order service, forwarding and repository capture. It binds final-order identity, complainant/respondent identities and issuance status, and preserves the route-specific forms in ss 6(1), 6(1A) and 6(4). Positive fixture, wrong-order-identity theorem and active-core projection are included.

## Verification and remaining hold

Exact-head full CI passed at `c5652acda7062eff3754aba1f41a9b953309297b`: [workflow 53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128).

Superseded checkpoint: U-171 was subsequently resolved by adding typed identifying-court identity and binding it to the final-order/service court. Positive and negative wrong-court regressions pass; exact-head full CI passed at cc8122bd4ddd9a5cc25de0707f9d6733709bb094 [53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147).


## U-171 — s 6(5) peace-officer identifying-court identity — CLOSED

The service model now carries `courtIdentity` and `serviceActorIdentifyingCourtIdentity`; the final-order and capture lifecycle facts carry the issuing court identity. The peace-officer actor qualification requires the identifying court to equal the service court, and the full final-order composite binds that court to the order's court identity. Positive and negative wrong-court regression evidence is present, with active-core projection.

Exact-head full CI passed at `cc8122bd4ddd9a5cc25de0707f9d6733709bb094`: [workflow 53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147).


## Verification chronology correction — 1 January 2027

The initial U-164 checkpoint above predates the proof and expanded regression commits. The identity-rewrite proof correction at 26fbeb2f74f3513a490a93d3659dce7e720f6e7c passed full CI [53130486823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53130486823). The positive end-to-end regression at ffb0708f23a01c744c5a1cd6124301a3a3888f51 passed full CI [53131643015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53131643015). U-164–U-170 passed the expanded sweep at c5652acda7062eff3754aba1f41a9b953309297b [53134649128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53134649128). U-171 subsequently passed at cc8122bd4ddd9a5cc25de0707f9d6733709bb094 [53135913147](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53135913147). The older pending/open wording above is historical and is superseded by this chronology.


## U-177 — same-actor assumption across s 6(5)(a) and (b)

The current final-order service record carries one actor identity across both recipient service duties. The statutory phrase names the authorised actor classes in a common trailing phrase, but does not expressly settle same-natural-person continuity. This remains a legal interpretation hold. U-176 separately ensures that the selected actor is DVA-qualified as clerk, sheriff or peace officer and, for the peace-officer route, identified by the same court.
