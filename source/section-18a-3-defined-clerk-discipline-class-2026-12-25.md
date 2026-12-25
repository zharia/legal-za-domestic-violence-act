# Section 18A(3) — defined clerk class for disciplinary coverage

**Date:** 25 December 2026  
**Source:** DVA s 18A(3), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; DVA s 1 definition of "clerk of the court"; section 18A text collation in `source/sections-18a-18b-exact-gazette-collation.md`.

## Formalisation

The disciplinary safeguard now has a class-level link to the Act's defined "clerk of the court" predicate. The definition includes:
- a clerk appointed under s 13 of the Magistrates' Courts Act; or
- an assistant clerk so appointed.

The link requires the class used for s 18A(3) disciplinary coverage to be equivalent to `IsDvaClerkOfCourt`. The existing directive lifecycle predicate remains independently required, including adequate disciplinary steps and the conditional "in like manner" rule for amendment or withdrawal.

## Boundary

This is a class-definition link, not a claim that every clerk has failed to comply. The model does not invent disciplinary sanctions, processes or findings. The substantive adequacy of the disciplinary steps remains an open-textured statutory assessment.

## Regression coverage

- Positive: the statutory clerk class is used.
- Negative: an empty class definition cannot satisfy the defined clerk class.
- The existing definition itself retains the alternative assistant-clerk route.

## Verification

**Accepted:** exact-head full CI passed in [run 51747870571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51747870571) for code head `abdc8688fa8350ecf3d2ba24d4623ab2a4ecf6c0`, including whitespace, proof-hole, Lake workspace, full Lean build and executable model inventory.