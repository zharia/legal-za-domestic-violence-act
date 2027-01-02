# Stage 1 section 1 semantic tranche — sexual harassment (7 source units) — U-307

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53304941455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304941455) passed  
**Parent:** `DVA:s1-def:L522:sexual-harassment`  
**Source hierarchy:** `source/stage1-section1-sexual-harassment-source-units-2027-01-02.md`  
**Semantic source record:** `source/dva-section1-sexual-harassment-2026-12-27.md`  
**Operative consumer record:** `source/dva-section1-sexual-harassment-operative-consumer-2026-12-29.md`  
**Electronic disclosure link:** `source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md`

## Denominator and unit disposition

The tranche contains seven source units: one unnumbered definition parent, four top-level paragraphs (a)–(d), and two nested children under paragraph (b). The four paragraphs are four alternative statutory routes; paragraph (b)(ii)'s complainant/related-person subject distinction remains nested within paragraph (b), not a fifth paragraph.

| Source unit | Statutory content | Semantic model and regression disposition |
|---|---|---|
| Definition parent | Four independent sexual-harassment routes. | `DVASection1SexualHarassmentQualifies`; four-route exact inventory and active-core source-unit mapping. |
| (a) | Unwelcome sexual attention, with actual or constructive knowledge that it is unwelcome. | `unwelcomeSexualAttention`; knowledge and respondent/complainant actor-target identity checks, with positive and negative fixtures. |
| (b) | Unwelcome explicit or implicit behaviour, suggestions, gestures, remarks, communications or electronic disclosures, of a qualifying content nature and with the statutory offending/intimidating/humiliating effect. | `unwelcomeSexualConductOrCommunication`; six conduct kinds, explicit/implicit expression, three content-nature alternatives, prescribed effect, same actor/respondent and target/complainant joins. |
| (b)(i) | Conduct/communication of a sexual nature. | Separate sexual-nature content tag; tested within the paragraph-(b) route. |
| (b)(ii) | Conduct/communication regarding complainant OR related person's sexual orientation, gender or gender expression. | Separate complainant-attribute and related-person-attribute tags; related person must be DVA-defined and linked to the same complainant. |
| (c) | Implied or expressed promise of reward conditional on compliance with a sexually oriented request. | `promiseOfRewardForSexualCompliance`; implied/expressed mode, request and same complainant linkage; absent-mode and missing-request negatives. |
| (d) | Implied or expressed threat of reprisal, OR actual reprisal, for refusal to comply with a sexually oriented request. | `threatOrReprisalForRefusal`; threat and actual reprisal remain distinct; refusal/request linkage and absent-threat-mode negatives. |

## Source/model/test evidence

`DVAActOnly/SexualHarassment.lean` defines the four routes, six paragraph-(b) conduct kinds, explicit/implicit expression modes, and the three content-nature alternatives. Each route binds the actor to the respondent and the target to the complainant. Paragraph (a) requires unwelcome attention and actual/constructive knowledge; paragraph (b) requires unwelcome conduct, qualifying content and statutory effect; paragraph (c) binds the reward promise to a sexually oriented request; paragraph (d) preserves implied/expressed threats and actual reprisal as separate alternatives linked to refusal and request.

`DVAActOnly/SexualHarassmentSourceUnits.lean` provides the four-paragraph exact-image mapping, nested paragraph-(b) source-unit inventory, and content-nature mapping. The active core imports the semantic and source-unit modules; Main exposes the executable inventory. The operative consumer record identifies the section 1 domestic-violence umbrella and s 7(1)(a) prohibition route, with same complainant/respondent actor-target continuity. Electronic communications disclosed to the complainant use the DVA electronic-communication and disclosure qualification; ordinary communications sent/delivered are not forced through that electronic route.

## Boundary

No external statute, workplace rule, regulation, policy, consent doctrine or case-law test is imported. The DVA's explicit/implicit modes, request/refusal relationship and actual-reprisal alternative are retained. No commencement date is asserted from excluded proclamation material; effective-interval assurance remains a separate source/commencement gate.

## Verification

U-267 source-unit mapping passed exact-head full CI [53273657580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273657580) at implementation head `171709cc3899c2b83317ec5af5e9095228c8273d`. The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the complete Lean build and executable model inventory. The current documentation-synchronised head must pass full CI before U-307 is accepted.

## Quantification

U-307 adds seven detailed semantic source units. Following U-306's accepted 21-unit harassment tranche, the section 1 detailed semantic-tranche count becomes **90/184 (48.91%)**, leaving **94/184** outside accepted detailed semantic tranches. This is not the global A5 per-occurrence consumer acceptance numerator.
