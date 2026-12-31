# Section 1 “prescribed” — section 8 consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — all four s 8 use-sites are operationally joined.  
**Candidate code head:** `84638419042d7693bd114178b37f8e67da83cde6`.  
**Exact-head full CI:** [53028706335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53028706335) passed at `5c0fa0ed3e6eece01dbb3481331be1b52f13ab9b`, including the full Lean build and executable model inventory.

## Source-derived use-sites and operational joins

| # | Current Act provision | Statutory requirement | Active consumer |
|---:|---|---|---|
| 1 | s 8(1)(a) | Warrant of arrest authorisation in prescribed form | `DVASection8WarrantAuthorisationPrescribedLinked` |
| 2 | s 8(3) | Further-warrant affidavit in prescribed form | `DVASection8FurtherWarrantPrescribedLinked` |
| 3 | s 8(4)(a) | Breach affidavit handed with warrant in prescribed form | `DVASection8BreachAffidavitPrescribedLinked` |
| 4 | s 8(4)(c) | Written notice to respondent in prescribed form | `DVASection8NoticePrescribedLinked` |

## Identity and trigger controls

- **s 8(1)(a):** evidence is required only when the protection order has issued and the warrant is issued; the event binds to the issued warrant identity and the matter binds to the protection order.
- **s 8(3):** further-warrant affidavit evidence is required only when the statutory trigger is met (prescribed-form affidavit, protective need and executed/cancelled or lost/destroyed existing warrant); it binds to the affidavit and protection-order identities.
- **s 8(4)(a):** breach-affidavit evidence is required only when the complainant hands the warrant to a SAPS member; it binds to the affidavit and protection-order identities.
- **s 8(4)(c):** notice-form evidence is required only when the written notice is issued; it binds to the notice identity.

The existing s 8 predicates continue to enforce the protection-order, complainant, respondent, court, SAPS-member, clerk, service, notice-particulars, certificate and duplicate-original requirements. Prescribed form contents remain opaque; no external procedural law or prescribed-form schema is imported.

## Master inventory

The four constructors extend the master `DVASection1PrescribedConsumerUse` inventory from 63 to 67. Exact-length, duplicate-freedom and constructor-completeness proofs remain part of the active Lean build.

## Remaining Act-wide A5 work

After s 8, the remaining source-first groups are ss 9, 10, 13 and 19. The 65 literal occurrences outside the section 1 definition sentence remain a discovery count, not the use-site denominator; each remaining occurrence must be grouped into a statutory use-site and linked or expressly dispositioned.
