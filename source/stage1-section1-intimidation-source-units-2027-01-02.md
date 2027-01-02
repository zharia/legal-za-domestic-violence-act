# Section 1 “intimidation” — parent, four paragraphs and eight concrete routes

**Issue:** U-266  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L426:intimidation`  
**Child source units:** `DVA:s-1:L428:a`, `DVA:s-1:L430:b`, `DVA:s-1:L433:c`, `DVA:s-1:L435:d`  
**Implementation:** `DVAActOnly/IntimidationSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Concrete route kinds |
|---|---|
| (a) | physical violence; property damage |
| (b) | threat of physical violence; threat of property damage |
| (c) | deprivation of liberty; threat of deprivation of liberty |
| (d) | electronic threat of physical violence inducing fear; electronic threat of property damage inducing fear |

The four paragraph units map to eight route kinds. The common concluding intent to compel the complainant to do or abstain from a lawful act remains a shared condition across all eight routes.

## Formalisation and evidence

Added four paragraph source units, canonical IDs, paragraph projection, eight typed route kinds, paragraph-to-route grouping, exact-image theorem, and active-core/Main inventory. The two electronic threat modes (conveying a threat; causing the complainant to receive a threat) and the two compelled-choice categories remain internal typed inventories, not extra statutory paragraph source units.

No constituent predicate was changed. Electronic routes still require typed electronic communication evidence and complainant fear; the receive-threat mode retains its receipt condition. Lawful-right and compulsion-intent conditions remain common as already formalised.

## Acceptance

- [x] Parent and four paragraph source units identified.
- [x] Four paragraphs map to eight concrete route kinds.
- [x] Shared compulsion-intent condition preserved.
- [x] Electronic threat modes and compelled-choice types remain separate internal inventories.
- [x] Exact-image theorem, active-core projection and executable inventory.
- [x] Exact-head full CI [53273267456](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273267456) passed at implementation head `2231baa23add2719d6976bb2dc330e22e4727dbd`, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53273355915](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273355915) passed. U-266 accepted.
