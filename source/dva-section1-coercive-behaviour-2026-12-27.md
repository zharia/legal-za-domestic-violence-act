# DVA section 1 coercive behaviour — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "coercive behaviour" in section 1(1), inserted by Act 14 of 2021, section 2. The exact Gazette wording and current transcription comparison are recorded in `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`, Act 14/2021 s 2, GG 45824, printed pp. 4 and 6.

The DVA defines coercive behaviour as compelling or forcing a complainant either to abstain from doing something they have a lawful right to do, OR to do something they have a lawful right to abstain from doing.

## Formalisation

Added `DVAActOnly/CoerciveBehaviour.lean`. The two alternatives are distinct mechanisms. Each requires:
- the respondent to be the actor;
- the complainant to have been compelled or forced; and
- the lawful-right proposition corresponding to the selected alternative.

The lawful-right proposition remains an opaque input. No external enactment, general legal test, case-law gloss or policy definition is imported.

The definition contains no pattern, repetition, course-of-conduct or separate effect condition. The model does not add one.

## Regressions

Positive and negative fixtures cover both alternatives, the corresponding lawful-right condition, absence of compulsion/force, and actor/respondent mismatch. The module is integrated into `DomesticViolenceActCore`; the executable inventory reports two alternatives.

## Verification

Exact-head full CI is pending. No acceptance claim is made until the full DVA-only build and executable inventory pass.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports two alternatives. Exact-head full CI [52171372965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52171372965) passed at code head `1a0e536e15a81dc56b1da4bc69e5ab7b8d894b43`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.


## Subsequent core-integration verification

The current core import and executable inventory were re-run at exact code head `766894e8e3cc51a5f287f56c7fefd9eb521f7f24`. Full CI [52174227555](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52174227555) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable inventory. A later hygiene pass removed duplicate import/inventory/output lines; its exact-head CI is pending.
