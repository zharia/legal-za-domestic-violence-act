# Section 18B(2)(a)–(b) — class-specific vulnerable-person protection coverage

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. Exact collation: `source/sections-18a-18b-exact-gazette-collation.md`.

## Enacted structure

Section 18B(2)(a) requires services for child complainants, complainants with disabilities and older complainants. Paragraph (b) separately requires directives to prescribe how functionaries deal with those complainants to protect them against further domestic violence.

## Formalisation

`Section18BVulnerablePersonServices` now represents service specification and protective handling separately for each of the three statutory classes. `Section18BVulnerableServicesComplete` requires all six class/content propositions.

The model does not require different policies for each class: one common policy may satisfy multiple class-specific requirements if it addresses each class. It does prevent a generic protective-handling Boolean from masking an omitted class.

## Regression coverage

- Positive: the complete fixture covers all three service classes and all three protective-handling classes.
- Negative: omission of protective handling for children.
- Negative: omission of protective handling for complainants with disabilities.
- Negative: omission of protective handling for older complainants.

No clinical protocol, service catalogue, staffing ratio, response time or distinct treatment requirement is invented.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51696985632](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696985632) for code head `124906331aae8d7ba9992eab55a1a36974e0378`.

## Operational-content fixture migration — 25 December 2026

The class-specific protective-handling refinement was applied to the earlier disability-class fixture first; the main integrated operational-content fixture still contained the former aggregate protectiveMannerForThoseComplainantsSpecified field. That remaining fixture now supplies the three class-specific protective-handling propositions. The legal predicate is unchanged from the preceding increment; this is a verification-fixture migration. Exact-head CI pending.
