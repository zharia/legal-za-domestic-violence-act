# Batch 16E — exact DVA structural inventory projections

**Date:** 1 January 2027  
**Code head:** `0da6004653f228ac86aeaac6b679613b67c6095e`  
**Verification:** full CI 53151424340.

## Finding

The DVA-only structural inventory modules contained three useful static datasets whose proof surface was weaker than the data itself:

- the Arrangement stored 34 section-number/heading pairs, but the tests checked total count, uniqueness, the Schedule-last condition and the number of numbered sections rather than the complete ordered text;
- the subsection coverage table stored 35 component/subsection-label entries, but only asserted that its length equalled the 35-component list;
- the Schedule stored the four rows' Act number, year, short title and target provision, while tests asserted row count and target count rather than the exact metadata projection and order.

The tests could therefore miss content substitution, omission accompanied by duplication, or a changed heading/target while preserving counts.

## Corrections

1. `DVAActOnly.Arrangement.dva_act_arrangement_exact_order_and_headings` proves exact equality of all 34 ordered section-number/heading pairs.
2. `DVAActOnly.Coverage.subsection_coverage_exactly_matches_components_and_labels` proves exact equality of all 35 ordered Act-component/subsection-label pairs.
3. `DVAActOnly.Schedule.dva_schedule_entry_metadata_is_exact_and_ordered` proves the exact Act number/year/short-title/target-provision tuple for all four Schedule entries.
4. `DVAActOnly.Schedule.dva_schedule_provision_targets_are_exact_and_ordered` proves the exact ordered five provision-level targets.

The local `maxRecDepth` setting is raised only around the exact equality proofs so Lean can reduce the static list comparisons. No global toolchain or proof-hole setting is weakened.

## Verification and disposition

Exact-head full CI passed at `0da6004653f228ac86aeaac6b679613b67c6095e` ([53151424340](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53151424340)), including the DVA-only import boundary, whitespace validation, proof-hole scan, full Lean build and executable model inventory.

**U-180: CLOSED** for the three identified source-inventory exactness gaps. Batch 16E and Batch 16 remain active for the wider whole-core unused-fact, vacuity, duplicate/unreachable declaration and semantic-assurance review. These exact projections validate repository metadata; they are not an independent confirmation of the underlying legislation's legal interpretation.