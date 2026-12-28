# DVA section 1 Director-General — s 18A / s 19A reporting-authority link — 28 December 2026

## Source distinction

The DVA section 1 defined office is "Director-General: Justice and Constitutional Development". Section 18A uses that office for issue, amendment and withdrawal of clerk directives. Section 19A identifies the Director-General responsible under s 18A as the reporting authority for late/absent submission of those directives.

The separately named responsible Directors-General in s 18B are distinct office classes. This link deliberately does not conflate them with the section 1 defined Director-General.

## Act-only implementation

Added `DVASection19ADirectorGeneralConsumer.lean` and integrated it into `DomesticViolenceActCore.lean`.

`DVASection19A18ADirectorGeneralLinked` composes the s 19A failure-report rule for s 18A directives with the s 18A directive-event model. It binds the office used for the s 18A event to the DVA-defined section 1 office and binds the s 19A failure-report authority to the s 18A Director-General route when the 12-month submission failure trigger applies.

No incumbent identity, appointment procedure or external public-service law is imported. The model links the DVA-defined office, not an individual office-holder.

## Regression coverage

- Positive: late s 18A directive submission with failure report by the s 18A Director-General route and the DVA-defined office.
- Negative: wrong reporting authority (Minister) on the s 18A directive route.

## Verification

Module commit: `933e0123afb21f03551410253c4f42435c9df99b`. Core integration commit: `b80c2171d9efebba522c7e46fa155897b5f04e4f`. Exact-head full CI [52391706416](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52391706416) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
