# Canonical functionary predicate — typed evidence for direct occupational routes

**Review date:** 23 December 2026  
**DVA anchors:** s 1(1), definitions of “functionary”, “medical practitioner”, “social worker”, “educator” and “care giver”; ss 2A(2), 4(3), and GN R.3289 regulation 4(1).  
**Related source records:** `section-1-functionary-definition.md`; `section-1-medical-practitioner-functionary-consumer-link.md`; `section-1-social-worker-functionary-consumer-link.md`; `section-1-educator-functionary-consumer-link.md`; `section-1-care-giver-functionary-consumer-link.md`.

## Architectural gap found during adversarial review

The first route-specific consumer wrappers exposed typed registration/qualification proof obligations for the medical-practitioner, social-worker, educator and care-giver branches. However, the legacy `IsFunctionary` predicate still accepted those four direct route flags as bare propositions. The wrappers were therefore an optional strengthening rather than an invariant of the canonical functionary predicate. A caller using the original section 2A, section 4(3) or regulation 4 link could bypass the new typed wrappers.

That was not sufficient closure. The model has now been tightened at the canonical predicate itself.

## Canonical typed evidence

`FunctionaryQualification` now carries optional typed evidence for each of the four direct occupational/care routes:

- `MedicalPractitionerQualification`
- `SocialWorkerQualification`
- `EducatorQualification`
- `CareGiverQualification`

`IsFunctionary` requires both the corresponding route flag and a matching typed evidence value satisfying the existing section 1 predicate. An absent qualification or an unqualified value cannot establish that direct route. The existing National Health Act / DG Health designation, public-health-employment / DG Health designation and Ministerial Gazette routes remain separate and unchanged.

The route-specific section 2A and section 4(3) wrappers now also require their supplied evidence object to equal the corresponding evidence embedded in the canonical `FunctionaryQualification`. This prevents two unrelated qualification records from being used to satisfy the same asserted route.

Because the base `Section2AFunctionaryDefinitionLinkedCompliant`, `Section4RepresentativeFunctionaryDefinitionLinkedCompliant` and regulation 4 functionary link consume `IsFunctionary`, the typed evidence requirement applies to those existing consumers without requiring a caller to opt into a new wrapper. The s 4(3) material-interest alternative remains independent.

## Adversarial regressions

`Verification.lean` includes negative cases proving that a bare route flag for each of the four direct branches does not satisfy `IsFunctionary` without typed evidence. The route-specific consumer projections also remain covered for s 2A and s 4(3), and the existing regulation 4 reporter regressions now supply typed evidence when they assert the medical-practitioner branch.

## Evidence boundary and status

The qualification structures represent legal proof obligations, not a determination that a real person is registered, employed, appointed, performing the relevant activity, caring for a protected person or has the required contact. Those facts remain evidence inputs. External enactments are not formalised generally. The other functionary routes are not broadened or collapsed.

Exact-head CI passed for corrected code head `16c27471103dae5d06d6c647de7bb99a224b1ca3` in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843): pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded. Earlier attempts exposed and corrected declaration-order, projection and simplification issues; this is the verified final regression head.
