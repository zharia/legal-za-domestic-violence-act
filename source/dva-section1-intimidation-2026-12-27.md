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


## Refinement: electronic threat modes and lawful compelled choices — 27 December 2026

The electronic-threat routes now distinguish both alternatives in paragraph (d): conveying a threat, and causing a complainant to receive a threat. Both remain subject to the two cumulative paragraph (d) requirements: transmission through electronic communication and induced fear in the complainant. The two modes are separately inventoried.

The common final clause now records the two lawful compelled-choice alternatives: compelling the complainant to abstain from something they have a lawful right to do, or compelling them to do something they have a lawful right to abstain from doing. Every facts record carries one of these alternatives, in addition to the common intent proposition. The core and executable inventories expose both choices.

The first integration attempts exposed proof issues caused by dependent pattern matching in the electronic-route theorem and by using decide on Prop-valued route facts. These have been corrected by route-specific theorems and explicit simplification. An intermittent CI dependency download returned HTTP 503 in one run; that was infrastructure failure, not a Lean proof failure. Exact-head CI for the current refinement is queued.
