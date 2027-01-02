# U-373 — Lean warning cleanup in s 5B and s 9 fixtures

**Date:** 2 January 2027  
**Affected modules:** `DVAActOnly/Section5BProviderRegisterAndCosts.lean`, `DVAActOnly/Section9WeaponSeizure.lean`

## Finding

The U-372 proof-shortcut replacement exposed two unused hypothesis binders in s 5B(8) court-availability fixture functions. The build also reported a simplifier-style warning in an s 9(1) negative regression.

## Correction

- Replaced the unused `hCourt` names with anonymous binders in both s 5B(8) fixtures. The proposition remains quantified over each DVA-qualified court and its available-list predicate is unchanged.
- Replaced the s 9 regression's `simpa ... using hQualified` with `simp ... at hQualified`; the simplifier already closes the contradiction, so the redundant subsequent tactic was removed.
- No statutory condition, predicate, actor qualification, identity join, fixture value or regression assertion was weakened.

## Verification

Final exact-head commit: `a38450628ebb5b87d53c54f7f6c5254933491b82`.  
Full CI: [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) — SUCCESS.

All workflow stages passed, including the 408-target Lean build and executable model inventory. The final CI log contains zero Lean compiler warnings.

## Disposition

**U-373 ACCEPTED.** This is a proof/linter hygiene correction. Batch 16E's whole-core semantic-vacuity and unused-fact audit remains open; no global Batch 16 package is accepted by this increment.
