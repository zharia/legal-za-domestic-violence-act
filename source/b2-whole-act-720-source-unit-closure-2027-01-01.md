# Whole-Act source-unit mapping and reverse-traceability closure — 720/720

**Date:** 1 January 2027  
**Source-path ledger:** `source/b1-source-unit-locator-ledger-2026-12-23.md`  
**Nested-unit register:** `source/b1-nested-source-unit-register-2026-12-23.md`  
**AR crosswalk:** `source/b2-actrule-93-row-crosswalk-2026-12-23.md`

## Denominator reconciliation

| Partition | Source-unit count | Mapping record |
|---|---:|---|
| AR-001–AR-093 source-unit occurrences | 515 occurrences | Batches 1–10 |
| Deduplicated AR source-unit IDs | 507 unique nested IDs | Batches 1–10; eight shared edges removed |
| Section 1 source hierarchy | 185 unique nested IDs | `source/b2-section1-185-unit-definition-model-matrix-2027-01-01.md` |
| Preamble component heading | 1 nested ID | `source/b2-preamble-arrangement-source-review-2027-01-01.md` |
| **Nested-source register** | **693 unique IDs** | 507 + 185 + 1 = 693 |
| Separate Preamble/Schedule register | 27 source units | 18 front-matter/Arrangement + 9 Schedule units |
| **Whole-Act locator ledger** | **720 source paths** | 693 + 27 = 720 |

The eight duplicate AR edges are seven s 4A(7)–(8) units shared by Batches 2 and 3, and s 17(2) shared by Batches 3 and 8. These are source-to-rule graph relationships, not additional source units.

The locator ledger's 19 front-matter rows are the 18 separate front-matter/Arrangement units plus the Preamble component heading in the nested register. Its 14 Schedule rows are five Schedule nodes in the nested register plus nine supplemental Schedule units in the separate Preamble/Schedule register.

## Coverage records

- AR-001–AR-093: all ten batches accepted; 515 batch-matrix occurrences deduplicate to 507 unique nested IDs. The 93-rule crosswalk contains the per-batch source/model/test and reverse-module maps.
- Section 1: 185/185 units mapped to base `DVAActOnly.Definitions` and term-specific active modules; 52 definition parents also map to the accepted A5 52-term consumer audit.
- Preamble/Arrangement: 18/18 separate-register units plus the nested Preamble component mapped to exact text constants, typed Preamble items and a 34-entry Arrangement inventory.
- Schedule: nine supplemental units accepted in Batch 10; five nested Schedule nodes included in the AR Batch 10 matrix.
- Structural headings: s 5C and s 7 component nodes explicitly mapped to their active modules and classified as non-operative structural parents.

## Active-core and verification evidence

Every module named in the source-unit matrices is imported by the active DVA-only core. Exact-head full CI passed at `a79438f5390b178c304173cd2b6d64b9cc40b0cc` ([workflow https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112135956]), including the DVA-only import boundary, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory.

## Disposition

**Status: ACCEPTED.** 720/720 source paths have a source-unit-to-model/disposition mapping and reverse traceability.** The 693 nested-unit denominator and 27 Preamble/Schedule denominator reconcile exactly.

This closure does **not** claim that every cross-section logical relationship is free of semantic vacuity, that every reachable declaration/field is consumed, that all source-version/commencement intervals are resolved, or that external legal review is complete. The 720/720 unit-level evidence acceptance and source-path mapping are closed bounded deliverables. Separate remaining gates are:
- U-157 / Batch 16E semantic-vacuity, unused-fact, declaration/field-consumption and reverse-use audit across the reachable active core;
- Batch 16D–16F global cross-section conditionality, semantic-vacuity and correction assurance; Batch 16A–16C actor, order and event-chronology reviews are accepted; Batch 16A actor/protected-person continuity is accepted;
- A5 U-078/U-083 qualified interpretation holds (50/52 per-occurrence dispositions accepted); the 72/72 prescribed-use sites are operationally joined;
- U-056/U-076/U-096/U-177/U-299 issue-specific interpretation holds;
- A3 commencement/effective-interval holds, including s 6A, where the permitted enacted texts do not supply a date;
- independent qualified South African legal review.
