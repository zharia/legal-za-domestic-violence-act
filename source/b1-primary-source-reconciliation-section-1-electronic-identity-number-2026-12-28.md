# B1 primary-source reconciliation — DVA s 1(1) "electronic communications identity number"

**Anchor:** DVA s 1(1), definition "electronic communications identity number"  
**Amending text:** Act 14 of 2021 s 2, GG 45824, printed pp. 6 and 8  
**Exact collation:** `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md`, definition 5  
**Hierarchy:** one unnumbered definition parent; no enacted paragraph children.  
**Status:** exact wording/current transcription match; Act-only model accepted in exact-head full CI 52179850606.

## Semantic decomposition

- A technical identification label.
- Represents the origin OR the destination of electronic communication.

The enacted disjunction is preserved. The DVA does not state that the label is a telephone number, a natural-person identifier, unique, globally routable or subject to a specified format. None of those restrictions is added.

## Formalisation boundary

`DVAActOnly/ElectronicIdentityNumber.lean` carries an opaque string label and an origin/destination role. The role constructors are exhaustive for the two alternatives actually named in this definition. No external numbering or identity scheme is formalised.


Exact-head full CI [52179850606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52179850606) passed at `50c42d684d5165ec7727ab1e0217ef1423f92639`.
