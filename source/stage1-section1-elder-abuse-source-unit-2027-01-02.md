# Section 1 “elder abuse” — unnumbered definition parent source-unit mapping

**Issue:** U-281  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L278:elder-abuse`  
**Implementation:** `DVAActOnly/ElderAbuseSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The DVA definition is one unnumbered source unit and incorporates one opaque route: abuse of an older person as contemplated in the referenced Older Persons Act. No external Older Persons Act substantive definition is imported.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical ID, exact mapping to the existing one-route opaque label, and a projection theorem exposing the existing DVA identity and cross-reference conditions. A qualifying route continues to require the same respondent/actor, the older-person subject to be the complainant, the same complainant/respondent domestic relationship and the opaque referenced abuse proposition. The active core imports the mapping and Main prints the source-unit and route counts.

## Acceptance

- [x] Single unnumbered parent identified.
- [x] One opaque cross-referenced route mapped.
- [x] Same respondent/actor identity preserved.
- [x] Older-person subject bound to the complainant identity.
- [x] Domestic-relationship party identities preserved.
- [x] External Older Persons Act content remains opaque.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53278940742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278940742) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53279033268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53279033268) passed.

## Boundary

This maps the DVA source unit without deciding or importing the Older Persons Act definition. A5 consumer closure, source/version/effective intervals and independent legal review remain separate.
