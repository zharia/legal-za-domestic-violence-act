# Section 1 “Director-General” — unnumbered definition source-unit mapping

**Issue:** U-279  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L180:director-general`  
**Implementation:** `DVAActOnly/DirectorGeneralSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The DVA definition is one unnumbered source unit. It identifies the defined office as “Director-General: Justice and Constitutional Development”. It is not an incumbent-person definition and does not authenticate a particular office-holder.

This defined term must not be conflated with separately named offices such as Director-General: Health or Director-General: Communications and Digital Technologies.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical parent ID, mapping to the existing `justiceAndConstitutionalDevelopment` office constructor, and an equality theorem linking the mapped office to the existing DVA-defined office value. The active core imports the mapping and Main prints the source-unit ID and inventory count.

No appointment procedure, incumbent identity, public-service status or external departmental law is introduced.

## Acceptance

- [x] Single unnumbered source unit identified.
- [x] Defined office mapped to the existing office constructor.
- [x] Distinction from other Director-General titles preserved.
- [x] No incumbent identity or external appointment condition invented.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53278313593](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278313593) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53278596089](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278596089) passed.

## Boundary

This is source-unit mapping only. All identified consumer paths, source/version reconciliation and independent legal review remain separate A5/A1/Stage 10 obligations.
