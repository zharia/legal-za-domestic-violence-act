# Batch 16F / A5 — Section 1 domestic-violence form inventory exhaustiveness

**Date:** 2 January 2027  
**Module:** `DVAActOnly/DomesticViolenceForms.lean`  
**Definition composition:** `DVAActOnly/DomesticViolenceUmbrella.lean`

## Finding

The repository already declared the 16 statutory form constructors, listed 16 inventory entries and proved the list length. A length theorem alone does not prove that the inventory is duplicate-free or that every constructor appears: a 16-element list could omit one constructor and repeat another.

## Correction

Added two proofs:
- `dva_s1_domestic_violence_forms_are_nodup` proves the statutory form inventory has no duplicate constructors.
- `dva_s1_every_domestic_violence_form_is_in_inventory` proves every constructor of `DVASection1DomesticViolenceForm` occurs in the inventory.

Together with the existing 16-element length theorem, these establish a bijective inventory of the declared finite form type and the list. The umbrella remains a typed 16-constructor evidence sum; each branch continues to dispatch to its constituent qualification predicate and the complainant identity projection.

## Limits

This proof establishes internal enumeration completeness only. It does not prove that the constructor type itself is an exhaustive or legally correct transcription of the current s 1 definition, that each constituent predicate fully captures its legal form, or that every statutory consumer is linked. Those remain source-first A5/U-157 and independent legal-review obligations.

## Verification

Implementation commit: `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5`. Exact-head full CI passed at implementation head `d16df4827da428a7dbefd2bdd2fe81fa9c2492d5` ([workflow 53223416421](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223416421)). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory all passed. **U-237 is accepted** for this bounded internal inventory-exhaustiveness proof.

## Remaining scope

Global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.


## U-358 — A5 “domestic violence” 74-occurrence disposition — 2 January 2027

U-358 classifies all 74 literal hits: 6 transcription header/title metadata, 7 Preamble, 4 Arrangement headings, 14 s 1 definition/cross-definition hits, 32 operative concept uses, 6 s 19A/s 22 Act-title references and 5 Laws Amended title references. The 32 operative concept uses map to DVA-only consumer families across ss 2, 2A, 2B, 3, 3A, 4A, 5, 5B, 5C, 6, 6A, 7, 18 and 18B.

The 16-form inventory's internal length/no-duplicate/exhaustive-membership proofs are not treated as proof that the declared type is a legally exhaustive or correct transcription. U-157 substantive source-first correctness and reverse traceability, the residual conduct interpretation and independent legal review remain open. U-358 closes only the bounded 74-occurrence A5 term disposition.
