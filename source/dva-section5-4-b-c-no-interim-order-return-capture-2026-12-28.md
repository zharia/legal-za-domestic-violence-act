# DVA section 5(4)(b)–(c) — no-interim-order notification and return capture — 28 December 2026

## Statutory requirement

Where no interim protection order is issued, section 5(4)(b) requires the clerk to notify the complainant of that fact and the return date in the prescribed form and manner. Section 5(4)(c) requires the return of service to be captured in the integrated electronic repository.

## Act-only implementation

Added `DVASection5NoInterimOrderReturnCaptureLinked` to `DVAActOnly/Section5CaptureLifecycle.lean`.

The model:
- consumes the s 4(1)(a) application and its DVA-defined complainant;
- requires the no-interim-order condition;
- consumes the existing clerk notification duty, including notice of non-issue and the return date;
- binds the notification recipient to the actual DVA complainant;
- requires an identified return of service and the section 1 capture kind for the s 5(4) return; and
- binds capture to the same qualified clerk who performs the notification.

The prescribed form/manner and capture manner/format remain opaque. No delegated instrument or external legal test is imported.

## Regression coverage

- Positive: qualifying application, no interim order, correct complainant notice, return date, and capture of the return by the same clerk.
- Negative: notification names a different complainant.

## Verification

Code commits: `93577aae7feb5d65f0cb93ae0db2d812c73162cb` (initial link) and `b400b34ff9078f49e25949da97d1f9fefb18d32d` (explicit conjunction elimination). Initial CI [52347067480](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347067480) built Lean but executable inventory exposed an omitted unfolding of the DVA complainant identity function in the two fixtures. Both fixture simplifier sets now explicitly unfold `DVASection1ComplainantPersonIdentity`. Corrected code head: `35c37e32718ba83c14a606b8876357cec8183d12`. Exact-head full CI [52347342538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52347342538) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
