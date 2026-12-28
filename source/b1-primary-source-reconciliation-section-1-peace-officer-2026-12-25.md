# B1 source hierarchy — section 1 “peace officer” definition

**Review date:** 25 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**DVA anchor:** s 1(1), definition of “peace officer”  
**Original source:** Act 116 of 1998, GG 19537, printed p. 6, s 1(xxii); official Gazette page image inspected.  
**2021 disposition:** Act 14 of 2021 s 2 retains the definition without substantive amendment.

## Hierarchy

The definition is one retained, unnumbered definition parent at current working-text line 458. It has no labelled child paragraphs or separate operative continuation. The sentence defines a peace officer by cross-reference to section 1 of the Criminal Procedure Act 1977 (Act 51 of 1977).

## Incorporated-law boundary

The DVA source unit is the one-sentence cross-reference. The CPA's full definition, appointment categories and amendments remain an external qualification dependency. This B1 entry does not formalise the CPA generally or authenticate a person's appointment as a peace officer.

## Disposition

**B1 validated:** one retained definition parent, no child units; original Act ordinal s 1(xxii) confirmed against the Gazette page image. No Lean code changed.


## Act-only formalisation — 28 December 2026

`DVAActOnly/PeaceOfficer.lean` records the retained DVA definition as a person-identity-bearing fact with one opaque qualification predicate for the CPA s 1 cross-reference. The module adds no CPA content or extra DVA test. It is integrated into `DomesticViolenceActCore`; exact-head full CI is pending. Consumer-by-consumer identity linkage remains a separate DVA-only task.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore` and exposed by the executable inventory. Exact-head full CI [52192143066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192143066) passed at `7427abb0485be61cbe188485285f23039f3146f3`, including whitespace validation, proof-hole scan, Lake resolution, complete DVA-only Lean build and executable inventory.
