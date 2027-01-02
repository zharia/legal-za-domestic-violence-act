# Section 1 “third party actor” — parent, three cumulative limbs and two nested participation routes

**Issue:** U-270  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L563:third-party-actor`  
**Top-level children:** `DVA:s-1:L565:a`, `DVA:s-1:L567:b`, `DVA:s-1:L570:c`  
**Nested paragraph-(c) children:** `DVA:s-1:L572:i`, `DVA:s-1:L575:ii`  
**Implementation:** `DVAActOnly/ThirdPartyActorSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Requirement |
|---|---|
| (a) | actor has no domestic relationship with the complainant, established by absence across all six DVA relationship routes |
| (b) | actor conspired with OR was procured by OR was used by the respondent |
| (c) | actor committed/allegedly committed OR aided/allegedly aided the respondent in committing an act of domestic violence against the complainant |
| (c)(i) | committed or allegedly committed |
| (c)(ii) | aided or allegedly aided respondent |

The three top-level limbs are cumulative. The two paragraph-(c) children are alternatives. Paragraph (b)'s three respondent-nexus verbs are alternatives. The no-relationship limb is an all-six-routes outsider test.

## Formalisation and evidence

Added the three-entry top-level source inventory, canonical IDs, three respondent-nexus tags, two participation tags, two nested paragraph-(c) source units, exact-image proof for the nested participation alternatives, and active-core/Main projections. A source-ID defect was corrected: the nested paragraph (c)(i) unit is `DVA:s-1:L572:i` in the B1 nested-unit register and B2 matrix, not `DVA:s-1:L573:i`. The Lean source-unit ID and exact two-ID theorem now agree with those source registers. The source mapping links paragraph (a) to the existing theorem requiring absence of all six identity-bound domestic-relationship routes and paragraph (b) to the respondent-nexus theorem.

No third-party actor qualification or identity predicate was changed. Actor/respondent/complainant identities, outsider status, nexus, participation and the shared act-of-domestic-violence object remain cumulative.

## Acceptance

- [x] Parent and three top-level limbs identified.
- [x] Three respondent-nexus alternatives preserved.
- [x] Two nested paragraph-(c) participation alternatives preserved.
- [x] All-six-route outsider test linked to the parent limb.
- [x] Exact-image proof, active-core projection and executable inventory.
- [x] Original exact-head full CI [53274057827](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274057827) passed.
- [x] Original documentation-synchronised exact-head CI [53274147965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274147965) passed.
- [ ] Corrected source-ID exact-head full CI, including executable model inventory.
- [ ] Corrected documentation-synchronised exact-head full CI.
