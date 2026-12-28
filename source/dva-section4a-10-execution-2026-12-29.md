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

Integration commit: `f8a562a11b598931deefcf48dfb66e3fd41368e5`. Exact-head full CI pending; this increment is not yet accepted.
