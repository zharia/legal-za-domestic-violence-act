# DVA section 1(1) "capture" — Act-only formalisation — 28 December 2026

## Enacted source and hierarchy

Act 14 of 2021, section 2, inserted the current definition. The enacted hierarchy is one unnumbered definition parent with two coordinate child limbs: (a) manner; and (b) format. The word "and" makes both cumulative. The concluding integrated-repository and DVA s 6A(3)(i) directive phrase is a shared qualifier applying to both limbs, not a third sibling limb.

Exact Gazette/current-transcription comparison: `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`, definition 1. B1 source hierarchy: `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`.

## Act-only formalisation

Added `DVAActOnly/Capture.lean`, integrated into `DomesticViolenceActCore` and the executable inventory.

The capture fact binds a document to the DVA's own integrated-electronic-repository qualification and requires:
1. actual storage of the document in that repository;
2. the manner provided for in directives contemplated in DVA s 6A(3)(i); AND
3. the format provided for in those directives.

The repository test reuses `DVASection1IntegratedElectronicRepositoryFacts`. Manner and format are opaque inputs. No directive or delegated instrument is imported or formalised.

## Legal-effect boundary

The definition describes what "capture" means; it does not itself impose a universal duty on every person to capture every document. The operative provisions determine which records must be captured, by whom and when. Existing document-specific s 4, 4A, 5 and 6 consumer work remains separate.

The DVA's s 1 definition commenced under the applicable commencement proclamation, but s 6A was expressly excepted. This model does not infer that the repository or the directives contemplated by s 6A(3)(i) commenced or are operational.

## Verification

Exact-head full CI [52192542592](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192542592) passed at `fd38fcc291d58fa6ab4afb4949420040ab835d20`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
