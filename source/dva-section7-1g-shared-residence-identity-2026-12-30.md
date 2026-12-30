# Section 7(1)(g) — specified-part/shared-residence identity binding

**Date:** 30 December 2026  
**Checklist:** AR-050; current-Act nested unit `DVA:s-7:L1492:g`  
**Source:** Act 116 of 1998, s 7(1)(g), as substituted by Act 14 of 2021 s 13(a). See `source/section-7-exact-gazette-collation.md`, subsection 2.1.  
**Status:** code increment committed; exact-head CI pending.

## Statutory proposition

Section 7(1)(g) permits an order preventing the complainant from entering or remaining in the shared residence contemplated in paragraph (c), or a specified part of that shared residence. Where the specified-part alternative is selected, the part must be attached to the same shared residence identified by the order. A free-standing assertion that the part belongs to a shared residence is insufficient if it is a different residence.

## Model correction

`DVASection7_1GPreventionProhibitionFacts` previously carried the shared-residence identity and a specified-part identity, but the specified-part branch did not bind the part to that shared-residence identity. The model now includes `specifiedPartParentResidenceIdentity` and requires it to equal `some sharedResidenceIdentity` when the specified-part route is selected. The whole-residence route requires both specified-part identity fields to be absent. A projection theorem exposes the equality.

## Regression coverage

- Positive specified-part route: the part's parent residence is the identified shared residence.
- Negative specified-part route: the part is asserted to belong to a different residence.
- Whole-shared-residence route: both specified-part identity fields must be absent.

This is a bounded same-residence referent correction. It does not add requirements beyond the statutory phrase “a specified part of the shared residence”, and it does not close AR-050's remaining semantic/source/reverse-traceability work.

**Code head:** `f46841bc147428b66f8d198a29982ab6a6dd43fe`. Exact-head full CI is pending.
