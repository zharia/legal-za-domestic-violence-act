# Section 1 “electronic communications network” — parent source-unit mapping

**Issue:** U-284  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L289:electronic-communications-network`  
**Implementation:** `DVAActOnly/ElectronicNetworkSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The definition is one unnumbered parent source unit with two alternatives:
1. an electronic communications network within the opaque referenced Electronic Communications Act s 1 definition; OR
2. a computer system, expressly included by the DVA.

The referenced ECA network definition remains opaque. No ECA content is imported. The computer-system inclusion is represented directly and does not require the external reference predicate.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical ID, exact two-route image theorem, and projection theorems preserving both the opaque external route and the DVA's direct computer-system inclusion. The active core imports the mapping and Main prints the parent ID, inventory count and route count.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] Opaque ECA-definition route preserved.
- [x] Express computer-system inclusion preserved as a separate alternative.
- [x] No external ECA content imported.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53279749467](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279749467) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53279897061](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279897061) passed.

## Boundary

This is source-unit mapping only. The ECA source-currency question remains separate; A5 per-use consumer closure and independent legal review remain open.
