# Section 15(2) — mandatory costs order recipient identity

**Date:** 23 December 2026  
**Source:** DVA s 15(2), substituted in full by Domestic Violence Amendment Act 14 of 2021 s 20, Government Gazette 45824, printed folio 54; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact collation: `source/section-15-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section15MandatoryCostsRespondentLink`, `Section15MandatoryCostsRespondentLinkedCompliant`, `section15_mandatory_costs_order_targets_final_order_respondent`; `Verification.lean` — positive, wrong-respondent and missing-identity regressions.  
**Status:** exact-head CI passed in [run 51417201081](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51417201081), code head `acf05e424b69f89ab5d8616a30cc77f6d6a5d0e6`.

## 1. Statutory rule

Where a final protection order is issued under section 6, section 15(2) requires a costs order against the respondent for the enumerated service and section 5B information/removal cost heads. The four cost heads remain conditional on costs under that head having been incurred; the respondent-directed costs order itself is mandatory on the final-order trigger.

## 2. Respondent identity link

The existing `Section15MandatoryCostsDuty` represented the final-order trigger, mandatory respondent costs order and four conditional cost heads. It did not correlate the respondent receiving the costs order to the respondent named in the final protection order.

`Section15MandatoryCostsRespondentLink` composes the existing duty with a final-order respondent identity and the identity recorded as the costs-order recipient. When a final protection order has issued, the recipient identity must match exactly.

## 3. Regressions

- Positive: costs order recipient matches the final-order respondent.
- Negative: costs order against a different respondent is rejected.
- Negative: missing costs-recipient identity is rejected.

The existing category-level tests remain intact: each of the four enumerated cost heads is included when incurred, no costs are invented when a head was not incurred, and the mandatory respondent order remains required even where none of the enumerated heads was incurred.

## 4. Limits

Identity tokens are model correlations, not proof of actual identity or quantification/recoverability of costs. This does not formalise the four upstream section 5B cost-generation processes; those remain separate dependencies.
