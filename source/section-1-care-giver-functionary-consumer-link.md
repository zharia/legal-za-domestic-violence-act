# Section 1 care-giver definition → functionary routes

**Review date:** 23 December 2026  
**DVA anchors:** s 1(1), definitions of “care giver” and “functionary”; ss 2A(2) and 4(3).  
**Existing semantic source record:** `source/section-1-child-and-caregiver-definitions.md`.

## Gap identified

The care-giver definition was already represented by `IsCareGiver`: the person must be strictly older than eighteen and must either be responsible for the daily needs of a child, person with a disability or older person, or have substantial contact with one of those protected persons. However, `FunctionaryQualification.careGiver` remained a bare proposition. The aggregate functionary links at ss 2A(2) and 4(3) therefore did not bind the direct care-giver functionary branch to the typed age and alternative care/contact conditions.

## Implemented connection

Added `CareGiverQualification` and `IsDvaCareGiver` in `Definitions.lean`, reusing the existing `IsCareGiver` predicate rather than duplicating its logic. The evidence structure carries age, responsibility for daily needs and substantial contact as separate inputs.

`WholeAct.lean` now defines `FunctionaryCareGiverRouteCoherent`. When the care-giver functionary route is asserted, the corresponding typed qualification must satisfy `IsDvaCareGiver`.

- `Section2AFunctionaryCareGiverDefinitionLink` carries the definition into the s 2A reporter/functionary consumer.
- `Section4RepresentativeCareGiverDefinitionLink` carries it into the s 4(3) functionary representative consumer.
- Other functionary routes and the s 4(3) material-interest alternative remain independent.

## Regressions

`Verification.lean` covers a qualifying adult with substantial contact, the strict age-18 rejection boundary, and the qualification projections through both section 2A and section 4(3) consumers.

## Evidence boundary and status

Age, care responsibility, substantial contact and identity remain evidence inputs. The model does not determine those facts for a real person. This closes one A5 definition-to-use gap only; the 52-term consumer reconciliation, historical definitions, incorporated-enactment version intervals and A1/A2/A3 dependencies remain open.

Exact-head CI passed for regression head `8b6c17f351b38eacceb480e3088dd51f77a3ca70` in [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955): pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.
