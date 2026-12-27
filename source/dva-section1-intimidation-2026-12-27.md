# DVA section 1 intimidation — 27 December 2026

## Statutory structure

DVAActOnly/Intimidation.lean models the four statutory paragraphs of the DVA's intimidation definition as eight concrete routes:

1. physical violence;
2. damage to property;
3. threat of physical violence;
4. threat of property damage;
5. deprivation of liberty;
6. threat of deprivation of liberty;
7. electronic threat of physical violence that induces fear in the complainant; and
8. electronic threat of property damage that induces fear in the complainant.

For the physical-violence, property-damage and threat routes, the target may be the complainant or another person, as the DVA text provides. The property owner may likewise be the complainant or another person. The electronic routes retain the additional requirements that the threat is conveyed electronically and induces fear in the complainant.

## Common intent requirement

Every route requires intent to compel the complainant to do or refrain from doing an act that the complainant has a lawful right to do or refrain from doing. This is a cumulative condition across all four statutory paragraphs, not an optional route-specific qualifier.

## Formalisation and regressions

The route enum maps each of the eight concrete mechanisms to one of the four statutory paragraphs. Positive/negative fixtures cover all routes, the common compulsion intent, and the electronic communication/fear conditions. Examples deliberately use targets/property owners other than the complainant to preserve the DVA's express "complainant or any other person" scope.

No external criminal-law or policy definition is imported.

## Verification

The Intimidation module built successfully in exact-head workflow [52166410166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52166410166). The core import and executable inventory are in runs 52166437026 and 52166450017; do not claim integrated acceptance until those complete.
