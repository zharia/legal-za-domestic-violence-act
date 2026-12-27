# DVA section 1 controlling behaviour — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "controlling behaviour" in section 1(1), inserted by Act 14 of 2021, section 2. Exact Gazette wording and current transcription comparison are in `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`.

## Statutory structure

The opening gateway is behaviour towards the complainant having the effect of making the complainant:
- dependent on the respondent; OR
- subservient to the respondent.

The definition then says the behaviour "includes" four illustrations:
(a) isolating the complainant from sources of support;
(b) exploiting the complainant's resources or capacities for personal gain;
(c) depriving the complainant of means needed for independence, resistance or escape; or
(d) regulating the complainant's everyday behaviour.

The illustrations are non-exhaustive. They are not four cumulative elements and are not a closed list of qualifying conduct.

## Formalisation

Added `DVAActOnly/ControllingBehaviour.lean`. The qualification predicate requires the actor/respondent identity link, behaviour towards the complainant and at least one of the two statutory effects (dependence or subservience). The four express illustrations are recorded separately and do not gate qualification. A positive regression deliberately qualifies on the opening gateway with no listed illustration, preventing an accidental closed-list interpretation.

No pattern, repetition or course-of-conduct condition is added. No external statute or legal test is imported.

## Regressions

Positive/negative tests cover both effects, all four express illustrations, the non-exhaustive nature of the list, absence of the opening effect, behaviour not directed towards the complainant, and actor/respondent mismatch.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports two effects and four illustrations. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports two effects and four express illustrations. Exact-head full CI [52171731823](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52171731823) passed at code head `5362803dfae82d870141da6d109506b7be3b3fe5`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
