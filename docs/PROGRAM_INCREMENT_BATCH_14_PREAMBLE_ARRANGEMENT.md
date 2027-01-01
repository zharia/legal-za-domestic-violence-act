# Program Increment — Batch 14: Preamble and Arrangement (18 units)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Source review:** `source/b2-preamble-arrangement-source-review-2027-01-01.md`

## Objective

Complete the 18 non-Schedule units in the Preamble/Schedule source register with exact source text, explicit non-operative/legal-effect classification, active DVA-only source anchors, reverse traceability and exact-head CI.

## Scope

- Long title: 1 unit.
- Preamble: 15 units (6 recognitions, 2 constitutional regards, 4 international regards, 3 purposes).
- Enacting formula: 1 unit.
- Arrangement of Sections: 1 unit, whose typed child inventory has 34 entries (33 numbered sections plus Schedule).
- The nine Schedule parent/operative units are already accepted in Batch 10.

## Implementation completed

- `DVAActOnly.Preamble` now contains exact long-title and enacting-formula constants with equality theorems; the Preamble has a total 15-item count theorem.
- New `DVAActOnly.Arrangement` contains all 34 entries in enacted order and proves count, uniqueness and Schedule-last.
- `DomesticViolenceActCore.lean` imports both modules.
- The Arrangement is explicitly classified as a navigation index, not an operative rule.

## Acceptance checklist

- [x] 18/18 source units mapped.
- [x] 15 typed Preamble items and exact text constants recorded.
- [x] 34 Arrangement entries typed, ordered, unique and counted.
- [x] Reverse module-to-source mapping complete.
- [x] Both modules imported by the active core.
- [x] Exact-head full CI passed DVA-only boundary, proof-hole scan, full Lean build and executable model inventory at `085000b6a33b2141c6a8e10bb1ba8db727d0f794` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53111730949)).
- [x] Update global 720-row/693-unit source and reverse-traceability status after CI; 18 front-matter units are mapped and the 27-row Preamble/Schedule register is reconciled with Batch 10.
