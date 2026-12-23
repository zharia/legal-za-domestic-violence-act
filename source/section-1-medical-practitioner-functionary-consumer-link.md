# Section 1 medical-practitioner definition → functionary routes

**Review date:** 23 December 2026  
**DVA anchors:** s 1(1), definitions of “medical practitioner” and “functionary”; s 2A(2); s 4(3).  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, Government Gazette 45824, 28 January 2022, printed p. 14; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Existing exact-source record:** `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`.

## Gap identified

The DVA defines a medical practitioner by registration under the Health Professions Act 1974. `Definitions.lean` represented that imported condition through `MedicalPractitionerQualification` / `IsDvaMedicalPractitioner`. Separately, `FunctionaryQualification.registeredMedicalPractitioner` was a bare proposition used as a direct functionary route.

The aggregate functionary predicate was already linked to the s 2A reporter-status consumer and the s 4(3) representative-applicant consumer. However, those bridges did not require the medical-practitioner route flag to be supported by the separately typed Health Professions Act registration qualification. This was a real route-level disconnect, not a missing aggregate functionary link.

## Implemented connection

`WholeAct.lean` now defines `FunctionaryMedicalPractitionerRouteCoherent`. Whenever the medical-practitioner route is asserted, the corresponding `MedicalPractitionerQualification` must satisfy `IsDvaMedicalPractitioner`.

Two consumer wrappers preserve that condition at the operative uses:

- `Section2AFunctionaryMedicalPractitionerDefinitionLink` composes the existing section 2A reporter/functionary coherence with the typed medical-practitioner route.
- `Section4RepresentativeMedicalPractitionerDefinitionLink` composes the existing section 4(3) applicant-identity/functionary qualification link with the same typed route. The independent material-interest applicant alternative remains unaffected.

Projection theorems expose the Health Professions Act registration requirement from both linked-compliance predicates.

## Regressions

`Verification.lean` now checks that:

1. an asserted medical-practitioner route projects to `IsDvaMedicalPractitioner`;
2. an unregistered person cannot satisfy the route-coherence predicate merely because the functionary route flag is asserted;
3. the section 2A reporter consumer preserves the registration requirement; and
4. the section 4(3) functionary representative consumer preserves the registration requirement.

The existing social-worker, educator, care-giver, health-care-personnel, public-health-official and Ministerial-designation routes are not changed. No external Health Professions Act provisions beyond the DVA's incorporated registration test are formalised.

## Evidence boundary and status

Registration, identity and occupational facts remain evidence inputs. The model does not establish that a real person is registered, nor does it formalise the Health Professions Act generally. This closes one A5 definition-to-use gap only; the 52-term consumer reconciliation, incorporated-enactment version intervals, historical definitions, A1/A2 source work and A3 commencement qualification remain open.

Initial exact-head run 51370672968 exposed a namespace-closure error in the newly appended regression block; the Lean build stopped at Verification. The regression block was placed inside the intended namespace. Corrected code head `4149c0e8eea8491f93d6d745e4d88a77c5005f8d` passed exact-head Lean CI in [run 51371084253](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371084253): pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.
