# DVA section 1(1) "medical practitioner" — Act-only formalisation — 28 December 2026

## Enacted source

Act 14 of 2021, section 2, inserted the definition in the substituted section 1. The exact Gazette/current-transcription comparison is recorded in `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §5.

The DVA defines a medical practitioner as a person registered as a medical practitioner in terms of the expressly named Health Professions Act, 1974.

## Lean formalisation

Added `DVAActOnly/MedicalPractitioner.lean`:
- `DVASection1MedicalPractitionerFacts` binds the person identity and the registration qualification.
- `DVASection1MedicalPractitionerQualifies` requires registration under the referenced Act.
- Positive and negative regressions cover the presence and absence of that registration qualification.

Integrated the typed evidence into `DVASection1FunctionaryDetailedEvidence`. The functionary medical-practitioner route now requires a nested record whose person identity matches the functionary person. The s 2A reporting and downstream s 2B/reporting-protection consumers continue to use the detailed functionary model and preserve reporter identity linkage.

## Scope boundary

The Health Professions Act definition and registration regime remain opaque. No external statutory text or professional-registration rules are imported.

## Verification

Core and executable integration are committed. Exact-head full CI [52187191326](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187191326) passed at code head `350bbcc15d6b46336d2430a0a9d60ed35bf2fb5d`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
