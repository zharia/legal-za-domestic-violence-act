> **HISTORICAL / SUPERSEDED COMMENCEMENT ASSUMPTIONS — 27 DECEMBER 2026:** This record preserves prior implementation work and/or statutory-text collation. Do not treat its references to 14 April 2023 or 3 April 2024 as established commencement dates for DVA amendments. Act 14 of 2021 s 28(1) requires a proclamation except for the express s 19A publication rule in s 28(2); Act 15 of 2023 s 35(2) specifies commencement only for s 9 and does not state a commencement date for s 19's DVA amendment. The Act-only formalisation therefore leaves those effective dates unresolved and no longer uses date-gated predicates from the legacy Offences module. See [the date-free Act-only section 17 model](section-17-act-only-text-model-2026-12-27.md) and [the permitted-text amendment chronology](dva-amendment-commencement-permitted-text-2026-12-27.md).

---

# Section 17(1)(d) — document route version boundary

**Date:** 23 December 2026  
**Primary source:** Act 14 of 2021 s 22 (DVA s 17(1)(d), effective 14 April 2023) and Act 15 of 2023 s 19 (paragraph substitution, effective on publication 3 April 2024).  
**Lean:** `DomesticViolence/Offences.lean` — `Section17FalseStatementVersionedFacts`, `Section17FalseStatementVersionedOffenceCommitted`, `LegalDateBefore`, `LegalDateOnOrAfter`.  
**Source evidence:** `source/section-17-1d-act15-exact-gazette-collation.md` and `source/primary-source-instrument-manifest.md`.

## Formalised temporal rule

The 2021 replacement's affidavit-only document route applies from 14 April 2023. From 3 April 2024, Act 15/2023 adds the alternative of a declaration relating to any application contemplated in the DVA. Both routes retain the cumulative requirements that the statement be false in a material respect and made wilfully.

The versioned predicate therefore requires:
- conduct on or after 14 April 2023;
- an affidavit under s 8(4)(a), or (only on or after 3 April 2024) a declaration relating to an application under the Act;
- material falsity; and
- wilfulness.

The temporal interface intentionally starts with the Act 14/2021 replacement. It does not purport to restate the original pre-14-April-2023 paragraph, whose separate historical wording remains part of A1/B1 work. The date record is a minimal day/month/year value; this predicate does not adjudicate date validity, transitional criminal-law questions, or case-specific conduct spanning a commencement boundary.

## Regression coverage

- Positive: affidavit route at the first day of the Act 14/2021 replacement.
- Negative: declaration-only route on 2 April 2024, the day before Act 15/2023 commenced.
- Positive: declaration route on 3 April 2024, the Act 15/2023 publication/commencement date.
- Negative: this versioned model does not purport to cover the pre-14-April-2023 version.

## Verification

Code commit: `229abc06062708004832e805651aef015d8a81b0`.  
The subsequent proof correction is on main at `d1519318b8a8e4e543624752d389d3a8d30d9337`. The exact-head workflow is [run 51431760701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51431760701). At note creation, pinned-toolchain setup, proof-hole scan, Lake resolution and Lean build had passed; the executable model inventory was still running. Do not describe the full workflow as passed until its final conclusion is success.

## B2 disposition

AR-078 remains **partial** until the exact B1 source-unit join and legal-effect disposition are validated. This increment closes a specific temporal omission in the s 17(1)(d) semantic model; it does not close the full s 17 audit or whole-Act formalisation.
