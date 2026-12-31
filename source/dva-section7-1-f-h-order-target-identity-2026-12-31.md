# Section 7(1)(f) and (h) — protection-order target identity continuity

**Date:** 31 December 2026  
**Current statutory units:** Act 116 of 1998, s 7(1)(f) and s 7(1)(h).  
**Status:** implementation committed; exact-head full CI pending.

## Defect found

The existing facts structures carried `placeIdentity` for paragraph (f) and `otherActIdentity` for paragraph (h), but neither identity was consumed by its permission predicate. A positive proposition that a place was a complainant's workplace/place of studies, or that an act was specified in the protection order, could therefore coexist with a different target identity in the order record.

## Correction

Paragraph (f) now records `orderPlaceIdentity` and requires equality with `placeIdentity` whenever the prohibition is imposed, in addition to the statutory workplace/place-of-studies qualification. Paragraph (h) now records `orderSpecifiedActIdentity` and requires equality with `otherActIdentity`, in addition to the requirement that the act be specified in the protection order.

The core theorem projections expose both identity equalities. Positive fixtures identify the same target; new negative regressions reject a mismatched paragraph (f) place and a mismatched paragraph (h) act. Existing positive and negative qualification tests remain.

## Scope

This is an identity-continuity correction to the current Act's own target descriptions. It does not import any external workplace, education, or other statutory definition. It does not extend to superseded wording.

## Verification

Code head `2448182d75ef2110d23f70f90389ee359e92c55f`; exact-head full CI is pending. Do not mark accepted until full Lean build and executable model inventory pass.
