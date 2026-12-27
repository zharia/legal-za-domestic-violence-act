# DVA section 1(1) "electronic communications network" — Act-only formalisation — 28 December 2026

## Enacted wording

Inserted by Act 14 of 2021, section 2. Exact Gazette wording and current-transcription comparison: `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, definition 3 (GG 45824, printed pp. 8 and 10).

The DVA defines the term by reference to the meaning of "electronic communications network" in section 1 of the Electronic Communications Act, 2005, and expressly includes a computer system.

## Lean representation

Added `DVAActOnly/ElectronicNetwork.lean`, integrated into `DomesticViolenceActCore` and exposed through the executable inventory. It preserves two routes:
- qualification under the external section 1 definition, represented only as an opaque DVA cross-reference; OR
- the DVA's express computer-system inclusion.

Positive and negative regressions cover the external-reference route and its absent qualification, and the independent computer-system inclusion.

## Scope boundary

No Electronic Communications Act definition, network taxonomy, regulatory test or external network rule is imported or formalised. The only external element is the uninterpreted qualification expressly named by the DVA.

## Verification

Core integration and executable inventory are committed. Exact-head full CI is pending.
