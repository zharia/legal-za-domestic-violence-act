# DVA section 7(5)(a)–(b) — address and contact-detail protection

**Date:** 28 December 2026  
**Provision:** DVA s 7(5)(a)–(b), substituted by Domestic Violence Amendment Act 14 of 2021, s 13(c)  
**Primary source:** Act 14 of 2021, GG 45824, printed folios 44–48

## Statutory structure

- **s 7(5)(a):** the physical, home, study and work addresses and contact details of the complainant or related person to whom the protection order relates must be omitted, unless the nature of the terms of the order necessitates inclusion.
- **s 7(5)(b):** the court may issue directions to ensure that the complainant's or related person's specified addresses and contact details are not disclosed in any manner which may endanger safety, health or wellbeing.
- **s 7(5)(c):** the separate child-address non-disclosure rule remains in `DVAActOnly/Section7ChildSafeguards.lean`. This increment does not weaken or merge that rule.

## Lean implementation

Added `DVAActOnly/Section7AddressProtection.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model enumerates the five protected detail classes: physical address, home address, study address, work address and contact details. Any inclusion requires the nature-of-the-order-terms necessity exception. An empty inclusion list preserves the statutory default omission.

The protected person is typed as either the complainant or a related person. The related-person route requires the DVA section 1 related-person evidence to identify the same complainant and protected person and satisfy the DVA definition.

The discretionary direction route, when exercised, requires:
- the same protection-order identity, complainant and protected person;
- a court satisfying the DVA section 1 court definition;
- at least one protected detail class;
- at least one of the three statutory endangerment interests (safety, health or wellbeing); and
- a direction that prevents disclosure in the endangering manner.

No direction is required when the court does not exercise the discretionary power. The direction may protect detail classes independently of whether those details were included under paragraph (a).

## Regressions

Positive fixtures cover complainant and related-person routes, default omission, justified inclusion and a safety direction. Negative fixtures reject inclusion without necessity, mismatched related-person identity and a direction without an endangerment class. The no-direction boundary remains compliant.

## Scope exclusions

No external related-person, privacy, data-protection, child-law or court-procedure rules are imported. The related-person class is the DVA's own section 1 definition. The child-specific s 7(5)(c) rule remains separately formalised and is not replaced by the general rule.

## Verification

Implementation commit: `0570a9d6d1d104df071bde59a3121b88d24da368`.  
Core integration commit: `686c9964c2761905bf65eae3067cbf537346f1c8`.  
Exact-head full CI [52291286726](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291286726) passed at the integrated core head, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The source-note commit also passed full CI in [52291328767](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52291328767).

## Primary source

Act 14 of 2021, s 13(c), GG 45824, printed folios 44–48: https://www.justice.gov.za/legislation/acts/2021-014.pdf
