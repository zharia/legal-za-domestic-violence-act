# Regulation 36 transitional source-record identity audit — 27 December 2026

## Scope

Regulation 36 preserves an act done under the repealed 1999 Regulations only where that act could have been done under a corresponding provision of the 2022 Regulations. The model represents the correspondence decision separately from the documentary evidence used to assess it.

## Provenance gap and correction

The previous evidence predicate required identities for the prior-act document, repealed instrument, replacement instrument and assessment, but did not require the identities of the prior act and relevant provisions to appear consistently inside those underlying records. An outer packet could therefore carry internally inconsistent source documents while satisfying the previous identity checks.

The evidence structure now includes explicit record-level joins for: (1) the prior act in its evidence document; (2) the prior act in the correspondence assessment; (3) the repealed provision in the repealed-instrument record; and (4) the corresponding new provision in the replacement-instrument record. The linked predicate requires equality with the transition event's identities. Three negative regressions reject substituted prior-act, repealed-provision and replacement-provision identities.

## Legal boundary

These joins establish documentary identity continuity, not the correctness of the legal comparison itself. Whether a particular historical act could have been done under a corresponding new provision remains a reasoned legal classification requiring source review. The model does not presume correspondence merely because a provision number or document exists.

## Verification

The implementation and regressions are committed directly to `main`. Exact-head CI is pending; both Lean compilation and executable model inventory must pass.
