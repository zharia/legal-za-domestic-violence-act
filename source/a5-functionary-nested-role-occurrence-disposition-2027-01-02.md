# A5 — nested functionary-role occurrence disposition (U-302)

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53302920232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53302920232) passed  
**Scope:** six section 1 functionary-role terms nested in the DVA functionary definition and their other current-Act uses.

## Source and counting method

The current consolidated Act transcription `source/domestic-violence-act-116-of-1998.md` was scanned directly, case-insensitively, for exact term strings. The occurrence counts and locations are:

| Term | Literal occurrences | Current transcription locations |
|---|---:|---|
| care giver | 2 | lines 119, 365 |
| educator | 2 | lines 277, 365 |
| health care personnel | 4 | line 364 (1), line 427 (2), line 428 (1) |
| medical practitioner | 3 | line 364 (1), line 450 (2) |
| official in the employ of a public health establishment | 1 | line 458 |
| social worker | 7 | line 364 (1), line 556 (2), lines 647, 672, 681 and 924 (1 each) |
| **Total** | **19** | **19/19 classified** |

The secondary occurrence index `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md` is used only as a cross-check/locator. The current consolidated Act transcription and the source-specific reconciliation records remain the working text evidence. The DVA's own qualifications are modelled; external professional registration, referenced Acts and designation instruments remain opaque.

## Per-term and per-occurrence disposition

### Care giver — 2/2

- **Line 119:** s 1(1) definition. The DVA predicate preserves age strictly greater than 18, protected-recipient class and the alternative of responsibility for daily needs OR substantial contact.
- **Line 365:** s 1(1) functionary definition, paragraph (a) route.
- Active route: `DVASection1CareGiverQualifies` nested in `DVASection1FunctionaryDetailedQualifies`. The recipient identity is bound to the care-recipient status evidence.
- Operative paths: s 2A(2) reporting trigger, s 4(3)(a) functionary applicant route and s 18B(3) functionary-failure route. Positive/negative evidence and identity regressions are recorded in `Functionary.lean`, `Section2AFunctionaryReporting.lean`, `Section4Applications.lean` and `Section18BFunctionaryConsumer.lean`.
- Source records: `source/stage1-section1-care-giver-source-unit-2027-01-02.md`, `source/dva-section1-protected-person-identity-bound-consumer-2027-01-02.md`.

### Educator — 2/2

- **Line 277:** s 1(1) educator definition.
- **Line 365:** s 1(1) functionary definition, paragraph (a) route.
- Active route: `DVASection1EducatorQualifies` and the `.educator` constructor of `DVASection1FunctionaryDetailedEvidence`; the nested educator identity must equal the functionary identity.
- Operative paths: generic functionary consumers in ss 2A(2) and 4(3)(a), plus the direct positive end-to-end s 18B(3) functionary-failure regression. U-293 and U-297 supply the educator and all-seven-route s 18B(3) coverage respectively.
- Source records: `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md`, `source/dva-section1-educator-functionary-consumer-2027-01-02.md`, `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`.

### Health care personnel — 4/4

- **Line 364:** s 1(1) functionary definition, paragraph (a) route.
- **Line 427 (two occurrences) and line 428 (one occurrence):** s 1(1) definition and its reference to the external National Health Act definition and designated category/class.
- Active route: `DVASection1HealthCarePersonnelQualifies` nested in the seven-route functionary evidence. The DVA's own category/class designation condition remains conjunctive with the referenced external-definition qualification.
- Operative path: generic functionary consumers and the s 18B(3) functionary-failure route; the route-specific theorem `dva_s18b_3_health_care_personnel_route_uses_both_DVA_conditions` exposes the DVA conditions. National Health Act content and directive contents remain opaque.
- Source records: `source/dva-section1-health-care-personnel-section18b-consumer-link-2026-12-28.md`, `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`.

### Medical practitioner — 3/3

