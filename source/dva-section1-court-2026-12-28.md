# DVA section 1(1) "court" — amendment-aware Act-only formalisation — 28 December 2026

## Enacted text lineage

The DVA definition has three enacted text states:

1. **Original Act 116 of 1998, s 1(iv):** "any court contemplated in the Magistrates' Courts Act, 1944 ... OR any family court established in terms of an Act of Parliament".
2. **Act 31 of 2008, Schedule 1 item 1:** substitutes "any magistrate's court for a district contemplated in the Magistrates' Courts Act, 1944" and omits the bracketed family-court alternative.
3. **Act 14 of 2021, s 2:** re-enacts the district magistrates' court formulation and omits the parenthetical Act citation. The substantive institutional class is the same as the 2008 state.

The exact word-level comparison and effective intervals are recorded in `source/section-1-court-definition-exact-gazette-collation.md` and `source/section-1-court-definition-exact-lineage.md`. The three text states must not be collapsed into one timeless definition: the original family-court alternative was removed by the 2008 amendment.

## Act-only formalisation

Added `DVAActOnly/Court.lean`, integrated into `DomesticViolenceActCore` and the executable inventory.

The model preserves:
- an explicit three-state text-version enumeration;
- the original Act's two alternatives (Magistrates' Courts Act court OR family court established by an Act of Parliament);
- the 2008 district-magistrates'-court-only formulation; and
- the 2021 district-magistrates'-court-only formulation, semantically equal to the 2008 state despite the citation-only deletion.

All court-classification inputs remain opaque. No Magistrates' Courts Act definition, district map, jurisdiction rule or external court procedure is imported.

## Regression coverage

Positive tests cover both original alternatives and the district-court route. Negative tests reject a family-court-only candidate under the 2008 and 2021 text states. A theorem records substantive equality between the 2008 and 2021 qualification predicates.

## Consumer boundary

The repository has prior court-definition consumer work across DVA provisions. The new module preserves the amendment-aware definition in the isolated core. A fresh Act-only consumer-by-consumer identity audit remains distinct and is not claimed complete by this definition increment.

## Verification

Core and executable integration are committed. Exact-head full CI is pending.


## Verification acceptance

The amendment-aware three-state model, its core theorem projection and the executable build passed exact-head full CI [52198069379](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198069379) at code head `4c2a445695fc59b69b3dcda35fc280c162ade22a`. The run passed whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable model inventory. The stale core theorem reference found by earlier failed runs was corrected before this accepted head.
