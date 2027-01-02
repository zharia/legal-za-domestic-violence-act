# Section 1 “close relationship” — unnumbered parent source-unit mapping

**Issue:** U-276  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L120:close-relationship`  
**Nested units:** `DVA:s-1:L123:a`, `DVA:s-1:L125:b`, `DVA:s-1:L127:c`, `DVA:s-1:L129:d`, `DVA:s-1:L131:e`  
**Implementation:** `DVAActOnly/CloseRelationshipParentSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The parent is one unnumbered definition source unit. Its five numbered child criteria were separately mapped to the five criterion constructors in U-251. U-276 adds the explicit parent-level mapping and proves that its criterion inventory is exactly the same five-item inventory exposed by the nested child-unit mapping.

The five criteria remain: degree of trust; dependence and commitment; length of relationship; frequency of contact; and degree of intimacy. Paragraph (b) remains one combined criterion. No numeric or cumulative threshold is inferred.

## Formalisation and evidence

Added a one-entry parent source-unit inventory, canonical parent ID, parent-to-five-criteria projection, exact equality with the existing nested-unit criterion image, and a theorem extracting the existing provisional assessment contract (non-empty considered-criteria list plus court evaluative conclusion). The active core imports the parent mapping and Main prints the parent ID and criterion count.

## Acceptance boundary

The model's assessment interpretation remains provisional under U-083. U-276 does not require all five criteria to be considered or positively proved, invent judicial weighting, or resolve the terminal “or”. The existing same-party identity binding, shared-residence condition for the domestic-relationship route, and absence of a shared-residence condition for the related-person route remain unchanged. No external source content is imported.

## Verification

- [x] Parent source unit identified without inventing paragraph children.
- [x] Parent mapped to the five existing criterion constructors.
- [x] Parent criterion inventory proven equal to U-251's nested-unit image.
- [x] Existing provisional court-assessment contract extracted.
- [x] Corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed.
