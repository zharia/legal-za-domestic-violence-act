# Section 1 “court” definition → section 15 costs powers

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 15(1)–(2).  
**Amendment:** Act 14 of 2021 s 20 substituted s 15, effective 14 April 2023. Primary-source reconciliation: `source/b1-primary-source-reconciliation-section-15-2026-12-24.md`; exact enacted text: `source/section-15-exact-gazette-collation.md`.

## Gap

Section 15 already modelled the discretionary conduct-based costs power in subsection (1), the mandatory respondent-costs duty triggered by a final protection order in subsection (2), and party/recipient identity continuity. Neither costs route was explicitly composed with the section 1 definition of “court”.

## Implementation

Added two separate links in `DomesticViolence/ProceedingsAndCosts.lean`:

- `Section15DiscretionaryCostsCourtLink` / `Section15DiscretionaryCostsCourtLinkedPermitted`: the section 1 qualification is required only when the court actually exercises the discretionary subsection (1) power.
- `Section15MandatoryCostsCourtLink` / `Section15MandatoryCostsCourtLinkedCompliant`: when a final protection order has issued, the final-order court, costs-order court and qualification record must identify the same qualified DVA court.

The distinction between discretionary s 15(1) and mandatory s 15(2) is preserved. The existing conduct assessment and party-target link remain intact. The model does not add an evidential sufficiency condition to s 15(1) beyond its existing judicial determination predicate. It also preserves the literal s 15(2)(c)–(d) cross-references and the U-076 source mismatch; no correction is inferred.

## Regressions

Added positive qualified-court cases for both subsections; rejection of a non-Magistrates' Court for the discretionary route; rejection of a different costs-order court for the mandatory route; and no-exercise/no-final-order boundary cases confirming that qualification and identity constraints are not fabricated before their statutory triggers.

## Verification

Code head: `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391`. Exact-head CI pending. The source cross-reference anomaly and independent legal interpretation remain open.


## Exact-head verification — accepted bounded increment

Code head `4f6b1c5c31a83abd60cb1d693bfda8caed1c2391` passed exact-head full CI [51686104347](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51686104347), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This accepts the s 15(1)–(2) court-definition links only. The literal cross-reference discrepancy U-076 remains unresolved.
