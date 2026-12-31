# Section 7(4A)(a) — hearing evidence identity continuity

**Date:** 31 December 2026  
**Status:** Accepted; exact-head full CI passed.  
**Source:** Act 116 of 1998, s 7(4A)(a), `source/domestic-violence-act-116-of-1998.md`, within the s 7(4A) text at lines 1530–1540.

## Defect

The appearance-order predicate required evidence adduced at a section 6 hearing and the court's satisfaction that the respondent was probably a person contemplated by the opaque external statutory reference. It did not bind that evidence to the same section 6 hearing, protection order and respondent recorded in the appearance-order facts.

## Correction

Added three identity fields:
- `evidenceHearingIdentity`, required to equal `section6HearingIdentity`;
- `evidenceProtectionOrderIdentity`, required to equal `protectionOrderIdentity`;
- `evidenceSubjectRespondentIdentity`, required to equal `respondentIdentity`.

The core projection theorem `act_only_core_s7_4a_a_evidence_binds_same_hearing_order_and_respondent` exposes all three equalities. Negative regressions separately reject a mismatched respondent, hearing and protection order. Existing evidence, probability, court qualification, specified destination court/jurisdiction, place/date/time and enquiry-purpose requirements remain.

## Verification

Exact-head full CI [52955273333](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52955273333) passed at code head `c9d06582f0ae6d0449ecff15b3cd24b5e3364c71`, including full Lean build and executable model inventory. This run includes the three identity mismatch regressions and the corrected jurisdiction projection.

