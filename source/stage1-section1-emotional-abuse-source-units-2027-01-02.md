# Section 1 “emotional, verbal or psychological abuse” — parent and eight illustrative source units

**Issue:** U-262  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse`  
**Child source units:** `DVA:s-1:L328:a`, `DVA:s-1:L330:b`, `DVA:s-1:L332:c`, `DVA:s-1:L335:d`, `DVA:s-1:L337:e`, `DVA:s-1:L340:f`, `DVA:s-1:L343:g`, `DVA:s-1:L346:h`  
**Implementation:** `DVAActOnly/EmotionalAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing optional illustration kind |
|---|---|
| (a) | insults, ridicule or name calling |
| (b) | threats to cause emotional pain |
| (c) | obsessive possessiveness or jealousy with serious invasion qualifier |
| (d) | wilful property damage in close vicinity |
| (e) | harm or threat to household pet or other animal, with welfare-effect qualifier |
| (f) | non-consensual disclosure or threatened disclosure of private information |
| (g) | threat against another person or their property |
| (h) | threat of suicide or self-harm |

The six general conduct descriptors (degrading, manipulating, threatening, offensive, intimidating and humiliating) remain a separate parent-level inventory. The eight examples are inclusive and optional; none is required as a gateway. The household-pet/other-animal distinction is a qualifier within paragraph (e), not two additional statutory source units.

## Formalisation and evidence

Added the eight source-unit constructors and canonical IDs, forward/reverse mappings to eight illustration-kind tags, round-trip proofs, exact-image theorem, active-core projection and executable Main inventory. The projection preserves all eight distinct illustrations without turning them into mandatory predicates.

Existing qualification conditions and tests remain unchanged: conduct towards the complainant and resulting mental/psychological harm remain conjunctive; optional illustration evidence remains separately checked for its own subject and qualifiers. The six conduct descriptors remain disjunctive. No illustration is required for the general definition to qualify.

## Acceptance

- [x] Parent and eight labelled example units identified.
- [x] Eight source units map to eight distinct illustration kinds.
- [x] Six general conduct descriptors remain separately inventoried.
- [x] Optional examples are not converted into mandatory elements.
- [x] Forward/reverse mapping, round-trip proofs and exact-image theorem.
- [x] Active-core projection and executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
