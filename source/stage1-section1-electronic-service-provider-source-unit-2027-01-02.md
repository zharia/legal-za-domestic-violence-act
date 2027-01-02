# Section 1 “electronic communications service provider” — parent source-unit mapping

**Issue:** U-286  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L297:electronic-communications-service-provider`  
**Implementation:** `DVAActOnly/ElectronicServiceProviderSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The single unnumbered parent combines:
- provider kind: entity OR person; and
- Chapter 3 authorisation route: licensed OR exempted from licensing.

The four Cartesian combinations are represented. Both authorisation predicates remain opaque external Chapter 3 conditions. In every combination, the service being provided must independently satisfy the DVA's own section 1 electronic-communications-service definition.

## Formalisation and evidence

Added a one-entry parent source-unit inventory, canonical source ID, exact four-combination image theorem, and projection theorem preserving the DVA service qualification requirement. The active core imports the mapping and Main prints the parent ID and combination count.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] Entity/person alternatives retained.
- [x] Licensed/exempted alternatives retained.
- [x] All four combinations represented.
- [x] External Chapter 3 qualification remains opaque.
- [x] Provided service must qualify under DVA s 1.
- [x] Active-core import and executable Main inventory added.
- [x] Implementation exact-head full CI [53280559041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280559041) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head full CI [53280731564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53280731564) passed.

## Boundary

This source-unit mapping does not import external licensing criteria or resolve A5 consumer closure, source/version/effective-interval reconciliation or independent legal review.

## Acceptance status

U-286 accepted. Implementation commit `b18b71dd18325a21c5e93358b65e01922033abd6`; documentation and A5 reconciliation commits `bc8e56be`, `4e71f3d6` and `da1b88ec`. Final documentation-synchronised full workflow passed at head `e0ec18ca5d3806b35f2b802fa9734806c62e8161` (run 53280731564). Detailed section 1 source-unit coverage is now 150/184 (81.52%). This is not global A5 per-use consumer closure.
