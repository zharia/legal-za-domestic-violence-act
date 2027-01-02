# U-372 — proof-shortcut scanner multiline gap and correction

**Date:** 2 January 2027  
**Scope:** CI proof-hygiene gate and active DVA-only Lean proof scripts  
**Affected modules:** `DVAActOnly/Section18BDirectives.lean`, `DVAActOnly/Section18BPublicEducationComplaintSubjects.lean`, `DVAActOnly/Section5BProviderRegisterAndCosts.lean`

## Finding

The proof-hole workflow used a line-oriented grep expression that recognised `by trivial` and `by assumption` only when the tactic immediately followed `by` on the same line. It did not recognise a tactic command on its own subsequent line (including after an `intro` or `change`), nor all semicolon-sequenced forms. This was a CI enforcement defect: repository guidance already prohibited these proof shortcuts.

A source audit identified 26 `trivial` tactic invocations in the three active DVA-only modules: 3 in `Section18BDirectives.lean`, 1 in `Section18BPublicEducationComplaintSubjects.lean`, and 22 in `Section5BProviderRegisterAndCosts.lean`.

## Repair

Every identified use was replaced with an explicit proof term:
- `True` goals use `True.intro`.
- `¬ False` goals explicitly introduce the impossible hypothesis and eliminate it.
- Function goals are introduced before constructing the `True` result.
- No predicate, field, source mapping, legal condition, fixture value or regression assertion was weakened or changed.

The CI scan was strengthened to detect shortcut tactics at the beginning of tactic lines and after semicolon/branch separators, while retaining same-line detection.

## Verification

Implementation commit: `d9df91cb69210f5ffc414fe16f8aef5e58716d1a`.  
Exact-head full CI: [53345609531](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53345609531) — SUCCESS.

Passed gates: DVA-only import boundary; pinned Lean toolchain; whitespace; proof-shortcut rejection; Lake workspace resolution; full formalisation build; executable model inventory.

## Disposition

**U-372 ACCEPTED** for the identified scanner defect and all 26 proof-script replacements. This is a focused Batch 16E proof-hygiene sub-gate only. Whole-core semantic-vacuity and unused-fact acceptance remains open; Batch 16A–16F remains 0/6 globally accepted. Project remains **IN PROGRESS — NOT COMPLETE**.
