# DVA Schedule — CPA s 40(1)(q) suspicion/person/act identity link

**Date:** 24 December 2026
**DVA source unit:** `DVA:schedule:CPA:s40(1)(q):L2159` (parent row `DVA:schedule:group:CPA:L2159`).
**Primary amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 27 and Schedule, GG 45824, 28 January 2022, printed folios 64–66. The amendment commenced on 14 April 2023 under Proclamation R.117, GG 48419.
**Source collation:** `source/section-20-schedule-exact-gazette-collation.md`; `source/b1-preamble-and-schedule-source-units-2026-12-23.md`.

## Semantic gap

The Schedule substitutes CPA s 40(1)(q) with a warrantless-arrest ground where a peace officer reasonably suspects a person has committed an act of domestic violence as contemplated in s 1 of the DVA and that act constitutes an offence under any law. The previous model required a reasonable-suspicion assessment, a peace-officer decision-maker, a DVA-act classification and an offence classification, but did not identify the person and act to which the assessment related. It therefore admitted a mismatch: suspicion about one person or incident could be combined with a DVA/offence classification for another.

The offence classification is a property of the suspected act; the rule remains suspicion-based. The model does not require proof that the person actually committed the act.

## Lean refinement

`DomesticViolence/Schedule.lean` extends `ScheduleCPASection40Facts` with:
- `suspectedPersonIdentity` and `assessmentSubjectIdentity`;
- `suspectedActIdentity` and `assessmentActIdentity`.

`ScheduleCPASection40Ground` now requires the assessment to be made by a peace officer, to contain a reasonable-suspicion determination, and to concern the same person and same alleged act as the DVA-act and offence classifications. The two identity joins are explicit. New projection and rejection theorems expose the complete conditions and reject substituted subject/act identities.

`DomesticViolence/Verification.lean` updates the positive component test and existing negative tests, and adds regressions for a suspicion assessment about a different person or different act.

## Verification

Exact-head full CI for this increment is pending. The model change and regression change are separate sequential commits on `main`; the final successful run must match the final code SHA. Do not treat the earlier model-only build as proof that the Verification module passes.

- Model commit: `234e61756ae869ddab8143250023d764650cdad9`.
- Regression commit: `f24dec479f1aeb55f15dcb156036f0a62090ea20`.
- Verified code head: `f24dec479f1aeb55f15dcb156036f0a62090ea20`.
- Exact-head full CI: [run 51480026364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51480026364) — **success**, including pinned toolchain, proof-hole scan, full aggregate build and executable model inventory.
- The earlier model-only commit CI failed because the Verification examples still used the old conjunction shape; the sequential regression commit corrected those stale tests. The successful run matches the combined code-and-test head.

## Remaining Schedule work

This closes only the identity-join gap for the CPA s 40(1)(q) interface. The Schedule remains partial. Continue with source-version and legal-effect reconciliation and missing negative/boundary tests for all five amendment units: CPA s 40(1)(q), FCA Schedule 2 item 7(e), PHA s 1(2), PHA s 10(5)(a), and Superior Courts Act s 47(1). Do not formalise the external Acts beyond the exact amendments made by this DVA Schedule. Independent South African legal review remains outstanding.