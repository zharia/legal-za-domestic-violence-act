# Section 7(6) — child-contact decision court and conditions

**Date:** 30 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(6)  
**Source:** current amended Act text in `source/domestic-violence-act-116-of-1998.md`.  
**Status:** accepted current-Act semantic correction.

## Statutory requirements

Section 7(6) confers the contact decision on the court, subject to its satisfaction that the decision is in the best interests of the child. It permits refusal of respondent contact or contact subject to conditions the court considers appropriate.

## Model correction

`DVASection7ChildContactPowerFacts` previously checked child age, child identity, respondent identity and the best-interests finding, but did not require the decision-maker to be a DVA-qualified court. It also carried `contactConditionsReference` without constraining the provenance of any referenced conditions.

The facts now carry `courtIdentity` and `courtFacts`; the predicate requires identity equality and `DVASection1CourtQualifies`. Where a condition reference is present, `contactConditionsSpecifiedByCourt` must hold. No conditions are forced where the court chooses not to specify any.

## Regression coverage

- Positive refusal-of-contact decision by a DVA-qualified court.
- Positive contact decision with a court-specified condition reference.
- Positive contact decision with no conditions selected.
- Negative decision by a non-DVA-qualified court.
- Negative child-identity mismatch.
- Negative age outside the DVA child definition.
- Negative failure of the best-interests finding.
- New negative: a contact condition reference is present but is not specified by the court.

The current-text boundary suite has since been expanded with separate negative regressions for failure of the best-interests finding, a non-qualifying DVA court, a respondent mismatch and an adult-age boundary. Exact-head full CI [52981098391](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52981098391) passed at code head `9d7e0c6724bfa543efb0ddab6a02f98344cd0c8f`, including the full Lean build and executable model inventory. The change does not import external child-law criteria or prescribe the content of contact conditions.

**Latest accepted code head:** `6c162eb00bd837460711105ca7a94d60fb452240`. Exact-head full CI [52687796761](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52687796761) passed all gates, including full Lean build and executable model inventory. This final regression head additionally proves that contact may be ordered without conditions, and rejects a non-DVA court. The core projection theorem exposes the DVA-qualified court, child identity/age, best-interests finding and court-specified-condition requirement.
