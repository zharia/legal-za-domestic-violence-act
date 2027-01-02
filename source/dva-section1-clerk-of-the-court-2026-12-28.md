# DVA section 1(1) "clerk of the court" — Act-only formalisation — 28 December 2026

## Enacted wording and hierarchy

The DVA definition identifies a clerk of the court appointed in terms of section 13 of the Magistrates' Courts Act, 1944, and expressly includes an assistant clerk of the court so appointed.

The source hierarchy is one unnumbered definition parent, with no labelled child paragraphs. The assistant-clerk phrase is an express inclusion within the same definition, not a separate qualification regime. Existing B1 reconciliation: `source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md`. Exact source collation: `source/section-1-statutory-text-collation.md` and the source transcription.

## DVA-only formalisation

Added `DVAActOnly/ClerkOfCourt.lean`, integrated into `DomesticViolenceActCore` and the executable inventory.

The model preserves two included role labels:
- clerk; and
- assistant clerk.

Both require appointment under the section 13 provision expressly named by the DVA. The appointment qualification remains one opaque proposition. No Magistrates' Courts Act text, appointment procedure or external legal rule is imported.

## Regression coverage

Positive regressions cover both clerk and assistant-clerk role labels where the DVA's appointment qualification is satisfied. A negative regression rejects an assistant clerk without that qualification.

## Consumer boundary

The repository has prior work linking the clerk definition to DVA ss 4, 4A, 5, 10 and 13. This new module preserves the DVA definition in the isolated core; a fresh DVA-only consumer-by-consumer identity-link audit remains separate and is not claimed complete here.

## Verification

Core and executable integration are committed. Exact-head full CI is pending.


## Source-unit and commencement reconciliation — 2 January 2027

Canonical source unit: `DVA:s1-def:L117:clerk-of-the-court`. The active DVA-only consumer map binds the qualification facts' person identity to the relevant clerk/actor/capturing-clerk identity across ss 4, 4A, 5, 6, 7, 8, 9, 10, 13 and 18A. Detailed predicate/proof/test and reverse-source mapping is recorded in `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md` and `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`.

The earlier 15 December 1999 and 14 April 2023 effective intervals assigned under Proclamations 97/R.117 are superseded. Proclamations are excluded from the permitted substantive source corpus; the original Act s 22 and Act 14/2021 s 28(1) are proclamation-dependent, so both effective intervals are unresolved. The external Magistrates' Courts Act appointment qualification remains opaque. Exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed the complete build and executable model inventory at documentation head d0cea6d; the source tranche update receives its own exact-head verification.
