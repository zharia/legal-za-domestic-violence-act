# DVA section 5(5)(a)–(b) — anticipated return-date notice and capture — 28 December 2026

## Statutory requirement

Section 5(5)(a) provides the ordinary minimum of ten days after service for the return date. Where the respondent anticipates the return date, s 5(5)(b) requires written notice of at least 24 hours to both the complainant and the court, and the clerk must capture that notice.

## Act-only implementation

Added `DVASection5ReturnDateNoticeCaptureCompliant` to `DVAActOnly/Section5CaptureLifecycle.lean`.

The model distinguishes:
- ordinary route: at least ten days after service; no capture event is required;
- anticipated-date route: at least 24 hours' written notice to both complainant and court, plus capture of the same notice document by the same DVA-defined clerk.

The capture record consumes the DVA section 1 capture predicate, including the DVA-qualified integrated repository and opaque manner/format requirements. It does not assert that directives or repository operation are in fact in force.

## Regression coverage

- Positive anticipated-date route with 24-hour dual-recipient notice and captured notice.
- Negative wrong notice document identity.
- Negative wrong clerk identity.
- Negative omission of court notice.
- Positive ordinary ten-day route without a capture event.

## Verification

Code commits: `5d41a0695bf1815748b3b9ce608310e63c235624` (initial model) and `dbda35459aea1fff82cb0e0dceaa62b3ca69aca5` (exact capture-kind theorem). Exact-head full CI [52348055079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52348055079) was queued at the time of this note. Initial executable-inventory run [52348245530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52348245530) passed the Lean build but found that the new fixture referenced a capture helper private to a different module. A local DVA-only capture fixture has now been added. That local helper initially required both document and clerk identities; two fixture calls omitted the clerk argument, and the exact-head inventory caught the mismatch. Both calls now explicitly supply clerk identity `50`. Corrected code head: `257327c9e8f1be4f37ac05a68673526e17eb947d`. Exact-head full CI [52363748676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52363748676) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
