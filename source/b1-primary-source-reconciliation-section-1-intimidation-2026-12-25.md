# B1 primary-source reconciliation — section 1 “intimidation”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “intimidation”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 12; original Act 116 of 1998, GG 19537, printed p. 6  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** source hierarchy reconciled; four alternative routes and shared compulsion-intent condition represented; exact-head CI pending.

## 1. Version and source operation

The original definition was a single threat/fear formulation. Act 14/2021 s 2 substitutes the section 1 definition in full and replaces intimidation with four paragraphs (a)–(d), followed by a concluding condition. The new paragraphs are alternatives, not cumulative requirements.

The current definition's structure is:
- (a) physical violence or damage to property belonging to the complainant or any other person;
- (b) threats of physical violence or property damage concerning the complainant or any other person;
- (c) deprivation of liberty, or threat of deprivation, concerning the complainant or any other person; or
- (d) conveying a threat, or causing the complainant to receive a threat, which induces fear of physical violence or property damage concerning the complainant or any other person through electronic communication.

The concluding condition applies to all four alternatives: the conduct must be intended to compel the complainant either to abstain from something they have a lawful right to do, or to do something they have a lawful right to abstain from doing.

## 2. Formal representation

`IntimidationRoute` now represents the four paragraphs as alternatives, retaining the target person/property owner as an explicit identity. The paragraph (d) constructors alone require both electronic conveyance and induced fear in the complainant. The shared `intentToCompelLawfulActOrAbstention` condition is conjoined after route qualification and therefore applies to every paragraph.

The model deliberately does not require the target of physical violence, property damage or liberty deprivation to be the complainant: the enacted text expressly includes “any other person”. The paragraph (d) fear condition, by contrast, is specifically linked to the complainant.

## 3. Regressions

Positive examples cover all four paragraphs (including the two distinct paragraph (d) fear subjects). Negative examples reject paragraph (d) without electronic conveyance, reject paragraph (d) without fear induced in the complainant, and reject completed physical violence where the concluding compulsion intent is absent.

The model records evidence-backed propositions; it does not itself decide whether violence occurred, a threat was conveyed, fear was induced, or the required intent existed.

## 4. Acceptance

- [x] Validate one definition parent with four sibling alternatives.
- [x] Preserve the “complainant or any other person” target scope for paragraphs (a)–(c) and the threatened harm in (d).
- [x] Confine electronic-conveyance and induced-fear requirements to paragraph (d).
- [x] Apply the concluding lawful-act/abstention compulsion intent to all four routes.
- [x] Add positive and negative route regressions.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent South African legal review of the Gazette page-image/text-layer reconciliation and semantic application.

**This closes a bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**


## U-266 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L426:intimidation` has four paragraph children (a)–(d), mapped to eight concrete route kinds: physical violence/property damage; threats of physical violence/property damage; deprivation/threat of liberty deprivation; and electronic threats of physical violence/property damage inducing fear. The common intent to compel the complainant to do or abstain from a lawful act remains a shared condition across all eight routes.

The two electronic-threat modes and two compelled-choice values remain internal typed inventories, not additional statutory paragraph units.

Implementation: `DVAActOnly/IntimidationSourceUnits.lean`, active-core exact-image projection and executable Main inventory. Exact-head full CI pending.
