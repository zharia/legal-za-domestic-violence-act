# U-378 — s 7(4) civil-judgment effect requires the complete protection-order lifecycle

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / missing-conjunct audit  
**Status:** ACCEPTED — exact-head full CI [53354177557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53354177557) passed at `cc72d95c8230e57cac454a59dea3e2737afce607`

## Finding

The s 7(4) component predicate `DVASection7EmergencyMonetaryReliefOrderIssued` correctly represented the local relief conditions and the court's discretionary decision. The repository also had a full `DVASection7EmergencyMonetaryReliefLifecycleCompliant` composition joining that relief component to the actual s 5 interim-order or s 6 final-order lifecycle, same protection-order identity, court and parties.

However, the active-core theorem `act_only_core_s7_4_issued_emergency_relief_has_civil_judgment_effect` accepted only the component predicate. It therefore exposed the civil-judgment-effect conclusion without requiring the full lifecycle composition that establishes the s 7(4) relief order's source-order, court and party continuity.

## Correction

- Renamed the lower-level theorem to `dva_s7_4_relief_component_issued_order_has_civil_judgment_effect` to mark its component scope.
- Added `dva_s7_4_lifecycle_issued_emergency_relief_has_civil_judgment_effect` in `Section7ProtectionOrderLifecycleJoin.lean`. Its premise is the complete `DVASection7EmergencyMonetaryReliefLifecycleCompliant` proposition.
- Changed the active-core civil-judgment-effect projection to accept `DVASection7EmergencyMonetaryReliefLifecycleFacts` and full lifecycle compliance, then derive the effect for the joined relief facts.
- Preserved the existing same-order, same-court, same-complainant and same-respondent extraction and wrong-identity negative regressions.

## Legal and modelling boundary

No s 7(4) relief category, financial-needs/resources test, judicial discretion, maintenance cross-reference or civil-judgment effect has changed. This correction does not add a new statutory trigger; it prevents a component-level proposition from being used as the complete active-core s 7(4) conclusion without the existing lifecycle join.

The source-sensitive s 5/s 6 lifecycle model and its legal interpretation are retained from the accepted U-209 work. This increment does not independently settle any question outside the enacted DVA text.

## Verification

**Verification:** exact-head full DVA-only CI [53354177557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53354177557) passed the import boundary, proof-hygiene scan, pinned Lean/Lake resolution, full 408-target build and executable model inventory.
