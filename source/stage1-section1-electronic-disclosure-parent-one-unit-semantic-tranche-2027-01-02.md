# Section 1 semantic tranche U-334 — disclosure-by-electronic-service parent

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed at `f8c2cff8ab67bf2c83e1b59b7ae9d3690e886adc`, including executable model inventory.
**Scope:** One unnumbered definition parent; the three numbered children were separately accepted under U-318.

## Canonical source unit

`DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service`.

## Parent qualification

Active predicate: `DVASection1DisclosureQualifies` in `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsService.lean`. Parent source mapping: `DVAActOnly/DiscloseByMeansOfElectronicCommunicationsServiceSourceUnit.lean`. Child route mappings: U-318.

The parent requires a qualifying DVA electronic communications service AND one of three distinct routes:
1. sending the communication to the intended recipient or another person;
2. storing the communication on a qualifying network with view/copy/download capability; OR
3. sending or otherwise making available a link to a stored communication on a qualifying network with view/copy/download capability.

The service qualification is common to all routes. Network and access-capability requirements are confined to storage/link routes. The link route binds the stored communication identity to the link facts. No external telecommunications definition is imported.

## Proof/test evidence

- `dva_s1_disclosure_has_three_routes` establishes the parent route inventory.
- `dva_s1_disclosure_requires_qualifying_DVA_service` projects the common service condition.
- `dva_s1_disclosure_storage_requires_qualifying_network_and_access` and `dva_s1_disclosure_link_requires_same_stored_communication` preserve route-specific conditions.
- Existing positive and negative fixtures cover send, store and link, including non-qualifying service, network/access failure and stored-communication identity mismatch.
- U-318 separately maps paragraphs (a), (b), (c) to send, store and link with exact source-unit bijection.

## Acceptance gates

- [x] One canonical unnumbered parent source unit identified.
- [x] Three child routes remain distinct and exhaustive for the parent model.
- [x] Common DVA-service condition and route-specific network/access conditions preserved.
- [x] Stored-communication identity continuity tested.
- [x] Existing positive/negative regressions and U-318 child mapping inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53309086250.
- [x] Documentation-synchronised exact-head full CI — CI 53309086250.

**Accounting:** U-334 adds one new node to the 184-node semantic denominator only after exact-head full CI passes. The three child nodes were already accepted under U-318 and are not counted again.
