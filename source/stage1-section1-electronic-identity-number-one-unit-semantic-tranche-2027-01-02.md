# Section 1 semantic tranche U-331 — electronic communications identity number

**Date:** 2 January 2027  
**Status:** IMPLEMENTATION REPAIRED — exact-head full CI pending  
**Scope:** One unnumbered definition parent.

## Canonical source unit

`DVA:s1-def:L285:electronic-communications-identity-number`.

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
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head full CI.

**Accounting:** U-331 adds one new node to the 184-node semantic denominator only after exact-head full CI passes. It is not yet counted.
