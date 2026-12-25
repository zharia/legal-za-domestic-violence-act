# Section 5B ordinary-court-day calendar evidence

**Date:** 25 December 2026  
**DVA anchor:** s 5B(3)(a)–(b), as inserted by Act 14 of 2021; commencement 14 April 2023.  
**Model:** `DomesticViolence/Section5BServiceTiming.lean`.

## Gap

The service-linked response model correctly used five ordinary court days and a possible further five ordinary court days, but represented elapsed ordinary court days as an unverified `Nat`. It did not calculate that value from the date of completed service, weekends, public holidays or court-specific closure days. A scalar could therefore be supplied without a calendar basis.

## Implementation

Added `Section5BCourtDayCalendarEvidence`, which records a service-date serial, evaluation-date serial, weekday anchor (Monday = 0 through Sunday = 6), public-holiday dates, court-closure dates and explicit support propositions for the weekday and closure calendars. `Section5BOrdinaryCourtDaysElapsed` counts dates strictly after service and through the evaluation date, excluding weekends, listed public holidays and listed court closures.

Added `Section5BCalendarVerifiedFailureAssessment` and `Section5BCalendarVerifiedFailureToFurnish`. This stronger route requires a valid calendar, equality between the computed count and the response clock's elapsed-day value, and continuity between the direction, service and calendar service-event identities. The s 17(3) offence projection now accepts only this calendar-verified assessment; the abstract scalar timing predicate no longer projects directly into the offence interface. The existing offence class and actor interface are preserved.

## Regressions

Fixtures check five, six, ten and eleven ordinary court days; a public holiday and a court-specific closure each reduce the count; an unsupported weekday anchor invalidates the calendar; the verified failure route accepts six ordinary days but not five; and a mismatched service-event identity is rejected. Exact-head full CI passed for code head `55b0ee3ee3ddfd0ab0fb3706e3bac44d22d2e9b6` in [run 51833766013](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51833766013), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Boundaries

The serial-date and weekday-anchor mapping, public-holiday list and court-closure list remain evidence inputs requiring authoritative support. This model does not authenticate those calendars, decide contested holiday/closure status, or imply that every court has identical exceptional closure dates. It excludes the service date from the count and includes the evaluation date. The wider s 5B evidence-provenance and scenario audit remains open. The serial-date/weekday mapping and holiday/closure lists remain explicit external evidence inputs, not self-authenticating facts.


## Source-provenance extension — 25 December 2026

The calendar evidence contract now includes separate source records for (1) the weekday anchor, (2) the national public-holiday schedule and (3) the court-specific closure schedule. The source-linked predicates verify source-document identity copies; schedule identity; publisher or court identity; weekday anchor date/weekday; date-list copies; and coverage of both service and evaluation dates. `Section5BCourtDayCalendarEvidence.Valid` requires the complete three-part source link, so the calendar-verified s 5B(11)(a) route cannot rely solely on internally consistent arithmetic.

Negative regressions reject a missing public-holiday source, changed holiday-date list, substituted court identity and mismatched weekday anchor. Exact-head CI [51851318774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851318774) passed for `0305e0c4b25c62791d70e0ea10dc5078adc0de66`.

The source identifiers in executable fixtures are synthetic test tokens. The implementation does not claim that actual national holiday publications or court-specific closure notices have been identified, captured or authenticated. That real-source reconciliation and the wider U-028 scenario audit remain open.
