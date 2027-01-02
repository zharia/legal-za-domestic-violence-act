# Section 1 semantic tranche U-330 — elder abuse definition

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed at `f8c2cff8ab67bf2c83e1b59b7ae9d3690e886adc`, including executable model inventory.
**Scope:** One unnumbered section 1 definition parent.

## Canonical source unit

`DVA:s1-def:L278:elder-abuse` — elder abuse.

## Active model and statutory boundary

The active DVA-only model is `DVASection1ElderAbuseQualifies` in `DVAActOnly/ElderAbuse.lean`. The definition preserves the DVA's express reference to abuse of an older person under the Older Persons Act 13 of 2006. The external Older Persons Act qualification remains opaque; no independent age threshold, abuse taxonomy or external statutory element is invented in the DVA model.

The model binds the abuse subject to the relevant older-person evidence and preserves the DVA's separate complainant/respondent/actor attribution layer. This is a definition-parent audit, not a claim that all Older Persons Act concepts or every A5 consumer occurrence have been independently formalised.

## Proof/test evidence

- `dva_s1_elder_abuse_requires_older_person_evidence` projects the older-person evidence condition.
- `dva_s1_elder_abuse_uses_older_person_act_reference` preserves the external statutory reference as opaque.
- Existing positive/negative fixtures distinguish qualifying older-person evidence from a non-older-person subject and prevent an unqualified external status from satisfying the DVA predicate.
- The source unit is included in the U-281 structural source-unit mapping and executable inventory.

## Acceptance gates

- [x] One canonical parent source unit identified.
- [x] Older Persons Act cross-reference preserved without importing external tests.
- [x] Older-person evidence condition and attribution boundary identified.
- [x] Existing proof/test evidence inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53309086250.
- [x] Documentation-synchronised exact-head full CI — CI 53309086250.

**Acceptance:** U-330's one node is accepted at exact-head full CI 53309086250.
