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

## Scope boundary

This formalises the DVA's section 1 definition only. It does not formalise the separate court power in s 7(4), any maintenance proceedings, the Maintenance Act or any external maintenance rule.

## Verification

Core integration and executable inventory passed exact-head full CI [52182187910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182187910) at code head `e1d2eb5c005bf959e8b447bb29b7feba5f0644fc`. The run included whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
