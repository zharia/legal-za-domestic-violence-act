# U-381 — minister-consumer unused field and identity-bound qualification

**Date:** 2 January 2027  
**Workstream:** Batch 16E — unused-field / identity-consumer audit  
**Status:** ACCEPTED — exact-head full CI [53355087351](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53355087351) passed at `6e71a7b9f781c0619141b35783a9b07a4edde888`.  
**Review denominator:** 2/2 low-frequency minister-consumer fields reviewed.

## Finding A — s 9(3)(b)(i) Gazette determination reference

`DVASection9MinisterWeaponValueReferenceFacts.determinationReference` appeared only in its declaration and fixture assignment. No predicate, theorem, lifecycle join or active-core projection consumed it. The model already represents the Minister, the Gazette-publication fact, the seized weapon identity and the court's opinion that the weapon value is below the determined amount.

**Correction:** removed the unused `determinationReference` field and its fixture assignment. The amount and Gazette determination contents remain opaque; no threshold value or external Gazette content is imported. The court-opinion proposition remains the opaque DVA-side fact and is not weakened.

## Finding B — s 18(2) National Director qualification identity

`DVASection18MinisterConsultationFacts.nationalDirectorIdentity` was declared but not consumed by the consultation predicate. The external qualification was a free-standing `Prop`, so the record did not logically bind that qualification to the identified National Director.

**Correction:**
- Changed `nationalDirectorQualificationUnderReferencedAct` to an identity-indexed predicate `Nat → Prop`.
- The compliance predicate now requires that predicate at `nationalDirectorIdentity`.
- Added `dva_s18_2_consultation_binds_qualification_to_national_director`.
- Added a negative regression where the identified National Director fails the opaque qualification predicate.

The referenced Act remains opaque. No external qualification criteria or NPA Act provisions are imported.

## Disposition

- **2/2** low-frequency minister-consumer fields reviewed.
- One unused metadata field removed.
- One previously unbound external qualification is now identity-bound.
- The s 9 court opinion, Minister/Gazette facts, weapon identity and s 18 consultation sequence remain intact.
- No statutory threshold, qualification content or external-law rule is invented.

**Verification condition:** exact-head full DVA-only CI, including the complete Lean build and executable model inventory, must pass after these changes. The global 201-module audit and U-157 consumer-edge denominator remain open.
