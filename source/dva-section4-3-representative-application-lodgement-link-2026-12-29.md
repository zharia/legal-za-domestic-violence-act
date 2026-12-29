# DVA section 4(3) representative application → s 4(1)(b) lodgement — 29 December 2026

**Source:** Domestic Violence Act 116 of 1998, s 4(1)(a)–(b) and s 4(3), as substituted by Domestic Violence Amendment Act 14 of 2021 s 7, GG 45824, printed pp. 22–24; effective 14 April 2023 under Proclamation R.117 of 2023. Exact operative wording: `source/section-4-exact-gazette-collation.md`.

## Source-first finding

The existing `DVASection4ApplicationLodgementDefinitionLinked` composite used `DVASection4DirectApplicationFacts`, whose applicant identity must equal the DVA-defined complainant identity. That correctly models a complainant applying personally, but it does not model the distinct s 4(3) route where a functionary or another person with a material interest brings the application on behalf of the complainant.

The standalone s 4(3) model already represented applicant qualification, consent/exception and the DVA-defined complainant. The missing connection was from that representative application to the s 4(1)(b) lodgement and s 12 jurisdiction gateway.

## Act-only correction

Added `DVASection4RepresentativeApplicationLodgementLinked` in `DVAActOnly/Section4Applications.lean`. It composes the s 4(3) applicant/complainant definition link with the existing three s 4(1)(b) lodgement routes, the DVA s 12 jurisdiction predicate, same-date and same-court identity, same application/lodgement identity, and route-specific destination-court identity.

The original direct-applicant composite remains intact. The new representative composite does not impose applicant/complainant identity equality. It reuses the existing s 4(3) qualification and consent rules and does not import external court law or prescribed electronic-address requirements.

## Regression coverage

- Positive: a distinct materially interested representative, with written complainant consent, lodges electronically at the s 12 court for the same application.
- Negative: lodgement application identity differs from the application identity.
- Negative: destination court differs from the s 12 jurisdiction court.

## Remaining lifecycle connection

This is the representative s 4(1)(b) gateway. The separate s 4(7)(a) repository-capture and s 4(7)(b) immediate clerk-submission composites still consume the direct-applicant lodgement-link type. A follow-on audit must connect the representative lodgement type to those stages (or refactor the shared lifecycle around a unified applicant-route interface) before claiming end-to-end representative-route closure.

## Verification

Implementation commit: `eff11e5fc09a0925834e57cdfbd315dd9ee89f79`. Exact-head full CI has not yet been confirmed; **pending acceptance**.
