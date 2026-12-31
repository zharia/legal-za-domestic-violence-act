# Section 1 “prescribed” — current s 5B(6)(a) removal-order join

**Date:** 31 December 2026  
**Scope:** DVA s 1 “prescribed” definition and s 5B(6)(a) removal-order form/manner only. Regulation and prescribed-form contents remain opaque.

## Operational composition

`DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` defines `DVASection5BRemovalOrderPrescribedLinked`, which composes the existing `DVASection5BRemovalOrderTargetQualifies` record with two typed section 1 prescribed-evidence records:

- `.removalOrderForm` for the prescribed removal-order form;
- `.removalOrderManner` for the prescribed manner of issuing the order.

Both evidence records bind their event and matter identities to the actual `removalOrderIdentity` on the target record. Four negative theorems reject wrong form-event, form-matter, manner-event and manner-matter identities. The underlying target predicate retains its existing protection-order, simultaneous-issuance, provider, communication and disclosure/hosting qualifications.

## Verification

Exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed at code head `6092242010894f306a16cb28f3161b41c7f58351`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Disposition

The s 5B(6)(a) removal-order form and manner are operationally joined to the actual removal-order identity. This closes two of the twenty finite s 5B use-site constructors. Nine of twenty are now operationally joined; eleven remain. It does not close the Act-wide A5 prescribed-use audit, U-001/U-002, or the whole-Act semantic and bidirectional traceability reviews.
