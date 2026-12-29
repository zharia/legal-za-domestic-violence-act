> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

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

Code commits: `bb1f4523109efeeee1ce8884b55880f74313736b` (initial lifecycle), `6c304129a8c86bbcd26358efa9a3177ef2ab6cce` (proof projection refinement), `2d0fbffb29f54f4ce2c49f0b79ebafb3f90f8525` (regressions), `d944b35071f702f36e0c479d276d561647c7c6ec` (core integration). Initial exact-head CI [52343606738](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343606738) passed whitespace, proof-hole scan, Lake resolution and full Lean build, but the executable inventory exposed an omitted unfolding of the versioned s 1 court qualification in the fixture. All three s 4(7)(a) fixture simplifier sets now unfold `DVASection1CourtQualifiesForVersion`. Corrected code head: `cb2a4287f54b276dccb8727ece3065dabff87a13`. Exact-head full CI [52343860041](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52343860041) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
