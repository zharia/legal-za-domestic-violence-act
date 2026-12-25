# Section 18A(4) — amendment and withdrawal in like manner

**Date:** 25 December 2026  
**Source:** DVA s 18A(4), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; exact text in `source/sections-18a-18b-exact-gazette-collation.md`.

## Formalisation

The section 18A change-lifecycle model now represents an actual amendment or withdrawal as an optional typed event. When present, its procedure must match the original directive's statutory route:

- Director-General issuance;
- Gazette publication;
- Ministerial submission to Parliament; and
- submission before the change takes effect.

The comparison is procedural. It does not require the same natural persons to remain in office across time. When no amendment or withdrawal has occurred, the model requires no change event and does not manufacture one.

## Interpretive boundary

The phrase "in like manner" is operationalised by reference to the express s 18A(1)–(2) process. The model does not add a new consultation requirement, a distinct approval power or a separate effective-date rule beyond the same pre-effect parliamentary-submission sequence. Independent legal review should confirm the scope of this construction.

## Regression coverage

- Positive: amendment follows all four original procedural steps.
- Positive: withdrawal follows all four original procedural steps.
- Negative: change takes effect without prior parliamentary submission.
- Positive: no change event where no amendment or withdrawal has occurred.
- Negative: no change event despite an asserted amendment/withdrawal.

## Verification

The change event is explicitly discriminated as an amendment or withdrawal; both branches have positive regression coverage. **Accepted:** exact-head full CI passed in [run 51749402272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51749402272) for code head `667c7574a745f8b5d450c9fb2b09c4bacc14264b`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.