# Section 1 “court” — section 12 territorial-jurisdiction consumer link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “court”; s 12(1)–(3), substituted by Domestic Violence Amendment Act 14 of 2021 s 18, Government Gazette 45824, printed pp. 50–52; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Section 1 definition collation: `source/section-1-lean-impact-audit.md`; s 12 source note: `source/section-12-jurisdiction-formalisation-2026-12-23.md`.  
**Lean:** `Definitions.lean` — `CourtQualification`, `IsDvaCourt`; `ProceedingsAndCosts.lean` — `Section12CourtDefinitionLink`, `Section12CourtDefinitionLinkedJurisdiction`, `section12_jurisdiction_requires_defined_court_for_same_district`; `Verification.lean` — positive, wrong-district and non-Magistrates' Court regressions.  
**Status:** exact-head CI passed in [run 51420705037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51420705037), code head `9cbff5426576ee8579998205e43b8501901292c2`.

## 1. Definition-to-use gap

The section 1 definition of “court” limits the term to a Magistrates' Court for a district contemplated by the Magistrates' Courts Act. The existing `IsDvaCourt` predicate represented the three qualification limbs, but it had no operative consumer link. Section 12 already represented the court's territorial area and the complainant/respondent/cause-of-action gateways, but it did not establish that the court whose area was being tested satisfied the section 1 definition or that the court and territorial area referred to the same district.

## 2. Typed link

`CourtQualification` now carries a district identity in addition to:
- Magistrates' Court status;
- being for a district; and
- contemplation by the Magistrates' Courts Act.

`Section12CourtDefinitionLink` composes `IsDvaCourt`, equality between the court's district identity and the jurisdiction facts' court area, and the existing `Section12HasTerritorialJurisdiction` predicate.

The link preserves section 12's disjunctive territorial gateways. It does not require both parties to have a connection, a minimum duration, or a party connection where the cause of action arose in the court's district.

## 3. Regressions

- Positive: a qualifying Magistrates' Court for the same district has jurisdiction on a complainant temporary-residence connection, including zero elapsed days.
- Negative: a court whose district identity differs from the jurisdiction area is rejected.
- Negative: a non-Magistrates' Court fails the section 1 court qualification.
- Positive boundary: the cause-of-action gateway remains independent of party residence/study/business/employment connections.

All tests passed exact-head CI [51420705037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51420705037).

## 4. Limits

This closes the section 1 “court” consumer link for section 12 only. Other provisions use “court” in judicial powers, satisfaction findings and orders; their court-actor qualifications are not all yet linked to `CourtQualification`. The district identity is a model correlation token, not proof of an actual court's jurisdictional designation. Historical court-definition versioning and the full A5 52-term reconciliation remain open.
