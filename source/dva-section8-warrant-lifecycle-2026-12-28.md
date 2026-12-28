# DVA section 8(1)–(3) — warrant authorisation and lifecycle

**Date:** 28 December 2026  
**Provision:** DVA s 8(1)–(3); s 8(1) substituted by Domestic Violence Amendment Act 14 of 2021, s 14(a), with effect from 14 April 2023  
**Primary source:** DVA 116 of 1998, as amended; Act 14 of 2021, GG 45824, printed folio 48

## Statutory structure

- **s 8(1):** whenever a court issues a protection order under s 5(2) or s 6, it must make an order authorising issue of a warrant of arrest in the prescribed form and suspending execution of that warrant subject to compliance with any s 7 prohibition, condition, obligation or order.
- **s 8(2):** the warrant remains in force unless the protection order is set aside or the warrant is cancelled after execution.
- **s 8(3):** the clerk must issue the complainant a second or further warrant where the complainant files a prescribed-form affidavit stating that the further warrant is required for protection and the existing warrant has been executed and cancelled or lost/destroyed.

## Lean implementation

Added `DVAActOnly/Section8WarrantLifecycle.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Subsection (1)

The model distinguishes the protection-order source (s 5(2) or s 6), the court, the mandatory warrant-authorisation order and the mandatory execution-suspension order. If a warrant is issued, its identity and prescribed-form condition are retained, and execution suspension is linked to compliance with the s 7 terms.

### Subsection (2)

The warrant status model binds the warrant to its protection order. It remains in force while the protection order has not been set aside and the warrant has not been cancelled after execution. Cancellation under this paragraph requires prior execution.

### Subsection (3)

The further-warrant duty is triggered by a complainant affidavit in the prescribed form stating that a further warrant is required for protection, together with either statutory existing-warrant state: executed and cancelled, or lost/destroyed. The model requires a DVA-defined clerk attached to the protection-order court and binds the new warrant to the same complainant, respondent and protection order, with a distinct warrant identity.

## Scope exclusions

The prescribed forms and the external Magistrates' Courts Act section 13 appointment rule remain opaque. No external warrant form, court procedure or administrative instrument is formalised.

## Verification

Implementation commits: `ce4d134ab1cf55996ec78c849ff2dfb81994cacf`, `450c8672d8adc645427dfb7fe02e4005e2ce26a4`.  
Core integration commit: `6ed3e16ec56ee1838917d50b34bba2876374351b`.  
Exact-head full CI is pending. Acceptance requires whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Domestic Violence Act 116 of 1998, s 8; Domestic Violence Amendment Act 14 of 2021, s 14(a), GG 45824, printed folio 48: https://www.justice.gov.za/legislation/acts/2021-014.pdf
