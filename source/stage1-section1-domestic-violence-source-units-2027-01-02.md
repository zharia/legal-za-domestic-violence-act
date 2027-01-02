# Section 1 “domestic violence” — parent, sixteen forms and nested entry source-unit mapping

**Issue:** U-257  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L206:domestic-violence`  
**Top-level source units:** `DVA:s-1:L208:a`, `DVA:s-1:L210:b`, `DVA:s-1:L212:c`, `DVA:s-1:L214:d`, `DVA:s-1:L216:e`, `DVA:s-1:L218:f`, `DVA:s-1:L220:fA`, `DVA:s-1:L222:fB`, `DVA:s-1:L224:g`, `DVA:s-1:L226:h`, `DVA:s-1:L228:hA`, `DVA:s-1:L230:hB`, `DVA:s-1:L232:hC`, `DVA:s-1:L234:hD`, `DVA:s-1:L236:i`, `DVA:s-1:L244:j`  
**Nested paragraph-(i) source units:** `DVA:s-1:L238:i`, `DVA:s-1:L241:ii`  
**Implementation:** `DVAActOnly/DomesticViolenceSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy

The canonical parent is the unnumbered section 1 definition. It has sixteen top-level alternatives. Paragraph (i) is itself a parent with two nested subparagraphs: (i) permanent/temporary residence entry and (ii) workplace/place-of-study entry. The latter two remain children of paragraph (i), not siblings of the top-level alternatives.

## Exact mapping

| Source unit | Existing DVA-only model |
|---|---|
| (a) | `.physicalAbuse` |
| (b) | `.sexualAbuse` |
| (c) | `.emotionalVerbalPsychologicalAbuse` |
| (d) | `.economicAbuse` |
| (e) | `.intimidation` |
| (f) | `.harassment` |
| (fA) | `.sexualHarassment` |
| (fB) | `.relatedPersonAbuse` |
| (g) | `.spiritualAbuse` |
| (h) | `.damageToProperty` |
| (hA) | `.elderAbuse` |
| (hB) | `.coerciveBehaviour` |
| (hC) | `.controllingBehaviour` |
| (hD) | `.exposingChildToDomesticViolence` |
| (i) | `.unauthorisedEntry` |
| (j) | `.residualConduct` |

The two nested paragraph-(i) source units map to separate premises groups: residence = permanent residence + temporary residence; workplace/study = workplace + place of study. The mapping preserves the existing four-premises-kind inventory and each group's statutory non-sharing condition.

## Formalisation and evidence

Added forward and reverse mappings between the sixteen top-level source units and `DVASection1DomesticViolenceForm`, round-trip theorems in both directions, a sixteen-entry inventory proof and exact-image theorem. Added canonical source-ID projection. The nested paragraph-(i) mapping has a two-entry source inventory and an exact flat-map equality to the four existing premises kinds. The active core exposes both proofs; Main prints the parent ID, all top-level IDs, both nested IDs and inventory counts.

No constituent predicate was rewritten. In particular, the concluding harm/reasonable-belief phrase remains confined to paragraph (j), as already represented by `DVASection1ResidualDomesticViolenceQualifies`; no section-wide harm threshold is introduced. Existing positive/negative form-specific tests remain unchanged.

## Source/version boundary

Act 14/2021 s 2 substitutes section 1 in full. Its effective date is not established by the permitted Act/amending-Act text; s 28(1) makes commencement proclamation-dependent. Proclamations are excluded from the permitted substantive source corpus, so no commencement date is imported here. This record does not certify the effective interval, complete A5 per-use closure, or independent legal review.

## Acceptance

- [x] Parent and sixteen top-level source units mapped.
- [x] Paragraph (i)'s two nested units preserved and separately mapped to premises groups.
- [x] Forward/reverse mappings and round-trip proofs.
- [x] Exact-image proofs for top-level forms and nested premises.
- [x] Active-core projection and executable inventory.
- [x] Exact-head full CI [53270858825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53270858825) passed at implementation head `7d42505d3359a2a2a4b1733a38db3c3a9b9904eb`, including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.

