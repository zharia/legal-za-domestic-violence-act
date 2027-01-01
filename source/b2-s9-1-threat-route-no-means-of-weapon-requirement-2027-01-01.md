# Batch 16D/16E — Section 9(1)(a) threat route does not require use of seized weapon

**Date:** 1 January 2027  
**Provision:** DVA s 9(1)(a)  
**Module:** `DVAActOnly/Section9WeaponSeizure.lean`

## Finding

`DVASection9ThreatGroundFacts` contained `threatMadeByMeansOfThisWeapon`, but the field was not consumed by `DVASection9WeaponSeizureGroundQualifies` or any downstream predicate. Every fixture set it to `False`. The field duplicated a distinction already expressed in the enacted text's words “whether or not by means of such weapon”, without participating in the model.

## Source disposition

The s 9(1)(a) threat limb requires that the respondent threatened or expressed an intention to kill or injure one of the listed targets. The source expressly makes the means by which the threat was made immaterial. The identity of the weapon subject to seizure remains separately required through the weapon evidence and possession/control facts; it is not a requirement that the threat itself was made using that weapon.

## Correction

- Removed the unconsumed `threatMadeByMeansOfThisWeapon` field and its fixture assignments.
- Added `dva_s9_1_threat_route_does_not_require_use_of_seized_weapon`, a named positive regression for the s 9(1)(a) threat route.
- Preserved the statutory target alternatives, threat/intention condition, weapon qualification and possession/control requirements.
- No additional evidentiary or statutory condition was introduced.

## Verification

Implementation commit: `9354688e6df6d61f08c20c92b8dc78854a0a24c3`. Exact-head full CI passed at the same head ([workflow 53209375875](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53209375875)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-220 is accepted** for this bounded unused-fact correction.

## Remaining scope

This is a bounded s 9(1)(a) model-integrity correction. It does not close global Batch 16A–16F, U-157, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
