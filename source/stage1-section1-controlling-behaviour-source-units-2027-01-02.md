# Section 1 “controlling behaviour” — parent and nested illustration source-unit mapping

**Issue:** U-254  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L146:controlling-behaviour`  
**Nested source units:** `DVA:s-1:L149:a`, `DVA:s-1:L151:b`, `DVA:s-1:L153:c`, `DVA:s-1:L155:d`  
**Implementation:** `DVAActOnly/ControllingBehaviour.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** ACCEPTED — implementation and documentation-synchronised exact-head full CI passed.

## Source and semantic boundary

The current DVA s 1(1) definition is substituted by Act 14 of 2021 s 2. The enacted parent requires behaviour towards the complainant having the effect of making the complainant dependent on, or subservient to, the respondent. It then says the behaviour “includes” four examples: isolation from support; exploitation of resources/capacities for personal gain; deprivation of means for independence/resistance/escape; and regulation of everyday behaviour.

The current source transcription records the parent and children at `source/domestic-violence-act-116-of-1998.md`, lines 154–163. Act 14/2021 s 28(1) makes commencement proclamation-dependent; under the binding source mandate, the effective interval remains unresolved.

## Source-unit mapping

| Canonical source unit | Enacted paragraph | Active criterion/illustration |
|---|---|---|
| `DVA:s1-def:L146:controlling-behaviour` | Unnumbered parent: behaviour towards complainant with dependence OR subservience effect | `DVASection1ControllingBehaviourEffects`: `.makesComplainantDependentOnRespondent`, `.makesComplainantSubservientToRespondent` |
| `DVA:s-1:L149:a` | Isolation from sources of support | `.isolatingFromSourcesOfSupport` |
| `DVA:s-1:L151:b` | Exploiting resources or capacities for personal gain | `.exploitingResourcesOrCapacitiesForPersonalGain` |
| `DVA:s-1:L153:c` | Depriving means needed for independence, resistance or escape | `.deprivingMeansForIndependenceResistanceOrEscape` |
| `DVA:s-1:L155:d` | Regulating everyday behaviour | `.regulatingEverydayBehaviour` |

## Formalisation and proof/test evidence

The four nested source units are represented by `DVASection1ControllingBehaviourSourceUnit`, with forward and reverse mappings to `DVASection1ControllingBehaviourIllustration`. Round-trip theorems prove a bijection; a further theorem proves that the existing illustration list is exactly the image of the source-unit list. The active core exposes the two round-trips, four-unit cardinality and exact-image equality through `act_only_core_s1_controlling_behaviour_source_units_map_bijectively_to_illustrations`. `Main.lean` prints all four canonical IDs and the source-unit count.

The parent model's existing proof/test anchors remain:
- `dva_s1_controlling_behaviour_has_two_effect_alternatives`;
- `dva_s1_controlling_behaviour_has_four_express_illustrations`;
- `dva_s1_controlling_behaviour_requires_same_respondent_actor`;
- `dva_s1_controlling_behaviour_requires_behaviour_towards_complainant`;
- `dva_s1_controlling_behaviour_requires_dependence_or_subservience_effect`.

Positive regressions accept either dependence or subservience and each of the four illustrations; a positive case with no listed illustration confirms the “includes” list is not treated as exhaustive. Negative regressions reject missing effect, behaviour not directed towards the complainant and actor/respondent mismatch.

## Acceptance boundary

This closes the explicit parent/child source-unit-to-model mapping and reverse mapping for this five-unit cluster. It does not certify the complete per-occurrence consumer audit for the term, source/effective-interval currency, or independent legal review. No new statutory threshold is added and the four examples are not made mandatory.

Implementation commits: `fff9f8ec` (source-unit/illustration bijection), `f9ef2b81` (active-core projection), `f2e23648` (executable inventory output), `3a701621` (move exact-image theorem after the inventory definition), and `8c6237d8` (expose exact-image equality through the active core). The first exact-image proof placement failed in CI [53252802847](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53252802847) because the theorem preceded the list definition; it was moved and corrected. Exact-head full CI [53253202644](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253202644) passed at implementation head `8c6237d8a479bdeda07939c680fc154981af535d`, including executable model inventory. Documentation-synchronised head `36fbe9d98e918d6629d1f5b2be03143eb32ff50b` passed exact-head full CI [53253425897](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253425897), including executable model inventory. U-254 is accepted.
