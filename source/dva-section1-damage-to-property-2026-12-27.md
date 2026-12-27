# DVA section 1 damage to property — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA section 1 definition of "damage to property", as substituted by Act 14 of 2021, section 2, GG 45824, printed page 6. The exact original/replacement wording and current-text check are in `source/section-1-damage-to-property-economic-abuse-exact-collation.md`.

## Enacted structure

The definition has two alternatives:

- (a) the wilful damaging or destruction of property; or
- (b) threats to damage or destroy property;

with the shared property nexus: the property must belong to, be in the possession or under the control of the complainant, or be property in which the complainant has a vested interest.

The amendment expands the property nexus beyond ownership/vested interest to include possession and control. The four nexus routes are alternatives, not cumulative conditions.

## Formalisation

Added `DVAActOnly/DamageToProperty.lean`. It separates:
- actual wilful damage/destruction, which requires the wilfulness-bearing event proposition;
- a threat to damage or destroy property, which does not inherit the actual-damage wilfulness condition;
- the four alternative complainant property nexuses: belonging, possession, control or vested interest.

Property evidence is bound to the same complainant and same property identity as the damage/threat facts. The actor is bound to the respondent identity.

## Regressions

Positive and negative tests cover both mechanisms, all four property nexus categories, missing actual damage, missing threat, mismatched complainant, and actor/respondent mismatch.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports two mechanisms and four property nexuses. Exact-head full CI is pending. No acceptance claim is made until the full DVA-only build and executable inventory pass.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports two mechanisms and four property nexus classes. Exact-head full CI [52170531182](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170531182) passed at code head `95055fb067709c68f3a18279eeb9d27c0682d269`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
