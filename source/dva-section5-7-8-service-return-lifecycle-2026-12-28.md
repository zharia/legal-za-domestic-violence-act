# DVA sections 5(7)(a)–(c) and 5(8)(a)–(b) — service-return lifecycle — 28 December 2026

## Statutory requirements

After respondent service or receipt of its return, s 5(7) requires the clerk to capture the respondent-service return, notify the complainant of service, and cause service on the complainant of the certified interim protection order and original warrant. After service on the complainant or receipt of its return, s 5(8) requires capture of the complainant-service return and forwarding of certified copies of the interim order and warrant to the police station chosen by the complainant.

## Act-only implementation

Added `DVASection5ServiceReturnLifecycleCompliant` in `DVAActOnly/Section5CaptureLifecycle.lean`.

The lifecycle composes the existing DVA s 5(7)(b)–(c) and s 5(8)(b) clerk duties with two distinct section 1 capture records: `.section5InterimOrderReturnOfService` and `.section5ComplainantServiceReturn`. It binds both capture records and both clerk duties to one DVA-defined clerk, both captured documents to one qualified repository, and the interim order, warrant and complainant-chosen police-station identities across service and forwarding.

## Regression coverage

- Positive: both return categories are captured by the same clerk in the same repository; the same order and warrant are served and forwarded; forwarding reaches the complainant-chosen police station.
- Negative: forwarding to a different police station.
- Negative: using the respondent-return capture category for the complainant-service return.

## Scope boundary

Only DVA ss 5(7)–(8) and the DVA section 1 capture/clerk definitions are consumed. Prescribed service manner, forms, regulations and external service rules remain excluded. No external police-station qualification is imported.

## Verification

Code heads: `53168c89fd092c3dc031e35642a534df5f0f9be4` (initial lifecycle) and `3760f1ed6d82072855135befa7dc8cd78f4a0dfe` (trigger implication parenthesisation). Initial exact-head inventory [52365565604](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365565604) caught dependent-elimination failures in theorem projection proofs. Those proofs now use predicate simplification without destructing dependent conjunction fields. Corrected code head `33f378170d98963102c1dc8e4f5e3258acaf56b5`; exact-head full CI [52365902561](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52365902561) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**