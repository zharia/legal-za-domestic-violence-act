# DVA section 7(7) — other-remedy refusal bar and limited-period continuation duty

**Date:** 28 December 2026  
**Provision:** DVA s 7(7), substituted by Domestic Violence Amendment Act 14 of 2021, s 13(d)  
**Primary source:** Act 14 of 2021, GG 45824, printed folios 44–48

## Statutory structure

- **s 7(7)(a):** the court may not refuse to issue a protection order, or to impose a condition or make an order within its competence under s 7, merely because other legal remedies are available to the complainant.
- **s 7(7)(b):** where the court is of the opinion that a provision of a protection order concerns a matter which should, in the interests of justice, be dealt with further under another relevant law, the court must order that provision to remain in force for a limited period determined by the court, to afford the party concerned an opportunity to seek appropriate relief under that law.

Paragraph (a)'s two refusal targets remain distinct. A refusal on other grounds is not prohibited by this clause; a refusal merely because other remedies exist is. Paragraph (b) is a conditional mandatory duty: once both opinion elements are formed, the limited-period continuation order and opportunity must follow.

## Lean implementation

Added `DVAActOnly/Section7OtherRemedies.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Paragraph (a)

`DVASection7_7RefusalFacts` distinguishes refusal of a protection order, refusal of a condition and refusal of another competent s 7 order. The predicate rejects a refusal where the sole ground is availability of other legal remedies, while preserving refusal on other grounds and the no-refusal boundary.

### Paragraph (b)

`DVASection7_7LimitedPeriodFacts` preserves:
- the same protection order and provision identity;
- the court's two opinion elements (further dealing under other relevant law, and interests of justice);
- the DVA-defined court identity;
- the court-determined limited-period identity and the period attached to the order;
- the party concerned and the same party receiving the opportunity; and
- the opportunity to seek appropriate relief under the other relevant law.

The duty is conditional on both opinion elements and mandatory once that gateway is satisfied. The other-law reference and the content of appropriate relief remain opaque. No Maintenance Act or other external law is imported.

## Regressions

Positive and negative fixtures cover no refusal, refusal on a ground other than availability of other remedies, prohibited refusal solely because other remedies exist, the s 7(7)(b) opinion gateway, mandatory limited-period continuation, and party identity continuity. A no-opinion boundary does not activate the mandatory continuation duty.

## Scope exclusions

No external statute, maintenance procedure, remedy, form, tariff or administrative instrument is formalised. The DVA's reference to other relevant law remains an opaque cross-reference.

## Verification

Implementation commits: `8e28d6c4d9b71c3c154baeab3cf7a20dc334fb7d`, `9ebe0c20e015ac64c5a12ade82eaf6dd4d6eebc4`.  
Core integration commit: `b47ccebf4ac342f482ca4c7d29acb282f317957f`.  
Exact-head full CI [52291724798](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291724798) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The source-note commit passed full CI in [52291748310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291748310).

## Primary source

Act 14 of 2021, s 13(d), GG 45824, printed folios 44–48: https://www.justice.gov.za/legislation/acts/2021-014.pdf
