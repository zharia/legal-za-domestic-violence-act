> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(8) — notice service and Annexure confidentiality

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(8), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires an excluded proclamation. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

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

The first inventory attempt exposed a missing proof-introducing `by` in the electronic-contact projection; corrected. Exact-head full CI [52410339226](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410339226) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at corrected integrated code head `0ef21d6494b0c4eef9a4e031c02360f20a34ccab`. Accepted.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
