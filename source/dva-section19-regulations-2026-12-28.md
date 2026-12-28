# DVA section 19 — regulation-making power

**Date:** 28 December 2026  
**Provision:** DVA s 19(1)–(2), substituted by Domestic Violence Amendment Act 14 of 2021, s 25, effective 14 April 2023  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 19.

## Statutory structure

- **s 19(1):** the Minister *may* make regulations regarding prescribed forms; State financial assistance to complainants/respondents without means to pay service fees and to witnesses attending DVA proceedings; legal aid at State expense in appropriate cases, in consultation with Legal Aid South Africa, for the listed beneficiary classes to assist with protection-order applications; other matters required to be prescribed; and other matters the Minister deems necessary or expedient to achieve the Act's objects.
- **s 19(2)(a):** regulations must be submitted to Parliament before Gazette publication.
- **s 19(2)(b):** regulations which may result in State expenditure must be made in consultation with the Cabinet member responsible for finance.
- **s 19(2)(c):** regulations may create offences for contravention or non-compliance, punishable by a fine or imprisonment not exceeding one year.

## Lean implementation

Added `DVAActOnly/Section19Regulations.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model preserves the discretionary regulation-making power and enumerates the six subject-matter categories. Legal-aid provisions require an appropriate case, consultation with Legal Aid South Africa and assistance with a protection-order application, with the five statutory beneficiary classes represented. Expenditure-triggered consultation, prior parliamentary submission before Gazette publication, and the optional offence penalty are separate predicates. Imprisonment is bounded at 12 months; no fine amount is invented.

## Scope boundary

No regulation text, Legal Aid South Africa rules, finance procedure or external instrument is imported. The consultation with Legal Aid South Africa and the Cabinet member responsible for finance remains an opaque statutory condition. The s 19(1)(c) child beneficiary branch now consumes the DVA's own section 1 under-18 definition through `DVASection19LegalAidChildRecipientQualifies`; the model does not import Legal Aid rules or regulation content.

## Verification

The module and core integration are committed on `main`. Exact-head full CI is pending; this increment is not yet accepted.

## Section 1 child-definition consumer link

The DVA's s 19(1)(c) beneficiary list expressly includes “a child”. Added `DVASection19LegalAidChildRecipientFacts` and `DVASection19LegalAidChildRecipientQualifies` to bind that statutory child branch to `DVASection1Child`. Regression examples accept a covered 17-year-old and reject age 18 or an uncovered child. This is only the DVA's beneficiary-class boundary; Legal Aid South Africa's rules and any regulations remain excluded. Core projection: `act_only_core_s19_1_c_child_legal_aid_uses_DVA_child_definition`. Exact-head full CI [52331734575](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331734575) passed at code head `9b9d5f8a8c11a7812f9cba4fd1d45f7af0ada2e4`; documentation-head full CI [52331915608](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52331915608) also passed. The s 19(1)(c) child-definition link is accepted.

## Same-recipient child age evidence refinement

The initial child-class bridge was strengthened to bind the age evidence to the same recipient whose class is covered. `DVASection19LegalAidChildRecipientEvidence` now carries the recipient identity and age-evidence recipient identity; `DVASection19LegalAidChildRecipientQualifies` requires the DVA under-18 rule, the `.child` beneficiary branch in the section 19 legal-aid facts, and identity equality. Regressions reject age 18, identity mismatch, and a legal-aid subject that does not cover children. This does not assert that every legal-aid provision must cover every class; it tests the child branch when that class is invoked.

Core projection: `act_only_core_s19_1_c_child_legal_aid_uses_DVA_child_definition_and_same_identity`. Exact-head full CI [52332505303](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332505303) passed at code head `4827c0575369b4f009acc018cc244c07128733c8`; documentation-head full CI [52332553136](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52332553136) also passed. **Accepted.**
