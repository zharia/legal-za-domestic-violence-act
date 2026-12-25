# Section 1 “capture” definition consumed by section 5(5)(b) — 25 December 2026

**Checklist:** A5 — defined-term consumer reconciliation  
**DVA anchors:** s 1(1), definition “capture”; s 5(5)(a)–(b), as substituted by Act 14 of 2021 s 9  
**Primary source:** Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed folio 28; https://www.justice.gov.za/legislation/acts/2021-014.pdf  
**Commencement:** 14 April 2023, Proclamation R.117/2023, GG 48419  
**Status:** Accepted; exact-head full CI [51689929455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51689929455) passed for code head 94a6f63969fa92accb71a5978c9c17bd3bb919fe.

## Legal proposition

Section 5(5)(a) establishes the ordinary return-date minimum and the alternative anticipated-date route. Where the respondent anticipates the return date, s 5(5)(b) requires written notice of at least 24 hours to both the complainant and the court, and the clerk must capture that notice. The defined term “capture” requires the same notice document to be stored in the integrated electronic repository established under s 6A, using both the prescribed manner and prescribed format provided for in s 6A(3)(i) directives.

The capture trigger is limited to the anticipated-date route. The ordinary route remains governed by the minimum ten-day period and does not acquire a respondent-notice capture event.

## Implementation

DomesticViolence/InterimOrders.lean adds Section5AnticipatedNoticeCaptureDefinitionLink and its compliance predicate. The link binds the section 5 statutory event, clerk identity, notice document and DvaCaptureEventEvidence / IsDvaCapture. It composes with the existing Section5ReturnDateCompliant predicate and does not replace the separate written-notice timing and recipient requirements.

The model does not claim that the real-world repository or directives are operational, nor that identity tokens authenticate a clerk or document.

## Regression coverage

DomesticViolence/Verification.lean adds positive, wrong-document, wrong-actor, missing-prescribed-manner and ordinary-route/no-capture cases.

## Boundary

This closes only the s 5(5)(b) defined-term consumer link. It does not close the separate s 5(3)(c) order-capture link, the s 5(7)–(8) service-return links, U-082 document-universe/provenance assurance, or the s 6A commencement and operational-evidence issue.
