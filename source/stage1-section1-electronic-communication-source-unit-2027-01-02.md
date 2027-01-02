# Section 1 “electronic communication” — unnumbered definition parent source-unit mapping

**Issue:** U-282  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L281:electronic-communication`  
**Implementation:** `DVAActOnly/ElectronicCommunicationSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The DVA definition is one unnumbered parent source unit. Its wording covers electronic representations of information “in any form” and uses an open-ended “includes without limitation” list. The 13-entry model inventory includes voice, sound, data, text, video, animation, visual image, moving image, real/simulated/manipulated picture, combination or part, and an other-electronic-representation residual. It is not a closed exhaustive list.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical parent ID, exact parent-to-form-inventory theorem, and a theorem preserving both the information-representation condition and identity equality between the communication and its qualifying disclosure. The existing disclosure route/service/network conditions remain in the separate DVA disclosure predicate. The active core imports the mapping and Main prints the parent ID and inventory counts.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] Thirteen explicit/open inventory forms retained.
- [x] “In any form” and “includes without limitation” remain open-textured.
- [x] Information-representation condition preserved.
- [x] Same disclosed communication identity preserved.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53279355795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279355795) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53279400676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279400676) passed.

## Boundary

The 13-entry inventory is not a closed list. This mapping does not close all per-use consumer audit, source/version/effective-interval reconciliation or independent legal review.
