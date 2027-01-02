# Section 1 “weapon” — parent and two alternative paragraph source units

**Issue:** U-271  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L580:weapon`  
**Child source units:** `DVA:s-1:L582:a`, `DVA:s-1:L585:b`  
**Implementation:** `DVAActOnly/WeaponSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing weapon classes |
|---|---|
| (a) | airgun; ammunition; imitation firearm; muzzle-loading firearm; firearm; handgun |
| (b) | any other object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault, excluding paragraph (a) objects |

The six paragraph-(a) classes remain opaque external classifications under the Firearms Control Act. Paragraph (b) is one residual class and cannot re-include paragraph-(a) objects.

## Formalisation and evidence

Added two source-unit constructors, canonical IDs, a two-entry inventory theorem, mapping to the seven existing weapon classes, exact-image theorem, active-core projection and executable Main inventory.

No weapon qualification predicate or external classification was changed. The residual-object route retains the DVA's disjunctive grievous-bodily-harm/dangerous-wound threshold and the express paragraph-(a) exclusion.

## Acceptance

- [x] Parent and two alternative paragraph units identified.
- [x] Paragraph (a) maps to six external classes.
- [x] Paragraph (b) maps to one residual-object class excluding paragraph (a).
- [x] Exact-image theorem, active-core projection and executable inventory.
- [x] Exact-head full CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. U-271 accepted.
