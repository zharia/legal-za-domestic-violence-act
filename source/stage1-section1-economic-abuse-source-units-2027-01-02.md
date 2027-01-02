# Section 1 “economic abuse” — parent, four paragraph routes and nested coercion targets

**Issue:** U-260  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L250:economic-abuse`  
**Top-level children:** `DVA:s-1:L252:a`, `DVA:s-1:L257:b`, `DVA:s-1:L260:c`, `DVA:s-1:L262:d`  
**Nested paragraph-(d) children:** `DVA:s-1:L264:i`, `DVA:s-1:L266:ii`  
**Implementation:** `DVAActOnly/EconomicAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The parent definition contains four numbered paragraph routes. Paragraph (d) is a parent with two nested coercion alternatives.

| Source unit | Typed route/target |
|---|---|
| (a) | deprivation of economic or financial resources |
| (b) | disposal of household effects or other property |
| (c) | unauthorised use of complainant financial resources |
| (d) | coercion concerning assets, income or financial management |
| (d)(i) | relinquish control over assets or income |
| (d)(ii) | sign legal document enabling another person to manage finances |

The four top-level units map to four typed route tags. The two nested units map to the two existing `DVASection1EconomicCoercionTarget` constructors. The open-ended `otherIncluded` evidence constructor represents the non-exhaustive “includes” wording; it is not treated as a fifth numbered paragraph or source child.

## Formalisation and evidence

Added source-unit types and canonical IDs, forward/reverse mappings for the four top-level routes, round-trip proofs, a four-entry inventory theorem and exact-image proof. Added a two-entry nested source inventory, mapping to the coercion target constructors and exact-image proof. The evidence projection explicitly returns no numbered paragraph route for `otherIncluded`. The active core exposes the exact mappings and Main prints both inventories.

No constituent economic-abuse predicate was changed. Existing entitlement/necessity, permission, complainant-interest and coercion conditions remain in their existing modules.

## Source/version boundary

Act 14/2021 s 2 substitutes section 1. Its effective date is not established by the permitted Act/amending-Act text because s 28(1) makes commencement proclamation-dependent. Proclamations are excluded from the permitted substantive source corpus; no commencement date is imported.

## Acceptance

- [x] Parent and four numbered paragraph units mapped.
- [x] Paragraph (d)'s two nested coercion targets separately mapped.
- [x] Open-ended “includes” route not misrepresented as a fifth paragraph.
- [x] Forward/reverse mappings, round-trip proofs and exact-image proofs.
- [x] Active-core projections and executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
