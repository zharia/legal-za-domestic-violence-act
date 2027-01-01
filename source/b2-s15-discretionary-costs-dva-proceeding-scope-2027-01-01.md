# Batch 16D — s 15(1) discretionary costs scoped to proceedings under the DVA

**Date:** 1 January 2027  
**Provision:** DVA s 15(1).  
**Module:** `DVAActOnly/Section15Costs.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

The s 15(1) discretionary-costs predicate tested the court's satisfaction that a party acted frivolously, vexatiously or unreasonably, regard to relevant party conduct, and the identity of the party against whom costs were ordered. It did not represent the statutory context that the costs order is made in proceedings under the DVA.

## Correction

Added `proceedingsUnderThisAct` to the discretionary-costs facts. Where a costs order is made, the predicate now requires DVA proceedings as well as the existing conduct, regard and same-party conditions. The no-cost-order branch remains conditional and does not acquire a DVA-proceedings obligation. Added positive extraction and non-DVA-proceeding rejection theorems, updated the fixtures to isolate the intended conditions, and exposed the result through the active core. The s 15(2) mandatory-costs duty remains separate.

## Verification

Implementation commits: `1f1f0c7a8db5597737c853809ed1590d0b1664f2`, `c94dd58fe66f373c52906309ebab46cefd26be25`, `1755c432425ae8dde4f7044655eca7410d3944d3`, `90e5acc679207a2bd025962fa015402b0b0b8972`. Exact-head full CI passed at `90e5acc679207a2bd025962fa015402b0b0b8972`, [workflow 53200626852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53200626852), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-206 is closed** for this bounded s 15(1) statutory-context correction.
