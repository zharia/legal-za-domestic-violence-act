# A5 bounded consumer disposition — twelve domestic-violence umbrella component definitions

**Issue:** U-291  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/A5UmbrellaComponentAudit.lean`, imported by `DomesticViolenceActCore.lean`.

## Scope and comparison-text occurrences

The literal occurrence index `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md` finds the following candidate terms only within section 1 of the secondary 3 April 2024 comparison transcription:

| A5 term | Comparison-transcription lines | Direct typed umbrella form |
|---|---:|---|
| coercive behaviour | 143, 238 | `.coerciveBehaviour` |
| controlling behaviour | 154, 240 | `.controllingBehaviour` |
| damage to property | 167, 234, 436, 438, 444, 509 | `.damageToProperty` |
| economic abuse | 222, 258 | `.economicAbuse` |
| elder abuse | 236, 286 | `.elderAbuse` |
| emotional, verbal or psychological abuse | 220, 332 | `.emotionalVerbalPsychologicalAbuse` |
| intimidation | 224, 434 | `.intimidation` |
| physical abuse | 216, 468 | `.physicalAbuse` |
| related person abuse | 230, 498 | `.relatedPersonAbuse` |
| sexual abuse | 218, 526 | `.sexualAbuse` |
| sexual harassment | 228, 530 | `.sexualHarassment` |
| spiritual abuse | 232, 559 | `.spiritualAbuse` |

The counts above are literal comparison-text occurrences, not twelve legal conclusions about the whole Act. Each candidate line remains subject to primary-source and effective-interval reconciliation.

## DVA-only consumer disposition

All twelve definitions are explicit constructors in the 16-form `DVASection1DomesticViolenceEvidence` umbrella. The active umbrella:
1. maps each evidence constructor to its exact statutory `DVASection1DomesticViolenceForm`;
2. requires the claimed form to equal the evidence constructor's form;
3. binds the same complainant identity across the umbrella and evidence; and
4. requires the corresponding term-specific qualification predicate.

The generic downstream consumer path is the DVA-defined domestic-violence evidence link used by complainant/respondent qualification and the s 4 application and ss 5–6 interim/final protection-order evidence gateways. No additional individual-term consumer is inferred merely because a later section uses the generic phrase “domestic violence”.

## Formal audit inventory

`DVAActOnly/A5UmbrellaComponentAudit.lean` adds a 12-entry, duplicate-free list of the component definitions, canonical source IDs and exact mapping to the 16-form statutory inventory. The list is a bounded A5 audit artefact; it does not modify the underlying substantive predicates or broaden any form's qualification conditions.

## Boundary and remaining work

- The literal occurrence search is against a secondary comparison transcription, not an authoritative current consolidation.
- Source wording and legal effect still require the A1/B1 primary-source and effective-interval gates.
- The whole-Act A5 term audit now records 50/52 per-occurrence dispositions accepted; only U-078 (harassment) and U-083 (close relationship) remain open for qualified legal interpretation. This bounded 12-term umbrella-component disposition is accepted and does not decide either remaining interpretation.
- The 72/72 prescribed-use inventory, 185/185 structural source map and 184/184 detailed section 1 source-unit mapping are separate completed gates.
- No conclusion is drawn about independent legal review or unresolved commencement/interpretation questions.
