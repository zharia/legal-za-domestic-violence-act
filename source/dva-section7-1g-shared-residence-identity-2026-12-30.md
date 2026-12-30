# Section 7(1)(g) — specified-part/shared-residence identity binding

**Date:** 30 December 2026  
**Checklist:** AR-050; current-Act nested unit `DVA:s-7:L1492:g`  
**Source:** Act 116 of 1998, s 7(1)(g), as substituted by Act 14 of 2021 s 13(a). See `source/section-7-exact-gazette-collation.md`, subsection 2.1.  
**Status:** accepted bounded current-Act increment.

## Statutory proposition

Section 7(1)(g) permits an order preventing the complainant from entering or remaining in the shared residence contemplated in paragraph (c), or a specified part of that shared residence. Where the specified-part alternative is selected, the part must be attached to the same shared residence identified by the order. A free-standing assertion that the part belongs to a shared residence is insufficient if it is a different residence.

## Model correction

`DVASection7_1GPreventionProhibitionFacts` previously carried the shared-residence identity and a specified-part identity, but the specified-part branch did not bind the part to that shared-residence identity. The model now includes `specifiedPartParentResidenceIdentity` and requires it to equal `some sharedResidenceIdentity` when the specified-part route is selected. The whole-residence route requires both specified-part identity fields to be absent. A projection theorem exposes the equality. `DVAActOnly/Section7ResidenceDefinitionLink.lean` additionally links the same s 7(1)(g) shared residence to the DVA-defined residence, the same complainant/respondent, and the complainant's ordinary residence use.

## Regression coverage

- Positive specified-part route: the part's parent residence is the identified shared residence.
- Negative specified-part route: the part is asserted to belong to a different residence.
- Whole-shared-residence route: both specified-part identity fields must be absent.

This is a bounded same-residence referent correction. It does not add requirements beyond the statutory phrase “a specified part of the shared residence”, and it does not close AR-050's remaining semantic/source/reverse-traceability work.

**Accepted code head:** `8a51071aa7ae6616059a92678fe59506638ee9b8`. Exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) passed all gates, including executable model inventory. This accepts the specified-part identity and DVA residence-definition link only; AR-050 remains open.


## Exact-head acceptance — 30 December 2026

The exact-head full CI [52684144367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52684144367) passed at `8a51071aa7ae6616059a92678fe59506638ee9b8`, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The DVA residence-definition consumer link is included in the accepted build.
