# Section 1 “capture” definition consumed by section 5(4)(c) — 25 December 2026

**Checklist:** A5 — defined-term consumer reconciliation  
**DVA anchors:** s 1(1), definition “capture”; s 5(4)(a)–(c), as substituted by Act 14 of 2021 s 9  
**Primary source:** Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed folio 28; https://www.justice.gov.za/legislation/acts/2021-014.pdf  
**Commencement:** 14 April 2023, Proclamation R.117/2023, GG 48419  
**Status:** Accepted; exact-head full CI [51690043788](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51690043788) passed for code head 962452d4bfc903e3f0a8393ada6aaedccd3a7261.

## Legal proposition

Where no interim order is issued, s 5(4) requires the application and supporting affidavits and prescribed show-cause notice to be served, and the complainant to be notified of non-issue and the return date. Section 5(4)(c) separately requires the clerk to capture the return of service. The defined term “capture” requires that same return document to be stored in the integrated electronic repository established under s 6A, using both the prescribed manner and prescribed format provided for in s 6A(3)(i) directives.

The event is limited to the no-interim-order route and respondent service. It is not interchangeable with the later respondent-service and complainant-service return events in s 5(7)–(8), or with the interim-order capture in s 5(3)(c).

## Implementation

DomesticViolence/InterimOrders.lean adds Section5NoInterimServiceReturnCaptureDefinitionLink. It composes the existing Section5NoInterimRouteCompliant predicate with DvaCaptureEventEvidence / IsDvaCapture and binds the same section 5 event, clerk and service-return document. The statutory route's existing service, notice and return-capture requirements remain intact.

## Regression coverage

DomesticViolence/Verification.lean adds positive same-document capture, wrong-document rejection, missing-format rejection and the interim-order/no-capture boundary.

## Boundary

This closes only the s 5(4)(c) defined-term consumer link. It does not close s 5(3)(c), s 5(5)(b), s 5(7)–(8), U-082 document-universe assurance, evidence provenance or the s 6A commencement/operability issue.
