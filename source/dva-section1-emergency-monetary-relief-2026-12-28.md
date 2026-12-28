# DVA section 1(1) "emergency monetary relief" — Act-only formalisation — 28 December 2026

## Enacted wording and amendment operation

Original DVA s 1 definition, as substituted by Domestic Violence Amendment Act 14 of 2021, s 2. Exact Gazette collation: `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`, definition 1. Original wording covered compensation for losses at the time of issue and four categories. The substituted definition expands timing to losses suffered before OR at issue, expands the expense categories to seven, and adds a separate maintenance limb.

## Paragraph (a): compensation

The DVA definition covers monetary losses:
- suffered by a complainant;
- before OR at the time of issue of a protection order;
- as a result of domestic violence.

The seven named expense categories are loss of earnings; medical, optical, dental and related expenses; relocation and accommodation; household necessities; education; transportation; and psychosocial services and counselling. The DVA says "including", so the model preserves an open additional monetary-loss category rather than closing the list.

## Paragraph (b): maintenance

A separate limb covers maintenance of any:
- child;
- person with a disability; or
- older person,

in the complainant's care, to whom the respondent has a duty of care, pending finalisation of maintenance proceedings under the external Act expressly named by the DVA.

## Lean formalisation

Added `DVAActOnly/EmergencyMonetaryRelief.lean`, integrated into the Act-only core and executable inventory. Compensation and maintenance are distinct constructors with separate qualification predicates. Positive and negative regressions cover the timing and domestic-violence causation conditions; the care and respondent duty-of-care conditions; and all three maintenance beneficiary classes. The external maintenance-proceedings condition is opaque.


### Child beneficiary boundary

The child beneficiary route is now exposed by `dva_s1_emergency_maintenance_child_beneficiary_requires_under_18` in `DVAActOnly/EmergencyMonetaryRelief.lean`. Given a qualifying maintenance item whose beneficiary class is `.child`, the theorem proves the matching protected-person evidence is `.child age` and that `age < 18`. A negative regression rejects age 18. This is the DVA section 1 child definition applied to the section 1 emergency-maintenance beneficiary limb; no external child-law test is added.

The first proof attempt at `24e26ebb8318645753d3db2a08ee452ec505e110` failed on constructor-case equality reduction (CI [52225335232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225335232)). The proof was corrected at `8147b92f70e75cf57fd56e28ead60650d8365ca7`; exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242) passed.

## Scope boundary

This formalises the DVA's section 1 definition only. It does not formalise the separate court power in s 7(4), any maintenance proceedings, the Maintenance Act or any external maintenance rule.

## Verification

Core integration and executable inventory passed exact-head full CI [52182187910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182187910) at code head `e1d2eb5c005bf959e8b447bb29b7feba5f0644fc`. The run included whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.


## DVA section 7(4) consumer and beneficiary-class link — 28 December 2026

The section 1 definition is now consumed by the Act-only s 7(4) model in `DVAActOnly/Section7EmergencyMonetaryRelief.lean`. The maintenance limb now carries typed beneficiary evidence and requires class/evidence consistency:
- child evidence uses the DVA's under-18 definition;
- disability evidence uses the DVA's impairment, moderate/severe severity and functional/daily-activity limitation model;
- older-person evidence remains an opaque qualification under the external definition expressly referenced by the DVA.

The s 7(4) order model also binds the same complainant, binds the maintenance respondent to the respondent owing the duty of care, requires regard to both parties' financial needs/resources, preserves the court's discretion and no-order/no-evidence boundary, and records the civil-judgment effect only for an issued order.

Exact-head full CI [52209573090](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52209573090) passed at code head `c00d5a1ab0c26a8c58d5933159a854148656846d`, including the full Lean build and executable inventory. This is an Act-only implementation; no maintenance legislation or external older-person criteria are imported.
