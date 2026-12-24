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


## Follow-up — section 2A verification consumers and section 2B consequence paths

### Task 3 — reconcile section 2A verification consumers

The failed exact-head workflow [51676005079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676005079) passed the full Lean build but failed executable inventory because Verification.lean still contained an old fixture using report and qualification, an obsolete Section2AFunctionaryDefinitionLinkCoherent reference, and occupational consumer tests using functionaryLink.qualification.

Replaced the stale fixture with the canonical facts, reporterIdentity and reporterQualification structure; the negative fixture now supplies no qualifying functionary route while keeping the reporter identity bound. Reconciled all occupational consumer regressions to functionaryLink.reporterQualification. The medical practitioner, social worker, educator and care-giver route predicates remain separately tested.

### Task 4 — section 2B protection identity continuity

Added Section2BReportingProtectionAdultReporterLink. It requires the protection link's report facts to identify the same adult reporter as the explicit age qualification, and requires age ≥18. This preserves the independent good-faith and interests-of-justice confidentiality conditions. Regressions cover a valid path, a different adult identity and an under-age reporter.

### Task 5 — section 2B(4) failure-offence identity continuity

Added Section2BFailureOffenceIdentityLink. It binds the statutory failure-offence conditions to the same identified adult reporter and age qualification. Regressions cover a valid offence-condition path, a mismatched identity and age 17. This is not a finding of criminal liability.

### Current verification

Code commits:
- 5649394a67360d3d7c2a9819fe3ac1a64a64f5f0 — reporting protection/offence links.
- 0150674cf111d196c227ce48c0dd235c0a9bc3c2 — verification fixture reconciliation and regressions.

Exact-head workflow [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) is queued. Do not accept this tranche until whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all pass.

### Boundaries

The reporter identity and age are model inputs, not independently authenticated evidence. The protection path does not establish real-world good faith or the truth of a report. The s 2B(4) link formalises statutory offence conditions only; it does not decide criminal fault, admissibility, prosecution or guilt. The DVA remains incompletely formalised; A1, A3 and independent legal review remain open.


### Verification correction — section 4 consumer field boundary

The first follow-up exact-head run [51676394246](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676394246) passed the full Lean build but failed when four section 4 representative tests attempted to read reporterQualification from Section4RepresentativeFunctionaryDefinitionLink. That structure has its own qualification field; only the section 2A reporter link uses reporterQualification. Restored the section 4 field in code commit 114504e8da4090e66c227ce48c0dd235c0a9bc3c2. Corrected exact-head workflow [51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954) is running. Acceptance remains withheld.
