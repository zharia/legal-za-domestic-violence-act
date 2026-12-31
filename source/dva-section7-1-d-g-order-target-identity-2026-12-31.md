# Section 7(1)(d) and (g) — specified-part target identity continuity

**Date:** 31 December 2026  
**Current statutory units:** Act 116 of 1998, s 7(1)(d) and s 7(1)(g).  
**Status:** accepted current-Act semantic correction.

## Defect found

The paragraph (d) and paragraph (g) facts carried a specified-part identity, but the predicates did not require that identity to be the same specified part identified by the protection order. The existing residence-parent checks could therefore establish that a part belonged to the relevant shared residence without establishing that the order prohibited entry into that same part.

## Correction

Paragraph (d) now records `orderSpecifiedPartIdentity` and requires equality with `specifiedPartIdentity`, in addition to the existing shared-by-the-parties and same-parent-residence requirements. Paragraph (g) now records an optional order-specified-part identity. The whole-shared-residence branch requires both specified-part identities to be absent; the specified-part branch requires the target identity to match and the part to belong to the same shared residence.

The core projection for paragraph (d) exposes target identity and residence membership. The paragraph (g) projection exposes the branch-specific target and residence conditions. The DVA residence-definition composition was updated to preserve the stronger identity chain.

## Regression coverage

- Existing positive paragraph (d) specified-part route, with matching order target.
- New negative paragraph (d) regression rejects a different order target.
- Existing positive paragraph (g) specified-part and whole-residence routes updated to carry the correct optional target identity.
- New negative paragraph (g) regression rejects a mismatched order target.
- Existing mismatched-parent-residence and residence-definition tests remain.

## Verification

Exact-head full CI [52976408661](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52976408661) passed at code head `57c8943c4efcfcbff7c8d3da6f6d122086fcf9b9`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

This closes the bounded target-identity defect. AR-050 remains open for the complete section 7 nested-unit, source and reverse-traceability review.
