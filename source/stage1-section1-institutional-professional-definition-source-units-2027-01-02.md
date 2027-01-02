# Section 1 institutional and professional definitions — source-unit mapping batch

**Issue:** U-289  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/InstitutionalDefinitionSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Scope

This batch maps eight unnumbered section 1 definition parents and the two labelled children of the public-health-establishment-official parent:

| Definition / source node | Canonical source ID |
|---|---|
| educator | `DVA:s1-def:L269:educator` |
| health care personnel | `DVA:s1-def:L419:health-care-personnel` |
| integrated electronic repository | `DVA:s1-def:L423:integrated-electronic-repository` |
| medical practitioner | `DVA:s1-def:L442:medical-practitioner` |
| member of the South African Police Service | `DVA:s1-def:L445:member-of-the-south-african-police-service` |
| Minister | `DVA:s1-def:L448:minister` |
| official in the employ of a public health establishment | `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` |
| public-health employment child | `DVA:s-1:L452:a` |
| public-health functionary-designation child | `DVA:s-1:L455:b` |
| peace officer | `DVA:s1-def:L458:peace-officer` |

The public-health-official children are cumulative: employment by a public health establishment AND belonging to a category/class designated by the Director-General: Health under the DVA s 18B directive. The new mapping preserves this two-child structure.

## Formalisation

The module imports the existing DVA-only definition models and supplies an exact ten-node source-unit inventory, canonical IDs and a parent-to-two-children mapping for the public-health-official definition. It proves that both public-health-official child conditions are required by the existing qualification predicate.

## External boundaries

The batch does not import or formalise external statutory definitions or directive content. In particular, the National Health Act, Health Professions Act, SAPS Act, Criminal Procedure Act, and external educational-sector Acts remain opaque where referenced. The s 6A repository establishment condition is retained as the DVA cross-reference input; no commencement or operational inference is made. Minister qualification remains the DVA's own Cabinet-member AND justice-responsibility test.

## Acceptance

- [x] Eight unnumbered definition parents identified.
- [x] Public-health-official parent and two cumulative child units identified.
- [x] Ten canonical source IDs represented.
- [x] Existing DVA-only models imported without external-law expansion.
- [x] Public-health-official parent-to-child relation and cumulative predicate theorem added.
- [x] Active-core import and executable inventory output added.
- [x] Implementation exact-head full CI [53283156031](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283156031) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head full CI [53283422903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283422903) passed.

## Boundary

This is source-unit mapping only. It does not by itself close A5's exhaustive per-use audit, A1 version/effective-interval reconciliation, delegated-instrument verification or independent legal review.


U-289 is accepted. Implementation exact-head CI [53283156031](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283156031) and documentation-synchronised exact-head CI [53283422903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283422903) passed, including executable model inventory.


## U-354 — A5 occurrence closure — 2 January 2027

U-354 closes the eleven literal “member of the South African Police Service” occurrences. The s 1 parent remains linked to the opaque SAPS Act membership definition; no external membership-law content is imported. Exact DVA-only consumers are mapped across ss 2, 2A, 3A, 4A, 8, 9, 18 and 18B. Phrase variants and related “member of the Service” uses remain distinct from the exact-string denominator. SAPS member, peace officer and functionary are not collapsed. See `source/a5-u354-saps-member-eleven-occurrence-a5-closure-2027-01-02.md`.
