# DVA section 4A(10) — execution of visit and entry directions

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(10), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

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
