# Batch 16D — section 8(1) must cover both section 5(2) and section 6 protection orders

**Date:** 1 January 2027  
**Provision:** DVA s 8(1), substituted by Act 14 of 2021 s 14(a)  
**Module:** `DVAActOnly/Section8WarrantLifecycle.lean`

## Finding

The enacted s 8(1) wording applies whenever a court issues a protection order in terms of **section 5(2) or section 6**. The active predicate `DVASection8WarrantAuthorisationCompliant` additionally required `¬ protectionOrderDefinitionFacts.termUsedInSection6`. That excluded the section 6 use-context, despite the provision expressly including section 6. The positive section 6 fixture concealed the defect by setting the use-context flag to `False`; an older negative regression rejected `True`.

The controlling s 1 definition model distinguishes `.section5Interim` and `.section6Final`. `DVASection1ProtectionOrderQualifies` already handles those sources separately: a section 5 interim order must not be marked as a section 6 use-context, while a section 6 final order qualifies in its section 6 context. The additional negative condition in the s 8 predicate duplicated and contradicted that source distinction.

## Correction

- Removed the unsupported `¬ termUsedInSection6` condition from the s 8(1) predicate.
- Corrected the section 6 final-order fixture to set `termUsedInSection6 := True`.
- Converted the former negative section 6-context regression into a positive regression.
- Retained positive coverage for the section 5(2) interim route.
- Added a negative regression showing that a section 5 interim order marked as a section 6 use-context is still rejected by the s 1 source qualifier.
- Updated tuple projections affected by removing the redundant predicate conjunct.

The correction restores both statutory routes. It does not change the mandatory authorisation and suspension orders, warrant issue conditions, prescribed-form abstraction or s 7 compliance/suspension relationship.

## Source boundary

Act 14/2021 s 14(a) substitutes s 8(1) with the express alternatives “section 5(2) or 6”. See `source/section-8-exact-gazette-collation.md`, subsection 2.1. The correction uses only the DVA text and the DVA's own section 1 definition model. No external statute, regulation, form or operational instruction is imported.

## Verification

Implementation commits: `aed0751d48acfc631787318baa2eb1f92a67aaa9` (predicate correction), `62cdd3a8206733d552cdd59a2c8e737910cc404b` (s 5 interim wrong-context regression), `cfec68e695fe1fe2739adfbbcebed17c9bcdda19` and `2da5007fe28619eb68a1cd31b70b760e87150a20` (active-core projection correction), `33ef7f4dbf634cba6276165a115b8025e13e2a04` (s 8 breach-response fixture), `0e1b747ede6380ecddb345bfd136b390a9a5ab42` (primary s 6 final-order fixture), and `341666ad568b3103953b86c10ae26501db194156` (wrong-order regression kept in the valid s 6 context). Exact-head full CI [53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093) passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-191 is closed** for this bounded s 8(1) statutory-scope correction.
