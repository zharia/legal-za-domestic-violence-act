# DVA section 5B(12) — host definition linked to removal-order target

**Date:** 29 December 2026  
**Source:** DVA s 5B(12), inserted with s 5B by Act 14 of 2021 s 10, GG 45824, printed p. 38. Effective interval unresolved under the permitted-source boundary because Act 14/2021 s 28(1) requires an excluded proclamation.

## Existing formalisation

`DVAActOnly.Section5BRemovalOrderLink` already defines `DVASection5BHostFacts` and `DVASection5BHostQualifies`. The predicate requires the host network to qualify under the DVA's own network definition, the network to be used to provide the same provider's service, and the communication to be capable of being viewed, copied or downloaded. It binds the same communication, hosting provider and provider service. The s 5B(6)(a) removal-order target uses this predicate for the host route.

## Traceability correction

The B1 nested node `DVA:s-5b:L1247:12` was unattached despite this active consumer. It is now attached to AR-033 (s 5B(6)) for the bounded removal-order consumer. The current output relation has 465 attached IDs and 228 unattached IDs across 693 nodes, with 19 multiply attached and zero unknown IDs.

**Boundary:** this attachment accepts only the s 5B(6)(a) host consumer. The s 5B(1)(b)(v) identification clue and s 5B(3)(b)(ii)(cc) cancellation ground still use less-specific host/disclosure representations; their typed definition-consumer links remain open. No claim is made that all s 5B(12) consumers are closed.
