# Section 1 “electronic communications service” — parent source-unit mapping

**Issue:** U-285  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L293:electronic-communications-service`  
**Implementation:** `DVAActOnly/ElectronicServiceSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The definition is one unnumbered parent source unit. The qualification is:
- wholly OR mainly consists of conveyance;
- conveyance is by any means;
- it conveys electronic communication;
- conveyance is over an electronic communication network; and
- it is not a broadcasting service as defined by the external enactment referenced in the DVA.

The network wording is retained in the singular. The broadcasting-service exclusion remains an opaque cross-reference.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical ID, five-condition inventory and exact-image theorem. A projection theorem exposes all five conditions from the existing predicate. The active core imports the mapping and Main prints the parent ID and condition count.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] Wholly OR mainly threshold preserved.
- [x] By-any-means conveyance preserved.
- [x] Electronic communication and network requirements preserved.
- [x] Referenced broadcasting-service exclusion preserved as opaque.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53280077239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280077239) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53280021455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280021455) passed.

## Boundary

The source mapping does not import external broadcasting law or equate the singular network phrase with the separately defined network term. Source/version and per-use A5 closure remain separate.
