# Section 13(1)(c) — judicial assessment for alternative service

**Date:** 23 December 2026  
**Source:** DVA s 13(1)(c), substituted by Domestic Violence Amendment Act 14 of 2021 s 19, Government Gazette 45824, printed folio 54; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact collation: `source/section-13-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section13AlternativeServiceAssessment`, `Section13AlternativeServiceAssessment.CourtDetermined`, `Section13AlternativeServiceJudicialLink`, `Section13AlternativeServiceJudiciallyLinkedPermitted`; `Verification.lean` — positive, wrong-decision-maker, unsupported-evidence and no-order regressions.  
**Status:** exact-head CI passed in [run 51416606028](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416606028), code head `ca3d6d4e6f3796c6e07d3435df68229240bdd7de`.

## 1. Statutory gateway

Section 13(1)(c) permits the court to order a specified alternative form or manner of service only if it is satisfied that service cannot be effected in the prescribed manner. This is a judicial satisfaction condition, not an administrative discretion to substitute service methods.

The existing `Section13AlternativeServicePermitted` predicate already required the court-satisfaction flag and a specified alternative form/manner whenever an alternative order is made. The remaining weakness was that the satisfaction flag was not connected to a judicial assessment or an evidence basis.

## 2. Judicial assessment link

`Section13AlternativeServiceAssessment` records:
- the evidence basis;
- the decision-maker;
- the determination that prescribed service cannot be effected.

Its `CourtDetermined` predicate requires a court decision, the relevant determination and a supported evidence basis (source identified, facts available at decision and relevant factors considered). The linked order also requires the decision-maker to satisfy the section 1 definition of “court” through `IsDvaCourt`. It does not invent a closed statutory checklist or make reasons-recorded a mandatory statutory limb.

`Section13AlternativeServiceJudiciallyLinkedPermitted` composes this assessment with the existing statutory order predicate. The assessment is required only if the court actually orders alternative service.

## 3. Regressions

- Positive: a qualified Magistrates' Court's supported finding permits a specified alternative form/manner.
- Negative: an applicant's finding cannot substitute for the court's satisfaction.
- Negative: a non-Magistrates' Court cannot exercise the DVA alternative-service power.
- Negative: a bare conclusion with no supported evidence basis is rejected.
- Boundary: where no alternative order is made, no assessment is fabricated.

## 4. Limits

The evidence fields are a formal representation of support/provenance, not a substitute for judicial evaluation or a finding about a real service attempt. The exact alternative form/manner, service execution and proof-of-service record remain separate. The model does not treat the court's power as a general alternative-service discretion detached from inability to effect prescribed service.


## Additional section 1 court-definition link — 23 December 2026

The judicial assessment link has since been strengthened: when an alternative-service order is made, the decision-maker must also satisfy the section 1 definition of “court” through `IsDvaCourt`. The qualification is conditional on the alternative order being exercised. The no-order boundary uses an unqualified court record and remains valid. Regressions reject a non-Magistrates' Court and preserve the no-order case. Exact-head CI passed [51422529786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422529786), code head `dc3b192a65081dfb1c0e34a2661c99535f5ec169`.
