# Preamble — interpretive-context formalisation (23 December 2026)

## Source

The Preamble wording is checked against the Department of Justice consolidated English Act, updated to Government Gazette 48419 of 14 April 2023, and the original Act 116 of 1998, Government Gazette 19537 of 2 December 1998.

- Department of Justice consolidated Act: https://justice.gov.za/legislation/acts/1998-116.pdf
- Original Act, Government Gazette 19537: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf

## Formalisation boundary

The Preamble is not converted into standalone offence elements, arrest powers, application thresholds, deadlines or procedural duties. It is represented as interpretive context, preserving its textual architecture:

1. Six recognitions: domestic violence as a serious social evil; high incidence; vulnerability of victims; multiple forms; breadth of domestic relationships; and inadequacy of existing remedies.
2. Two constitutional matters: equality and freedom/security of the person.
3. Four international matters: ending violence against women and children, and the CEDAW and Convention on the Rights of the Child commitments.
4. Three statutory purposes: maximum protection; measures to ensure organs of State give full effect to the Act; and the State's commitment to elimination of domestic violence.

The Lean model preserves these groups as separate typed enumerations and verifies their inventory counts. It does not claim that a recital count is a proof of the underlying empirical proposition or that a Preamble statement independently creates a cause of action.

## Implementation

- DomesticViolence/Preamble.lean
- Imported by DomesticViolence/WholeAct.lean and exposed through the aggregate root.
- Regressions in DomesticViolence/Verification.lean.

## Status

The Preamble now has an explicit, typed interpretive-context representation. Its role is deliberately bounded: it informs interpretation of operative provisions but is not treated as a substitute for formalising those provisions. This closes the prior structural-only treatment of the Preamble, subject to exact-head CI and independent legal review. Whole-Act completion remains open.
