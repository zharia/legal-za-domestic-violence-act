# Section 1 semantic tranche U-320–U-323 — complainant, court, Director-General and disability

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53306979680](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53306979680) passed at `c23bd3342cc121e4d73c6e83b696d21226e61e09`, including executable model inventory.  
**Scope:** Four unnumbered definition-parent source units.

## U-320 — complainant

Canonical source: `DVA:s1-def:L142:complainant`. Active model: `DVAActOnly/Complainant.lean`. Source mapping: `DVAActOnly/ComplainantSourceUnits.lean`. Detailed source record: `source/stage1-section1-complainant-source-unit-2027-01-02.md`.

The direct route requires the person to have been or allegedly have been subjected to domestic violence, the DVA domestic relationship to the respondent, and identity agreement across complainant, relationship and domestic-violence evidence. The child-in-care route requires the child to be under 18, the primary complainant to qualify under the direct route, and the child to be in that complainant's care. It does not invent separate domestic-relationship or domestic-violence evidence for the child. The model's complainant identity projection identifies the child—not the primary complainant—as the complainant for the extension. Positive and negative fixtures cover direct and child-in-care routes, age 18, absence of care, wrong domestic-violence complainant identity and missing allegation.

Proof anchors: `dva_s1_complainant_person_identity_direct`, `dva_s1_complainant_person_identity_child_in_care`, `dva_s1_complainant_direct_requires_relationship_and_domestic_violence`, `dva_s1_complainant_child_in_care_requires_under_18_and_qualifying_primary_complainant`, and `dva_s1_complainant_child_in_care_does_not_require_separate_DV_evidence_for_child`.

## U-321 — court

Canonical source: `DVA:s1-def:L157:court`. Active model: `DVAActOnly/Court.lean`; source mapping: `DVAActOnly/CourtSourceUnit.lean`. Detailed source record: `source/stage1-section1-court-source-unit-2027-01-02.md`.

The current amended DVA definition is limited to a magistrates' court for a district contemplated under the referenced Magistrates' Courts Act. The superseded family-court alternative is not reintroduced. The external institutional classification remains opaque. Positive and negative fixtures test the current qualification condition. Proof anchor: `dva_s1_current_court_definition_requires_district_magistrates_court`.

## U-322 — Director-General

Canonical source: `DVA:s1-def:L180:director-general`. Active model: `DVAActOnly/DirectorGeneral.lean`; source mapping: `DVAActOnly/DirectorGeneralSourceUnit.lean`. Detailed source record: `source/stage1-section1-director-general-source-unit-2027-01-02.md`.

The defined office is “Director-General: Justice and Constitutional Development”. It is not an incumbent-person definition and does not authenticate an office-holder. It is kept distinct from Director-General: Health and Director-General: Communications and Digital Technologies. The source-unit map is an exact one-entry map to the existing office constructor, with equality proof; no external appointment or public-service test is invented.

## U-323 — disability

Canonical source: `DVA:s1-def:L182:disability`. Active predicate: `DVASection1DisabilityQualifies` in `DVAActOnly/Definitions.lean`; source mapping: `DVAActOnly/DisabilitySourceUnit.lean`. Detailed source record: `source/stage1-section1-disability-source-unit-2027-01-02.md`.

The six impairment domains (physical, sensory, communication, intellectual, mental and psychological) are alternatives within the unnumbered definition, not invented paragraph children. Qualification requires all three cumulative limbs: moderate OR severe limitation; limitation of function or daily activities; and causation of that limitation by the impairment. Positive and negative regressions exercise a qualifying sensory impairment and reject absent functional limitation, mild severity and absent causation. The source-unit theorem projects all three limbs. No external disability classification is imported.

## Acceptance gates

- [x] Four canonical parent source units identified.
- [x] Direct/child-in-care complainant routes and identity projections audited.
- [x] Current court definition distinguished from superseded family-court wording.
- [x] Director-General office distinguished from other offices and incumbent identity.
- [x] Disability's six domains and three cumulative qualification limbs audited.
- [x] Existing positive/negative regressions and source-unit proofs inventoried.
- [ ] Combined exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head full CI.

**Acceptance:** U-320–U-323's four nodes are accepted. They add four new nodes: detailed semantic evidence advances from 130/184 to 134/184; whole-Act unit-level evidence advances from 666/720 to 670/720. U-324 is a supplemental revalidation of seven nodes already counted under U-256 and adds no new nodes. External statutory qualification content, commencement/effective intervals, unresolved legal interpretation holds and independent legal review remain separate.
