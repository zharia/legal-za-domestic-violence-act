# DVA section 1(1) "member of the South African Police Service" — Act-only formalisation — 28 December 2026

## Enacted source

The definition in section 1(1) states that "member of the South African Police Service" means any member as defined in section 1 of the expressly named South African Police Service Act, 1995.

## Lean formalisation

Added `DVAActOnly/MemberOfSAPS.lean`:
- `DVASection1MemberOfSAPSFact` binds the person identity and the external membership qualification.
- `DVASection1MemberOfSAPSQualifies` requires that qualification.
- Positive and negative regressions cover the qualification input.

The definition is integrated into the Act-only core and executable inventory.

## Scope boundary

The referenced Police Service Act and its definition of "member" remain opaque. No external statutory text, police employment criteria or other Police Service rules are imported.

## Verification

Core and executable integration are committed. Exact-head full CI [52187568814](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52187568814) passed at code head `011f3a8b4707b5e3d06edd1c060c3db1b70858a5`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
