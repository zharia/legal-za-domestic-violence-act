# Reporter qualification and adult identity links — 25 December 2026

## Task 1 — section 2A functionary reporter qualification

The section 2A(2) reporting record carried a `reporterIsFunctionary` proposition, while section 1 separately defines the routes by which a person qualifies as a functionary. The model did not yet join those propositions to the same reporter identity.

Added `Section2AFunctionaryDefinitionLink` in `DomesticViolence/Reporting.lean`. It binds the reporter identity recorded in the section 2A facts to the identity whose qualification evidence satisfies `IsFunctionary`. This does not decide whether information was obtained in the course of duties or whether the statutory reasonable-grounds threshold was met; those remain separate report facts and triggers.

Regression coverage projects the functionary qualification and rejects a mismatch between the report's reporter identity and the linked qualification identity.

## Task 2 — section 2B adult reporter threshold

The section 2B residual route represented adult status as a proposition, without an explicit age witness tied to the identified reporter.

Added `Section2BAdultReporterQualification`, `IsDvaAdultReporter` and `Section2BAdultReporterDefinitionLink`. The linked route requires the same identity as the report record and an age of at least 18 years. This age condition is distinct from the knowledge/reasonable-grounds trigger and from recipient qualification. It does not invent an identity equality between the initial recipient and the prescribed-submission recipient.

Regression coverage projects the inclusive threshold, rejects reporter-identity mismatch and rejects an under-18 age witness.

## Verification

- Previous evidence-continuity code head `c1b62083e1c1bb651caaece514ba234387de0f83` passed exact-head workflow [51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813), including the executable model inventory.
- Section 2A/2B code commits:
  - `39f2ed48e4eee295810804643204e02e9844de87` — initial reporter qualification links.
  - `e22f83fbae493f5132bdd8d76cbee0e33ef31d5f` — corrected s 2A link to bind the exact same reporter identity.
  - `30fded1e769aeda2891b754697da4a678d790a5c` — regressions.
- Exact-head workflow for `30fded1e769aeda2891b754697da4a678d790a5c` has not yet been returned by the workflow API. Do not accept this tranche until whitespace, proof-hole, Lake, full Lean build and executable inventory all pass.

## Boundaries

These links formalise identity and statutory qualification conditions. They do not establish the truth of a report, actual age documentation, functionary appointment, the course-of-duties test, the epistemic threshold, report timing, or recipient receipt. Section 2A/2B source reconciliation and independent legal review remain open; the wider Act remains incompletely formalised.


## Whole-Act consumer reconciliation and CI correction

The first run [51675816001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675816001) passed whitespace, proof-hole, Lake resolution and the full Lean build, but failed executable inventory because `WholeAct.lean` still used the older shape of the section 2A functionary link (`report` / `qualification`). The new canonical Reporting link uses `facts`, `reporterIdentity` and `reporterQualification`.

Reconciled the whole-Act section 2A consumers to the canonical reporting-module structure in commit `272e3a629ec7d96fae31029032149c3d313d5aa1`. The correction preserves the existing occupational-route-specific medical practitioner, social worker, educator and caregiver checks. Corrected exact-head CI is [run 51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079), currently queued; acceptance remains withheld.
