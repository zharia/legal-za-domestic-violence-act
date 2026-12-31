# Current Act section 15 — costs of service and directions

**Scope:** current amended Domestic Violence Act 116 of 1998, s 15(1)–(2). Superseded wording is not a model target.
**Current source:** source/domestic-violence-act-116-of-1998.md, section 15.
**Amendment provenance:** Act 14 of 2021, s 20. Effective interval unresolved under the permitted statutory source boundary.

## Current statutory structure

- **s 15(1):** the court may make a costs order against any party if satisfied that the party acted frivolously, vexatiously or unreasonably. When making the order, the court must have regard to the conduct of the parties as far as relevant.
- **s 15(2):** notwithstanding subsection (1), where a final protection order is issued under s 6, the court must make a costs order against the respondent in respect of four categories:
  1. service of process or documents;
  2. obtaining information under s 5B(1)(b);
  3. providing information referred to in s 5B(6);
  4. removal of, or disabling access to, electronic communication referred to in s 5B(7).

The s 5B(6) and s 5B(7) references are preserved literally. Their apparent subject-matter mismatch remains U-076; no redirection or legislative-intent inference is made.

## Active current-only model

DVAActOnly/Section15Costs.lean has no text-version selector. For a discretionary order, it requires the conduct finding, relevant regard and same-party identity only when an order is made. If no order is made, the predicate is vacuously satisfied. For a final s 6 protection order, the mandatory predicate requires an order against the same respondent and all four statutory cost heads. No historical non-application branch is retained.

The core projections in DomesticViolenceActCore.lean expose the same-party, relevant-regard and four-category requirements.

## Regression coverage

- discretionary order: positive only with relevant regard, conduct satisfaction and same-party identity;
- negative: missing relevant regard;
- negative: missing conduct satisfaction;
- negative: order against a different party;
- no discretionary order: no artificial conduct-finding requirement;
- mandatory order: final s 6 order triggers the costs duty;
- negative: no costs order, wrong respondent, or any omitted statutory category;
- no final s 6 order: no s 15(2) trigger.

## Verification

The current-only s 15 implementation is committed on main. Exact-head full CI [52984023589](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52984023589) passed at code head `2ddeb315bde266b31ca425f0529bea7344898091`, including the DVA-only import boundary, whitespace validation, proof-hole/admitted-proof scan, Lake resolution, full Lean build and executable model inventory. U-076 remains open as a statutory cross-reference anomaly. U-076 remains an express literal-reference anomaly; this note does not resolve it.
