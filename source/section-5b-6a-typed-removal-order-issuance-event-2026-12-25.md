# Section 5B(6)(a) typed removal-order issuance event

**Date:** 25 December 2026  
**Related offence route:** ss 5B(11)(c), 17(3).  
**Implementation:** `DomesticViolence/ElectronicCommunications.lean`.

## Refinement

The previous event-identity wrapper used a provider-link structure plus detached order and communication identity fields. That was an improvement over the original assessment-only offence predicate, but it did not make the issuance event itself a single typed record.

Added `Section5BRemovalOrderIssuanceEvent`, which contains the s 5B(6)(a) order-duty facts and the order, communication, hosting/disclosure provider and order-recipient identities. `Section5BRemovalOrderIssuanceEventLinked` requires an issued protection order, the hosting/disclosure nexus, the statutory removal-order duty and provider/recipient identity continuity.

`Section5BRemovalCommandEventIdentityLink` now consumes this first-class issuance event. It joins the assessment's communication/provider/recipient to the issuance event, and requires the operative order identity to be the original order or, for a variation, requires an issued variation whose parent is the original order. A set-aside is excluded. The event-linked predicate remains the input to the s 17(3) projection.

## Regressions

Retained the original-order and variation positive cases and the wrong-communication, wrong-provider and wrong-variation-parent negative cases. The variation case uses a distinct operative variation identity while retaining the original issuance event as its parent.

## Verification

**Accepted:** exact-head full CI [51838970977](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51838970977) passed for code head `46784a94c713f00da97eb073632e4b7d9b88e7c4`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Evidentiary boundary

The typed event is a structured representation, not proof that the underlying court order is authentic, was validly served, or contains the asserted terms. Those matters still require instrument-level provenance and service evidence. A further refinement should model the operative terms of a variation explicitly rather than relying only on its parent-order identity and issuance status.
