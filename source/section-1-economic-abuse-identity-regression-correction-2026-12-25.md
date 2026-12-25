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


## Follow-up fixture correction

The first repair aligned the incident target with complainant `7001` but the positive fixture still used the base record's default `otherConductFallsWithinEconomicAbuseMeaning := False`. The executable inventory therefore continued to reject the positive example: the open residual route correctly requires an affirmative external characterisation. Both composition fixtures now explicitly set that field to `True`; the positive case uses target `7001`, while the negative identity case uses target `4`. This isolates the identity invariant while keeping the economic-abuse route genuinely qualifying. Follow-up commit: `b4ede34d4ce6c381027f57fd10e7ee61c94e3a58`. Exact-head CI [51771789884](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771789884) queued; acceptance pending.


## Exact-head acceptance

The follow-up correction and all intervening formalisation changes through code head `c71f72ac834256b451846183d72eaec548761004` passed exact-head full CI in [run 51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889), including the executable model inventory. The original identity mismatch and residual-route default were both corrected in the test fixture; no predicate was weakened.
