# Section 1 “prescribed” — current s 5B provider application and decision joins

**Date:** 31 December 2026  
**Scope:** current DVA s 1 definition and s 5B(3)(b)–(4) only. No regulations, prescribed forms, external procedural rules or historical Act versions are imported.

## Source-use correction

The earlier finite s 5B inventory had 19 constructors but reused `.providerApplicationAffidavitForm` for two different statutory events: the provider's application affidavit under s 5B(3)(b), and an affidavit accompanying additional evidence requested under s 5B(4). These are distinct form requirements and must not share one use-site identity. The inventory now has 20 constructors, including the separate `.providerApplicationAdditionalEvidenceAffidavitForm`. Exact length, no-duplicates and constructor-completeness proofs are retained and updated.

## Operational model

`DVASection5BProviderApplicationFacts` now carries a distinct `applicationIdentity`, separate from the served `directionIdentity`. The sole existing fixture in `DVAActOnly/Section5BHostDisclosureConsumers.lean` assigns an application identity distinct from the direction identity.

`DVAActOnly/Section5BApplicationPrescribedLink.lean` provides two operational wrappers:

- `DVASection5BProviderApplicationPrescribedLinked` composes the existing provider-application predicate with s 1 evidence for the prescribed application manner and the prescribed affidavit form. Both evidence records must identify the same actual application event and its corresponding matter.
- `DVASection5BProviderApplicationDecisionPrescribedLinked` composes the existing court-decision predicate with conditional s 1 evidence for the additional-evidence request's prescribed manner and distinct affidavit form, and unconditional prescribed-form and prescribed-manner evidence for notifying the provider of the outcome. Each evidence record is bound to the same application transaction identity.

The existing decision predicate still requires consideration, a decision, same-provider/same-direction continuity and notice matching the decision. Additional-evidence requirements remain conditional on the court requesting additional evidence. No separate notice identity is invented because the current operational decision record carries no such identifier; the decision is linked to the originating application transaction.

## Regressions and verification

The module proves that the application and affidavit requirements imply the s 1 prescribed predicate, rejects a wrong application event and wrong matter, exposes the conditional additional-evidence requirements, exposes the outcome-notice form/manner requirements, and rejects wrong outcome-notice event/matter identities.

The updated 20-use inventory and operational wrappers passed exact-head full CI [53014917685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53014917685) at code head `1af8dc76a2ae805ed3b08b7989dd559659f374aa`. The run includes the full Lean build and executable model inventory.

## Accepted boundary and remaining work

Accepted operational s 5B uses now include:
1. s 5B(2) prescribed direction-service manner, bound to the actual direction identity, with the court-authorised alternative-service route preserved;
2. s 5B(3)(b) provider-application manner;
3. s 5B(3)(b) provider-application affidavit form;
4. s 5B(4) additional-evidence request manner (conditional);
5. s 5B(4) additional-evidence affidavit form (conditional, separately inventoried);
6. s 5B(4) outcome-notice form; and
7. s 5B(4) outcome-notice manner.

Thus 7 of 20 distinct s 5B use-sites have accepted operational joins; 13 remain. The outstanding sites concern the s 5B(1)(b) direction form and information furnishing/affidavit; s 5B(6) removal-order and provider-challenge forms/manners/additional evidence/outcome notice; and s 5B(9) provider-register change notification and list availability. The other sections' current “prescribed” occurrences across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 6, 8, 9, 10, 13 and 19 also remain to be grouped, dispositioned and linked.

This is a bounded A5 increment, not closure of A5, U-001 or U-002. Regulations and form contents remain opaque. See also `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md` and `source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md`.


## Subsequent s 5B(6)(a) acceptance

The removal-order form and manner were subsequently joined to the active removal-order record in `DVAActOnly/Section5BRemovalOrderPrescribedLink.lean`; exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed. The aggregate accepted count is now nine of 20. See `source/dva-section1-prescribed-s5b-removal-order-join-2026-12-31.md`.
