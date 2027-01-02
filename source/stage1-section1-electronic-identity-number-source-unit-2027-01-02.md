# Section 1 “electronic communications identity number” — parent source-unit mapping

**Issue:** U-283  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L286:electronic-communications-identity-number`  
**Implementation:** `DVAActOnly/ElectronicIdentityNumberSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The definition is one unnumbered parent source unit. It maps to two alternative roles for a technical identification label: origin OR destination of an electronic communication.

The label remains a technical string. The model does not narrow it to a telephone number, subscriber number or natural-person identifier, and imports no external numbering or network scheme.

## Formalisation and evidence

Added a one-entry parent inventory, canonical source ID, exact two-role image theorem and an explicit non-narrowing projection. The active core imports the source mapping and Main prints the parent ID, inventory count and role count.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] Origin and destination alternatives mapped.
- [x] Technical label remains unrestricted.
- [x] No external identity/numbering scheme imported.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53279550103](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279550103) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53279616900](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279616900) passed.

## Boundary

The model records the DVA's technical label role only; it does not infer a natural-person identity. U-348 closes the bounded A5 five-occurrence consumer disposition. Source/version and independent legal-review gates remain separate.
