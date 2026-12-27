# DVA section 1(1) "health care personnel" — Act-only formalisation — 28 December 2026

## Enacted source

Act 14 of 2021, section 2, inserted the definition in the substituted section 1. Exact Gazette/current-transcription comparison is in `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §3.

The DVA definition requires both:
1. health care personnel as defined in section 1 of the expressly named National Health Act, 2003; AND
2. membership of a category or class of health care personnel designated as a functionary under a directive contemplated in DVA section 18B.

The conjunction is mandatory. The definition is not satisfied merely by falling within the external definition.

## Lean formalisation

Added `DVAActOnly/HealthCarePersonnel.lean`:
- `DVASection1HealthCarePersonnelFacts` binds the person identity and both statutory requirements.
- `DVASection1HealthCarePersonnelQualifies` requires both requirements.
- Positive and two negative regressions prove that omission of either requirement defeats qualification.

Integrated the typed facts into `DVASection1FunctionaryDetailedEvidence`. The functionary route now requires a nested health-care-personnel record, matching person identity and the full two-condition qualification. This replaces the earlier duplicated, untyped proposition fields.

## Scope boundary

The National Health Act definition remains opaque. The s 18B directive designation remains an opaque qualification; no directive content is imported. The DVA's own s 18B structure is already represented separately and remains the only internal statutory context used.

## Verification

Exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431) passed at code head `0c3598bb574d2db4c8feca51dd894eb1bc048c94`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
