# DVA section 4(7)(a) — application and attachment capture lifecycle — 28 December 2026

## Statutory requirement

Section 4(7)(a) requires the clerk to ensure that the application, supporting affidavits and other prescribed information are captured in the integrated electronic repository. The DVA section 1 capture definition supplies the repository, storage, manner and format predicates.

## Act-only implementation

Added `DVAActOnly/Section4CaptureLifecycle.lean`, integrated into `DomesticViolenceActCore.lean`.

`DVASection4CaptureLifecycleCompliant` composes the s 4(1)(b) application/lodgement identity with:
- capture of that same application under the DVA section 1 capture definition;
- each supporting affidavit accompanying the same application, with the s 4(6) deponent-knowledge condition preserved;
- each opaque prescribed-information identity, without importing prescribed content;
- a single DVA-defined clerk and a single DVA-qualified repository across the whole capture set;
- exact correspondence between the affidavit and prescribed-information inventories and their captured document identities;
- an explicit complete-inventory evidence predicate; and
- no repeated identity across the application, supporting affidavits and prescribed-information items.

The model does not claim that the repository is operational, that the s 6A(3)(i) directives have commenced or been issued, or that a real-world inventory is complete merely because a caller supplies a completeness fact. Those are explicit evidence/dependency boundaries.

## Regression coverage

- Positive: same application, same clerk, same repository; supporting affidavit and opaque prescribed-information item captured.
- Negative: prescribed-information item reuses the application identity.
- Negative: an attachment is captured in a different repository.

## Scope exclusions

No regulations, prescribed-form contents, directive contents, external-statute definitions or legal tests are imported. The prescribed-information list and its completeness evidence remain opaque.

## Verification

Code commits: `bb1f4523109efeeee1ce8884b55880f74313736b` (initial lifecycle), `6c304129a8c86bbcd26358efa9a3177ef2ab6cce` (proof projection refinement), `2d0fbffb29f54f4ce2c49f0b79ebafb3f90f8525` (regressions), `d944b35071f702f36e0c479d276d561647c7c6ec` (core integration). Exact-head full CI for the integrated code head is pending. Do not mark accepted until the full Lean build and executable model inventory pass.
