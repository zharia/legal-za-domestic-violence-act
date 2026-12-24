# Section 1 “court” definition → section 4(1) application consumer

**Review date:** 24 December 2026  
**Checklist:** A5 — definitions and interpretive provisions  
**DVA anchors:** s 1(1), definition of “court”; s 4(1)(a), (b)(i)  
**Primary sources:** Act 14 of 2021 ss 2 and 7, GG 45824, printed pp. 6 and 22–24; s 2's current court-definition wording and the whole s 4 replacement commenced 14 April 2023 under Proclamation R.117 of 2023, GG 48419. The historical narrowing of “court” by Act 31 of 2008, Schedule 1 item 1, effective 9 August 2010 under Proclamation R.41, remains recorded in `source/section-1-court-definition-exact-gazette-collation.md`.

## Operative relationship

Section 4(1)(a) permits a complainant to apply ex parte, in the prescribed form and manner, to “the court” for a protection order. Section 4(1)(b)(i) requires ordinary filing with the clerk or electronically at the electronic address of “the court having jurisdiction”. The current s 1 definition is confined to a magistrates' court for a district contemplated in the Magistrates' Courts Act. The former family-court alternative was deleted by Act 31 of 2008 and was not restored by Act 14 of 2021.

The existing application predicate retained a free-standing `courtHasJurisdiction` proposition, but did not correlate the court addressed by the application with the statutory court class. The new wrapper supplies that missing definition-use link.

## Lean implementation

`DomesticViolence/Application.lean` now defines `Section4CourtDefinitionLink` and `Section4CourtDefinitionLinkedPermitted`. The wrapper:

- preserves all existing s 4(1) applicant, ex parte, prescribed-form and prescribed-manner conditions;
- requires the application court identity to equal the identity of the qualified court;
- binds the application district identity to the district identity on `CourtQualification`; and
- requires `IsDvaCourt`, retaining the statutory Magistrates' Court / district / Magistrates' Courts Act predicates.

The existing `courtHasJurisdiction` proposition remains an independent condition in `Section4ApplicationPermitted`. Qualification as a DVA court does not, by itself, prove territorial jurisdiction in a particular application. The identity values are correlation tokens, not authentication of a real court or jurisdictional fact.

## Regressions

`DomesticViolence/Verification.lean` now includes:

- a permitted application to a qualified court with matching court and district identities;
- rejection of a non-Magistrates' Court;
- rejection of a different application-court identity;
- rejection of a district mismatch; and
- rejection where the separate application-jurisdiction condition is absent.

The existing s 4 complainant-definition link and the substantive filing conditions remain intact.

## Disposition and limits

This closes one bounded “court” definition consumer: s 4(1). Together with the existing s 11(2)(b), s 12(1) and s 13(1)(c) links, four identified judicial consumers are now connected. It does not close the remaining judicial-power uses elsewhere in the Act, the full 52-term use audit, historical application/version questions, A1/A2 source dependencies, A3 s 6A commencement evidence or independent South African legal review.

**Code commits:** model `62c03e615dd080881a9fae33d05a746147681f7c`, district-identity refinement `49b648dde9e3928e382dcf1e1a868242b49ade05`; regressions `bff1afbdb07f3f927c656540a31bd170c0e0e526`, district regression `99c5ee6512e78913770d035255f0eff8ec9457b8`. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
