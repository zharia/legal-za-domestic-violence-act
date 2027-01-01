# Batch 16E — Section 9(4)(b)(i) unused firearm-authorisation outcome field

**Date:** 1 January 2027  
**Provision:** DVA s 9(4)(b)(i)  
**Module:** `DVAActOnly/Section9WeaponSeizure.lean`

## Finding

`DVASection9StationCommanderDecisionFacts` carried both the operative proposition `firearmAuthorisationStatusDetermined` and a typed `firearmAuthorisationStatus` outcome. The status enum and value were not consumed by the compliance predicate, extraction theorems, active-core projections or any downstream s 9(4)(b)(ii)–(iii) relation. The fixture's `.none` value therefore had no semantic effect.

## Source disposition

Section 9(4)(b)(i) requires the relevant station commander to determine whether the respondent holds a licence, permit, competency certificate or other authorisation under the Firearms Control Act. The DVA text does not prescribe a record schema or require the particular authorisation outcome to be carried as a separate DVA data field. The model's operative proposition that the determination is made remains required when the s 9(4)(a) final-order notification trigger applies. The external Firearms Control Act criteria and substantive determination remain opaque.

## Correction

- Removed the unconsumed `DVASection9FirearmAuthorisationStatus` enum and `firearmAuthorisationStatus` field.
- Preserved `firearmAuthorisationStatusDetermined` as the operative s 9(4)(b)(i) requirement.
- Preserved the conditional receipt, relevant-station-commander, s 102 fitness determination and National Commissioner notification requirements.
- No external Firearms Control Act criteria or additional record-keeping duty was introduced.

## Verification

Implementation commit: `381731ef26ca32a16b703655a33ec7f28073bd95`. Exact-head full CI passed at the same head ([workflow 53209573543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53209573543)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-221 is accepted** for this bounded unused-fact correction.

## Remaining scope

This is a bounded unused-fact correction. It does not close global Batch 16A–16F, U-157, legal interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
