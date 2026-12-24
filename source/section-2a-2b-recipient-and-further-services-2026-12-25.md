# Section 2A further-services and section 2B recipient-stage increment — 25 December 2026

## Task 1 — section 2A(2)(c) further-services identity continuity

Extended `Section2AFurtherServicesFacts` with report and functionary identity keys and added `Section2AFurtherServicesReportLink`. The linked predicate requires the originating report to satisfy `Section2ACompliant`, the further-services record to satisfy the existing discretionary service/risk-assessment predicate, and both report and functionary identities to match exactly. Projection theorems expose report and functionary continuity. Regressions accept a correctly linked further-services record and reject a record attached to another report. The extension does not convert s 2A(2)(c) into a mandatory reporting step.

## Task 2 — section 2B(1)–(2) recipient-stage separation

Added a complete `Section2BRecipientDefinitionLink` regression with a qualified social worker as initial recipient and a separately qualified SAPS member as prescribed-submission recipient. Their identity keys intentionally differ. A negative regression substitutes the initial social-worker identity and is rejected. This confirms that both recipient stages are qualified independently without inventing a statutory same-person rule.

## Verification status

Code commits: `e9c5a2feadd5428b3930a44441626c2d0e87362f` (Reporting) and `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` (Verification). The preceding tranche passed all exact-head checks, including executable model inventory, in [workflow 51676576954](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51676576954). The current code head requires its own exact-head CI; acceptance is withheld until all checks pass.

## Boundaries

Identity keys are correlation inputs, not authentication. The model does not prove that services were actually provided, that risk assessment was substantively adequate, or that the report's contents were true. The s 2B recipient-stage example is a structural demonstration, not evidence of a particular real-world report. Broader source reconciliation, A1/A3 and independent legal review remain open.


**Exact-head CI checkpoint:** workflow [51677340679](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51677340679) for code head `eb637f98db3bf00e6b8baeefcf1f1f68947945d1` has passed whitespace validation, proof-hole scan, Lake workspace resolution and full Lean build. The executable model inventory is still running; the tranche is not yet accepted.
