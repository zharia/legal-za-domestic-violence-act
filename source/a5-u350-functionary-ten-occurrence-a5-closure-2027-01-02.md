# U-350 — functionary ten-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “functionary”; ss 2A, 4 and 18B.

## 1. Exact occurrence inventory

The A5 secondary literal index records **ten** occurrences:

| Locator | Context | Disposition |
|---:|---|---|
| 362 | s 1 unnumbered “functionary” definition parent | Seven DVA routes: medical practitioner, health care personnel, social worker, public health establishment official, educator, care giver, and an additional person designated under s 2A(1). |
| 429 | s 1 “public health establishment official” definition | Functionary designation under a s 18B directive; this is a cross-definition consumer of the DVA functionary concept. |
| 464 | s 1 “public health establishment official” definition, paragraph (b) | A category/class designated by Director-General: Health under a s 18B directive as a functionary. |
| 633 | s 2A(1)(b) | Person employed by a class/category of entities as a functionary; mapped to the additional s 2A(1) designation route. |
| 635 | s 2A(2) | Functionary reporting trigger in the course of duties/functions. |
| 656 | s 2A(3) | Good-faith reporting immunity for a functionary referred to in subsection (2). |
| 782 | s 4(3)(a) | Functionary may bring an application on behalf of the complainant, subject to paragraph (b). |
| 2039 | s 18B(2)(b) | Minimum directive topic for how a functionary must deal with a child, person with a disability or older person. |
| 2051 | s 18B(2)(e) | Minimum directive topic concerning complaints against a functionary, SAPS member or peace officer. |
| 2062 | s 18B(3) | Directives must ensure adequate disciplinary steps against a functionary or person who fails to comply. |

All ten hits are assigned. The definition and the cross-definition/operative consumers are distinguished; the s 18B uses are not collapsed into the individual s 2A reporting trigger.

## 2. Definition and formalisation

Canonical parent source unit: `DVA:s1-def:L354:functionary`. The active predicate is `DVASection1FunctionaryDetailedQualifies` in `DVAActOnly/Functionary.lean`. It preserves seven routes and their route-specific DVA conditions. The additional-person route requires a designation under s 2A(1); the public-health route retains the s 18B directive-designation condition.

External professional/institutional definitions remain opaque. The DVA's own educator and care-giver definitions are reused directly. Health-care personnel require both the referenced external qualification and the DVA s 18B designation condition; no external professional statute is imported.

## 3. Operative consumers

- **s 2A(1)–(3):** the functionary's employment/designation route, reporting trigger and good-faith immunity are modelled in `DVAActOnly/Section2AFunctionaryReporting.lean` and `DVAActOnly/Reporting.lean`.
- **s 4(3):** the on-behalf applicant route in `DVAActOnly/Section4Applications.lean` requires the same applicant identity and qualifying DVA functionary evidence; the material-interest route remains distinct.
- **s 18B(2)(b):** the functionary-treatment directive topic is class-level directive content, not an individual functionary qualification.
- **s 18B(2)(e):** complaints against functionaries/SAPS members/peace officers are represented as a distinct directive topic.
- **s 18B(3):** the disciplinary-step requirement is a directive compliance topic, not a redefinition of “functionary”.
- **s 1 public-health-establishment-official definition:** both the parent and paragraph (b) references to functionary designation are mapped to the DVA functionary/public-health route.

## 4. Proof and verification evidence

- U-259/U-297/U-302 provide the existing functionary source and s 18B consumer evidence.
- U-333 maps the eight institutional/professional definition parents and the two public-health-official child units.
- `DVAActOnly/Functionary.lean` proves the seven-route inventory and route-specific conditions, with positive/negative regressions for route identity and external qualification/designation boundaries.
- `DVAActOnly/Reporting.lean` tests the s 2A/s 2B reporting contexts; `DVAActOnly/Section4Applications.lean` tests the functionary applicant identity; `DVAActOnly/Section18BDirectives.lean` exposes the directive-topic requirements.
- Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed, including full Lean build and executable model inventory.

## 5. A5 acceptance

- [x] All ten literal occurrences located and assigned to statutory context.
- [x] Seven functionary routes mapped without importing external professional definitions.
- [x] Public-health-official cross-definition references mapped to s 18B designation.
- [x] s 2A designation, reporting and immunity uses mapped.
- [x] s 4 on-behalf applicant route mapped with same-applicant identity.
- [x] s 18B(2)(b), (e) and (3) class-level directive/compliance uses distinguished.
- [x] Positive/negative regressions and exact-head full CI evidence recorded.

**Accounting:** U-350 closes the bounded A5 “functionary” term. The accepted-term count advances from **33/52 to 34/52**, and the remaining queue decreases from **19/52 to 18/52**. External professional qualification and independent Act-wide legal review remain separate.
