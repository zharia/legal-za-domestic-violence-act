# Act-only core dependency isolation — 27 December 2026

## Scope

The build target for DVA formalisation must not pull regulations, forms, directives, Legal Aid rules, National Instructions, other statutes, case law, manuals or policy into its dependency graph. A DVA cross-reference to an external source may remain only as an uninterpreted reference where necessary.

## Dependency audit

The former Act-only core imported DomesticViolence.WholeAct. That module's 1,780-line catalogue includes an external-statute register and delegated-instrument subjects alongside DVA provision coverage. It was therefore not an acceptable dependency for a strictly Act-only build target, even though it did not import every external enactment as a Lean library.

Created DomesticViolence/ActOnlyCoverage.lean by isolating only the ActComponent enumeration, section labels, complete section inventory and subsection-label inventory from the legacy WholeAct module. The extracted file has no imports and contains no external statute or delegated-instrument catalogue.

Changed DomesticViolenceActCore.lean to import ActOnlyCoverage rather than WholeAct. Removed the unnecessary WholeAct import from DomesticViolence/AmendmentChronology.lean. The isolated core dependency set is now:

- DomesticViolence.Preamble — no imports.
- DomesticViolence.ActOnlyOffences — imports only Section17ECSP.
- DomesticViolence.Section17ECSP — no imports.
- DomesticViolence.AmendmentChronology — no imports.
- DomesticViolence.Schedule — no imports.
- DomesticViolence.ActOnlyCoverage — no imports.

The legacy WholeAct catalogue and the broad DomesticViolence aggregate remain in the repository as historical work but are not imported by DomesticViolenceActCore. This does not yet certify every old module as scope-clean; the wider source/import audit remains outstanding.

## Code changes

- Commit 522c2602faedf9de69a8827baf76e4df18e73ec5 — create ActOnlyCoverage.
- Commit ff4c983718141b6ac3a8e3551e0bf7c7b1a58cc0 — remove WholeAct from Act-only core.
- Commit 3d04af9a9aec114b17410f37d06f23927ed5a896 — remove WholeAct from amendment chronology.
- Commit be4819d9481273d91834e253a8f0b23c73a64fd0 — clarify core import boundary.

## Verification

Exact-head CI for the extracted coverage module and core import changes is required. No success is claimed here until the workflow for the latest relevant commit completes. The earlier section 17 penalty/text/core inventory runs passed at commits 0ede900cf97f1a301952449cff288e17325f6244, a157484f0bf8b96c5e3459b7b9967ae342fd046f, 1c7ab105888c2c93b8f7f9586c9a79943291194a and 3dc5b124bef7389838246853d40fe0b0d40dd241.

## Remaining

1. Run full exact-head CI for the isolated Act-only target.
2. Audit the source transcription and all old module imports; quarantine external material rather than treating it as DVA semantics.
3. Migrate DVA-grounded provision models into the Act-only dependency graph, retaining external cross-references only as opaque symbols.
4. Complete provision-level source-to-Lean traceability and regression coverage for every Act paragraph and amendment.
