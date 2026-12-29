> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(11) — expiry report

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(11), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires an excluded proclamation. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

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


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
