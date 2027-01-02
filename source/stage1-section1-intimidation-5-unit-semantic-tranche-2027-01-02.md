# Stage 1 section 1 semantic tranche — intimidation (5 source units) — U-310

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53304941455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304941455) passed  
**Parent:** `DVA:s1-def:L426:intimidation`  
**Source hierarchy:** `source/stage1-section1-intimidation-source-units-2027-01-02.md`

## Denominator and unit disposition

Five source units: one definition parent and four top-level paragraphs (a)–(d). The four paragraphs map to eight concrete route kinds; the two electronic-threat modes and two lawful-choice categories are internal typed alternatives, not extra statutory source units.

| Source unit | Enacted route | Semantic model and regression disposition |
|---|---|---|
| Definition parent | Intimidation requires one of eight concrete routes plus a shared intent to compel the complainant to do or abstain from a lawful act. | `DVASection1IntimidationQualifies`; eight route kinds, two electronic-threat modes and two compelled-choice categories. |
| (a) | Physical violence OR property damage. | Two distinct routes; target/property-owner identity, conduct event and common compulsion intent. |
| (b) | Threat of physical violence OR threat of property damage. | Two distinct routes; threatened conduct, target/property-owner identity and common compulsion intent. |
| (c) | Deprivation of liberty OR threat of deprivation. | Two distinct routes; deprivation/threat evidence and common compulsion intent. |
| (d) | Electronic threat of physical violence inducing fear OR electronic threat of property damage inducing fear. | Two distinct routes; DVA electronic communication, one of two threat modes, complainant fear, and common compulsion intent. |

## Cross-route semantic controls

All eight routes require the same intent-to-compel gateway and a compelled choice that the complainant has a lawful right to do or refrain from doing. The target of physical violence/property damage may be the complainant or another person; property damage routes retain the relevant property-owner identity. Electronic communication and fear conditions apply only to paragraph (d), not to paragraphs (a)–(c). Positive and negative examples exercise the route distinctions, missing intent, invalid lawful-right status, electronic evidence and fear/receipt boundaries.

## Verification

U-266 source-unit mapping passed exact-head full CI [53273267456](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273267456) and documentation-synchronised full CI [53273355915](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273355915). The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the full Lean build and executable model inventory. U-310 accepted: documentation-synchronised full CI [53304941455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304941455) passed.

## Boundary and quantification

No external lawful-right interpretation is invented; the model receives the statutory lawful-right proposition as evidence. The electronic route uses only the DVA's own electronic-communication qualification and does not import external communication-law tests. U-310 adds five detailed semantic source units. Together with pending U-307–U-309, the four increments would add 22 units to the accepted 83/184 baseline, yielding 105/184 and 79 remaining once all four pass documentation-synchronised full CI.
