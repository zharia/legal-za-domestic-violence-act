# Section 7(1)(f) and (h) — protection-order target identity continuity

**Date:** 31 December 2026  
**Current statutory units:** Act 116 of 1998, s 7(1)(f) and s 7(1)(h).  
**Status:** accepted current-Act semantic correction.

## Defect found

The existing facts structures carried `placeIdentity` for paragraph (f) and `otherActIdentity` for paragraph (h), but neither identity was consumed by its permission predicate. A positive proposition that a place was a complainant's workplace/place of studies, or that an act was specified in the protection order, could therefore coexist with a different target identity in the order record.

## Correction

Paragraph (f) now records `orderPlaceIdentity` and requires equality with `placeIdentity` whenever the prohibition is imposed. It also matches the selected `placeKind` to its own qualification proposition: workplace requires `placeIsComplainantWorkplace`; place of studies requires `placeIsComplainantPlaceOfStudies`. Paragraph (h) now records `orderSpecifiedActIdentity` and requires equality with `otherActIdentity`, in addition to the requirement that the act be specified in the protection order.

The core theorem projections expose both identity equalities and the kind-specific paragraph (f) qualification. Positive fixtures cover both workplace and place-of-studies routes; negative regressions reject a mismatched paragraph (f) place, a mismatched paragraph (h) act, and a category/qualification mismatch.

## Scope

This is an identity-continuity correction to the current Act's own target descriptions. It does not import any external workplace, education, or other statutory definition. It does not extend to superseded wording.

## Verification

Exact-head full CI [52974413882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52974413882) passed at code head `0cfe4ff6e866bdce50665ce4fdaac14a487427cf`, including full Lean build and executable model inventory.
