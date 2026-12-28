# DVA sections 6(5)–(6) — final-order service, forwarding and capture lifecycle — 28 December 2026

## Statutory requirements

Section 6(5) requires service of the original final order on the respondent within 48 hours or as soon as reasonably possible, and service of a certified copy and the original warrant on the complainant, by the DVA-listed service actors in the prescribed manner. Section 6(6)(a) requires the clerk immediately to forward certified copies of the protection order and warrant to the police station chosen by the complainant. Section 6(6)(b) requires capture of four document categories: final order, warrant, respondent-service return and complainant-service return.

## Act-only implementation

Added `DVAActOnly/Section6CaptureLifecycle.lean`, integrated into `DomesticViolenceActCore.lean`.

`DVASection6FinalOrderCaptureLifecycleCompliant` composes the existing s 6(5) service duty, s 6(6)(a) forwarding duty and s 6(6)(b) repository-capture duty. It binds the final-order issuance trigger across all three duties; binds order and warrant identities across service, forwarding and capture; requires the complainant-chosen police-station identity to match the forwarding destination; and links all four section 1 capture records to one DVA-defined clerk and the same DVA-qualified repository.

The existing s 6(5) service-actor alternatives remain intact: clerk, sheriff or peace officer identified by the court. No external service qualification is imported.

## Regression coverage

- Positive complete service/forwarding/capture lifecycle.
- Negative forwarding to a different police station.
- Negative substitution of the respondent-return capture kind for the complainant-return capture.

## Scope boundary

Only DVA ss 6(5)–(6), the DVA section 1 clerk/capture/repository definitions, and the existing DVA s 8(1)(a) warrant reference are consumed. Regulations, prescribed forms, external service rules and external statutory tests remain excluded.

## Verification

Code commits: `692ae87662ea54b41bfd067d4b8ae2cedaae1f8f` (new lifecycle module) and `f94638b77c774076c24d35018fc8ebf0ecfc1e39` (core integration). Exact-head full CI [52367258023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367258023) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**