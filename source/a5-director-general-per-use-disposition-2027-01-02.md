# A5 per-use disposition — section 1 “Director-General”

**Issue:** U-292  
**Date:** 2 January 2027  
**Definition source unit:** `DVA:s1-def:L180:director-general`  
**Active DVA-only office type:** `DVASection1DirectorGeneralOffice` in `DVAActOnly/DirectorGeneral.lean`

## Statutory meaning and identity boundary

The DVA defines the unqualified term “Director-General” as the Director-General: Justice and Constitutional Development. The definition identifies an office, not its incumbent. It does not collapse separately named departmental offices into this defined office.

## Per-occurrence disposition in the repository comparison transcription

The secondary comparison transcription has thirteen literal hits. They are classified below; line numbers are discovery locators, not primary-source proof.

| Location | Occurrence class | Disposition and active model |
|---|---|---|
| s 1, line 188 | Definition itself | Canonical definition; no consumer. |
| s 1, line 463 | “Director-General: Health” | Separate expressly named office in the public-health-establishment-official definition; not the s 1 unqualified defined office. |
| s 5B(8)(a), (c), (d), lines 1182, 1200, 1202 | “Director-General: Communications and Digital Technologies” | Separate expressly named office. `DVAActOnly/Section5BProviderRegisterAndCosts.lean` models it with `DVASection5BRegisterDirectorGeneralOffice`; no substitution with the s 1-defined office. |
| s 6A(1), (2), (3), lines 1423, 1427, 1443, 1445 | Unqualified “Director-General” | Operative consumers of the s 1-defined office. `DVAActOnly/Section6ARepositoryGovernance.lean` requires `DVASection1DirectorGeneralOffice` for repository duty, appointment/designation and directive governance facts, and equates it to `dvaSection1DirectorGeneralOffice`. |
| s 18A(1), line 2004 | Unqualified “Director-General” | Operative issuer for clerk directives. `DVAActOnly/Section18ADirectives.lean` carries and checks the s 1-defined office identity. |
| s 18B(1)(b), line 2027 | Unqualified “Director-General” | Operative consultation office. `DVAActOnly/Section18BDirectives.lean` represents the consultation role as `directorGeneral (office : DVASection1DirectorGeneralOffice)` and exposes a theorem that the consultation uses the DVA-defined office. The five separately named departmental responsible offices remain distinct. |
| s 19A(1)(b), line 2108 | Director-General responsible under s 18A | Operative failure-report authority for the s 18A directive route. `DVAActOnly/Section19ADirectorGeneralConsumer.lean` binds the responsible office to the s 1-defined office and retains the 12-month failure trigger. |
| s 19A(1)(c), line 2108 | Directors-General responsible under s 18B | Separate departmental-office route; not the s 1-defined office. The model distinguishes the s 18B departmental office class from the s 18A defined-office route. |

The occurrence at s 19A(1)(b) and the occurrence at s 19A(1)(c) are distinct legal routes despite appearing in the same sentence. They must not be merged.

## Verification and evidence

The relevant active modules are imported into the DVA-only core. Existing exact-head verification records include:
- Section 1 office definition and s 18B consultation: `source/dva-section1-director-general-2026-12-28.md`.
- s 18A / s 19A(1)(b) link: `source/dva-section1-director-general-s18a-s19a-consumer-link-2026-12-28.md`, CI [52391706416](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391706416).
- s 6A repository governance: active predicates and identity joins are in `DVAActOnly/Section6ARepositoryGovernance.lean`; final aggregate verification is recorded against the current documentation head.
- s 5B named-office separation: `DVAActOnly/Section5BProviderRegisterAndCosts.lean`.

## Limits and remaining conditions

- The occurrence index is a secondary comparison-text discovery aid. Primary-source and effective-interval reconciliation remain under A1/B1.
- Act 14 of 2021 s 2 inserted the definition; the project does not infer its commencement date from excluded proclamations.
- No actual office-holder, appointment, consultation, repository establishment, directive issuance or failure report is authenticated by these model-level identity links.
- This closes the bounded per-occurrence disposition for the section 1 Director-General term only. It does not close the remaining A5 terms, whole-Act Stage 1 semantic assurance, commencement/source holds or independent legal review.

## Exact-head acceptance

U-292 is accepted. Documentation-synchronised head `9664d1026edf` passed exact-head full CI [53294934071](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53294934071), including the full Lean build and executable model inventory.
