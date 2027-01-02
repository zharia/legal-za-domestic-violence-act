# U-380 — classify non-gating and type-level educator/harassment facts

**Date:** 2 January 2027  
**Workstream:** Batch 16E — unused-fact / semantic-consumption audit  
**Status:** ACCEPTED — bounded source-to-field classification

## Harassment paragraph (b)

The low-frequency fields `conversationEnsued` and `informationWasConveyed` in `DVASection1HarassmentFacts` are intentionally non-gating. The current s 1 harassment definition covers repeated contact by means of an electronic communications service irrespective of whether a conversation ensues or information is conveyed to the complainant. The operative predicate therefore correctly does not require either field to be true. Added field comments now state the exact statutory reason; the facts are retained as source-preserving, non-gating context.

By contrast, `leavingPackagesOrOtherObjectsForDiscovery` and `leavingCommunicationForDiscovery` are consumed by the paragraph (c) alternatives in `DVASection1HarassmentQualifiesUnder`. The four low-frequency candidates in this module are therefore accounted for: two operative alternatives and two intentionally non-gating source facts.

## Educator definition

- `DVASection1EducatorFacts.activity` is constrained by the closed `DVASection1EducatorActivity` inductive type; every constructor corresponds to an activity named in the current DVA definition. This is a type-level constraint, not an unconsumed arbitrary string/boolean.
- `appointedExclusivelyToPerformExtracurricularDuties` is intentionally non-gating. The current DVA expressly includes an exclusively extracurricular appointee; this fact does not replace the required activity/institution scope and is not a separate disqualification or qualification gate. The field comment records this boundary.

## Disposition

These are not unused-field defects. They are retained because they preserve statutory source detail while the legal predicate correctly treats the relevant facts as non-gating or type-constrained. This classification prevents the U-157 audit from deleting source evidence or inventing a gate merely to force every field into a Boolean predicate.

**Remaining:** continue cross-module consumer tracing and semantic-vacuity review across the remaining active modules. This bounded classification does not close Batch 16E.
