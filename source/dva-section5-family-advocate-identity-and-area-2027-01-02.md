# Section 5(1A)(a) — Family Advocate identity and territorial-jurisdiction binding

**Issue:** U-250  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/Section5ChildInvestigation.lean`  
**Status:** ACCEPTED — exact-head full CI passed.

## Source and statutory boundary

Section 5(1A)(a) permits a court, where circumstances permit, to cause an investigation by a Family Advocate contemplated in the Mediation in Certain Divorce Matters Act 24 of 1987, in whose area of jurisdiction that court is. The enacted DVA wording appears at `source/domestic-violence-act-116-of-1998.md`, s 5(1A)(a), lines 919–922 of the current consolidated transcription.

The referenced Act's definition, qualification and area-of-jurisdiction rules remain opaque. U-250 does not import or interpret that Act. It models only the DVA's explicit actor and court-area joins.

## Defect

`DVASection5FamilyAdvocateInvestigationFacts` carried a `familyAdvocateIdentity`, but the referenced-Act qualification and the assertion that the court was in the advocate's area were uncorrelated propositions. The predicate could therefore be satisfied without establishing that either proposition concerned the identified advocate and the application court.

## Correction

Added two identity-bearing records:

- `DVASection5FamilyAdvocateQualificationFacts`: person identity plus the opaque referenced-Act qualification.
- `DVASection5FamilyAdvocateAreaFacts`: Family Advocate identity, court identity and the opaque proposition that the court is within that advocate's area.

The s 5(1A)(a) predicate now requires the qualification record to identify the same Family Advocate; the area record to identify the same Family Advocate and the application court; and the area proposition to hold. Existing application, circumstances, child, court, and actual court-caused-investigation conditions remain in place.

Extraction theorems expose the qualification/person identity equality, the area/person and area/court equalities, and the operative court-within-area condition. `DomesticViolenceActCore.lean` exposes all four through `act_only_core_s5_1a_a_family_advocate_requires_identity_bound_qualification_and_area`. The core-projection commit `ed91162c53477526a14586e59f8a610ff9b90b3d` passed exact-head full CI [53250348734](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250348734).

## Regression evidence

The positive fixture now binds Family Advocate identity 30 to both qualification and area evidence, and the area evidence to application court 1. Negative regressions reject:
- a qualification record for a different person;
- a false referenced-Act qualification;
- an area record for a different advocate;
- an area record for a different court; and
- a false court-within-area proposition.

Existing child, application-court and investigation conditions remain unchanged.

## Acceptance boundary

This is a bounded DVA section 5(1A)(a) identity and territorial-context correction. It does not formalise the Mediation in Certain Divorce Matters Act, determine its current version/effective interval, or resolve any legal interpretation hold. It does not close A5/U-157, whole-Act Stage 1, Batch 16A–16F, statutory/source/commencement holds or independent South African legal review.

Implementation commits: `bf92ee43` (identity-bearing records and predicate joins), `56fc08b8` (correct qualification projection), `6fa2d306` (additional negative regressions and area-condition extraction). Exact-head full CI [53249985648](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53249985648) passed at implementation head `6fa2d30698efa452c3ca4d270657bd2a0d489dcf`, including executable model inventory. Documentation-synchronised exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed at head `d0cea6d3795faa8a5c48fc9c909b0b160baa97bf`, including executable model inventory. U-250 is accepted.
