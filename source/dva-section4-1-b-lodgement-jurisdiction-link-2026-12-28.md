# DVA section 4(1)(b) — complainant application lodgement and jurisdiction link — 28 December 2026

## Statutory requirement

Section 4(1)(b)(i) requires the s 4(1)(a) application to be lodged with the clerk of the court or electronically by submitting it to an electronic address of the court having jurisdiction. Under s 4(1)(b)(ii), an urgent application outside ordinary court hours or on a day that is not an ordinary court day may, subject to any court direction, be submitted directly to the court.

## Act-only implementation

`DVASection4ApplicationLodgementDefinitionLinked` composes:
- the s 4(1)(a) application and DVA section 1 complainant identity;
- the existing three-route `DVASection4ApplicationLodgementQualifies` model;
- the DVA's s 12 jurisdiction predicate, with the jurisdiction date bound to the application date;
- identity continuity between the destination court and the s 12 jurisdiction court;
- continuity of the application identity between application and lodgement records; and
- a route-specific destination join: clerk's court, electronic address's court, or urgent direct-submission court.

The urgent direct-submission route retains the urgent-application condition, outside-hours/non-ordinary-day condition and compliance with any court direction. The clerk route consumes the DVA section 1 clerk qualification. The electronic route remains a route to the same court; no external technical requirements are imported.

## Regression coverage

- Positive clerk lodgement to a court with s 12 jurisdiction.
- Positive electronic lodgement to a court with s 12 jurisdiction.
- Positive urgent direct submission under s 4(1)(b)(ii).
- Negative urgent direct submission when the application is not urgent.

No regulations, prescribed forms, electronic address specifications, or external court-law contents are imported.

## Verification

Code commit: `34a59b73495e9cb0460712100996ba0caa537360`. Exact-head full CI [52340947188](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52340947188) was in progress at the time of this note. Acceptance is pending all full CI gates, including executable model inventory.