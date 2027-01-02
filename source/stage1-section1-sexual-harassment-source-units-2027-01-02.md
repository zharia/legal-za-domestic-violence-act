# Section 1 “sexual harassment” — parent, four paragraphs and two nested subject-matter units

**Issue:** U-267  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L522:sexual-harassment`  
**Top-level children:** `DVA:s-1:L524:a`, `DVA:s-1:L527:b`, `DVA:s-1:L539:c`, `DVA:s-1:L542:d`  
**Nested paragraph-(b) children:** `DVA:s-1:L531:i`, `DVA:s-1:L533:ii`  
**Implementation:** `DVAActOnly/SexualHarassmentSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing mechanism/content nature |
|---|---|
| (a) | unwelcome sexual attention |
| (b) | unwelcome explicit or implicit behaviour, suggestions, gestures, remarks, communications or disclosures with prescribed effect |
| (c) | implied or expressed promise of reward for sexual compliance |
| (d) | implied or expressed threat of reprisal or actual reprisal for refusal |
| (b)(i) | sexual nature |
| (b)(ii) | regarding complainant OR related person's sexual orientation, gender or gender expression |

The four top-level units map to the four existing mechanisms. Paragraph (b)(ii) maps to two typed content-nature tags, one for the complainant and one for the related person. This preserves the source unit's internal subject alternative without creating an additional paragraph.

## Formalisation and evidence

Added four top-level source units, canonical IDs, forward/reverse mappings to the four existing `DVASection1SexualHarassmentMechanism` constructors, round-trip proofs and exact-image theorem. Added two nested paragraph-(b) source units, a two-entry inventory and exact-image theorem to the three content-nature tags.

The six conduct kinds, explicit/implicit expression modes, implied/expressed promise and threat modes, and three content natures remain typed internal inventories. They are not inflated into additional statutory paragraph source units. Existing same-actor/respondent and complainant/related-person target joins, knowledge, prescribed effect, request/refusal and electronic disclosure predicates remain unchanged.

## Acceptance

- [x] Parent and four paragraph units identified.
- [x] Four top-level units map to four mechanisms.
- [x] Two nested paragraph-(b) units preserved.
- [x] Paragraph (b)(ii) maps to distinct complainant and related-person content natures.
- [x] Exact-image proofs, active-core projections and executable inventory.
- [x] Exact-head full CI [53273657580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273657580) passed at implementation head `171709cc3899c2b83317ec5af5e9095228c8273d`, including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
