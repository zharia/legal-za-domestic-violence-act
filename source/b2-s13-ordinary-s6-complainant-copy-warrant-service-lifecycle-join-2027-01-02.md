# U-235 — Section 13 ordinary service of the Section 6 complainant-side copy and warrant

**Date:** 2 January 2027  
**Provisions:** DVA ss 6(5)(b), 13(1)(a)  
**Module:** `DVAActOnly/Section13Section6LifecycleJoin.lean`

## Finding

U-232 closed ordinary s 13(1)(a) service of the respondent-side original s 6 final order. The separate s 6(5)(b) complainant-side duties concern the certified order copy and original warrant. Their ordinary-service affected-recipient records also needed to be tied to the same final-order lifecycle and complainant, while preserving U-177's unresolved same-actor/separate-actor interpretation.

## Correction

Added `DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts` and `DVASection13Section6ComplainantOrdinaryServiceLifecycleCompliant`. The composition requires:
- the complete s 6 final-order prescribed/capture/service/forwarding lifecycle;
- separate compliant s 13(1)(a) ordinary-service records for the certified order copy and original warrant;
- the copy and warrant document identities to match their respective s 6 lifecycle identities;
- both affected and served recipients to be the s 6 complainant;
- both service records to use the s 6 service-lifecycle event identity; and
- both actors to match the effective complainant-side s 6 actor identity and route.

The helper `DVASection6ComplainantServiceActorIdentity` selects the respondent-side actor when `complainantServiceActorOverride = none`, and the separately qualified complainant-side actor when an override is present. `DVASection13ActorRouteMatchesSection6ComplainantService` preserves the corresponding clerk/sheriff/peace-officer route. This does not choose the legal interpretation of U-177; both existing model alternatives remain represented.

Extraction theorem: `dva_s13_s6_complainant_ordinary_service_uses_same_copy_warrant_recipient_and_effective_actor`. Negative regressions reject wrong copy document, wrong warrant document, wrong recipient and wrong effective actor. The active core exposes the result through `act_only_core_s13_s6_complainant_ordinary_service_uses_same_copy_warrant_recipient_and_effective_actor`.

## Statutory boundary

This is ordinary service of the complainant-side certified copy and warrant under s 6(5)(b). It does not conflate the complainant-side route with s 6(5)(a) respondent service, s 13(1)(b) shared-residence hand service or s 13(1)(c) alternative service. U-177's interpretation of whether the same natural person must serve both recipient groups remains open; this composition consumes whichever effective actor the s 6 model already selects.

## Verification

Implementation commits:
- `fc609d9f3602d214b49f59d6b79d3b5f9c52c5a3` — composition and regressions.
- `69d7e51f87f3e025afd099c56b30422405f8ef4d` — active-core projection.
- `4ebde1ee7dcf704047b1982543f671853c3e4e21` and `d91e8fcad886a066c087ddc458ea8d9b341d7c68` — corrected extraction/rejection tuple projections.

The first exact-head run [53222128742](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53222128742) passed the full Lean build but failed in `Section13Section6LifecycleJoin`: a tuple-projection correction had also altered the existing U-228 wrong-event proof, and the new extraction theorem used tactic syntax outside a tactic block. Both proof-only defects were corrected; the U-228 event projection is restored and U-235 uses explicit conjunction projections. Corrected code head `efbb3f1f5a8b82fba48794a238821307ca889c3e` passed full CI [53222638723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53222638723). The active-core projection was then extended to expose both effective actor-route equalities at `555f79d4a1c8d38df07cc3753a28af864123697e`; exact-head full CI [53222842204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53222842204) passed the DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory. **U-235 is accepted** for this bounded s 6(5)(b)/s 13(1)(a) composition.

## Remaining scope

This is one bounded s 6(5)(b)/s 13(1)(a) ordinary-service composition. U-177's legal interpretation, global Batch 16A–16F, U-157, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
