# DVA section 1(1) "integrated electronic repository" — Act-only formalisation — 28 December 2026

## Enacted source

Act 14 of 2021, section 2, inserted the definition in the substituted section 1. The exact Gazette/current-transcription comparison is recorded in `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §4.

The DVA defines the term as the integrated electronic repository:
- for domestic violence protection orders; and
- established in terms of DVA section 6A.

The purpose and the s 6A establishment cross-reference are both preserved.

## Lean formalisation

Added `DVAActOnly/IntegratedElectronicRepository.lean` and integrated it into `DomesticViolenceActCore` and the executable inventory.

`DVASection1IntegratedElectronicRepositoryFacts` binds a repository identity to two cumulative facts:
1. establishment in terms of DVA s 6A; and
2. establishment for domestic-violence protection orders.

Positive and negative regressions establish that neither condition alone is sufficient.

## Scope boundary and open integration

The s 6A establishment condition is a DVA-internal cross-reference input. The Act-only s 6A provision itself remains to be formalised when reached in statutory order. At that point, replace this input with the corresponding typed s 6A establishment evidence and preserve the link. No repository technical specification, directive, regulation, commencement proclamation or external instrument is imported into this definition.

## Verification

Core and executable integration are committed. Exact-head full CI is pending.
