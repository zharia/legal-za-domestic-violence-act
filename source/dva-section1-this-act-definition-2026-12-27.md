# DVA section 1(1) final definition — "this Act" — 27 December 2026

## Enacted wording and amendment operation

The retained definition reads: "this Act" includes the regulations. Act 14 of 2021, section 2, retains those words, removes the original full stop and supplies a semicolon/list connective before the newly inserted "weapon" definition. The exact wording and punctuation operation are recorded in `source/section-1-this-act-and-subsection-2-exact-collation.md`, section 1.

## Act-only treatment

Added `DVAActOnly/ThisActDefinition.lean`. It records the one literal external reference named by the DVA definition: `regulations`. It does not import, define, enumerate, interpret or formalise any regulation. The module is integrated into `DomesticViolenceActCore` and exposed as a one-entry reference inventory.

## Scope boundary

The text "includes the regulations" is part of the DVA and must be preserved as an enacted cross-reference. The regulations themselves are expressly outside the project corpus. No proposition about their content, validity, interpretation or operation is represented.

## Verification

Core integration and executable inventory are committed. Exact-head full CI is pending.
