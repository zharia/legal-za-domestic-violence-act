# Regulation 35 — 2026 means-test application-receipt chronology audit

**Date:** 27 December 2026  
**Imported rule:** Legal Aid Regulations 27(2)–(6), annual CPI adjustment; 2026 schedule effective 1 April 2026.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source chronology

Legal Aid South Africa's 1 April 2026 means-test announcement states that the revised thresholds apply to all new applications received from that date onwards. The relevant event is therefore receipt of the application, not the later date on which Legal Aid SA happens to complete its means-test assessment.

Sources:
- [SAnews, "Legal Aid SA adjusts means test in line with CPI", 1 April 2026](https://www.sanews.gov.za/node/80588), reporting the new thresholds and their application to new applications received from 1 April 2026.
- [Legal Aid South Africa, "How it works"](https://legal-aid.co.za/how-it-works/), current public-facing thresholds and qualification explanation.
- The statutory annual CPI adjustment mechanism is in Legal Aid Regulation 27(7); the model's 2026 schedule fixture and source audit preserve the exact thresholds and effective date.

## Identified gap

The previous assessment used an `assessmentOnOrAfterScheduleEffectiveDate` proposition. It did not bind the schedule to the date the application was received. This could incorrectly apply the 2026 schedule to an application received before the effective date merely because the assessment was performed afterwards.

## Refinement

The Legal Aid application now records:
- application-received date;
- a positive evidence identity;
- ISO-8601 verification;
- source locator;
- recorded source origin; and
- authenticity assessment.

The means-test assessment separately records an ISO-verified assessment date. The linked predicate requires:
- the 2026 schedule's effective date to be on or before the application-received date;
- the application-received date to be on or before the assessment date; and
- the application-received date evidence to be identified and source-recorded.

The former free-standing `assessmentOnOrAfterScheduleEffectiveDate` Boolean was removed. The schedule is now selected by the correct triggering event.

## Regressions

Positive coverage accepts an application received exactly on 1 April 2026. Negative coverage rejects:
- an application received on 31 March 2026 even if assessed later;
- an assessment dated before the application; and
- an application-receipt date without ISO verification.

The existing current-schedule threshold, source-provenance and household/asset tests remain.

## Verification

Semantics commits: `82dca20a9ab19e3b8927b251c91f7d0b3459f410` and corrective removal of the stale assessment-date Boolean `a32415de066bfdfc53419304e6260cec707c564c`.  
Fixture commit: `11b449f39cb7b2d6c87245d000ecc6edb0764220`.  
Regression commits: `ac242a0bd344e585cb5f61f13d625314718f4932` and `f065b5c7920ee7c342674800d63aff58782d1928`.

Exact-head full CI is pending. Acceptance requires patch checks, proof-hole scan, pinned Lean build and executable model inventory.


## Verification history

The first semantics iteration retained one reference to the removed `assessmentOnOrAfterScheduleEffectiveDate` field. This caused the build to fail at RegulationSemantics line 5361 (Actions runs `52148347224`, `52148423058`, `52148462365`, `52148481995` and `52148523628`). The stale reference was removed in `a32415de066bfdfc53419304e6260cec707c564c`. The corrected implementation passed exact-head full CI at code head `a32415de066bfdfc53419304e6260cec707c564c`, Actions run [52148682784](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52148682784), including executable model inventory. A further regression extension rejects missing receipt-evidence identity and source locator (`f065b5c7920ee7c342674800d63aff58782d1928`). The complete regression head passed exact-head full CI in [run 52149084350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149084350), including patch checks, proof-hole scan, pinned Lean build and executable model inventory. The subsequent audit/crosswalk documentation head passed in [run 52149178038](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52149178038). The application-receipt chronology increment is accepted.
