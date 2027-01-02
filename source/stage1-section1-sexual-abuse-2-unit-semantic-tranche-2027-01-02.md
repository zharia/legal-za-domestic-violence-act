# Stage 1 section 1 semantic tranche — sexual abuse (2 source units) — U-308

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53304941455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304941455) passed  
**Parent:** `DVA:s1-def:L518:sexual-abuse`  
**Source hierarchy:** `source/stage1-section1-sexual-abuse-source-units-2027-01-02.md`  
**Semantic source record:** `source/dva-section1-sexual-abuse-2026-12-27.md`

## Unit-by-unit disposition

| Source unit | Enacted content | Model/proof/test disposition |
|---|---|---|
| Definition parent | “Sexual abuse” comprises four disjunctive effects: abuse, humiliation, degradation, or another violation of the complainant's sexual integrity. | `DVASection1SexualAbuseQualifies`; exact four-effect inventory; each of the four routes has a positive regression and the all-false case is rejected. |
| Trailing non-limitation qualifier | The conduct need not constitute a sexual offence under the externally referenced Act. This is not a fifth effect route. | `dva_s1_sexual_abuse_qualification_is_independent_of_external_offence_classification` proves DVA qualification is unchanged when the external classification is switched true/false. The external Act's offence definition remains opaque and is not imported. |

## Consumer and identity boundary

The definition maps to the `.sexualAbuse` constructor in the section 1 domestic-violence form inventory and is consumed through the existing complainant/ respondent evidence and application/order pathways. The model retains complainant identity in the fact structure and does not invent an actor or external offence element not supplied by this DVA definition. The external offence classification is a demonstration-only opaque field and is excluded from the qualification predicate.

## Verification

The source-unit mapping U-268 passed exact-head full CI [53273726237](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273726237); documentation-synchronised CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the full Lean build and executable model inventory. The current documentation-synchronised head must pass full CI before U-308 is accepted.

## Quantification

U-308 adds two detailed semantic source units. Together with the pending U-307 seven-unit tranche, the next two increments would add nine units to the accepted 83/184 baseline, yielding 92/184 and 92 remaining once both pass documentation-synchronised full CI. U-078 and all external commencement/legal-review boundaries remain separate.
