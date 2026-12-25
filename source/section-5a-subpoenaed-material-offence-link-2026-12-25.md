# Section 5A(3)(d) failure-to-produce → subpoenaed material identity

**Date:** 25 December 2026  
**Checklist:** A5 — specified-material event continuity  
**Anchors:** DVA s 5A(1) and s 5A(3)(d), inserted by Act 14 of 2021 s 7; commencement 14 April 2023.  
**Source crosswalk:** `source/section-5a-exact-gazette-collation.md`; subpoena/person continuity: `source/section-5a-subpoena-offence-identity-link-2026-12-25.md`.

## Gap

The s 5A(3)(d) offence limb was represented by a Boolean indicating failure to produce specified subpoenaed material. The subpoena record and offence record did not identify the same particular book, document or object.

## Implementation

`Section5ASubpoenaFacts` now carries optional `subpoenaedMaterialIdentity`; `Section5AWitnessDutyFacts` carries optional `offenceMaterialIdentity`. `Section5ASubpoenaMaterialOffenceIdentityLinked` composes the existing court-qualified subpoena and same-person/same-event offence link, requires the s 5A(3)(d) non-production limb, and binds the material identity in the subpoena to the material identified in the alleged offence.

This does not infer that the subpoena was served, that the material was within the person's control, that production was legally required at the relevant time, or that non-production was culpable. Those are separate procedural, factual and criminal-proof questions.

## Regressions

Positive same-material case; wrong material identity in the subpoena; wrong material identity in the offence record; missing subpoena material identity. The s 5A(1) person identity and subpoena event continuity remain prerequisites through the existing link.

## CI status

Initial verification exposed a test-fixture defect: the positive material-link example used a failure-to-attend event, not the s 5A(3)(d) non-production limb. A dedicated material-offence fixture now sets non-production as the alleged failure and unfolds its base fixture in all material-link regressions. The statutory predicate was unchanged. **Accepted:** exact-head full CI [run 51823679810](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51823679810) passed for corrected code head `68ecbf2b254a55b2c08f264119125cc4c5540c70`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
