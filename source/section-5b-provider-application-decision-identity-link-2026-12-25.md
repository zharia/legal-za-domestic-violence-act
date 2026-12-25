# Section 5B(3)–(4) provider application and decision identity continuity

**Date:** 25 December 2026  
**DVA anchors:** s 5B(2)–(4), as inserted by Act 14 of 2021; commencement 14 April 2023.  
**Model:** `DomesticViolence/Section5BServiceTiming.lean`.

## Gap

The existing service-linked response predicates ensured that the five-ordinary-court-day response clock could not start before completed prescribed or court-authorised alternative service. They also required provider extension/cancellation applications to be made in the prescribed manner, by affidavit and in the prescribed form. Separately, the subsection (4) decision predicate required consideration, decision and outcome communication in prescribed form and manner, with requested additional affidavit evidence placed on the record. Those components were independently expressible, however: no contract joined the application and decision to the same direction, completed service, provider and application record. The outcome itself was not typed against whether the application sought an extension or cancellation.

## Implementation

Added `Section5BProviderApplicationKind` (`extension` / `cancellation`) and `Section5BProviderApplicationOutcome` (`extensionGranted`, `extensionRefused`, `directionCancelled`, `cancellationRefused`). `Section5BProviderApplicationDecisionIdentityLink` composes the service-linked response and subsection (4) decision with explicit correlation identities for the direction, service, application, decision and provider.

`Section5BProviderApplicationDecisionIdentityLinked` requires:

- completed lawful service and the prescribed provider application gateway;
- receipt and compliance of the subsection (4) court decision;
- the same direction across the direction, service, application and decision records;
- the same provider across direction, service, application and decision records;
- the same application identity at filing and decision; and
- an outcome constructor compatible with the application kind.

A granted extension must additionally satisfy the existing service-linked extension grounds. An allowed cancellation must satisfy the existing service-linked cancellation grounds. Refusals remain representable and are not silently converted into grants. The model does not infer that an application or decision occurred from an identity token.

## Regressions

Positive extension-granted and direction-cancelled fixtures; positive cancellation-refusal representation; rejection of a direction mismatch, application/decision mismatch, served-provider mismatch and extension outcome attached to a cancellation application; and rejection of a decision communicated without the prescribed manner. Exact-head full CI passed for code head `fa49054684cae21a4a85f2ac005398b3fdeb98e4` in [run 51832027718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51832027718), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Boundaries

Identity numbers are correlation tokens, not authentication. This increment does not implement ordinary-court-day calendar arithmetic, prove service or non-furnishing, establish the real-world contents of an affidavit, or close the broader s 5B scenario/source audit.
