# Section 1 “emergency monetary relief” — source-unit hierarchy mapping

**Issue:** U-287  
**Date:** 2 January 2027  
**Canonical parent:** `DVA:s1-def:L301:emergency-monetary-relief`  
**Implementation:** `DVAActOnly/EmergencyMonetaryReliefSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Enacted hierarchy

The single unnumbered definition parent has two alternative top-level limbs:

- paragraph (a): compensation for monetary losses suffered by a complainant before or at the time of issue of a protection order as a result of domestic violence;
- paragraph (b): maintenance of a child, person with a disability or older person in the complainant's care, where the respondent has a duty of care, pending finalisation of maintenance proceedings under the referenced Act.

Paragraph (a) has seven nested subparagraphs: loss of earnings; medical, optical, dental and related expenses; relocation and accommodation; household necessities; education; transportation; and psychosocial services and counselling.

The source-unit inventory contains ten nodes: one parent, two paragraph children and seven paragraph-(a) subparagraph children. Paragraph (b) is a sibling of paragraph (a), not a child of it.

## Formalisation

The new active DVA-only module maps the canonical parent and all nine enacted child nodes to their exact source IDs. It proves the ten-entry inventory and the two-level hierarchy: two alternative parent limbs, with seven named children under compensation.

The existing substantive definition model remains authoritative for qualification:
- compensation preserves monetary loss, timing and domestic-violence causation;
- the seven categories remain illustrative under “including”; `otherMonetaryLoss` remains an open model route, not an invented eighth statutory source child;
- maintenance preserves the three beneficiary classes, beneficiary identity/status evidence, complainant-care condition, respondent duty-of-care condition and opaque pending-proceedings condition.

No Maintenance Act content or external procedural test is imported. The source-unit mapping does not determine the legal assessment date for beneficiary age or close the independent legal-review question about the open compensable-loss meaning.

## Acceptance checklist

- [x] One unnumbered parent identified.
- [x] Two top-level alternatives represented.
- [x] Seven paragraph-(a) subparagraphs represented.
- [x] Parent/paragraph/subparagraph nesting preserved.
- [x] Open “including” category not misrepresented as an enacted child.
- [x] Active-core import and executable inventory output added.
- [x] Implementation exact-head full CI [53282141034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282141034) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head full CI [53282428082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282428082) passed.

## Boundary

U-287 is accepted. Implementation exact-head CI [53282141034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282141034) and documentation-synchronised exact-head CI [53282428082](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282428082) passed, including executable model inventory. This is a source-unit hierarchy acceptance, not closure of A5's exhaustive per-use definition-consumer audit, A1 source/version/effective-interval reconciliation, B1 source authority, or independent legal review.
