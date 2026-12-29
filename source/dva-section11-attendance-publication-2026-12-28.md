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

The general identity-publication prohibition is kept independent of the court's additional publication direction. The law-report exception requires all four statutory features: bona fide report, no party names, no party identity revealed, and no witness identity revealed. A qualifying report is excluded from application of the subsection (2)(b) direction; it does not displace the subsection (2)(a) prohibition. The direction is linked to a DVA-defined court and its historical/current scope is versioned at 14 April 2023.

## Scope boundary

No court rules, external statutes, publication policy, regulations, prescribed forms or other instruments are imported. The subsection 11(1)(b) saving clause is not expanded into an external legal test.

## Verification

The module is integrated into `DomesticViolenceActCore.lean`. The first runs exposed and corrected these distinct defects:

- executable fixtures initially used `decide` on propositions stored as `Prop` fields; fixtures were changed to unfold/reduce the predicates;
- the court-direction module required an explicit import of the DVA section 1 court definition;
- support-person projection proofs were corrected to reduce the attendance-class match;
- the direction predicate was refined so the bona fide law-report proviso is an exception to the *application* of a direction, rather than an extra condition on the court's power;
- the original/current paragraph (b) boundary is tested using 13 April 2023 versus 14 April 2023; and
- the core projection was corrected after the direction predicate became a direct implication rather than a conjunction.

The exact-head full CI for the latest core correction `8b67392622f03fe00f5bb5d57c6230cc375ecc86` is queued as run [52314945122](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52314945122). **Not accepted until that run passes the full DVA-only gate.**

## Version-boundary and exception correction — 28 December 2026

The active module is `DVAActOnly/Section11AttendancePublication.lean`, imported by `DomesticViolenceActCore.lean`. The subsection 11(2)(b) direction is now explicitly versioned at 14 April 2023: before that date, the information must be “further” to the identity information prohibited by paragraph (a); from that date, the “further” limitation is removed. The direction also consumes the DVA section 1 court definition, and remains conditional on interests of justice and information relating to proceedings under the Act.

The law-report proviso is represented as a limit on whether the paragraph (b) direction applies. It is **not** modelled as a condition requiring every publication subject to a direction to be a law report. A report is excluded from the direction only if it is bona fide, mentions no party names, and reveals neither party nor witness identity. The independent paragraph (a) identity-publication prohibition remains intact.

The active module has regressions for:
- three supporters permitted and four rejected for the relevant party;
- an unpermitted additional attendee rejected;
- exclusion without interests-of-justice satisfaction rejected;
- pre-commencement non-further information excluded from the direction;
- pre-commencement further information admitted to the direction gateway;
- post-commencement non-further information admitted to the direction gateway;
- the qualifying law-report exception; and
- indirect party-identifying publication prohibited.

The first iterations exposed a fixture reduction issue and a missing import for the DVA court definition; both were corrected. Exact-head full CI remains the acceptance gate. No statutory predicate was weakened.

## Attendance-definition closure — 28 December 2026

The two support-person branches now require an actual attending support-person
count in the inclusive range one to three, independently for the complainant
and respondent. A zero-count and a fourth-person boundary are both rejected.
The discretionary permission for another attendee and the interests-of-justice
exclusion proviso both consume a DVA-defined court qualification. The s 11(1)(b)
saving clause remains a preservation only; no external court power is imported.


## Section 11 attendance/publication regression increment — 30 December 2026

The active s 11 model now has separate negative regressions for a non-qualifying DVA court admitting an otherwise unlisted attendee, direct identity-revealing publication, each law-report safeguard (party names, party identities, witness identities), absence of interests-of-justice satisfaction for a non-publication direction, and a direction concerning information unrelated to DVA proceedings. Exact-head full CI [52632484011](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52632484011) passed all gates, including executable inventory. The bounded s 11 attendance/publication regression increment is accepted; AR-066/AR-067 remain open.
