# B1 current-source reconciliation — section 15

**Review date:** 31 December 2026
**Provision:** Domestic Violence Act 116 of 1998, current section 15.
**Current source:** source/domestic-violence-act-116-of-1998.md, section 15.
**Amendment provenance:** Act 14 of 2021, s 20, GG 45824, printed p. 54.
**Commencement boundary:** the effective interval is unresolved under the permitted statutory source boundary; no proclamation-derived date is asserted.
**Status:** current-text hierarchy and source-unit mapping retained; current-only semantic model now replaces date-selected text alternatives. U-076 remains open for the literal s 5B(6)/(7) cross-reference anomaly.

## 1. Current statutory units

| Current unit | Legal effect | Current-text disposition |
|---|---|---|
| s 15 heading | Navigation/component heading | Identifies costs of service and directions; no independent power. |
| s 15(1) | Discretionary judicial power | Court may order costs against any party if satisfied that the party acted frivolously, vexatiously or unreasonably; when making the order it must have regard to the conduct of the parties as far as relevant. |
| s 15(2) | Mandatory judicial duty | Notwithstanding subsection (1), issue of a final s 6 protection order triggers a costs order against the respondent. |
| s 15(2)(a) | Mandatory cost head | Service of any process or documents. |
| s 15(2)(b) | Mandatory cost head | Obtaining information as contemplated in s 5B(1)(b). |
| s 15(2)(c) | Mandatory cost head / literal cross-reference | Providing information referred to in s 5B(6). Preserve the enacted reference; apparent mismatch remains U-076. |
| s 15(2)(d) | Mandatory cost head / literal cross-reference | Removal or disabling access to electronic communication referred to in s 5B(7). Preserve the enacted reference; apparent mismatch remains U-076. |

Paragraphs (a)–(d) are sibling heads under s 15(2). The opening “Notwithstanding subsection (1)” keeps the mandatory duty independent of the discretionary conduct test.

## 2. Active Lean correspondence

- DVASection15DiscretionaryCostsOrderQualifies: when an order is made, requires the statutory conduct finding, relevant regard and same-party identity.
- DVASection15MandatoryCostsOrderQualifies: final s 6 order triggers costs against the same respondent and all four enumerated heads.
- dvaSection15MandatoryCostCategories: duplicate-free four-head catalogue.
- DomesticViolenceActCore.lean exposes the relevant current-only projections.

No text-version selector, superseded discretionary-cost rule, or historical non-trigger branch remains in the active model. Exact-head full CI [52984023589](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52984023589) passed at code head `2ddeb315bde266b31ca425f0529bea7344898091`, including the DVA-only import boundary, whitespace validation, proof-hole/admitted-proof scan, Lake resolution, full Lean build and executable model inventory.

## 3. Source and interpretation boundary

The enacted s 5B cross-references in s 15(2)(c) and (d) remain literal. The model does not transpose them, infer legislative intent, import tariff rules or external cost law, or claim that a real-world cost was incurred. U-076 remains open for independent legal interpretation. This record covers current s 15 source hierarchy and model correspondence; it does not claim full Act-wide acceptance.
