# Section 1 “damage to property” — parent and two mechanism source-unit mapping

**Issue:** U-255  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L159:damage-to-property`  
**Nested source units:** `DVA:s-1:L161:a`, `DVA:s-1:L163:b`  
**Implementation:** `DVAActOnly/DamageToProperty.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** ACCEPTED — implementation and documentation-synchronised exact-head full CI passed.

## Source and mapping

The current DVA s 1(1) definition inserted by Act 14 of 2021 s 2 defines damage to property through two mechanisms:
- paragraph (a): wilful damaging or destruction of property;
- paragraph (b): threats to damage or destroy property.

Both mechanisms share the four property-nexus alternatives in the parent text: property belonging to, in the possession of, under the control of, or in which the complainant has a vested interest. The current source transcription records the parent and paragraphs at `source/domestic-violence-act-116-of-1998.md`, lines 167–174.

The parent source unit maps to `DVASection1DamageToPropertyFacts`; child (a) maps to `.wilfulDamageOrDestruction`; child (b) maps to `.threatToDamageOrDestroy`. The four unnumbered property-nexus alternatives remain a separate `DVASection1PropertyNexusKind` inventory and are not misrepresented as paragraph children.

## Formalisation and proof/test evidence

Added `DVASection1DamageToPropertySourceUnit`, forward and reverse mappings to `DVASection1DamageToPropertyMechanism`, two round-trip theorems, exact two-unit inventory proof, and exact-image theorem proving that the existing mechanism list is the image of the two source units. `DomesticViolenceActCore.lean` exposes the bijection, cardinality and exact-image equality through `act_only_core_s1_damage_to_property_source_units_map_bijectively_to_mechanisms`. `Main.lean` prints the parent and both child IDs and the executable child count.

Existing substantive predicate and tests remain:
- actor identity equals respondent identity;
- property evidence complainant identity and property identity match the facts;
- property-nexus evidence is established;
- the selected actual-damage or threat mechanism requires its matching event fact;
- positive actual-damage and threat cases, wrong actor/property/complainant, missing nexus, and mismatched mechanism/event negatives are covered.

The four property-nexus alternatives remain separately represented by `DVASection1DamageToPropertyNexusKind` and its four-entry inventory.

## Acceptance boundary

This maps one parent and its two numbered mechanism children. It does not close the complete per-occurrence A5 consumer audit, determine commencement/effective interval for Act 14/2021 s 2, or certify independent legal review. No extra property ownership requirement, actor category, or threat threshold is introduced.

Implementation commits: `a3d74ecb` (source-unit/mechanism bijection), `fba7395a` (active-core projection), `2adef914` (executable inventory output). Exact-head full CI [53253620066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253620066) passed at source/matrix head `190ccc87b426110467b3e1d0a92ef62a1a0ae2ae`, including executable model inventory. Documentation-synchronised head `8665879d76864864617c1792b3e58b77cc881322` passed exact-head full CI [53253918104](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53253918104), including executable model inventory. U-255 is accepted.
