# Section 1 “prescribed” — current s 5B provider application and decision joins

**Date:** 31 December 2026  
**Scope:** current DVA s 1 definition and s 5B(3)(b)–(4). Regulations and prescribed-form contents remain opaque.

## Source-use correction

The s 5B(4)(b) text requires the court to request additional evidence in the prescribed manner and the provider to supply that evidence by affidavit. It does **not** prescribe the form of the provider's additional-evidence affidavit. The finite s 5B inventory therefore has one additional-evidence use-site here: prescribed request manner. No separate prescribed-form affidavit constructor is included. The provider's application affidavit under s 5B(3)(b) remains a distinct prescribed-form use-site.

## Operational model

`DVASection5BProviderApplicationFacts` carries a distinct `applicationIdentity`, separate from the served `directionIdentity`.

`DVAActOnly/Section5BApplicationPrescribedLink.lean` provides two wrappers:

- `DVASection5BProviderApplicationPrescribedLinked` composes the operational application predicate with prescribed application manner and prescribed application-affidavit form evidence, both bound to the same application identity.
- `DVASection5BProviderApplicationDecisionPrescribedLinked` composes the operational court-decision predicate with conditional prescribed additional-evidence request manner, and prescribed-form/prescribed-manner provider outcome notification. The additional-evidence requirement is conditional on the court requesting it. The provider's affidavit is required by the underlying operational predicate, but no prescribed-form condition is added.

The application identity is the transaction anchor for the associated decision, requested evidence and outcome notice. Evidence event and matter identities are anchored to that operational identity. Negative theorems reject substituted application and outcome-notice event/matter identities.

## Verification

Exact-head full CI [53019072145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53019072145) passed at code head `1d67fd793cf7b6fc9372309270701ec3ba77e43c`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Disposition

Five distinct s 5B prescribed-use constructors are operationally joined by this module: application manner, application affidavit form, additional-evidence request manner, outcome-notice form and outcome-notice manner. The s 5B prescribed-use inventory as a whole is 19/19 closed. See `source/dva-section1-prescribed-s5b-full-operational-closure-2026-12-31.md`.
