# Section 1 semantic tranche U-328 — capture parent and two conjunctive children

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307538778](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307538778) passed at `885ca334545658c45080c506b5aad2b584053a9b`, including executable model inventory.
**Scope:** Three source units: one unnumbered definition parent and two numbered paragraph children.

## Canonical source units

| ID | Meaning |
|---|---|
| `DVA:s1-def:L103:capture` | capture parent |
| `DVA:s-1:L105:a` | manner provided for in the s 6A(3)(i) directive |
| `DVA:s-1:L107:b` | format provided for in the s 6A(3)(i) directive |

## Active model and conditions

Active predicate: `DVASection1CaptureQualifies` in `DVAActOnly/Capture.lean`. Source mapping: `DVAActOnly/CaptureSourceUnits.lean`. Consumer composition: `DVAActOnly/CaptureConsumers.lean`. Existing source record: `source/stage1-section1-capture-source-units-2027-01-02.md`.

The definition requires both directive-provided manner AND format. The integrated-electronic-repository and directive qualifier remains shared across the definition; it is not a third child or a third alternative. The opaque directive content is not imported. The model does not infer that s 6A commenced.

The 17 named consumer kinds cover ss 4, 4A, 5 and 6. Each consumer binds the captured document identity to the capture facts and the capturing clerk identity to DVA-defined clerk evidence. The “other information as may be prescribed” phrases remain opaque.

## Proof/test evidence

- `dva_s1_capture_source_unit_inventory_has_three_entries` proves parent plus two child inventory.
- `dva_s1_capture_parent_has_two_conjunctive_children` preserves the two-child structure.
- `dva_s1_capture_definition_requires_both_source_children` projects both manner and format requirements.
- `dva_s1_capture_has_seventeen_named_DVA_consumer_kinds` inventories the named operative consumers.
- `dva_s1_capture_consumer_binds_same_clerk`, `dva_s1_capture_consumer_requires_DVA_defined_clerk`, `dva_s1_capture_consumer_binds_same_document` and `dva_s1_capture_consumer_requires_defined_capture` project identity/qualification links.
- Positive fixtures cover s 4 application, s 4A monitoring notice, s 5 interim order and s 6 final order. Negative fixtures reject document mismatch, clerk mismatch, unqualified clerk and repository mismatch.

## Acceptance gates

- [x] Three canonical source units identified.
- [x] Manner AND format conjunction preserved.
- [x] Shared repository/directive qualifier retained.
- [x] Seventeen named consumer kinds and clerk/document identity joins inventoried.
- [x] Positive and negative consumer regressions inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53307538778.
- [x] Documentation-synchronised exact-head full CI — CI 53307538778.

**Accounting:** U-328's three nodes are not counted in the accepted semantic or whole-Act evidence numerators until exact-head full CI passes. Section 6A commencement and external directive content remain unresolved/opaque.
