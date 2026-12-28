# DVA section 7(1)(a), (b), (d), (e), (f), (g) and (h) — remaining prohibition routes

**Date:** 28 December 2026  
**Provision:** DVA s 7(1)(a), (b), (d), (e), (f), (g) and (h), substituted by Domestic Violence Amendment Act 14 of 2021, s 13(a)  
**Primary source:** Act 14 of 2021, GG 45824, printed folios 44–48

## Statutory structure and boundaries

This increment covers the remaining routes in the substituted s 7(1):
- **(a):** committing or attempting to commit any act of domestic violence;
- **(b):** enlisting another person to commit any such act;
- **(d):** entering a specified part of a residence shared by complainant and respondent;
- **(e):** entering the complainant's residence;
- **(f):** entering the complainant's workplace or place of studies;
- **(g):** preventing a complainant who ordinarily lives or lived in the shared residence contemplated in (c) from entering or remaining in that residence or a specified part; and
- **(h):** committing any other act specified in the protection order.

Paragraphs **(c)** and **(gA)** remain in their dedicated modules. Paragraph (d) is not given paragraph (c)'s express best-interests proviso: the model requires a shared residence and a specified part belonging to it, but does not import the (c) proviso into (d).

## Lean implementation

Added `DVAActOnly/Section7ProhibitionRoutes.lean` and integrated it into `DomesticViolenceActCore.lean`.

All routes share a typed context binding the s 5/s 6 protection-order source, protection-order identity, DVA-defined court, complainant and respondent.

### Conduct routes

Paragraph (a) consumes the DVA section 1 sixteen-form domestic-violence evidence union and distinguishes committing from attempting. Where the selected evidence supplies an actor identity, it must match the respondent; where the DVA evidence does not supply one, no universal actor field is invented.

Paragraph (b) requires a distinct helper, the respondent's enlistment of that helper, and the helper's intended commission of a qualifying DVA act against the same complainant. Where the selected evidence supplies an actor identity, it must match the helper.

### Place and residual routes

Paragraph (d) binds the specified part to a residence shared by the complainant and respondent, without adding the paragraph (c) best-interests proviso. Paragraph (e) identifies the complainant's residence. Paragraph (f) distinguishes workplace and place of studies. Paragraph (g) requires the complainant ordinarily to live or have lived in the shared residence and binds the prohibited prevention of entry/remain to either the whole residence or a specified part. Paragraph (h) preserves an open residual act class but requires the act to be specified in the protection order.

## Regressions

Positive fixtures cover all seven routes. Negative fixtures reject an enlisted helper who is not another person, a specified part outside the shared residence, a non-complainant residence, a place not identified as the complainant's workplace/study place, a complainant without the ordinary-residence link under (g), and an unspecified residual act under (h). The (d) positive fixture deliberately has no best-interests field, guarding against importing the (c) proviso.

## Scope exclusions

No external residence, employment, education, property, criminal-law or procedural test is imported. The domestic-violence acts are drawn only from the DVA's section 1 definition and its typed evidence modules.

## Verification

Implementation commits: `88998e67b00e4088b0c0ff740dd264a73f87b38b`, `1454737f22c80b22a54c25a187f6ef48922aaab0`, `0122dc3d260f5c01671afb8455f9c2c75d0cb757`, `61e7b7b6caea34317c8c13b6e70e5fc563fdab14`.  
Core integration commit: `756595dd67cb5b4207794ea4e8d9cb5598cb6800`.  
Exact-head full CI [52294959911](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52294959911) passed at code head `61e7b7b6caea34317c8c13b6e70e5fc563fdab14`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Earlier exact-head inventory runs exposed incomplete court-qualification reductions in the new fixtures; those were corrected before this accepted run.

## Primary source

Act 14 of 2021, s 13(a), GG 45824, printed folios 44–48: https://www.justice.gov.za/legislation/acts/2021-014.pdf
