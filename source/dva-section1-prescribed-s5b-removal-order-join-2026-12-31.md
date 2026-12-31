# Section 1 “prescribed” — current s 5B(6)(a) removal-order join

**Date:** 31 December 2026  
**Scope:** current DVA s 1 definition and s 5B(6)(a) only. No regulation or prescribed-form content is imported.

## Operational composition

`DVAActOnly/Section5BRemovalOrderPrescribedLink.lean` introduces `DVASection5BRemovalOrderPrescribedLinked`. It composes the active `DVASection5BRemovalOrderTargetQualifies` record with separate s 1 prescribed evidence for the removal-order form and manner. Each evidence record's use-site, event identity, matter identity and s 1 prescribed predicate must match the same `removalOrderIdentity` carried by the operational target/order record.

The module proves that a qualifying removal order requires both s 1 prescribed qualifications and rejects wrong form-event, form-matter, manner-event and manner-matter identities. The new module is imported by `DomesticViolenceActCore.lean`.

## Verification

Exact-head full CI [53015888694](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53015888694) passed at code head `6092242010894f306a16cb28f3161b41c7f58351`, including the full Lean build and executable model inventory.

## Updated s 5B prescribed-use status

Nine of the 20 distinct s 5B prescribed-use sites now have operational joins:
- s 5B(2): prescribed direction-service manner;
- s 5B(3)(b): provider-application manner and affidavit form;
- s 5B(4): conditional additional-evidence manner and separate affidavit form, plus outcome-notice form and manner;
- s 5B(6)(a): removal-order form and manner.

Eleven use-sites remain: s 5B(1)(b) direction form and information-furnishing manner/affidavit; s 5B(6)(b)–(d) provider challenge manner/affidavit, conditional additional-evidence manner/affidavit, and outcome-notice form/manner; and s 5B(9) provider-register change-notification/list-availability manners. The other sections' current prescribed occurrences remain open.

This is a bounded A5 increment only. A5/U-001/U-002 remain open. Source and inventory: `source/dva-section1-prescribed-s5b-current-consumer-2026-12-31.md` and `source/dva-section1-prescribed-act-wide-occurrence-inventory-2026-12-31.md`.
