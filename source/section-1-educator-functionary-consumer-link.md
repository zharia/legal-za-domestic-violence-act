# Section 1 educator definition → functionary routes

**Review date:** 23 December 2026  
**DVA anchors:** s 1(1), definitions of “educator” and “functionary”; ss 2A(2) and 4(3).  
**Source record:** `source/section-1-educator-electronic-communications-audit.md`, read with the current s 1 transcription and the operative Act 14 of 2021 s 2 definition text.

## Gap identified

The DVA's educator definition is bounded by both a set of qualifying institutional classes and specified educational activities. It expressly includes professional therapy and educational psychological services, and does not exclude a person appointed exclusively to perform extracurricular duties.

The repository already represented this with `EducatorInstitution`, `EducatorActivity`, `EducatorQualification` and `IsDvaEducator`. However, `FunctionaryQualification.educator` remained a bare proposition. The aggregate functionary links to ss 2A(2) and 4(3) therefore did not bind that direct functionary branch to the typed educator definition.

## Implemented connection

`WholeAct.lean` now defines `FunctionaryEducatorRouteCoherent`: when the educator functionary route is asserted, the corresponding `EducatorQualification` must satisfy `IsDvaEducator`.

- `Section2AFunctionaryEducatorDefinitionLink` carries the typed educator definition through the section 2A reporter/functionary consumer.
- `Section4RepresentativeEducatorDefinitionLink` carries it through the s 4(3) functionary representative consumer.
- The material-interest alternative under s 4(3) and all other functionary routes remain independent.

The existing `IsDvaEducator` definition is reused; no parallel educator ontology or external education-statute formalisation was introduced.

## Regressions

`Verification.lean` covers positive projection from an asserted educator route, rejection where the typed educator qualification lacks a qualifying educational activity, and both section 2A and section 4(3) consumer projections.

## Evidence boundary and status

The institutional type and activity qualification are model inputs; they do not prove an individual's employment, appointment, activities or institutional status. The incorporated education statutes' current versions remain within E1–E2. This closes one A5 definition-to-use gap only; the wider 52-term consumer reconciliation and A1/A2/A3 dependencies remain open.

Exact-head CI passed for regression head `d1fad4796ff381c25c55c4a8ea4fc7699c0166c4` in [run 51372258609](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372258609): pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.
