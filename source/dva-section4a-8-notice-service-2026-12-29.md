# DVA section 4A(8) — notice service and Annexure confidentiality

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(8), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Commencement: 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4A8NoticeService.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model requires service of the same notice on both the station commander identified by the s 4A(7) direction and the respondent identified in that direction. The two recipient identities and service-event identities are distinct; service must be in the prescribed manner, whose contents remain opaque.

Where an Annexure is present, it must be attached to the notice and must not be disclosed to the respondent. Where an electronic-contact direction under s 4A(7)(a) is selected, the model requires the referenced Annexure to exist. Annexure contents and prescribed service mechanics are not modelled.

## Regression/projection coverage

- The service theorem projects service on both required recipients and the prescribed-manner condition.
- Annexure confidentiality is projected for any identified Annexure.
- Electronic-contact selection requires an Annexure.
- Distinct service-event identities prevent the two recipient service records from collapsing into one event.

## Boundary and verification

No prescribed manner, Annexure field schema, regulation, external statute or National Instruction is imported.

Integration head: `5dc3263c8bc0a9ce508d4be6a01ce55cdecc60e0`. Exact-head full CI pending; this increment is not yet accepted.
