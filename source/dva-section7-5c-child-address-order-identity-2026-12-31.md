# Section 7(5)(c) — child-address protection bound to the same protection order

**Date:** 31 December 2026  
**Current statutory units:** Act 116 of 1998, s 7(5)(c), read with the child-address qualification in s 7(4A)(e)  
**Scope:** current amended Act only; no historical semantic model is introduced.  
**Status:** accepted bounded correction.

## Defect found

The child-address safeguard required a DVA child and a complainant/related-person role, but its fact record did not bind the disclosure event to the protection order and the exact complainant/protected-person identities. The s 7(4A)(e) composition linked the outer child-address record to the paragraph (a) appearance order, but the nested child-address facts could identify a different protection order. That left a cross-record identity gap in the statutory condition that the child addresses not be disclosed until a children's court inquiry has been held.

## Correction

`DVASection7ChildAddressNonDisclosureFacts` now carries:

- `protectionOrderIdentity` and `disclosureProtectionOrderIdentity`, which must match;
- `orderComplainantIdentity`, which must match the complainant in the child-address facts; and
- `orderProtectedPersonIdentity`, which must match the child complainant or related person whose addresses are protected.

The predicate continues to require the DVA under-18 child definition and the correct complainant/related-person qualification. Until the children's court inquiry is held, physical, home and work addresses must all remain undisclosed. The model does not extend this paragraph to study addresses or contact details, which are not listed in s 7(5)(c).

The s 7(4A)(e) composition now additionally binds the nested child-address facts' protection-order identity to the outer child-address record, which is already linked to the s 7(4A)(a) appearance order. Age, complainant identity and protected-person identity remain joined to the same hearing/order context. The core projection exposes the same-order and party-identity equalities.

## Regression coverage

- Positive complainant-child and related-person-child cases before inquiry, with no address disclosure.
- Positive post-inquiry case, preserving the statutory temporal boundary.
- Negative physical-address disclosure, home-address disclosure and work-address disclosure cases separately.
- Negative age-18 boundary.
- Negative mismatch between the protection order and disclosure event identities.
- Negative mismatch between the order's protected-person identity and the protected child.
- Negative s 7(4A)(e) case where the nested child-address record names a different protection order from the appearance order.

## Interpretation boundary

The children's court inquiry remains an opaque statutory event; no Children's Act procedure or external-law test is imported. The identity fields are record-continuity constraints, not additional substantive eligibility requirements. The rule remains exactly the current s 7(5)(c) address set and its “until” boundary.

## Verification

Code head: `f657c203a18fff9093e0691f215bd7fb3a471bb3`. Exact-head full CI [52947787719](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52947787719) passed all gates, including the full Lean build and executable model inventory. This accepts the bounded s 7(5)(c)/s 7(4A)(e) identity correction; AR-050 and the whole-Act project remain open.
