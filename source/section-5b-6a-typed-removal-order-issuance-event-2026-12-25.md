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


## Variation instrument refinement

Added `Section5BRemovalOrderVariationEvent` with its own instrument identity, parent-order identity, original and operative removal-terms identities, issuance status and set-aside status. The event-linked predicate now requires the variation to point to the original issuance event, the operative order identity to match the variation instrument, and the terms used by the compliance assessment to match the variation's operative terms. Original-order cases instead require the original terms identity and no variation event. Regressions now include a valid variation, wrong parent, mismatched operative terms and set-aside. **Accepted:** exact-head full CI [51839615210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839615210) passed for code head `41ec0ee0c8d368acbaf9efc708a50b7f1db3e3b2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## 25 December 2026 — typed variation instrument and term continuity

Section5BRemovalOrderVariationEvent now records a distinct variation instrument, its parent order, original removal-term identity and operative removal-term identity, together with issuance and set-aside status. The event-linked offence predicate now distinguishes:
- the original-order route, which requires no variation event and consumes the original order's term identity; and
- the variation route, which requires an issued, non-set-aside variation whose parent is the original order, whose own identity is the operative order, and whose operative terms are the terms assessed for compliance.

Regression coverage includes a valid variation, wrong parent, wrong operative instrument, missing variation event, set-aside, original/operative term substitution and an original-order term mismatch. These tests prevent a compliance assessment from silently borrowing terms from a different order or variation.

## Verification record

The first exact-head run, [51839335377](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839335377), **failed** in executable model inventory because the positive variation proof did not unfold Section5BRemovalOrderVariationEventLinked. Whitespace validation, proof-hole scan, Lake resolution and the full Lean build passed. The unfolding correction was propagated across the relevant variation regressions and the negative suite was expanded. **Accepted:** exact-head full CI [51839615210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51839615210) passed for code head `41ec0ee0c8d368acbaf9efc708a50b7f1db3e3b2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining evidentiary work

The variation event currently correlates instrument and term identities, but does not authenticate the order text or establish actual service. The next model increment should introduce a typed service event tied to the original order, the hosting/disclosing provider and the challenge's fourteen-day clock. The challenge/variation route must consume the same service event; it must not rely on a detached removalOrderServedOnProvider proposition. Regulation 20/Form 23–27 service and variation records must be reconciled before adding any service method, timestamp or deadline not already supported by the enacted text and prescribed instrument.


## Challenge and good-cause continuity

The typed variation event now carries the provider-specific `Section5BRemovalChallengeProviderIdentityLink`. Its validity requires an actual application, a court decision to vary rather than merely an untyped assertion that a variation exists, the statutory challenge-time and affidavit conditions, the court's consideration, a good-cause finding and provider notification of the outcome. The challenge provider must be the provider who received the original removal order. Added regressions for a valid variation, wrong parent, wrong operative terms, set-aside, an application outside fourteen days and absence of a good-cause finding. Exact-head CI pending.
