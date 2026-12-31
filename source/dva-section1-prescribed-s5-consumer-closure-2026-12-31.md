# Section 1 “prescribed” — section 5 consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — all twelve s 5 use-sites are operationally joined.  
**Candidate code head:** `61fd79b416664bee573afac45ad16b6fd142cd82`.  
**Exact-head full CI:** [53028492667](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028492667) — passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source-derived use-sites and operational joins

| # | Current Act provision | Statutory requirement | Active consumer |
|---:|---|---|---|
| 1 | s 5(2) | Interim protection order in prescribed form | `DVASection5InterimOrderPrescribedLinked` |
| 2 | s 5(3)(a) | Respondent service in prescribed manner | `DVASection5RespondentServicePrescribedLinked` |
| 3 | s 5(3)(c)(i) | Interim-order notification in prescribed form | `DVASection5InterimNotificationPrescribedLinked` |
| 4 | s 5(3)(c)(i) | Interim-order notification in prescribed manner | Same |
| 5 | s 5(4)(a) | Respondent service in prescribed manner | `DVASection5NoOrderServicePrescribedLinked` |
| 6 | s 5(4)(a) | Prescribed show-cause notice | Same |
| 7 | s 5(4)(b) | No-interim-order notification in prescribed form | `DVASection5NoOrderNotificationPrescribedLinked` |
| 8 | s 5(4)(b) | No-interim-order notification in prescribed manner | Same |
| 9 | s 5(7)(b) | Post-respondent-service notification in prescribed form | `DVASection5PostRespondentServicePrescribedLinked` |
| 10 | s 5(7)(b) | Post-respondent-service notification in prescribed manner | Same |
| 11 | s 5(7)(c) | Service of interim order and warrant on complainant in prescribed manner | Same |
| 12 | s 5(8)(b) | Forwarding copies to complainant-chosen police station in prescribed manner | `DVASection5ForwardCopiesPrescribedLinked` |

## Identity and trigger controls

- Interim-order form evidence binds to the issued interim-order identity and is conditional on issue.
- Directed respondent-service evidence binds to the service event and the served statutory matter.
- Immediate interim-order notification evidence binds to the notification event and same interim order.
- Where no interim order issues, the prescribed show-cause notice and respondent-service manner bind to the notice and service event respectively; the court-direction trigger is retained.
- No-order complainant notification is conditional on the no-interim-order route and binds to the application matter.
- Post-respondent-service notification and complainant service are separate events, each bound to the same interim order.
- The s 5(7)(b) notification has its own operational `notificationInPrescribedFormAndManner` fact in addition to the event/matter-bound section 1 form and manner evidence; a negative regression rejects a triggered notification with that fact false.
- Police-station forwarding is conditional on complainant service/return and bound to the forwarding event and interim-order/warrant matter.

The prescribed notice/form contents and service/forwarding procedures remain opaque. The implementation does not import regulations, court rules, forms or external service instruments.

## Master inventory

The twelve constructors extend the master `DVASection1PrescribedConsumerUse` inventory from 42 to 54. Exact-length, no-duplicates and constructor-completeness proofs remain part of the active Lean build. This closes only the s 5 “prescribed” consumer batch; s 5 capture consumers remain governed by the distinct section 1 “capture” definition and its section 6A(3)(i) directive interface.

## Remaining Act-wide A5 work

After this batch the remaining prescribed-use groups are ss 6, 8, 9, 10, 13 and 19. The 65 literal occurrences outside the section 1 definition sentence are still an occurrence count, not a statutory-use-site denominator; every remaining occurrence must be source-grouped, linked or expressly dispositioned.
