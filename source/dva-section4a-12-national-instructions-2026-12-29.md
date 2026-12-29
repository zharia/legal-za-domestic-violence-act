> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4A(12) — National Instructions and Director-General consultation

**Date:** 29 December 2026  
**Source:** Domestic Violence Act 116 of 1998, s 4A(12), inserted by Domestic Violence Amendment Act 14 of 2021 s 8; GG 45824, printed pp. 24–26. Effective interval: unresolved under the permitted-source boundary; Act 14/2021 s 28(1) requires an excluded proclamation. Exact wording is collated in `source/section-4a-exact-gazette-collation.md`.

## Formalisation

Added `DVAActOnly/Section4A12NationalInstructions.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model binds the issuer to the National Commissioner identity and consultation to the DVA section 1-defined Director-General office. The subsection's "as may be necessary" wording is represented as an explicit necessity assessment: where instructions are necessary to give effect to s 4A by SAPS, the Commissioner must consult the Director-General and issue instructions for that purpose. If instructions are issued, they are linked to the existing DVA s 18(3) national-instruction issuance model, including its issuer identity, external s 25 qualification, and Gazette-publication fields. The s 18(3) content remains an opaque statutory interface rather than an imported SAPS Act model.

If the necessity assessment is negative and no instructions are issued, the model does not invent an instruction event.

## Projection coverage

- National Commissioner and issuer identities match.
- The consulted office is the DVA s 1 Director-General office.
- Necessary instructions require consultation, issuance and the statutory s 4A/SAPS purpose.
- Issued instructions link to the same National Commissioner and the existing s 18(3) issuance record.
- No-necessity/no-issuance remains a valid conditional branch.

## Boundary and verification

No National Instruction text, operational procedure, external SAPS Act content or inferred instruction topic is imported.

Exact-head full CI [52410819727](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52410819727) passed all required stages: whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at integrated code head `21f66db9aa26bb9edf65544e6cba0ed3e8203389`. Accepted.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
