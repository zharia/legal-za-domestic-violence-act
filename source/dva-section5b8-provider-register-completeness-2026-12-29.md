# Section 5B(8) — completeness of the electronic communications service provider register

**Date:** 29 December 2026  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(8), GG 45824.  
**Scope:** DVA-only register completeness. The statutory ability criterion remains an explicit predicate; no external licensing or regulatory test is imported.

## Finding

The previous `DVASection5BProviderRegisterQualifies` predicate required every listed entry to qualify, but did not require the list to contain every provider able to furnish the s 5B(1)(b) information. It therefore admitted an empty or incomplete register even where an eligible provider existed.

## Correction

`DVASection5BProviderRegisterFacts` now carries `providerCanProvideInformation`, a predicate representing the Act's own ability-to-provide-information class. The register predicate now establishes both directions:

- every listed entry is a qualifying provider entry and its ability flag agrees with the register's eligibility predicate; and
- every DVA-defined provider satisfying the ability predicate has an entry in the register, joined by provider identity.

The eligibility predicate is deliberately not expanded into an external statutory, licensing or technical test. The existing register-entry qualification continues to require the enumerated particulars. A positive regression covers a complete one-provider register; a negative regression rejects an empty register when a qualifying provider satisfies the ability predicate. A core projection exposes the completeness result.

## Verification

The initial implementation heads `40ccb225b3530c111d1776f92421d287a70abed7`, `6af0eee6331b442f3be244c89ede1575d1217b35`, `f4ecb40868f5f46d98a4cceff520737341a6d846` and `04eb65b40ecaafb72c076ecd8a60af3b9ad5eed4` exposed executable-inventory defects in the universal proof, fixture field, conjunction projection and explicit simplification of provider identity. These were repaired in `881ca553ca16a0a7fe4ee9541a456629d22ef5ea`. Exact-head full CI [52594565024](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52594565024) passed all gates: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This bounded s 5B(8) correction is accepted.

This closes only the identified s 5B(8) register-completeness omission. It does not close the remaining s 5B semantic/source-version audit, Stage 1, or independent legal review.