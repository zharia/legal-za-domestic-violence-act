# Current DVA section 1 “court” — unnumbered definition source-unit mapping

**Issue:** U-277  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L157:court`  
**Implementation:** `DVAActOnly/CourtSourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Current definition and mapping

The current amended DVA definition is one unnumbered source unit. It maps to the existing DVA-only predicate requiring a magistrates' court for a district contemplated under the referenced Magistrates' Courts Act. The superseded family-court alternative is not reintroduced. The referenced external institutional classification remains opaque.

## Source-version boundary

The source lineage record identifies the original Act definition, the Act 31 of 2008 substitution, and the whole-section substitution by Act 14 of 2021. The 2008 operation removed the family-court alternative; the current model reflects the current text. This increment does not assign commencement dates or select an effective interval. Proclamation-derived commencement content remains outside the permitted source boundary. See `source/section-1-court-definition-exact-lineage.md`, `source/section-1-court-definition-exact-gazette-collation.md` and the A1 provision-version interval register.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical source ID, source-unit qualification wrapper and exact predicate theorem. The active core imports the mapping and the executable Main inventory prints the parent ID and inventory count. Existing s 4, 4A, 5, 5A, 7, 12 and 13 court consumers remain unchanged.

## Acceptance

- [x] Current unnumbered parent source unit identified.
- [x] Current source unit mapped to the district magistrates-court predicate.
- [x] Former family-court alternative not reintroduced.
- [x] External Magistrates' Courts Act content remains opaque.
- [x] Active-core import and executable Main inventory added.
- [x] Exact-head full CI [53277592573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277592573) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53277800825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277800825) passed.

## Boundary

The source mapping does not close A1 source/effective-interval reconciliation, the global A5 per-use consumer audit, Stage 1 whole-Act semantic acceptance, Batch 16A–16F, or independent qualified South African legal review.
