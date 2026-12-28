# DVA section 1(1) "functionary" — Act-only formalisation — 28 December 2026

## Enacted source and structure

Act 14 of 2021, section 2, inserted the definition in the substituted section 1. The exact Gazette/current-transcription collation is `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §2.

The DVA definition has two paragraphs:
- paragraph (a): a medical practitioner, health care personnel, social worker, an official in the employ of a public health establishment, an educator or a care giver; and
- paragraph (b): any other person designated in terms of section 2A(1).

This is six named classes in paragraph (a), plus the additional designated-person route in paragraph (b): seven routes in total.

## Formalisation

Added `DVAActOnly/Functionary.lean`, integrated into `DomesticViolenceActCore` and the executable inventory.

The typed routes preserve the DVA's distinctions:
- **Medical practitioner:** registration under the expressly referenced Health Professions Act is an opaque qualification. No external Act is imported.
- **Health care personnel:** both the referenced external definition and the DVA-specific requirement that the person belong to a category/class designated as a functionary under a directive contemplated in s 18B are separately required. The external definition and directive contents remain opaque.
- **Social worker:** classification remains an opaque input; no external professional regime is imported.
- **Public health establishment official:** employment by an establishment qualifying under the DVA's expressly referenced definition AND membership of a category/class designated by the Director-General: Health under a directive contemplated in DVA s 18B are both required. The establishment classification and actual directive designation remain opaque evidence inputs.
- **Educator:** reuses the DVA's own section 1 educator model, identity-bound to the functionary person. The educator's external statutory classifications remain opaque inside that model.
- **Care giver:** classification remains an opaque input; no external regime is imported.
- **Additional designated person:** reuses the DVA's own s 2A(1) designation model, including the Minister's designation and Gazette-notice conditions and the two statutory designation routes.

The detailed model now replaces the generic functionary input throughout the DVA s 2A reporting trigger, s 2B failure composition and reporting-protection composition. Each reporting record binds the functionary's person identity to the reporter identity, preventing a qualifying functionary record for one person from being used to satisfy another person's reporting trigger.

## Regression coverage

Positive and negative regressions cover medical-practitioner qualification, both health-care-personnel conditions, social-worker classification, public-health official plus employment, caregiver classification, and the s 2A(1) designated-person route. The educator and designated-person branches have explicit projection theorems.

## Scope boundary

No Health Professions Act, National Health Act, professional-registration rules, directive text, regulations or other external content is imported. Only the DVA's own s 18B and s 2A(1) structures are reused.

## Verification

Core and executable integration are committed. Exact-head full CI is pending.


## Verification acceptance

The detailed model is consumed by the s 2A reporting trigger and the downstream s 2B/reporting-protection compositions. Those records require the functionary person identity to equal the reporter identity. A negative regression rejects a mismatch. Exact-head full CI [52185898417](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52185898417) passed at `dc277f6c888d32621527b1fddf24ba3bb68bc57f`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.


## Health-care-personnel integration refinement

The health-care-personnel route no longer stores duplicated untyped proposition fields. It now consumes `DVASection1HealthCarePersonnelFacts`, requires the full cumulative qualification, and binds the nested person identity to the functionary identity. The dedicated module and integration passed exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431).


## Downstream health-care-personnel refinement

The health-care-personnel branch now consumes the dedicated `DVASection1HealthCarePersonnelFacts` type, requires both statutory conditions, and binds its person identity to the functionary. This refinement passed exact-head full CI [52186339431](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52186339431).


## Medical-practitioner integration refinement

The medical-practitioner route now consumes `DVASection1MedicalPractitionerFacts`, requires the registration qualification, and binds the same person identity. The s 2A, s 2B and reporting-protection consumers retain the detailed route and reporter identity binding. Exact-head full CI [52187191326](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187191326) passed.


## Public-health official route integration and exact-head acceptance

The dedicated `DVAActOnly/PublicHealthEstablishmentOfficial.lean` type is now consumed by the functionary route. The functionary evidence retains the same person identity, nested official facts, the public-health-establishment employment qualification and the DVA s 18B designation condition. A projection theorem exposes both conjunctive conditions; positive and negative fixtures reject either missing condition. Exact-head full CI [52191541882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52191541882) passed at `a7f3b314d22ecf5b2bed4786f23bc8bdb4dd3e48`, including the complete DVA-only Lean build and executable inventory.


## Care-giver route integration acceptance

The care-giver branch now consumes `DVASection1CareGiverFacts`, requires the nested DVA definition and binds its identity to the functionary. The section 2A reporting helper uses that typed branch; positive and identity-mismatch regressions are included. Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed.
