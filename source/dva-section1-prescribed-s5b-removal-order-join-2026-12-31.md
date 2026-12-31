# Section 1 “prescribed” — current s 5B(6)(a) removal-order join

**Date:** 31 December 2026  
**Scope:** DVA s 1 “prescribed” definition and s 5B(6)(a) removal-order form/manner only. Regulation and prescribed-form contents remain opaque.

## Operational composition

`DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` defines `DVASection5BRemovalOrderPrescribedLinked`, which composes the existing `DVASection5BRemovalOrderTargetQualifies` record with two typed section 1 prescribed-evidence records:

- `.removalOrderForm` for the prescribed removal-order form;
- `.removalOrderManner` for the prescribed manner of issuing the order.

Both evidence records bind their event and matter identities to the actual `removalOrderIdentity` on the target record. Four negative theorems reject wrong form-event, form-matter, manner-event and manner-matter identities. The underlying target predicate retains its existing protection-order, simultaneous-issuance, provider, communication and disclosure/hosting qualifications.

## Verification

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at code head `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Disposition

The s 5B(6)(a) removal-order form and manner are operationally joined to the actual removal-order identity. This closes two of the nineteen finite s 5B use-site constructors. Nineteen of nineteen are now operationally joined; none remain. It does not close the Act-wide A5 prescribed-use audit, U-001/U-002, or the whole-Act semantic and bidirectional traceability reviews.


**Current whole-inventory disposition:** this removal-order join closes two of the 19 s 5B prescribed-use constructors. All 19 s 5B constructors are now operationally joined. See `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`.
