# Section 7(2)(a)(ii) — peace-officer accompaniment destination identity

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(2)(a)(ii).  
**Status:** accepted current-Act semantic correction.

## Defect found

The peace-officer accompaniment term carried a `specifiedPlaceIdentity`, but the active compliance predicate did not bind the destination of the accompaniment to that specified place. The order term could therefore carry one place identity while the accompaniment proposition referred to a different destination.

## Correction

The term facts now carry `accompanimentDestinationIdentity`. When the term is imposed, the compliance predicate requires it to equal `specifiedPlaceIdentity`, alongside the existing DVA-qualified peace-officer identity, complainant identity, accompaniment requirement and personal-property collection assistance requirement.

A core projection exposes the destination equality. A new negative regression rejects an accompaniment destination that differs from the specified place. The existing positive paragraph (a) order still requires both subparagraph (i) weapon-seizure and subparagraph (ii) accompaniment terms under the enacted conjunction.

## Verification

Exact-head full CI [52977533378](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52977533378) passed at code head `a4b48c88dc4e0cff021383d32664625bd3e2eb83`, including full Lean build and executable model inventory.

This closes the bounded destination-identity gap. AR-050 remains open for full section 7 nested-unit and source/reverse-traceability review.
