# B1 source hierarchy — section 1 “weapon” definition

**Review date:** 25 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**DVA anchor:** s 1(1), definition of “weapon”  
**Amendment:** Act 14 of 2021 s 2, GG 45824, printed p. 18; effective 14 April 2023 under Proclamation R.117 of 2023.  
**Exact-text source:** source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md

## Hierarchy

The definition is one inserted parent at current working-text line 580, with two alternative labelled child paragraphs:
- (a) six enumerated firearm-related classes — airgun, ammunition, imitation firearm, muzzle-loading firearm, firearm or handgun — each qualified by the meaning assigned in section 1 of the Firearms Control Act 2000;
- (b) a residual object class, expressly excluding anything referred to in paragraph (a), where the object is likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault.

The two paragraphs are alternatives, not cumulative conditions. Paragraph (b) is not an unrestricted “anything that can cause harm” category: it retains the exclusion of paragraph (a) objects and the statutory likelihood/severity test. There are no further labelled child paragraphs.

## Incorporated-law boundary

The Firearms Control Act section 1 classifications remain an external input for paragraph (a); this B1 entry does not formalise the Firearms Control Act or its full firearms taxonomy. Paragraph (b) is the DVA's own residual-object test. No additional category from the Dangerous Weapons Act is imported into the DVA definition.

## Disposition

**B1 validated:** one inserted parent with two alternative labelled children (a)/(b); six FCA-defined items in (a), and a separate residual-object severity test in (b). No Lean code changed.


## U-271 source-unit mapping — 2 January 2027

The weapon definition parent has two alternatives: paragraph (a) enumerates six weapon classes whose classification remains opaque under the Firearms Control Act; paragraph (b) is the residual-object route, excludes paragraph (a) objects, and requires likelihood of grievous bodily harm OR a dangerous wound if used to commit an assault.

Implementation: `DVAActOnly/WeaponSourceUnits.lean`, two-entry source inventory, exact-image theorem, active-core projection and executable Main inventory. Exact-head full CI [53274227702](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274227702) passed at implementation head `fa853103c15e99b47e4df47d4fcdb6f9236bede0`, including executable model inventory. Documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed.


## Documentation acceptance supersession — 2 January 2027

The U-271 source-unit mapping is accepted. Documentation-synchronised exact-head CI [53274415271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53274415271) passed. Any earlier “documentation CI pending” statement in this source lineage is superseded by this acceptance record.
