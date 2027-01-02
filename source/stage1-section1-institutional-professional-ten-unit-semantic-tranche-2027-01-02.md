# Section 1 semantic tranche U-333 — institutional, professional and office definitions (ten units)

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed at `f8c2cff8ab67bf2c83e1b59b7ae9d3690e886adc`, including executable model inventory.
**Scope:** Eight unnumbered definition parents and two cumulative children of the public-health-establishment-official parent.

## Canonical source-unit inventory

| Canonical ID | Meaning |
|---|---|
| `DVA:s1-def:L269:educator` | educator |
| `DVA:s1-def:L419:health-care-personnel` | health care personnel |
| `DVA:s1-def:L423:integrated-electronic-repository` | integrated electronic repository |
| `DVA:s1-def:L442:medical-practitioner` | medical practitioner |
| `DVA:s1-def:L445:member-of-the-south-african-police-service` | member of SAPS |
| `DVA:s1-def:L448:minister` | Minister |
| `DVA:s1-def:L450:official-in-the-employ-of-a-public-health-establishment` | public health establishment official parent |
| `DVA:s-1:L452:a` | public health establishment employment child |
| `DVA:s-1:L455:b` | DG: Health functionary-designation child |
| `DVA:s1-def:L458:peace-officer` | peace officer |

## Active predicates and exact conditions

The source-unit inventory and parent/child relation are in `DVAActOnly/InstitutionalDefinitionSourceUnits.lean`; the eight active predicates are in the corresponding `Educator`, `HealthCarePersonnel`, `IntegratedElectronicRepository`, `MedicalPractitioner`, `MemberOfSAPS`, `Minister`, `PublicHealthEstablishmentOfficial` and `PeaceOfficer` modules.

- **Educator:** activity alternatives (teaches, educates, trains, or specified professional educational services) are distinct from institution classes. The referenced Schools, FET Colleges and Higher Education Act qualification inputs remain opaque. Positive fixtures cover multiple activity/institution combinations; negative fixtures reject unqualified referenced institution status.
- **Health care personnel:** external-definition qualification AND DVA s 18B functionary designation are cumulative. Positive and each single-failure negative are present.
- **Integrated electronic repository:** establishment under DVA s 6A AND establishment for domestic-violence protection orders are cumulative. The s 6A input is a cross-reference only; no commencement inference or technical repository spec is added.
- **Medical practitioner:** registration under the referenced Act is the sole external qualification input; it remains opaque. Positive and negative registration fixtures are present.
- **Member of SAPS:** membership under the referenced SAPS Act definition remains opaque. Positive and negative fixtures reject false external membership.
- **Minister:** Cabinet-member status AND responsibility for administration of justice are cumulative DVA-internal conditions; both single-failure negatives are present.
- **Public health establishment official:** employment by a public health establishment AND belonging to a category/class designated by the Director-General: Health under the DVA s 18B directive are cumulative. The two source children map exactly to these two predicates; both single-failure negatives are present.
- **Peace officer:** the Criminal Procedure Act s 1 qualification is preserved as an opaque external input; no external content or extra DVA test is imported.

## Proof/test and source mapping

The source module proves a ten-entry inventory and the public-health-official parent-to-two-children mapping. It also projects both cumulative child conditions from the qualification predicate. The eight active definition modules contain positive and negative qualification examples; the cumulative definitions have separate negative fixtures for each missing limb. The prior U-289 source record records exact source IDs and external boundaries.

## Acceptance gates

- [x] Ten canonical source units identified.
- [x] Eight parent definitions and two public-health-official children distinguished.
- [x] Educator activity/institution alternatives preserved.
- [x] Health-care and public-health official cumulative conditions preserved.
- [x] Integrated repository s 6A and protection-order purpose conditions preserved.
- [x] Minister's two conditions preserved.
- [x] External statutory classifications remain opaque.
- [x] Existing positive/negative fixtures and exact source mapping inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53309086250.
- [x] Documentation-synchronised exact-head full CI — CI 53309086250.

**Acceptance:** U-333's ten nodes are accepted at exact-head full CI 53309086250. External-law qualification and s 6A commencement remain outside this bounded acceptance.
