# Section 1 “prescribed” — section 6 consumer closure

**Date:** 31 December 2026  
**Status:** IMPLEMENTED — awaiting exact-head full CI for the integrated nine-site batch.  
**Candidate code head:** `6a87aedc2b54645b38b7bacc54bc8fd7ee3ed540`.  
**CI:** [53028095424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028095424) — queued at the time this note was prepared.

## Source-derived use-sites and operational joins

| # | Current Act provision | Statutory requirement | Active consumer |
|---:|---|---|---|
| 1 | s 6(1) | Final protection order in prescribed form after the s 5(3) return-date route | `DVASection6FinalOrderPrescribedLinked` |
| 2 | s 6(1A) | Final protection order in prescribed form after the s 5(4) return-date route | Same |
| 3 | s 6(4) | Final protection order in prescribed form after an opposed hearing | Same |
| 4 | s 6(2A)(a) | Extended-date notification in prescribed form | `DVASection6ExtendedDateNotificationPrescribedLinked` |
| 5 | s 6(2A)(a) | Extended-date notification in prescribed manner | Same |
| 6 | s 6(2B)(b) | New return-date notification in prescribed form | `DVASection6NewReturnDateNotificationPrescribedLinked` |
| 7 | s 6(2B)(b) | New return-date notification in prescribed manner | Same |
| 8 | s 6(5) | Final-order service in prescribed manner | `DVASection6FinalOrderServicePrescribedLinked` |
| 9 | s 6(6)(a) | Immediate forwarding to complainant-chosen police station in prescribed manner | `DVASection6PoliceForwardingPrescribedLinked` |

## Identity and trigger controls

- The three final-order form sites are distinct by statutory route (s 6(1), s 6(1A), s 6(4)) and bind to the same final-order identity used by the active final-order facts.
- Section 6(2A)(a) preserves its two attendance branches. Form/manner evidence is required only when the respondent appears and the complainant does not, or when neither appears; the notification event and extended-date matter are identity-bound.
- Section 6(2B)(b) evidence is required only where the court sets a new return date for oral evidence; the notification event is bound to that date.
- Section 6(5) service evidence is conditional on final-order issue and binds the service event to the same final order.
- Section 6(6)(a) forwarding evidence is conditional on final-order issue and binds the forwarding event to the final-order/warrant matter. The complainant-chosen station identity remains enforced by the underlying operational predicate.

Prescribed order contents, notification fields, service procedures and forwarding procedures remain opaque. No external court rules, regulations or prescribed forms are imported.

## Master inventory

The nine constructors extend the master `DVASection1PrescribedConsumerUse` inventory from 54 to 63. Exact-length, duplicate-freedom and constructor-completeness proofs remain part of the active Lean build.

## Remaining Act-wide A5 work

After s 6, the remaining source-first groups are ss 8, 9, 10, 13 and 19. The 65 literal occurrences outside the section 1 definition sentence remain a discovery count, not the use-site denominator; each remaining occurrence must be grouped into a statutory use-site and linked or expressly dispositioned.
