# Section 1 “spiritual abuse” — parent and three paragraph source-unit mapping

**Issue:** U-264  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L551:spiritual-abuse`  
**Child source units:** `DVA:s-1:L553:a`, `DVA:s-1:L556:b`, `DVA:s-1:L560:c`  
**Implementation:** `DVAActOnly/SpiritualAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing mechanism |
|---|---|
| (a) | advocacy of hatred because of religious/spiritual beliefs, constituting incitement to cause harm |
| (b) | prevention of the complainant exercising a constitutional freedom |
| (c) | manipulation of religious/spiritual convictions or beliefs to justify or rationalise abuse |

The six constitutional-freedom interests remain typed qualification alternatives within paragraph (b); they are not separate paragraph source units.

## Formalisation and evidence

Added the three-entry source-unit inventory, canonical ID projection, forward/reverse mapping to the three existing `DVASection1SpiritualAbuseMechanism` constructors, round-trip theorems, exact-image theorem, active-core projection and executable Main inventory.

No constituent predicate was changed. Paragraph (a)'s belief nexus and incitement-to-harm conditions remain cumulative. Paragraph (b) still requires prevention and an identified constitutional-freedom interest. Paragraph (c) retains the manipulation-to-justify/rationalise route without inventing an additional actual-abuse-event requirement.

## Acceptance

- [x] Parent and three paragraph units identified.
- [x] Three distinct mechanisms mapped.
- [x] Six freedom interests remain internal to paragraph (b).
- [x] Forward/reverse mappings, round-trip proofs and exact-image theorem.
- [x] Active-core projection and executable inventory.
- [x] Exact-head full CI [53272661524](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272661524) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53272968522](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272968522) passed. U-264 accepted.
