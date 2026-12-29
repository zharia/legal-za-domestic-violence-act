# DVA section 15 — orders as to costs of service and directions

**Date:** 28 December 2026  
**Provision:** DVA s 15(1)–(2), substituted by Domestic Violence Amendment Act 14 of 2021, s 20; commencement interval unresolved under the permitted-source boundary  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 15. Exact amendment collation: `source/section-15-exact-gazette-collation.md`.

## Versioned statutory structure

- **Original s 15:** the court could only make a costs order against a party if satisfied that the party had acted frivolously, vexatiously or unreasonably.
- **Substituted s 15(1):** removes the word “only” and requires the court, when making a discretionary costs order, to have regard to the conduct of the parties as far as relevant, while retaining the stated satisfaction about the party's conduct.
- **Substituted s 15(2):** notwithstanding subsection (1), where a final protection order is issued under s 6, the court must make a costs order against the respondent in respect of four categories: service of process/documents; obtaining information under s 5B(1)(b); providing information referred to in s 5B(6); and removal/disablement of access to electronic communication referred to in s 5B(7).

The s 5B(7) reference in paragraph (d) is preserved literally. No correction or redirection to another subsection is made.

## Lean implementation

Updated `DVAActOnly/Section15Costs.lean` and its core projections.

The discretionary-costs predicate is versioned: the original text requires the stated conduct satisfaction; the substituted text additionally requires regard to relevant party conduct. The mandatory-costs predicate is associated with the substituted text and only when a final protection order is issued under s 6. The substituted text's commencement interval is not assigned because Act 14 of 2021 s 28(1) depends on a proclamation excluded by the binding source mandate. It requires a costs order against the respondent, identity continuity and all four enumerated categories. It is independent of the discretionary s 15(1) conduct finding.

## Scope boundary

No cost tariffs, external cost law, court practice, regulations, or external statute contents are imported. The statutory s 5B cross-references remain references only.

## Regressions

Original/current discretionary version boundary; missing relevant-conduct consideration rejected under current s 15(1); mandatory costs triggered by a current s 6 final order; negative missing order, wrong respondent identity and missing category; pre-commencement s 15(2) non-application.

## Verification

The module and core integration are committed on `main`. Exact-head full CI [52318205760](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52318205760) passed at code head `9656bfd1ff7d0a81781c7c676070dffac26eea74`, including the full DVA-only Lean build and executable model inventory. **Accepted.**


## Discretionary costs identity join — 29 December 2026

The s 15(1) model now binds the identity of the party against whom the costs order is made to the party whose conduct is assessed. A positive route and a negative wrong-party identity regression are included. The substituted text's effective interval remains unresolved under the permitted source boundary; the model distinguishes original and substituted text without assigning a proclamation-derived date. Exact-head CI is pending.


The identity constraint is exposed by `dva_s15_1_costs_order_targets_same_assessed_party` and the active-core projection `act_only_core_s15_1_costs_order_targets_same_assessed_party`. Exact-head full CI [52553664054](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52553664054) passed at code head `ae9859bb2f21719d52799216bc2cd2b4a07feaa7`, including the DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. **Accepted.**


## Mandatory s 15(2) cost-category omission audit — 30 December 2026

The active model now includes a duplicate-free four-category catalogue theorem and separate negative executable regressions for omission of each statutory cost head: service of process/documents; obtaining s 5B(1)(b) information; providing s 5B(6) information; and removal/disablement under s 5B(7). Existing tests continue to reject omission of the order itself, wrong respondent identity and the pre-substitution/non-trigger boundary. Exact-head full CI [52637414408](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52637414408) passed all gates, including the full Lean build and executable model inventory. This accepts only the bounded completeness of the four-category regression tranche; AR-072/073 remain open for complete nested-unit source/version/semantic review, the unresolved literal s 5B cross-reference construction under U-076, reverse traceability and independent legal review.
