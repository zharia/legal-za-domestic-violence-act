# U-379 — remove unconsumed capture-consumer kind metadata

**Date:** 2 January 2027  
**Workstream:** Batch 16E — unused-field / reverse-consumer audit  
**Status:** IMPLEMENTED; exact-head full CI pending

## Finding

`DVASection1CaptureConsumerFacts.consumerKind` was declared and populated by the private fixture constructor, but `DVASection1CaptureConsumerLinked` never read it. The field was therefore disconnected metadata: it could vary without changing whether the capture consumer was compliant.

The enclosing structures already identify the statutory role of each capture fact (for example, the s 4 supporting-affidavit capture, s 5 order capture, and s 6 final-order/warrant/return capture). The consumer-kind enum and its exhaustive source-use-site inventory are separately maintained by `dvaSection1CaptureStatutoryUseSiteConsumerKinds` and the exact-map theorems.

## Correction

- Removed the unconsumed `consumerKind` field from `DVASection1CaptureConsumerFacts`.
- Removed the corresponding `kind` parameter and record assignment from the private `captureConsumerFixture` helper.
- Removed the redundant explicit field assignment in `Section13Section5LifecycleJoin.lean`.
- Retained the consumer-kind inductive, exact source-use-site mapping, no-duplicate theorem and every consumer inventory theorem.
- Preserved the substantive clerk qualification, document identity, DVA capture qualification, repository identity, and prescribed manner/format evidence predicates.

This removes a non-semantic label from the compliance facts rather than adding a tautological predicate to consume it.

## Verification boundary

The full DVA-only build and executable model inventory must pass at the exact resulting main head. This is a bounded unused-field correction, not completion of the global 201-module semantic-vacuity audit or U-157 reverse-consumer denominator.
