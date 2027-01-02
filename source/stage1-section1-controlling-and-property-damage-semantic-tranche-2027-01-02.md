# Section 1 semantic tranche U-313/U-314 — controlling behaviour and damage to property

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53305869624](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305869624) passed at `91396ab1f016512ce7fe303e9f03a8026d456823`, including the executable model inventory.  
**Scope:** Eight detailed source units across two definition clusters.

## Source-unit scope

| Increment | Canonical source unit | Meaning |
|---|---|---|
| U-313 | `DVA:s1-def:L146:controlling-behaviour` | controlling-behaviour parent |
| U-313 | `DVA:s-1:L149:a` | isolation from sources of support |
| U-313 | `DVA:s-1:L151:b` | exploitation of resources/capacities for personal gain |
| U-313 | `DVA:s-1:L153:c` | deprivation of means for independence, resistance or escape |
| U-313 | `DVA:s-1:L155:d` | regulation of everyday behaviour |
| U-314 | `DVA:s1-def:L159:damage-to-property` | damage-to-property parent |
| U-314 | `DVA:s-1:L161:a` | wilful damage or destruction |
| U-314 | `DVA:s-1:L163:b` | threat to damage or destroy |

## U-313 — controlling behaviour

Active model: `DVAActOnly/ControllingBehaviour.lean`.

The parent gateway requires the actor to be the respondent, behaviour towards the complainant, and at least one enacted effect: making the complainant dependent on the respondent OR subservient to the respondent. The four nested source units map bijectively to the four express illustrations. Forward/reverse round trips, four-entry inventory and exact-image theorem are present. The “includes” illustrations are not an exhaustive qualification list: a positive regression qualifies behaviour meeting the parent gateway with no listed illustration. Positive regressions exercise each illustration and both effects; negative regressions reject absent effect, behaviour not directed towards the complainant, and actor/respondent mismatch.

Proof anchors: `dva_s1_controlling_behaviour_has_two_effect_alternatives`, `dva_s1_controlling_behaviour_source_unit_illustration_roundtrip`, `dva_s1_controlling_behaviour_illustration_source_unit_roundtrip`, `dva_s1_controlling_behaviour_source_unit_inventory_has_four_entries`, `dva_s1_controlling_behaviour_source_units_are_exact_illustration_image`, `dva_s1_controlling_behaviour_requires_same_respondent_actor`, `dva_s1_controlling_behaviour_requires_behaviour_towards_complainant`, and `dva_s1_controlling_behaviour_requires_dependence_or_subservience_effect`.

## U-314 — damage to property

Active model: `DVAActOnly/DamageToProperty.lean`.

The parent maps to two distinct mechanisms: wilful damage/destruction and a threat to damage/destroy. Both preserve four property nexus alternatives: belonging to, in the possession of, under the control of, or subject to a vested interest of the complainant. These are not misrepresented as numbered paragraph children. The fact-bearing predicate binds actor to respondent, property evidence to the same complainant and property identities, requires established property nexus, and then requires the event proposition corresponding to the selected mechanism.

Positive regressions exercise both mechanisms and all four property-nexus alternatives. Negative regressions reject absent event facts, wrong actor/property/complainant identities, missing nexus and mechanism/event mismatch. The two source units map bijectively to the two mechanisms; forward/reverse round trips, two-entry inventory and exact-image theorem are present.

Proof anchors: `dva_s1_damage_to_property_source_unit_mechanism_roundtrip`, `dva_s1_damage_to_property_mechanism_source_unit_roundtrip`, `dva_s1_damage_to_property_source_unit_inventory_has_two_entries`, `dva_s1_damage_to_property_mechanisms_are_exact_source_unit_image`, `dva_s1_damage_to_property_has_four_property_nexuses`, `dva_s1_damage_to_property_requires_same_respondent_actor`, `dva_s1_damage_to_property_requires_same_property_and_complainant`, `dva_s1_damage_to_property_actual_route_requires_wilful_damage`, and `dva_s1_damage_to_property_threat_route_requires_threat`.

## Source and legal boundary

The current section 1 replacement text is sourced to Domestic Violence Amendment Act 14 of 2021, s 2, Government Gazette 45824, 28 January 2022. Act 14/2021 s 28(1) makes commencement of s 2 proclamation-dependent. The effective interval remains unresolved under the repository's source mandate. This tranche does not infer commencement or claim independent legal review.

## Acceptance gates

- [x] Eight source units identified and mapped to active DVA-only predicates.
- [x] Parent/child hierarchy and route distinctions retained.
- [x] Forward/reverse source mapping and exact-image proofs present.
- [x] Positive and negative proof/test anchors inventoried.
- [x] “Includes” illustrations remain non-exhaustive.
- [x] Actor, complainant and property identity joins documented.
- [x] Exact-head full CI including executable model inventory — CI 53305869624.
- [x] Documentation-synchronised exact-head full CI — CI 53305869624.

**Accounting correction:** U-313/U-314 provide supplemental semantic revalidation of the eight source nodes already counted in the accepted U-254/U-255 baseline. Their stronger proof/test evidence is accepted, but they do not add eight new nodes to the 184-node numerator or 720-unit numerator. See the current quantified ledger for aggregate counts. This bounded tranche does not close global A5/U-157 per-occurrence assurance, global Batch 16A–16F, source/effective-interval reconciliation, legal interpretation holds, or independent South African legal review.
