# Section 1 “complainant” — single unnumbered definition source unit

**Issue:** U-273  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L142:complainant`  
**Implementation:** `DVAActOnly/ComplainantSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and model routes

The complainant definition is one unnumbered source unit with no enacted paragraph children. The DVA-only model preserves two routes within the parent:

1. direct complainant: the person is or has been in a domestic relationship with the respondent and has been or allegedly has been subjected to an act of domestic violence;
2. child in the complainant's care: a child under 18 in the complainant's care, where the primary complainant qualifies under the direct route.

The child-in-care extension does not require the child to have a separate domestic relationship with the respondent or separate domestic-violence evidence. The model does not convert the two routes into enacted paragraph units.

## Formalisation and evidence

Added a one-entry parent source-unit inventory, canonical ID, two-route model inventory, and active-core projection. Linked the child-in-care route to the existing theorem establishing the under-18 boundary, qualifying primary complainant and care relationship.

No complainant, child-in-care or identity predicate was rewritten. The identity function continues to identify the child as the complainant for the child-in-care route, while primary complainant qualification remains a prerequisite.

## Acceptance

- [x] Single unnumbered parent identified; no child paragraph units invented.
- [x] Direct and child-in-care model routes separately inventoried.
- [x] Under-18, care and primary-complainant requirements preserved.
- [x] No separate domestic-relationship or domestic-violence requirement added for child.
- [x] Active-core projection and executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53274942005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274942005) passed. U-273 source/docs synchronisation accepted.
