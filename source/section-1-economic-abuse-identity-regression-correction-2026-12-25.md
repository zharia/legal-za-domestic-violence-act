# Verification correction — section 1 economic-abuse incident identity

**Date:** 25 December 2026  
**Module:** `DomesticViolence/Verification.lean`  
**Scope:** repair of an inconsistent positive regression fixture; no statutory predicate changed.

## Finding

The exact-head workflow for `8e9a42370070eae860bfcd60ccefca0ab4915fb8` passed whitespace, proof-hole scanning, Lake workspace resolution and the full Lean module build. The executable model inventory then failed at the positive economic-abuse incident-composition example.

The fixture used `economicAbuseOtherBaseFacts`, whose `complainantIdentity` is `7001`, while the incident classification target was `3`. The model correctly rejected the mismatch. The example's prose claimed to demonstrate identity continuity, but its data contradicted that claim.

## Correction

The positive fixture now sets the incident target to `7001`, matching the evidence identity. The adjacent negative regression retains target `4`, demonstrating that evidence for one complainant cannot be attached to a different incident target.

No production predicate, source wording, or legal threshold was weakened. This was a test-data correction, not a relaxation of the identity invariant.

## Verification

- Repair commit: `49e3a28d515a0e34c473d4416c15623b97edd744`.
- Exact-head workflow: [51771472149](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771472149).
- Status at documentation time: running; full Lean build and executable model inventory must both pass before acceptance.

## Remaining work

This correction closes only the identified regression-fixture inconsistency. Section 1 source-to-semantics reconciliation, the unresolved U-078 interpretation, U-003 external directive evidence, commencement controls, and independent South African legal review remain open.
