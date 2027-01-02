# Section 1 semantic tranche U-327 — weapon parent and two alternatives

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307508754](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307508754) passed at `05b053f7866c31b2289acd78f52d0e26a039dbf8`, including executable model inventory.
**Scope:** Three source units: unnumbered parent and two alternative paragraphs.

## Canonical source units

| ID | Meaning |
|---|---|
| `DVA:s1-def:L580:weapon` | weapon parent |
| `DVA:s-1:L582:a` | six externally classified Firearms Control Act section 1 classes |
| `DVA:s-1:L585:b` | any other object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault |

## Active model and qualification

Active predicate: `DVASection1WeaponQualifies` in `DVAActOnly/Weapon.lean`. Source mapping: `DVAActOnly/WeaponSourceUnits.lean`. Existing source record: `source/stage1-section1-weapon-source-units-2027-01-02.md`.

Paragraph (a) contains six opaque external classification routes: airgun, ammunition, imitation firearm, muzzle-loading firearm, firearm and handgun. The model does not import or reconstruct the Firearms Control Act classification. Paragraph (b) is a residual-object route and cannot re-include paragraph-(a) objects. It requires grievous-bodily-harm likelihood OR dangerous-wound likelihood if used to commit an assault. These two thresholds remain alternatives, not cumulative requirements.

## Proof/test and consumer evidence

- `dva_s1_weapon_has_seven_class_routes` and `dva_s1_weapon_has_six_external_class_routes` establish the class inventory.
- `dva_s1_weapon_external_class_routes_require_opaque_FCA_qualification` projects the external qualification requirement for paragraph (a).
- `dva_s1_weapon_residual_object_requires_DVA_likelihood` projects the DVA paragraph-(b) threshold.
- Positive regressions exercise all six external classes and each residual-object threshold alternative.
- Negative regressions reject a residual object meeting neither threshold and an external class without its opaque FCA qualification.
- The A5 consumer record traces weapon identity through s 7(2) surrender, s 9 seizure/custody/marking, s 18 aggravation and s 9(3)(b)(i) Minister value reference. The same weapon identity is preserved where the Act requires it; no unsupported threat-item identity is invented.

## Acceptance gates

- [x] Parent and two paragraph source units identified.
- [x] Six opaque external classes and one residual-object class retained.
- [x] Paragraph-(b) grievous-bodily-harm OR dangerous-wound threshold retained.
- [x] Positive and negative qualification fixtures inventoried.
- [x] Existing identity-sensitive s 7/s 9/s 18 consumer evidence reconciled.
- [x] Exact-head full CI including executable model inventory — CI 53307508754.
- [x] Documentation-synchronised exact-head full CI — CI 53307508754.

**Accounting:** U-327's three nodes are not counted in the accepted 184-node semantic or 720-unit evidence numerator until exact-head full CI passes. External Firearms Control Act classification remains opaque; independent legal review and source/effective-interval gates remain separate.
