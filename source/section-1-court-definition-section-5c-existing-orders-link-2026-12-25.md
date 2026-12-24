# Section 1 “court” definition → section 5C existing/reciprocal-order powers

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 5C(1)–(3).  
**Primary source:** Act 14 of 2021 s 10, GG 45824, printed p. 38 (insertion of s 5C); s 5C commenced 14 April 2023 under Proclamation R.117 of 2023, GG 48419. The s 5C wording and hierarchy are recorded in `source/section-5a-5c-gazette-page-image-collation.md` and `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`.

## Gap

The s 1 coverage matrix already contained `CourtQualification` and `IsDvaCourt`, and linked the defined court to ss 4, 5, 5A, 5B, 11(2)(b), 12 and 13(1)(c). Section 5C's three operative court functions were modelled, but the court identity and section 1 qualification were not consumed by those functions.

## Implementation

`DomesticViolence/ElectronicCommunications.lean` now defines `Section5CCourtDefinitionLink` and `Section5CCourtDefinitionLinkedCompliant`. The link composes the existing s 5C duties without changing their substantive conditions:

- s 5C(1): the prior-order inquiry before an interim or final order;
- s 5C(2): the direction to deal together with same-party pending applications, adjourn for a s 6 hearing and direct notification/service;
- s 5C(3): recording existing orders and the non-contradiction / limited urgent-relief alternatives.

Each activated route binds its decision-maker court to the court of the underlying application and to a `CourtQualification` satisfying `IsDvaCourt`. The identity joins are conditional on the corresponding statutory event; the model does not require an artificial court event when no s 5C trigger exists.

## Regressions

`Verification.lean` includes:
- a positive case in which all three routes are performed by the same qualified DVA court;
- rejection of a non-Magistrates' Court;
- rejection of a pending-application direction attributed to a different court; and
- a no-trigger boundary preserving the absence of an artificial qualification/identity requirement.

The identifiers are opaque model correlation tokens. They do not authenticate a real court, prove territorial jurisdiction, establish a judicial appointment or prove the underlying facts.

## Verification status

Code head: `ebb057e9126471f9ee3b3cf6640a58ae83a175c8`. Exact-head CI is pending. This is one bounded A5 court-definition consumer link; it does not close the other judicial-power consumers, the full 52-term use audit, A1/B1/B2, A3 or independent legal review.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
