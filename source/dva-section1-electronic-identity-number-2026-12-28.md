# DVA section 1(1) "electronic communications identity number" — Act-only formalisation — 28 December 2026

## Enacted wording

Inserted by Act 14 of 2021, section 2. The exact Gazette wording/current transcription comparison is in `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`, definition 5 (GG 45824, printed pp. 6 and 8):

A technical identification label which represents the origin OR destination of electronic communication.

## Lean representation

Added `DVAActOnly/ElectronicIdentityNumber.lean`, integrated into `DomesticViolenceActCore`, and exposed through the executable inventory. The record carries an opaque technical label and one of the two enacted roles: origin or destination. No assumption is made that the label is a telephone number, belongs to a natural person, or has any other external identity semantics.

The two roles are explicit and disjoint constructors. The theorem proves the role is exactly one of the two represented alternatives. The label itself is a string token; no syntax, format, uniqueness, allocation or validation rules are invented.

## Scope boundary

No external numbering plan, communications legislation, provider practice or identity system is imported. The DVA's own phrase "technical identification label" is retained without expanding its semantics.

## Verification

Core integration and executable inventory are accepted. Exact-head full CI [52179850606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52179850606) passed at code head `50c42d684d5165ec7727ab1e0217ef1423f92639`.
