> **Permitted-source commencement correction — 29 December 2026:** Act 14 of 2021 s 28(1) makes commencement of this DVA amendment dependent on a presidential proclamation. The binding DVA scope mandate excludes proclamations and other non-amending instruments. Accordingly, the effective date/interval is **unresolved** in this formalisation. Any historical date or proclamation reference retained below is provenance only and is not admitted as commencement evidence. The enacted amendment operation and exact Gazette text remain valid source evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(1) — application-window routes

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(1), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires a proclamation, which is excluded. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4AApplicationWindow.lean` and integrated it into `DomesticViolenceActCore.lean`.

The former opaque `applicationWindowSatisfied` condition in the section 1 residence-definition link is now refined by an explicit three-route model:

1. **Simultaneous route:** the monitoring application is made simultaneously with the section 4(1) protection-order application; the monitoring and section 4 application identities must match.
2. **Pre-final route:** where no interim protection order has been issued, the application may be made before a final protection order is issued or the matter is discharged.
3. **Order-in-force route:** where an interim or final protection order is in force, the application must satisfy the prescribed form-and-manner condition. The contents of that form/manner remain opaque.

All three routes retain the existing DVA section 1 complainant, respondent and qualifying joint-residence link. The route inventory is exposed in the executable core inventory.

## Regression coverage

- The route inventory is proved to contain three distinct constructors.
- Projection theorems expose the route-specific statutory conditions.
- Negative regressions reject the pre-final route after an interim order has been issued and after discharge.
- A negative regression rejects the order-in-force route where the prescribed form/manner condition is absent.

## Boundary and verification

No prescribed form, regulations, external enactment or inferred procedural rule has been imported. The model does not purport to establish that an application was actually lodged or that an order exists in the external world; those are represented as explicit facts.

Integration commit: `aa0bfad2a66fc149aec69a9ef8bb7d7ba921af00`. Exact-head full CI [52408473640](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52408473640) passed all steps: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.


## Commencement-source correction — 29 December 2026

The amendment operation is established by Act 14 of 2021 s 8. Its effective date is not stated in the permitted Act text: s 28(1) requires a presidential proclamation, which is excluded by the binding source mandate. The effective interval is therefore unresolved. No commencement date is asserted by this source note.
