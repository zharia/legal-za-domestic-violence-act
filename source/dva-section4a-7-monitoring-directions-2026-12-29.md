# DVA section 4A(7) — station-commander monitoring directions

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(7), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4A7MonitoringDirections.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model separates the three selectable classes of notice direction:

1. **Electronic contact:** regular intervals, electronic service at the specified electronic address, address specified in the notice Annexure, and enquiry about the complainant's wellbeing.
2. **Joint-residence visits:** regular intervals, the same qualifying joint residence, and private seeing/communication with the complainant.
3. **Conditional private entry:** the direction is conditional on the member being prevented from seeing the complainant; entry is into the same joint residence for private seeing/communication. Any force direction is conditional on resistance and limited to what is reasonably required. Breaking a door or window is represented as a possible example only where reasonably required.

The direction packet binds the same notice, complainant, respondent, joint residence and assigned member. It requires the station commander qualification, assignment to the identified police station, that station's service of the complainant's residence area, a DVA-qualified SAPS member under that command, and a period and conditions specified in the notice.

The three action classes are selectable independently; the model does not require every class in every notice. The external SAPS membership/station-commander qualifications and Annexure/electronic-service details remain opaque.

## Boundary

This models subsection (7) notice terms, not proof that a member actually performed them. Subsection (10)'s execution requirements remain a separate statutory stage. No prescribed form, Annexure field inventory, National Instruction or external SAPS Act content is imported.

## Verification

The first executable-inventory attempt exposed two projection errors; both were corrected by explicit decomposition and exact action-field selection. Exact-head full CI [52410339226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410339226) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at corrected integrated code head `0ef21d6494b0c4eef9a4e031c02360f20a34ccab`. Accepted.