- **Line 364:** s 1(1) functionary definition, paragraph (a) route.
- **Line 450 (two occurrences):** s 1(1) medical-practitioner definition and referenced Health Professions Act registration qualification.
- Active route: `.medicalPractitioner` in `DVASection1FunctionaryDetailedEvidence`, with the external registration condition retained as an opaque qualification input.
- Operative path: generic functionary consumers and the s 18B(3) functionary-failure route; U-297 adds a positive end-to-end medical-practitioner route example. No external registration rules are imported.
- Source records: `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`, `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md`.

### Official in the employ of a public health establishment — 1/1

- **Line 458:** s 1(1) definition. Its corresponding functionary route appears in the s 1 functionary paragraph (a) at line 364 as “an official in the employ of” the establishment.
- Active route: `DVASection1PublicHealthEstablishmentOfficialFacts` and the `.publicHealthEstablishmentOfficial` functionary constructor. The DVA employment and DVA designation conditions remain conjunctive and identity-bound.
- Operative path: generic functionary consumers and the s 18B(3) functionary-failure route; U-297 adds a positive end-to-end route example. The external definition of public health establishment and the directive's designated class remain opaque.
- Source records: `source/stage1-section1-institutional-professional-definition-source-units-2027-01-02.md`, `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`.

### Social worker — 7/7

- **Line 364:** s 1(1) functionary definition, paragraph (a) route.
- **Line 556 (two occurrences):** s 1(1) definition and reference to Social Service Professions Act s 17 registration.
- **Line 647:** s 2A(2)(a), reporting recipient.
- **Line 672:** s 2B(1)(a), initial recipient route.
- **Line 681:** s 2B(2)(c), submission recipient route.
- **Line 924:** s 5(1A)(b), designated social worker in the child-proceedings route.
- Active functionary route: `DVASection1SocialWorkerFacts` is identity-bearing; its opaque registration qualification must concern the same person as the functionary. The s 2A and s 2B recipient modules bind recipient identity to the DVA social-worker evidence. s 2B's initial recipient and submission recipient remain separate stages and need not be the same individual.
- s 5(1A)(b): the designated-worker route separately binds the DVA s 17 registration evidence and the opaque Children's Act s 47 designation evidence to the same worker identity (U-249). U-297 adds the s 18B(3) social-worker functionary route.
- Source records: `source/dva-section1-social-worker-identity-bound-functionary-2027-01-02.md`, `source/dva-section5-designated-social-worker-identity-2027-01-02.md`, `source/stage1-section1-functionary-social-worker-semantic-tranche-2027-01-02.md`, `source/dva-section1-functionary-seven-route-s18b-consumer-2027-01-02.md`.

## Shared functionary proof/test boundary

`DVAActOnly/Functionary.lean` exposes the seven-route inventory and route-specific extraction theorems, including:
- `dva_s1_functionary_has_seven_routes`;
- `dva_s1_functionary_social_worker_requires_same_person`;
- `dva_s1_functionary_health_care_personnel_requires_both_DVA_conditions`;
- `dva_s1_functionary_public_health_official_requires_office_and_employment`;
- `dva_s1_functionary_educator_uses_DVA_educator_definition`;
- `dva_s1_functionary_care_giver_uses_DVA_care_giver_definition`.

`DVAActOnly/Section18BFunctionaryConsumer.lean` has positive end-to-end route examples for all seven statutory routes and negative regressions for wrong identity/qualification cases. U-293 and U-297 were previously accepted at exact-head full CI [53295161006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53295161006) and [53296897363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53296897363). The current full model head passed [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000), including the executable inventory.

## Quantified disposition and limits

**19/19 literal occurrences classified across 6/52 terms.** This closes the occurrence-disposition slice for these six nested functionary-role terms. It does not claim that every A5 consumer for every one of the 52 terms is closed, nor that the 720-unit Stage 1 semantic/version/proof/test gate is complete. The functionary parent has seven routes; the separate “any other person” route designated under s 2A(1) remains distinct from the six nested occupational/care roles. External registration, referenced statutory definitions and delegated directive content remain opaque.

