# Section 1 “expose a child to domestic violence” — parent and two child source-unit mapping

**Issue:** U-258  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L348:expose-a-child-to-domestic-violence`  
**Child source units:** `DVA:s-1:L350:a`, `DVA:s-1:L352:b`  
**Implementation:** `DVAActOnly/ChildExposureSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and exact mapping

The unnumbered parent has two sibling paragraph alternatives. Paragraph (a) requires intentionally causing a child to see OR hear domestic violence; paragraph (b) requires intentionally causing a child to experience its effects. The shared opening intentionality phrase governs both alternatives. The under-18 qualification is supplied by the separate DVA child definition and remains part of the existing child-exposure predicate.

| Source unit | Existing mode group |
|---|---|
| (a) | `.seeDomesticViolence` OR `.hearDomesticViolence` |
| (b) | `.experienceEffectsOfDomesticViolence` |

## Formalisation and evidence

Added `DVASection1ChildExposureSourceUnit`, a two-entry source-unit inventory, source-ID projection, and mapping to the existing mode groups. The active-core theorem proves exact equality between the existing three-mode inventory and the flattened source-unit mapping. This preserves the statutory two-paragraph hierarchy while retaining the three factual modes; it does not turn seeing, hearing and experiencing effects into three sibling statutory paragraphs.

The existing positive/negative tests remain unchanged: seeing, hearing and experiencing-effects positives; age-18, non-intentional and no-mode negatives; same-child acceptance and identity-mismatch rejection. No change was made to the event-identity join or underlying DVA-event qualification.

## Source/version boundary

Act 14/2021 s 2 introduces the definition. Its effective date is not established by the permitted Act/amending-Act text because s 28(1) makes commencement proclamation-dependent. Proclamations are excluded from the permitted substantive source corpus; no commencement date is imported.

## Acceptance

- [x] Parent and two sibling source units identified.
- [x] Paragraph (a) maps to see OR hear; paragraph (b) maps to experience-effects.
- [x] Shared intentionality and under-18 qualification retained in the existing predicate.
- [x] Exact-image theorem and active-core projection.
- [x] Executable Main inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
