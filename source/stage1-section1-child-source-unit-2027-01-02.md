# Section 1 “child” — single unnumbered definition source unit

**Issue:** U-272  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L115:child`  
**Implementation:** `DVAActOnly/ChildSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Definition and formalisation

The DVA definition is one unnumbered source unit: “a person under the age of 18 years”. It maps directly to `DVASection1Child ageInYears := ageInYears < 18`. No labelled child units or external child-law categories are added.

Added a one-entry source-unit inventory, canonical ID, exact iff theorem, explicit age-17 positive and age-18 negative theorems, active-core projection and executable Main inventory. The wider protected-person and child-in-care consumer links are unchanged; this increment records the source hierarchy and exact boundary only.

## Acceptance

- [x] Single unnumbered source unit identified.
- [x] Strict under-18 predicate linked.
- [x] Age 17 accepted and age 18 rejected.
- [x] Active-core projection and executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
