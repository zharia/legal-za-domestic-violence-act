# Program Increment — Batch 15: Section 1 185-unit model/reverse-traceability closure

**Status:** Accepted — exact-head full CI passed (1 January 2027)  
**Date:** 1 January 2027  
**Source/model matrix:** `source/b2-section1-185-unit-definition-model-matrix-2027-01-01.md`

## Objective

Close the section 1 source-hierarchy gap between the 52-term A5 definition-consumer audit and the full 185-row section 1 nested-source slice.

## Work completed

- [x] 185/185 unique section 1 source IDs enumerated.
- [x] Each structural, definition-parent, child and s 1(2)(a)–(c) unit mapped to base `DVAActOnly.Definitions` plus its term-specific module(s).
- [x] All 52 definition parents mapped to the A5 consumer audit.
- [x] Reverse module-to-source map generated.
- [x] Every mapped module exists and is imported by the active DVA-only core.
- [x] `DVAActOnly.Definitions` made an explicit active-core import.

## Acceptance checklist

- [x] Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)).
- [x] 185 unique source IDs, including all definition parents and child paths, mapped; no duplicate IDs in the matrix. The matrix retains parent/child distinctions and s 1(2)(a)–(c) as separate routes.
- [x] Existing source/version holds are carried forward explicitly; no proclamation or effective date is inferred. A1 currency/effective-interval review remains a separate global gate.
- [x] Section 1's 185 units are mapped; 52 definition parents cross-reference A5. Global 720/693/27 ledger reconciliation is separately documented; whole-Act semantic/vacuity review remains open.


**Final disposition (1 January 2027): ACCEPTED.** The 185-row section 1 slice contains 185 unique source IDs; the 52 A5 term parents are a subset, not the denominator. All 88 referenced DVA-only modules exist and are imported by the active core. Exact-head full CI passed at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)). U-083 remains an interpretive hold; no weighting rule is invented. This closes section 1 source-to-model/reverse traceability, not A1 source-version acceptance or independent legal review.


## Acceptance record — 1 January 2027

All 185 section 1 source units are mapped to base `DVAActOnly.Definitions` plus term-specific active modules. The 52 definition parents map to the accepted A5 consumer matrix. All mapped modules are imported directly by the active core. Exact-head full CI passed at `a79438f5390b178c304173cd2b6d64b9cc40b0cc` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112135956)).