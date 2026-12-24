# Section 1 definition-to-report continuity — 25 December 2026

## Task 1 — section 2A report-to-definition join

Added incident and complainant identity keys to `Section2AReportFacts` and introduced `Section2AReportDefinitionLink`. A linked s 2A report must satisfy the existing functionary reporting duty, its section 1 `DomesticViolenceDefinitionFacts` must qualify, and the report's incident and complainant identity keys must match the classification's incident and target. Theorems expose both identity requirements. Regressions cover a valid link, a different incident, a different complainant, and definition evidence that fails the separate harm/reasonable-belief threshold.

## Task 2 — section 2B report-to-definition join

Added the equivalent incident and complainant identity keys to `Section2BReportFacts` and introduced `Section2BReportDefinitionLink`. The residual adult route must remain compliant, the same section 1 definition must qualify, and the report's incident and complainant identities must match the definition classification. A valid path and wrong-complainant rejection are tested. This does not alter the adult reporter or the distinct recipient-stage qualifications.

## Verification

Code commits:
- `520acd2d418302f121888b4e3dd89613007c9580` — reporting structures and links.
- `eca78df44f301f3a8576472fadd4e2729b358fa0` — regressions.

The preceding s 2A(2)(c)/s 2B recipient-stage increment passed exact-head workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679), including executable model inventory. No workflow run has yet been returned for the present code head; acceptance is withheld until exact-head CI passes.

## Boundaries

The identity fields are model correlation keys, not authenticated identities. A report-to-definition link does not establish the truth of the report, admissibility or sufficiency of evidence, or a judicial finding. The section 1 harm/reasonable-belief condition remains separate from the constituent-form qualification. A1 source authority, A3 section 6A commencement and independent legal review remain open.


**Exact-head CI:** workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) is queued for the updated `main` head. The current section 1–2 report-definition increment remains unaccepted pending all checks, including executable model inventory.


**CI correction:** initial workflow [51677895741](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677895741) built the base module but failed while compiling `Reporting.lean`: the new s 2B link had been placed before `Section2BReportFacts` and `Section2BCompliant` were declared. Moved the s 2B link block after those declarations in commit `495179ae33f1151852664bff8f64c28653869e06`. A subsequent exact-head workflow [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) has passed the full Lean build; executable inventory is running. Acceptance remains withheld pending its success.


**CI status correction:** run [51677977398](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677977398) also checked out the pre-relocation source and failed in executable inventory with the same declaration-order error (`Section2BCompliant` referenced before declaration). The source relocation is in commit `495179ae33f1151852664bff8f64c28653869e06`. Corrected-head workflow [51678117508](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51678117508), triggered after that correction, is queued. Acceptance remains withheld pending this run's full success.
