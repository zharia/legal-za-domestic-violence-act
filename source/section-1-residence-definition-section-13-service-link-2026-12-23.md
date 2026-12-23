# Section 1 “residence” — section 13 service consumer link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “residence”, substituted by Act 14 of 2021 s 2, GG 45824, printed p. 16; DVA s 13(1)(a), as substituted by Act 14 of 2021 s 19, effective 14 April 2023.  
**Lean:** `Definitions.lean` — `ResidenceKind`, `Residence`, `IsDvaResidence`; `ProceedingsAndCosts.lean` — `Section13ServiceFacts`, `Section13ServiceCompliant`, `section13_residence_service_requires_defined_residence`; `Verification.lean` — s 13 residence qualification regressions.  
**Status:** bounded definition/consumer link implemented and exact-head CI-verified at code commit `4846b448ffc91178acc4025d1e83d6381cd4fd84` (run [51409803123](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51409803123)).

## 1. Definition semantics

The current s 1 definition is not merely a list of building types. A place qualifies when it is used as a place of residence by a natural person. The examples (building, house, room, shed, hut, tent, mobile home, caravan, boat and other place) are non-exhaustive. The definition expressly does not depend on whether other persons also occupy the structure.

The existing `ResidenceKind` enumerates the listed examples and a residual `otherPlace` constructor. `Residence` records a stable place ID, its category and whether it is used as a natural person's residence. The new `IsDvaResidence` predicate makes the qualifying-use condition operative. No exclusive-occupancy field or negative condition is introduced.

## 2. Section 13(1)(a) consumer

The section 13 service-place enum includes `residence`, business, employment and study. Previously, selecting the `residence` constructor was enough; the model did not require the selected place to satisfy the s 1 definition.

`Section13ServiceFacts` now carries optional `residenceEvidence`. `Section13ServiceCompliant` requires a qualifying `Residence` record only when the selected service place is `residence`. The other three service-place alternatives remain independent of the residence definition. The clerk, sheriff and peace-officer definition links consume the strengthened service predicate without weakening their own actor qualifications.

## 3. Regression coverage

- Positive: a boat used as a natural person's residence qualifies for residence service.
- Negative: a residence label without supporting residence evidence does not qualify.
- Negative: an “other place” not used as a natural person's residence does not qualify.
- Positive: an “other place” used as a natural person's residence qualifies; no exclusive-occupancy condition is required.
- Positive boundary: the place-of-study service route does not require residence evidence.

## 4. Remaining A5 work

This closes only the section 13(1)(a) consumer link. The definition also appears in the statutory contexts of private-residence entry (s 3A), joint/shared residence (s 4A and s 7), and the section 1 domestic-relationship/shared-residence route. Those consumers still require their own precise identity/evidence links. The 52-term cross-section reconciliation, incorporated-law versioning and full B1 source-unit join remain open. Do not mark A5 complete from this one consumer link.
