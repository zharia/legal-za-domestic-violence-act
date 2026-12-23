# Section 1 “court” — section 11(2)(b) publication-restriction consumer link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “court”; s 11(2)(b), as substituted by Domestic Violence Amendment Act 14 of 2021 s 17, Government Gazette 45824, printed p. 50; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact collation: `source/section-11-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section11CourtRestrictionPermitted`, `Section11CourtRestrictionDefinitionLink`, `Section11CourtRestrictionDefinitionLinkedPermitted`, `section11_discretionary_publication_direction_requires_defined_court`; `Verification.lean` — interests-of-justice, non-Magistrates' Court and no-direction regressions.  
**Status:** exact-head CI passed in [run 51421322164](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51421322164), code head `b879796a57925b768c23c8c1128a8c770c465cf7`.

## 1. Distinct section 11 rules

Section 11(2)(a) imposes the prohibition on publication of information that may directly or indirectly identify the complainant, respondent or witness. Section 11(2)(b) separately gives the court a discretionary power to prohibit publication of other information where that is in the interests of justice, subject to the bona fide law-report exception in the statutory terms.

The existing `Section11PublicationProhibited` represented the publication outcomes but did not qualify the court exercising the discretionary s 11(2)(b) power by the section 1 definition of “court”. It also bundled the order condition with publication occurrence, which is not the same as the court's antecedent power to make the direction.

## 2. Court-power predicate and definition link

`Section11CourtRestrictionPermitted` isolates the discretionary power: if the court issues the additional restriction, the interests-of-justice condition must hold.

`Section11CourtRestrictionDefinitionLink` composes that condition with `IsDvaCourt`. The qualification is conditional on the discretionary direction being exercised. The unconditional party-identification prohibition under s 11(2)(a) does not require a fabricated discretionary court-direction event.

## 3. Regressions

- Positive: a qualified Magistrates' Court may direct the additional restriction where the interests-of-justice condition is met.
- Negative: no direction is permitted where the interests-of-justice condition is absent.
- Negative: a non-Magistrates' Court cannot exercise the DVA-specific discretionary direction power.
- Boundary: the unconditional identification prohibition is independent of the discretionary s 11(2)(b) direction; no court qualification is required where that direction is not exercised.

Exact-head CI passed [51421322164](https://github.com/zharia/legal-za-domestic-violence-act).

## 4. Limits

This closes only the s 11(2)(b) court-definition consumer link. It does not link every judicial power or decision-maker throughout the Act to `CourtQualification`; the broader section 1 “court” use audit remains open. It does not change the statutory bona fide law-report exception or the separate offence mapping under s 17(1)(b)–(c).
