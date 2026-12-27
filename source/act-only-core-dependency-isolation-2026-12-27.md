# Act-only core dependency isolation — 27 December 2026

## Scope

The build target for DVA formalisation must not pull regulations, forms, directives, Legal Aid rules, National Instructions, other statutes, case law, manuals or policy into its dependency graph. A DVA cross-reference to an external source may remain only as an uninterpreted reference where necessary.

## Dependency audit

The former Act-only core imported DomesticViolence.WholeAct. That module's 1,780-line catalogue includes an external-statute register and delegated-instrument subjects alongside DVA provision coverage. It was therefore not an acceptable dependency for a strictly Act-only build target, even though it did not import every external enactment as a Lean library.

Created DomesticViolence/ActOnlyCoverage.lean by isolating only the ActComponent enumeration, section labels, complete section inventory and subsection-label inventory from the legacy WholeAct module. The extracted file has no imports and contains no external statute or delegated-instrument catalogue.

Changed DomesticViolenceActCore.lean to import ActOnlyCoverage rather than WholeAct. Removed the unnecessary WholeAct import from DomesticViolence/AmendmentChronology.lean. The first isolation attempt exposed a Lean module-resolution detail: importing a submodule under the DomesticViolence prefix implicitly loads the DomesticViolence root module, which itself imports WholeAct. That attempt built the Lean library but failed the core target due to duplicate ActComponent declarations. Corrected by moving the isolated files to top-level module names with no DomesticViolence parent module:

- DVAActOnlyPreamble — no imports.
- DVAActOnlyOffences — imports only DVAActOnlySection17ECSP.
- DVAActOnlySection17ECSP — no imports.
- DVAActOnlyAmendmentChronology — no imports.
- DVAActOnlySchedule — no imports.
- DVAActOnlyCoverage — no imports.

DomesticViolenceActCore imports only these top-level modules. The legacy WholeAct catalogue and broad DomesticViolence aggregate remain historical and are not in the Act-only dependency graph. This does not yet certify every old module as scope-clean; the wider source/import audit remains outstanding.

## Code changes

- Commit 522c2602faedf9de69a8827baf76e4df18e73ec5 — create ActOnlyCoverage.
- Commit ff4c983718141b6ac3a8e3551e0bf7c7b1a58cc0 — remove WholeAct from Act-only core.
- Commit 3d04af9a9aec114b17410f37d06f23927ed5a896 — remove WholeAct from amendment chronology.
- Commit be4819d9481273d91834e253a8f0b23c73a64fd0 — clarify core import boundary.

## Verification

The first core import-isolation attempt failed after a successful Lean build because Lean implicitly loaded the DomesticViolence root module when importing a DomesticViolence.* submodule; that root imports WholeAct and created duplicate ActComponent declarations. This was a module-resolution failure, not a semantic or proof failure. The corrected top-level module move is at core commit 414d1d8434f6c21e322fb734b9a868eea8b78c5d; exact-head workflow 52159262594 was queued when this note was revised. No success is claimed until it completes. The earlier section 17 penalty/text/core inventory runs passed at commits 0ede900cf97f1a301952449cff288e17325f6244, a157484f0bf8b96c5e3459b7b9967ae342fd046f, 1c7ab105888c2c93b8f7f9586c9a79943291194a and 3dc5b124bef7389838246853d40fe0b0d40dd241.

## Remaining

1. Run full exact-head CI for the isolated Act-only target.
2. Audit the source transcription and all old module imports; quarantine external material rather than treating it as DVA semantics.
3. Migrate DVA-grounded provision models into the Act-only dependency graph, retaining external cross-references only as opaque symbols.
4. Complete provision-level source-to-Lean traceability and regression coverage for every Act paragraph and amendment.


## Active build and CI boundary — 27 December 2026

The active Lake workspace has now removed the legacy lean_lib DomesticViolence declaration. The default build therefore targets the dedicated DVAActOnly library, DomesticViolenceActCore and the executable inventory; it no longer compiles the mixed-scope legacy DomesticViolence library as part of the formalisation build. The proof-hole scan in .github/workflows/lean.yml now scans DVAActOnly, DomesticViolenceActCore.lean, DVAActOnly.lean and Main.lean, rather than treating the quarantined legacy DomesticViolence tree as the active deliverable.

- lakefile change: 1c2c286bdf84512213db667c0e454cad3fbf73b7.
- CI proof-hole scan change: 765a236da82868ca523edd6778c29505956f9019.
- The core import boundary at 232fe9b4badb7e1c4fb9cd46b52eecfc8fdf4eec passed exact-head run 52159418352.
- The first build after removing the legacy library and narrowing the proof-hole scan is under exact-head verification; runs 52159805215 and 52159810070 were in progress/completed at this update. The latter's result must be inspected before acceptance.
