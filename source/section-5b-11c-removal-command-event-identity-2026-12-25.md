# Section 5B(11)(c) removal-command event identity

**Date:** 25 December 2026  
**Statutory anchors:** ss 5B(6)(a), 5B(6)(d), 5B(11)(c), 17(3).  
**Implementation:** `DomesticViolence/ElectronicCommunications.lean`.

## Gap addressed

The first subsection (11)(c) model linked a non-compliance assessment to a provider and order recipient, and separately represented the original-order provider nexus. It did not require the offence assessment to refer to the same communication and provider as the order-issuance record, nor explicitly preserve the original-order parent when a variation becomes the operative instrument.

## New contract

`Section5BRemovalCommandEventIdentityLink` joins the original s 5B(6)(a) `Section5BRemovalOrderProviderIdentityLink` to the s 17(3) compliance assessment. The new predicate requires:

- the original removal-order duty and hosting/disclosure provider nexus;
- equality between the assessed operative-order identity and the operative order recorded in the event link;
- equality between the communication assessed and the communication identified at issuance;
- provider and recipient continuity with the order-issuance link;
- for an original order, the operative order is the original order; and
- for a variation, the variation is issued, is linked to the original order, and is not a set-aside.

The event-linked predicate is projected into the s 17(3) offence facts. This provides a stronger endpoint than the earlier assessment-only predicate. The original order identity and variation-parent identity remain evidence tokens; this formalisation does not authenticate the underlying court instruments.

## Regressions added

Positive original-order case; positive variation case with a distinct operative variation identity and the same original parent; negative wrong-communication case; negative wrong-provider case; negative wrong-variation-parent case; and a direct s 17(3) projection case.

## Limits / further work

The event link assumes that the order-issuance record is represented by the `Section5BRemovalOrderProviderIdentityLink`; that structure currently records the duty and provider but does not itself contain typed order/communication identifiers. This wrapper adds the event identifiers and equality obligations, but the next refinement should make the issuance event itself a first-class typed record, rather than accepting its identifiers as detached tokens. **Accepted:** exact-head full CI [51838332549](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51838332549) passed for code head `bcb00805c296823c70444a4cd5343ff8d6046e7b`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Source provenance, proof of service, the operative terms of the variation, and the meaning/evidence of immediate compliance remain open.
