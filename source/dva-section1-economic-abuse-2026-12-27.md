# DVA section 1 economic abuse — 27 December 2026

## Statutory source and scope

This module formalises only the DVA's section 1 definition of economic abuse. No external financial, property, contract, family or other statutory rules are imported.

## Four statutory routes

### Paragraph (a): deprivation of resources

The model requires deprivation of an economic or financial resource and at least one of the two statutory bases: the complainant is entitled to it under law, or the complainant requires it out of necessity. The resource inventory records education expenses, household necessities, mortgage-bond repayments for the shared residence/accommodation, rent for the shared residence/accommodation, and an open-ended other economic/financial resource category. The examples introduced by 'including' are not treated as an exhaustive list.

### Paragraph (b): disposal of property

The model separates the two textual limbs: disposal of household effects without the complainant's permission; or disposal of other property in which the complainant has an interest, without the complainant's permission. The interest qualifier is attached to the 'other property' limb in the formal model; household effects are not given an additional interest condition.

### Paragraph (c): use of financial resources

The model requires that the resources are the complainant's financial resources, that they are used, and that the complainant did not permit the use.

### Paragraph (d): coercion

The model requires coercion of the complainant to either relinquish control over assets or income, or sign a legal document that would enable another person to manage the complainant's finances.

## Formalisation and regression coverage

DVAActOnly/EconomicAbuse.lean defines separate facts and predicates for each paragraph, then composes them as the four constructors of DVASection1EconomicAbuseEvidence. The evidence is explicitly linked to the section 1 domestic-violence form inventory's economic-abuse constructor.

Positive and negative fixtures cover necessity-based deprivation, rejection where neither entitlement nor necessity is present, property disposal with/without permission, use of financial resources with/without permission, and both coercion targets. The core inventory records four statutory routes, five resource categories (including the open-ended other-resource case), two property categories and two coercion targets.

## Verification

The first exact-head workflows exposed unrelated syntax and duplicate-declaration issues in the reporting-protection/core integration. Those issues have been corrected in subsequent commits. Exact-head full CI for the economic-abuse module, core import and executable inventories is pending; no acceptance is claimed until the full build and model inventory pass.

## Verification accepted

Exact-head full CI [52164865994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52164865994) passed at code head `1a4d2b618bffed7dc7725abb150aeec3a2ad2b27`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The accepted code head includes the economic-abuse module, section 2A reporting/protection refinements, section 18B statutory model and core inventories.


## Integrated core verification

The property-interest distinction for disposal is explicit: household effects require disposal without the complainant's permission; other property additionally requires the complainant to have an interest in it. Exact-head integrated CI [52165034871](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52165034871) passed at `e29144daf1312693fd3c3c0854fe22560f8d901c` with the full DVA-only core and executable inventory.
