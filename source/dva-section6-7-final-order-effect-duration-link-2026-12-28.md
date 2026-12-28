# DVA section 6(7) — final-order effect and duration linked to service — 28 December 2026

## Statutory requirement

Subject to the DVA's own cross-references in s 6(7), a final protection order takes effect when its existence and content are served on the respondent; it remains in force until set aside; and noting an appeal does not automatically suspend execution.

## Act-only implementation

Strengthened `DVASection6FinalOrderEffectQualifies` in `DVAActOnly/Section5And6ProtectionOrders.lean` so the order remains in force if and only if it has not been set aside. Added `dva_s6_7_order_ceases_to_remain_in_force_after_set_aside`.

Added `DVASection6FinalOrderEffectLifecycleCompliant` in `DVAActOnly/Section6CaptureLifecycle.lean`. It composes s 6(7) with the accepted s 6(5)–(6) service/forwarding/capture lifecycle, binding the effect record to the same final-order identity, the same respondent, the same respondent-service event and its service time. It preserves the no-automatic-suspension rule when an appeal is noted.

The s 6(7) reference to DVA ss 5C(3)(c) and 7(7)(b) remains an explicit DVA-internal qualification; no external statute content is imported.

## Regression coverage

- Positive: final order is effective from the same respondent-service event and remains in force while not set aside.
- Negative: substituted served-order identity.
- Positive: after set-aside, the order is no longer in force.
- Negative: order marked in force after set-aside.
- Appeal-noted condition preserves no automatic suspension of execution.

## Verification

Code commits: `3a534ac95d6215ac2561ff041febd36e6c14f7b0` (duration equivalence and set-aside theorem) and `b647bde052332296f21950f4358b1b1458d293fe` (service lifecycle composition). Exact-head full CI [52367817965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52367817965) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**