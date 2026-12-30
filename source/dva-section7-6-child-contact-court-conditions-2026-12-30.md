# Section 7(6) — child-contact decision court and conditions

**Date:** 30 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(6)  
**Source:** current amended Act text in `source/domestic-violence-act-116-of-1998.md`.  
**Status:** code increment committed; exact-head CI pending.

## Statutory requirements

Section 7(6) confers the contact decision on the court, subject to its satisfaction that the decision is in the best interests of the child. It permits refusal of respondent contact or contact subject to conditions the court considers appropriate.

## Model correction

`DVASection7ChildContactPowerFacts` previously checked child age, child identity, respondent identity and the best-interests finding, but did not require the decision-maker to be a DVA-qualified court. It also carried `contactConditionsReference` without constraining the provenance of any referenced conditions.

The facts now carry `courtIdentity` and `courtFacts`; the predicate requires identity equality and `DVASection1CourtQualifies`. Where a condition reference is present, `contactConditionsSpecifiedByCourt` must hold. No conditions are forced where the court chooses not to specify any.

## Regression coverage

- Positive refusal-of-contact decision by a DVA-qualified court.
- Positive contact decision with a court-specified condition reference.
- Negative child-identity mismatch.
- Negative age outside the DVA child definition.
- Negative failure of the best-interests finding.
- New negative: a contact condition reference is present but is not specified by the court.

The change does not import external child-law criteria or prescribe the content of contact conditions.

**Code head:** `b65768c8c7468ac654c8d4a2b184b7d84f655b70`. Exact-head full CI pending.
