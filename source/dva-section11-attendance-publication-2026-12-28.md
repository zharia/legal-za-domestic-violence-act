# DVA section 11 — attendance and publication

**Date:** 28 December 2026  
**Provision:** DVA s 11(1)(a)–(b) and s 11(2)(a)–(b); s 11(2) substituted by Domestic Violence Amendment Act 14 of 2021, s 17  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 11. The amendment note records the substitution of s 11(2).

## Statutory structure

- **s 11(1)(a):** attendance is limited to officers of the court, parties, a person bringing an application on behalf of a complainant under s 4(3), legal representatives, witnesses, no more than three complainant-support persons, no more than three respondent-support persons, and any other person whom the court permits.
- **Proviso to s 11(1)(a):** the court may exclude any person from any part of proceedings if satisfied that exclusion is in the interests of justice.
- **s 11(1)(b):** subsection (1) does not limit another power of the court to hear proceedings in camera or exclude a person. This saving clause is recorded as a statutory preservation; no external source or test is imported.
- **s 11(2)(a):** publication in any manner is prohibited where information might directly or indirectly reveal the identity of any party.
- **s 11(2)(b):** the court may direct that information relating to DVA proceedings not be published if satisfied that this is in the interests of justice. The direction does not apply to a bona fide law report that neither mentions names nor reveals the identity of any party or witness.

## Lean implementation

Added `DVAActOnly/Section11AttendancePublication.lean` and integrated it into `DomesticViolenceActCore.lean`.

Attendance classes are explicit. The two support-person ceilings are modelled separately, and the court-permission route is distinct from the listed classes. The exclusion proviso requires the court's interests-of-justice satisfaction.

The general identity-publication prohibition is kept independent of the court's additional publication direction. The law-report exception requires all four statutory features: bona fide report, no party names, no party identity revealed, and no witness identity revealed. A qualifying report is exempt only from the subsection (2)(b) direction; it does not displace the subsection (2)(a) prohibition.

## Scope boundary

No court rules, external statutes, publication policy, regulations, prescribed forms or other instruments are imported. The subsection 11(1)(b) saving clause is not expanded into an external legal test.

## Verification

The module and core integration have been committed on the existing `main` branch. Exact-head full CI is pending; this increment is not yet accepted. The executable regressions include support counts at/above the statutory boundary, unpermitted other attendance, exclusion without the required satisfaction, qualifying and disqualified law reports, and indirect identity disclosure.

