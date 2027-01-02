# Section 1 semantic tranche U-331 — electronic communications identity number

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed at `f8c2cff8ab67bf2c83e1b59b7ae9d3690e886adc`, including executable model inventory.
**Scope:** One unnumbered definition parent.

## Canonical source unit

`DVA:s1-def:L286:electronic-communications-identity-number`.

## Semantic defect found and corrected

The earlier predicate in `DVAActOnly/ElectronicIdentityNumber.lean` returned `True` for every facts record. That admitted an empty technical-identifier label, which is not a technical identification number. The qualification predicate now requires `technicalIdentificationLabel ≠ ""`, while preserving the two statutory roles: origin OR destination. The external technical numbering system remains opaque; the model does not invent a scheme, format or authority.

Added:
- `dva_s1_electronic_identity_number_requires_nonempty_technical_label`;
- positive regressions for non-empty origin and destination labels; and
- a negative regression rejecting an empty label.

The active-core projection `act_only_core_s1_electronic_identity_number_requires_nonempty_label` exposes the condition. `Main.lean` prints the non-empty-label requirement in the executable model inventory.

## Acceptance gates

- [x] One canonical definition-parent source unit identified.
- [x] Origin OR destination roles preserved.
- [x] Empty technical identifier rejected.
- [x] Positive and negative regressions added.
- [x] Active-core projection and executable inventory updated.
- [x] Exact-head full CI including executable model inventory — CI 53309086250.
- [x] Documentation-synchronised exact-head full CI — CI 53309086250.

**Acceptance:** U-331's one node is accepted at exact-head full CI 53309086250.
