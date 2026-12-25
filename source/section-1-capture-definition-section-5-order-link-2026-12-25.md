# Section 1 “capture” definition consumed by section 5(3)(c) — 25 December 2026

**Checklist:** A5 — defined-term consumer reconciliation  
**DVA anchors:** s 1(1), “capture”; s 5(3)(c), as substituted by Act 14 of 2021 s 9  
**Primary source:** Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed folio 28; https://www.justice.gov.za/legislation/acts/2021-014.pdf  
**Commencement:** 14 April 2023, Proclamation R.117/2023, GG 48419  
**Status:** Accepted; exact-head full CI [51689552942](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689552942) passed for code head d3d058ed0960c9ea6f519c71dac9ca6cbfbea424.

## Legal proposition

Section 5(3)(c) requires the clerk, on issue of an interim protection order, to notify the complainant immediately and capture the order. The defined term “capture” is not satisfied by a generic assertion that an order was uploaded: the document must be stored in the integrated electronic repository established under s 6A, using both the prescribed manner and prescribed format provided for by s 6A(3)(i) directives.

The order-capture obligation is conditional on an interim order actually being issued. The no-interim-order route under s 5(4) has distinct service, notification and return-of-service capture duties; this increment does not merge those duties with s 5(3)(c).

## Implementation

`DomesticViolence/InterimOrders.lean` adds:

- `Section5InterimOrderCaptureDefinitionLink`;
- `Section5InterimOrderCaptureDefinitionLinkedCompliant`;
- a projection theorem exposing the same section, clerk, order-document identity and defined capture qualification;
- a no-order theorem preserving the conditional boundary.

The link composes the existing `Section5IssueAdministration` trigger with `DvaCaptureEventEvidence` and `IsDvaCapture`. It does not assert that the integrated repository is in fact operational, that directives have commenced, or that a real-world capture event has been independently observed. The identity values are model correlation tokens, not authentication.

## Regression coverage

`DomesticViolence/Verification.lean` adds:

1. positive issued-order capture;
2. rejection of capture evidence for a different order document;
3. rejection of a substituted responsible actor;
4. rejection where the prescribed format limb is absent;
5. acceptance of the no-interim-order branch without a capture event.

## Boundary and remaining work

This closes only the s 5(3)(c) defined-term consumer link. The wider A5 inventory remains open: other textual uses in ss 4, 4A and 6 still require their own consumer-by-consumer reconciliation and the source-use inventory itself is not a proof of complete coverage. Section 6A's commencement and actual operational repository/directive evidence remain separately unresolved. No claim is made that the s 18B directive text or any missing operational instrument has been located.
