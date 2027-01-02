# Section 1 “respondent” — parent, two alternative routes and common-object continuation

**Issue:** U-269  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L509:respondent`  
**Child routes:** `DVA:s-1:L512:a`, `DVA:s-1:L514:b`  
**Common-object continuation:** `DVA:s1-def:L516:common-object`  
**Implementation:** `DVAActOnly/RespondentSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Route |
|---|---|
| (a) | respondent committed or allegedly committed an act of domestic violence against the complainant |
| (b) | respondent used or allegedly used a third-party actor to commit or allegedly commit an act of domestic violence against the complainant |
| unnumbered common object | “an act of domestic violence against the complainant” — applies to both (a) and (b), not a third route |

Both paragraph routes share the definition's domestic-relationship gateway. Paragraphs (a) and (b) are alternatives, not cumulative requirements.

## Formalisation and evidence

Added two alternative route source units, canonical IDs, typed route-kind mapping, exact-image theorem, one-entry common-object continuation inventory, and active-core/Main projections. The common-object continuation is explicitly distinguished from the two route alternatives. The active-core projection reuses the existing theorem that respondent qualification requires the domestic-relationship gateway.

No existing respondent/third-party actor predicates or identity joins were changed. Third-party actor's absence of all six domestic-relationship routes, respondent nexus, participation/aiding alternatives and actor/respondent/complainant identity links remain as already formalised.

## Acceptance

- [x] Parent and two alternative paragraph routes identified.
- [x] Common-object continuation separately identified and not counted as a third route.
- [x] Shared domestic-relationship gateway preserved.
- [x] Exact-image theorem and active-core projection.
- [x] Executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53273957156](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273957156) passed. U-269 accepted.
