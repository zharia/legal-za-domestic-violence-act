# DVA section 5(3)(c) — interim protection order capture and immediate complainant notification — 28 December 2026

## Statutory requirement

Section 5(3)(c) requires the clerk, upon issue of an interim protection order, immediately to notify the complainant in the prescribed form and manner and to capture the interim protection order. The notification form/manner and section 6A(3)(i) capture manner/format remain opaque DVA cross-references.

## Act-only implementation

Added `DVAActOnly/Section5CaptureLifecycle.lean`, integrated into `DomesticViolenceActCore.lean`.

`DVASection5InterimOrderCaptureNotificationLinked` composes:
- the DVA s 5(2) interim-order duty predicate and its conditional issuance requirement;
- the s 5(3)(c) clerk notification duty, including immediate notification;
- identity continuity between order issuance and the notification trigger;
- the same complainant identity across application and notification;
- the same clerk identity across notification and section 1 capture; and
- the same interim-order identity in the typed capture-consumer record.

The order's respondent/domestic-violence evidence remains the DVA's own section 1 respondent and domestic-violence model. No external statute or legal test is imported.

## Regression coverage

- Positive: qualifying DVA interim-order gateway, order issued, same complainant and clerk, immediate notification, and capture of the same order.
- Negative: notification names a different complainant.
- Negative: capture is typed as a final protection order rather than an interim order.

## Verification

Code commits: `c8967f278338a819dbb33d10199e9697ec588c23` (initial module), `6fd2ebc5b731026411445ab41497ba0a73d1d2f8` (explicit conjunction elimination), and `14fe00d801bd80f3f0b4009f5a896912c762eb5f` (core integration). Initial CI [52346307945](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346307945) passed the Lean build but the executable inventory found two fixture-reduction omissions: the physical-abuse actor-identity function was not unfolded, and the negative fixture named a non-existent capture kind. The actor-identity function is now unfolded in all three regressions and the negative fixture uses the existing final-order capture kind. Corrected code head: `f735b76957758c5257c031ade8d130a25d7efdc0`. Exact-head full CI [52346573409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52346573409) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
