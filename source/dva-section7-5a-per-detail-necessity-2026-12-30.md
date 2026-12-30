# Section 7(5)(a) — detail-specific necessity for address/contact inclusion

**Date:** 30 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(5)(a)  
**Status:** implementation committed; exact-head CI pending.

## Statutory rule

The physical, home, study and work addresses and contact details of the complainant or related person to whom the protection order relates must be omitted unless the nature of the order's terms necessitates inclusion of those particulars.

## Model correction

The previous model used one global proposition, `natureOfOrderTermsNecessitatesInclusion`, whenever the inclusion list was non-empty. That allowed an order to include one detail while the asserted necessity might relate to a different detail.

The model now carries `detailsNecessitatedByOrderTerms` as a detail-kind set and requires every item in `detailsIncluded` to appear in that set. The rule remains vacuous for an empty inclusion list, preserving default omission. The core projection now exposes the necessity relation for each included detail.

## Regression coverage

- Default omission with no details included.
- Positive inclusion where each included detail is individually listed as necessitated.
- Negative inclusion where a physical address is included but only a work address is listed as necessitated.
- Existing safety-direction and protected-person identity regressions remain.

The change does not invent an external test for necessity; it makes the existing statutory exception detail-specific rather than a free-standing global assertion.

**Code head:** `834e34c9d2657b78937f31cec22a4b2c878a85ed`. Exact-head full CI pending.
