# DVA section 4A(11) — expiry report

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(11), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4A11ExpiryReport.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model binds the report to the same notice and its specified period, requires expiry, a report containing the prescribed information, filing with a DVA-qualified clerk, filing at expiry and the prescribed manner. The submitter is either the station commander identified under subsection (7) or that commander's delegate. The delegate route requires the fact of delegation by that same commander.

The report's prescribed contents and filing manner remain opaque. The DVA text does not specify that delegation must be written or impose a separate qualification on the delegate; neither requirement is added.

## Projection coverage

- Same notice and expiry are exposed.
- Prescribed report information, clerk filing, DVA clerk qualification and prescribed manner are exposed.
- Station-commander submission is identity-bound to the subsection (7) commander.
- Delegate submission requires delegation by that commander.

## Boundary and verification

No prescribed report schema, form, regulation, external SAPS Act provision or National Instruction is imported.

Exact-head full CI [52410493364](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410493364) passed all required stages: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at integrated code head `00e9c5b99758ac55d789b1e3062e4a2cbf829795`. Accepted.
