# Section 1 “prescribed” — section 4 consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — four s 4 use-sites operationally joined.  
**Code head:** `74a753c9516ed52c60f145fd9c8753e0cc7cd681`.  
**Exact-head full CI:** [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) — passed, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source-derived use-sites

| # | Source provision | Statutory requirement | Operational consumer |
|---:|---|---|---|
| 1 | s 4(1)(a) | Application in prescribed form | `DVASection4ApplicationPrescribedLinked` |
| 2 | s 4(1)(a) | Application in prescribed manner | Same |
| 3 | s 4(2) | Clerk informs unrepresented recipient in prescribed manner | `DVASection4ClerkInformationPrescribedLinked` |
| 4 | s 4(7)(a) | Capture other information as may be prescribed | `DVASection4OtherPrescribedInformationLinked` |

These sites are constructors in the canonical `DVASection1PrescribedConsumerUse` inventory in `DVAActOnly/Definitions.lean`. The master inventory now contains 31 sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B and 6; exact-length, no-duplicates and constructor-completeness proofs pass.

## Identity and condition bindings

- **s 4(1)(a):** form and manner evidence use distinct canonical tags and bind to the same application identity. The application identity is joined to the s 4(1)(b) lodgement/jurisdiction record and the actual direct-application facts.
- **s 4(2):** the prescribed-manner evidence is bound to the clerk-information event identity. It is required only when the complainant or s 4(3) applicant is not represented by a legal representative. The existing recipient-role, complainant/respondent and qualified-clerk identities remain in the operational predicate.
- **s 4(7)(a):** each item of other prescribed information is bound to its own capture-document identity. Evidence use-site tags, event identities, matter identities and the prescribed-matter identities must map exactly to the operational capture identity list. The existing capture lifecycle continues to require the same clerk/repository, linked capture records, and duplicate-free document identities.
- No prescribed form contents, prescribed-information schemas or delegated instruments are imported.

## Regression and boundary coverage

- Application form/manner: positive section 1 qualification projections, wrong event/matter rejection and wrong canonical use-site rejection.
- Clerk information: positive qualification, wrong event/matter and wrong use-site rejection; represented-recipient boundary proves prescribed-manner evidence is not required.
- Other prescribed information: positive per-record qualification; mismatched event, matter or use-site lists are rejected; an empty prescribed-information list requires no evidence.
- The global section 1 definition proof continues to reject a matter not provided for by a regulation made under s 19.

## Remaining Act-wide work

The master inventory has 63/63 operationally joined sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B and 6. The remaining source-first batches are ss 8–10, s 13 and s 19. The 65 literal occurrences outside the s 1 definition sentence still require grouping into distinct statutory use-sites; occurrence count is not use-site count.
