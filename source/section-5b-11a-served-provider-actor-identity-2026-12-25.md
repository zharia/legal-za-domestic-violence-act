# Section 5B(11)(a) served-provider and actor identity continuity

**Date:** 25 December 2026  
**DVA anchors:** ss 5B(2), 5B(3)(a), 5B(11)(a), 17(3).  
**Model:** `DomesticViolence/Section5BServiceTiming.lean`.

## Gap

The calendar-verified failure route already joins the five/ten ordinary-court-day count to the direction and completed service event. Its actor was typed as either an electronic communications service provider or an employee, but the offence projection did not require the actor/provider relationship or prove that the provider assessed for non-furnishing was the provider actually served with the direction.

## Implementation

Added `Section5BFailureToFurnishIdentityLink` and `Section5BFailureToFurnishIdentityLinked`. The new wrapper retains the calendar-verified failure assessment and adds separate identity tokens for the directed provider, served provider, assessed provider, actor and actor's provider. It requires continuity from directed provider through actual service to the provider whose response is assessed. A provider actor must be the same provider; an employee actor must have the provider relationship evidenced. The new s 17(3) projection consumes this identity-bound predicate, while the older calendar-only projection remains available for compatibility and is not the identity-complete endpoint.

## Regressions

Positive provider route; s 17(3) projection; negative wrong-served-provider route; positive employee route with employer link; negative employee route without employer link. Exact-head CI pending.

## Boundaries

Identity tokens and the employment relation are evidence inputs, not authentication. This increment does not establish the content/availability of the requested information, actual records search, or whether an extension/cancellation application is legally effective beyond the existing response model. The service instrument and provider identity still require source-document provenance and the full s 5B scenario audit.


**Verification accepted:** exact-head full CI [51837372543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51837372543) passed for code head `90576f354a81a73c82ec4e1c08abcea491e249f2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
