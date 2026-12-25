# Section 5B(11)(d) respondent-notification failure identity continuity

**Date:** 25 December 2026  
**DVA anchors:** s 5B(7), s 5B(11)(d), and s 17(3).  
**Model:** `DomesticViolence/Section5BServiceTiming.lean`.

## Gap

The prior s 5B(11)(d) failure predicate accepted the fact that information had been furnished and either no notification occurred or the notification failed the s 5B(7) content/timing/manner conditions. It did not correlate the duty to the provider that received the direction and furnished the information, the intended respondent, the furnished information item or the direction. It could therefore describe a defective notice without establishing that it was the notice event for the particular statutory duty.

## Implementation

Added `Section5BNotificationFailureIdentityLink` and `Section5BNotificationFailureIdentityLinked`. The link records the directed provider, furnishing provider, actor/provider relationship, intended respondent, information item and direction identity. If no notification occurred, the absence branch is explicit and no notification record is fabricated. If a notification occurred, the exact notification record must be supplied and joined to the expected furnishing provider, respondent and information item. The actual notifying provider, notified respondent, notified information item and direction may differ; those mismatches are retained as failure grounds rather than rejected as malformed evidence.

The s 17(3) projection now consumes the identity-linked failure predicate. It distinguishes a service-provider actor (whose identity must match the provider) from an employee actor (whose provider-employment relationship must be evidenced).

## Regressions

No-notification positive route; otherwise-complete notice sent by a different provider; fully compliant same-provider/same-respondent/same-information/same-direction negative case; and rejection of a claimed notification without its identity record. Exact-head full CI passed for code head `60ccd04c398c6b0aea623f2e74b88e27475c331f` in [run 51835608772](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51835608772), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Boundaries

The identity tokens and employment relationship remain evidence inputs, not authentication. This does not prove the factual furnishing of information, actual notice delivery or the truth of any content. The wider s 5B(7) and s 5B(11)(d) provenance/scenario audit remains open.


## Electronic-message provenance extension — 25 December 2026

The earlier provider/respondent/information identity link is now extended by a separate source-provenance layer. `Section5BProviderTransmissionRecord` and `Section5BRespondentNotificationProvenanceLinked` bind the message artifact/content to the provider-side transmission record, actual provider, direction, destination and destination owner, information item and transmission-attempt time. `Section5BNotificationFailureSourceProvenanceLinked` composes the evidence into the notification route while preserving no-notification as an explicit absence. The source record proves that the provider system recorded a transmission attempt; it does not prove delivery, reading or authenticity. Exact-head CI [51847705441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51847705441) passed.
