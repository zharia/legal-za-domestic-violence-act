# DVA sections 6(1A)(b) and 6(2)(b) — evidence-consideration continuity — 28 December 2026

## Formalisation refinement

The existing further-evidence record model already required adduced evidence to be directed, considered and included in the proceedings record, with respondent identity continuity. This refinement binds its consideration fact to the corresponding final-order hearing fact `orderFacts.furtherAffidavitsOrOralEvidenceAsDirectedConsidered`.

For the s 6(1A) and s 6(2) routes, whenever further evidence is adduced, the record-link predicate now requires the evidence-consideration fact and final-order consideration fact to agree. This prevents the hearing-level final-order model and the evidence-record model from describing inconsistent consideration of the same evidence.

A negative regression substitutes the final-order consideration fact while leaving the evidence record positive. The existing s 6(1) exclusion remains unchanged.

## Verification

Code commit: `bff81d33b4b6c6bf1bdac0e3d46f1ecc03d91842`. Exact-head full CI [52372796957](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372796957) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `bff81d33b4b6c6bf1bdac0e3d46f1ecc03d91842`. **Accepted.**

## Scope boundary

This is an internal DVA s 6 evidence-consideration identity/continuity refinement. No external evidence law or procedural instrument is imported.
