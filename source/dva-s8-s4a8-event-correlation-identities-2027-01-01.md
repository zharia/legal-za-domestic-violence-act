# s 8(3) and s 4A(8) event-correlation identity refinements

**Date:** 1 January 2027  
**Scope:** Current operative DVA 116 of 1998 only.  
**Accepted code head:** `4d54b805537615c68c29e99a451ff736c0dad21a` ([full CI 53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034)).

## U-183 — s 8(3) further-warrant identities

`DVASection8FurtherWarrantIdentityCompliant` now requires `0 < affidavitIdentity`, `0 < existingWarrantIdentity` and `0 < furtherWarrantIdentity` when the s 8(3) further-warrant trigger applies. The existing-warrant/further-warrant distinction, protection-order continuity and complainant/respondent/recipient joins remain unchanged. The untriggered branch remains conditional and can retain the zero sentinel. The identifiers are internal correlation metadata, not statutory identity proof or an additional legal duty.

Three negative regressions reject each zero-sentinel case; the positive fixture uses affidavit identity `19`, existing warrant `20` and further warrant `21`. The active core exposes the positive-identity theorem.

## U-184 — s 4A(8) service-event identities

The station-commander and respondent service events each require a positive correlation token. The tokens may be equal; the model does not infer that two required service recipients entail two distinct events. Positive extraction, two zero-token rejection regressions and the same-event preservation theorem are present. The active core exposes the invariant.

## Verification

Exact-head full CI passed at `4d54b805537615c68c29e99a451ff736c0dad21a` ([53174571034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53174571034)): DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. No Lean warnings were emitted.

## Remaining

These focused closures do not close Batch 16 globally. The actor/protected-person, order/court/proceeding, chronology, statutory alternatives, vacuity, unused-fact and reverse-traceability reviews remain open. U-157, U-177, retained legal interpretation/commencement issues and independent qualified South African legal review remain outstanding.