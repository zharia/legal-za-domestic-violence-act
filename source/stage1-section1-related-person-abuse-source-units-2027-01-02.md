# Section 1 “related person abuse” — parent and four paragraph source-unit mapping

**Issue:** U-263  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L490:related-person-abuse`  
**Child source units:** `DVA:s-1:L492:a`, `DVA:s-1:L495:b`, `DVA:s-1:L498:c`, `DVA:s-1:L501:d`  
**Implementation:** `DVAActOnly/RelatedPersonAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing route kind |
|---|---|
| (a) | threaten complainant with violence to or damage of related person's property |
| (b) | threaten related person with violence or damage to their property |
| (c) | threaten related person with violence to or damage of complainant's property |
| (d) | completed act against related person: physical violence OR property damage |

The four paragraph routes remain distinct. The first three require a threat and retain their route-specific target. The fourth concerns a completed act. Within each route, physical violence and property damage remain disjunctive alternatives.

## Formalisation and evidence

Added a four-entry source-unit type and canonical ID projection, forward/reverse mappings to the existing `DVASection1RelatedPersonAbuseRouteKind`, round-trip theorems, exact-image proof, active-core projection and executable Main inventory.

No fact-bearing route predicate was rewritten. Existing same-actor/respondent, same complainant/related-person, and complainant-harm capability links remain cumulative. The model continues to preserve the difference between threat and completed act, and between the complainant and related-person targets.

## Acceptance

- [x] Parent and four paragraph units identified.
- [x] Four distinct route kinds mapped.
- [x] Forward/reverse mapping and round-trip proofs.
- [x] Exact-image theorem and active-core projection.
- [x] Executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
