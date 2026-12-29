# DVA section 1 sexual harassment — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “sexual harassment”, substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 16. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition record: `source/dva-section1-sexual-harassment-2026-12-27.md`; electronic-disclosure join: `source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md`.

## Source-first semantic check

The definition has four alternative routes: unwelcome sexual attention with actual/constructive knowledge; unwelcome conduct or communication of the specified nature with the specified effect; an implied/expressed reward promise conditional on a sexually oriented request; or an implied/expressed threat of reprisal or actual reprisal for refusal of a sexually oriented request.

Every route binds the actor to the respondent and the target to the complainant. Paragraph (b) preserves six conduct kinds, explicit/implicit expression, three content-nature alternatives and the offending/intimidating/humiliating effect. The related-person content route requires a DVA-defined related person linked to the same complainant. For electronic communications disclosed to the complainant, the typed electronic communication must satisfy the DVA section 1 disclosure/service predicate and the distinct recipient fact must establish disclosure to the complainant. Ordinary communications sent or delivered are not forced through the electronic-communication predicate.

## Act-only operative consumer

Direct symbol search identifies two operative composition points:
1. The section 1 domestic-violence umbrella, which maps the sexual-harassment constructor to its statutory form, binds the complainant identity and delegates to the typed predicate.
2. Section 7(1)(a), which permits the protection order to prohibit the respondent from committing or attempting an act of domestic violence. `DVAActOnly/Section7ProhibitionRoutes.lean` binds the same complainant, requires the typed form predicate, and where the evidence carries an actor identity requires that actor to be the respondent.

Existing positive/negative regressions exercise the s 7(1)(a) consumer: a qualifying unwelcome-sexual-attention route is accepted; respondent identity substitution is rejected. The s 7(1)(b) helper route is separately tested and does not allow a sexual-harassment actor to be silently substituted as an enlisted helper.

The paragraph (b) electronic-disclosure join has its own positive and negative regressions and passed exact-head full CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723), including the typed service/disclosure gate and core projection.

## Boundary

No external statute, regulation, policy, workplace rule, consent doctrine or case-law test is imported. Implied and expressed modes remain distinct; actual reprisal remains distinct from a threatened reprisal.

## Verification

The s 7(1)(a) consumer tests are in the Act-only module `DVAActOnly/Section7ProhibitionRoutes.lean`; the typed paragraph (b) electronic disclosure join is accepted at run 52277988723. No new code change is made in this audit increment.
