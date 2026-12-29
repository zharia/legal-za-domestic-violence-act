> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(10) — execution of visit and entry directions

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(10), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires an excluded proclamation. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4A10Execution.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model limits subsection (10) to the subsection (7)(b) joint-residence visit and (7)(c) conditional-entry action classes. It does not extend subsection (10)'s execution rule to electronic contact under paragraph (a). The execution record is bound to the same notice and the same member assigned by the station commander under subsection (7). Where execution occurs, it must be in the prescribed manner; that manner remains opaque.

## Regression/projection coverage

- The theorem projects same-notice and assigned/executing-member identity continuity.
- The action-kind theorem excludes the electronic-contact-only route from subsection (10).
- The execution theorem requires prescribed manner when execution occurs.
- A negative theorem rules out treating an electronic-contact action as a subsection (10) execution.

## Boundary and verification

No prescribed manner or external SAPS operational instruction is imported. The module addresses only the DVA execution clause.

The first inventory attempt exposed conjunction projections one level too deep; both were corrected. Exact-head full CI [52410339226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410339226) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at corrected integrated code head `0ef21d6494b0c4eef9a4e031c02360f20a34ccab`. Accepted.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
