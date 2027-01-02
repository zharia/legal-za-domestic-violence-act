# B1 primary-source reconciliation — section 1 “spiritual abuse” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “spiritual abuse”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 17  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** three-route model and actor/target binding implemented; exact-head CI pending.

## 1. Source hierarchy

Act 14/2021 s 2 introduces the current definition as one unnumbered parent beneath s 1(1), with three top-level paragraph children:
- (a) advocating hatred against the complainant because of their religious or spiritual beliefs, where that advocacy constitutes incitement to cause harm to the complainant;
- (b) preventing the complainant from exercising the constitutional rights to freedom of conscience, religion, thought, belief and opinion, including external manifestation of religious or spiritual convictions and beliefs; **or**
- (c) manipulating the complainant's religious or spiritual convictions and beliefs to justify or rationalise abuse of the complainant.

The three paragraphs are alternatives. Paragraph (a)'s religious/spiritual-belief nexus and incitement-to-harm condition are cumulative. Paragraph (b)'s listed freedoms and external manifestation are alternative protected interests. Paragraph (c) requires the manipulation to be for justification or rationalisation of abuse.

## 2. Formal representation

`SpiritualAbuseMechanism` selects one of the three statutory routes. `SpiritualAbuseQualifies` requires the selected route to be directed at the complainant and then applies its route-specific conditions:
- (a): hatred advocated because of religious/spiritual beliefs **and** advocacy constituting incitement to cause harm;
- (b): at least one typed `SpiritualFreedomInterest` (conscience, religion, thought, belief, opinion or external manifestation);
- (c): manipulation of beliefs to justify or rationalise abuse.

The model now carries respondent and complainant identities. The composition layer binds the respondent to the incident actor and the complainant to the incident target.

## 3. Regressions and limits

Positive and negative regressions cover the (a) incitement conjunction, the (b) protected-interest alternatives including external manifestation, and the (c) manipulation route. Composition regressions reject respondent/actor and complainant/target mismatches.

The model does not decide whether a belief is genuinely religious or spiritual, whether a particular practice constitutes external manifestation, or whether conduct amounts to manipulation or incitement. Those are evidence-backed and legally reviewable questions.

## 4. Acceptance

- [x] Validate one definition parent and three sibling paragraph children.
- [x] Preserve the (a) belief nexus AND incitement requirement.
- [x] Type the constitutional freedoms and external-manifestation alternatives in (b).
- [x] Preserve the distinct manipulation-to-justify/rationalise-abuse route in (c).
- [x] Bind respondent and complainant identities to incident actor and target.
- [x] Add positive, negative and identity regressions.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent South African legal review.

**This closes one bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**


## U-264 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L551:spiritual-abuse` and three paragraph children are mapped bijectively to the three existing DVA-only mechanisms: advocacy of hatred constituting incitement; prevention of constitutional freedom; and manipulation of beliefs to justify or rationalise abuse. The six freedom interests remain a typed qualification inventory within paragraph (b), not six additional source units.

Implementation: `DVAActOnly/SpiritualAbuseSourceUnits.lean`, active-core exact-image projection and executable Main inventory. Exact-head full CI pending.


## U-264 verification

Implementation head `7e7ac557dea63036188a005fd4425c3a342f3a79` passed exact-head full CI [53272661524](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272661524), including executable model inventory. Documentation-synchronised exact-head CI remains pending.
