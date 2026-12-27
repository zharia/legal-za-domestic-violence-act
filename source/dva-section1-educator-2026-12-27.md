# DVA section 1(1) "educator" — Act-only formalisation — 27 December 2026

## Enacted wording

The definition was inserted by Act 14 of 2021, section 2. The exact Gazette wording/current-transcription comparison is recorded in `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, §1.

The DVA covers any person who:
- teaches, educates or trains other persons; OR
- provides professional educational services, including professional therapy and education psychological services;

at one of the DVA's enumerated institutional classes. It expressly includes a person appointed to exclusively perform extracurricular duties.

## Institutional classes

The model preserves eight classes:
1. public schools;
2. independent schools;
3. public colleges;
4. private colleges;
5. public further education and training institutions;
6. private further education and training institutions;
7. public higher education institutions; and
8. private higher education institutions.

The DVA's external statutory references are opaque inputs only:
- the South African Schools Act definition for public/independent schools;
- the FET Colleges Act establishment/declaration/registration status for FET institutions; and
- the Higher Education Act definition for higher education institutions.

The DVA does not attach an external statutory qualification to the separate "public and private colleges" phrase; those two classes are therefore not given one in this model.

## Lean formalisation

Added `DVAActOnly/Educator.lean`, integrated into `DomesticViolenceActCore`, and exposed in the executable inventory. The module enumerates the four activity routes (with three service kinds under professional educational services) and eight institution classes. The exclusively-extracurricular appointment fact is carried explicitly but is not made an independent qualification gate or an alternative to the stated activity/institution requirements.

Positive and negative regressions cover the activity/service alternatives, each institution group, the external qualification inputs and the extracurricular inclusion.

## Scope boundary

No content of the South African Schools Act, FET Colleges Act or Higher Education Act is imported or formalised. The named references remain opaque, as required by the DVA-only mandate.

## Verification

Core integration and executable inventory are committed. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports six activity variants and eight institution classes. Exact-head full CI [52177572803](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52177572803) passed at code head `495b9d145762d9f536db1db2c38cd59b071eaaa2`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
