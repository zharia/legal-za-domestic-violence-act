# Section 6 final-order issuing-court continuity (U-187)

**Date:** 1 January 2027  
**Verified code head:** `78bcf249a2c0bf46d55fd5f1642a596f3d511964`  
**Exact-head full CI:** [workflow 53190523987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53190523987) — passed all gates, including executable model inventory; no Lean warnings reported.

## Defect and correction

`DVASection6FinalOrderCaptureLifecycleFacts` carried an outer `courtIdentity` described as the court that issued the final order and directed its service. The nested `DVASection6FinalOrderServiceFacts` also carried the court identity used to qualify the service actor. The lifecycle predicate did not bind those two values; the peace-officer theorem consequently needed an external `hSameCourt` assumption.

The lifecycle predicate now requires:

`lifecycleFacts.courtIdentity = lifecycleFacts.serviceFacts.courtIdentity`.

The peace-officer identification theorem derives this equality from lifecycle compliance; it no longer accepts a caller-supplied same-court premise. The active core exposes the same invariant.

## Regression coverage

- Positive final-order lifecycle fixture uses the same issuing/service court identity (`70`).
- A negative regression changes the outer issuing-court identity to `71` while the nested service facts retain `70`; the lifecycle is rejected.
- Existing peace-officer identification by the issuing court is proved from lifecycle compliance rather than an external equality assumption.

## Implementation

- `DVAActOnly/Section6CaptureLifecycle.lean`: lifecycle court equality, extraction/rejection theorems and negative fixture.
- `DomesticViolenceActCore.lean`: active-core issuing-court/service-court continuity projection and corrected peace-officer projection.

**Disposition:** U-187 closed for this bounded s 6 final-order court-continuity increment. No numeric court-ID requirement is introduced; the model requires only that the court token used by the lifecycle and service facts be the same.
