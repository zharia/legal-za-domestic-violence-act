# DVA section 1(1) "Minister" — Act-only formalisation — 28 December 2026

## Enacted wording

The DVA defines "Minister" as the Cabinet member responsible for the administration of justice.

## Lean formalisation

Added `DVAActOnly/Minister.lean` and integrated it into the Act-only core and executable inventory. `DVASection1MinisterFacts` records:
- the person's identity;
- Cabinet-member status; and
- responsibility for administration of justice.

The qualification is conjunctive. Positive and negative regressions test both conditions independently.

## Scope boundary

This is a role description contained in the DVA. No external appointment law, Cabinet-allocation instrument, portfolio list or other legal source is imported. No additional ministerial power or duty is inferred from the definition.

## Verification

Core and executable integration are committed. Exact-head full CI is pending.
