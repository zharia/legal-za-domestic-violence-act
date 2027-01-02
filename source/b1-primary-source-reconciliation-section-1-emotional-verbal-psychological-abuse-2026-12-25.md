# B1 primary-source reconciliation — section 1 “emotional, verbal or psychological abuse”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “emotional, verbal or psychological abuse”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 10–11  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** source hierarchy, typed example mapping and exact-head Lean verification validated; independent South African legal review remains open.

## 1. Source hierarchy and version operation

The exact original/current collation is in `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`. Act 14/2021 s 2 substitutes section 1 in full. The current heading uses “or”, not the original “and”. The definition is one unnumbered parent with eight top-level paragraph children, (a)–(h), all introduced by “including”.

The substituted opening standard is degrading, manipulating, threatening, offensive, intimidating or humiliating conduct which causes mental or psychological harm to the complainant. The amendment removes the original “pattern of” requirement and removes “repeated” from the relevant original examples. It adds paragraphs (d)–(h), concerning property damage in close vicinity, harm or threats to harm an animal whose welfare affects the complainant, non-consensual disclosure of sexual orientation/private information, threats involving another person's death/injury or property damage, and threats of suicide or self-harm.

The original wording applied from 15 December 1999 until 13 April 2023; the substituted wording applies from 14 April 2023.

## 2. Canonical B1 hierarchy

Canonical parent: `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse`.

Eight sibling children:
- `DVA:s-1:L328:a` — insults, ridicule or name-calling;
- `DVA:s-1:L330:b` — threats to cause emotional pain;
- `DVA:s-1:L332:c` — obsessive possessiveness/jealousy constituting a serious invasion of privacy, liberty, integrity or security;
- `DVA:s-1:L335:d` — wilful property damage/destruction in close vicinity;
- `DVA:s-1:L337:e` — harm or threats to harm an animal whose welfare affects the complainant;
- `DVA:s-1:L340:f` — non-consensual disclosure/threatened disclosure of sexual orientation or other private information;
- `DVA:s-1:L343:g` — threats involving death/injury of another person or damage to another person's property;
- `DVA:s-1:L346:h` — threats to commit suicide or self-harm.

The list is illustrative because it is introduced by “including”; it must not be treated as an exhaustive list of conduct capable of satisfying the opening standard.

## 3. Current semantic model and open mapping

`EmotionalAbuseFacts` now models the substituted opening standard and the express mental/psychological-harm condition. Its optional `illustrativeEvidence` field carries one of eight typed examples. `EmotionalAbuseIllustrationQualifies` preserves the example-specific conditions: serious invasion for (c), close vicinity for (d), animal-welfare relevance for (e), non-consent and private-information character for (f), and the specified threat target for (g). The examples (a), (b) and (h) retain their respective conduct/threat facts.

Each illustration is linked to the same complainant identity carried by `EmotionalAbuseFacts`. Paragraphs (d) and (e) additionally bind the close-vicinity and animal-welfare relation to that complainant. The optional route is not a mandatory gateway: the opening standard and mental/psychological harm remain the general predicate, and the illustrative list remains non-exhaustive. The evidence model does not itself decide whether the underlying factual propositions are proven; those remain evidence-backed inputs.

## 4. Acceptance

- [x] Validate one definition parent and eight sibling paragraph children.
- [x] Reconcile heading, opening standard, deleted repetition/pattern qualifiers and 2021 additions.
- [x] Preserve the non-exhaustive “including” construction.
- [x] Confirm the current general model's mental/psychological-harm condition.
- [x] Add typed evidence annotations for all eight examples and their individual qualifiers.
- [x] Keep the illustrative list optional/non-exhaustive in the predicate.
- [x] Bind each illustration to the same complainant; bind close-vicinity and animal-welfare relationships to that complainant.
- [x] Exact-head full Lean CI, including executable model inventory — run 51998406451, code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`.
- [ ] Independent South African legal review.

**The bounded B1 source hierarchy and typed example-level semantic mapping are implemented and exact-head CI-verified; independent legal review remains open.**


## 5.1 Exact-head acceptance — 26 December 2026

The full Lean workflow passed on code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`: run [51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451). Both the pinned Lean build and executable model inventory passed. This verifies the typed eight-example mapping and the general opening-standard predicate in the current formalisation. It does not constitute independent legal review or establish the truth of underlying factual evidence.


## 6. Act-only audit and current exact-head acceptance — 28 December 2026

The Act-only module `DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean` was reviewed against the enacted definition and its exact collation. The heading is correctly “emotional, verbal **or** psychological abuse”. The opening test retains the six conduct descriptors and the express requirement that the conduct be towards the complainant and cause mental or psychological harm. The eight paragraph examples remain optional and non-exhaustive; their typed evidence conditions preserve the individual statutory qualifiers, including serious invasion, close vicinity, animal-welfare effect, non-consent/private information and the specified threat target. No “pattern” or “repeated” requirement is reintroduced. A further negative regression now rejects conduct not towards the complainant even where harm is asserted.

The Act-only core exposes the general harm predicate and the executable inventory reports all six conduct classes and eight examples. Exact-head full CI [52182373445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182373445) passed at `c8714f2392f17f32ed3d5e18a5484394338316d8`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory. This is a bounded source/model audit, not independent legal review.


## U-262 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse` and eight labelled examples (a)–(h) are mapped to eight distinct optional illustration kinds. The six general conduct descriptors remain a separate inventory; no listed illustration is converted into a mandatory element. The two animal kinds are retained as a qualifier within illustration (e), not misclassified as additional statutory source units.

Implementation: `DVAActOnly/EmotionalAbuseSourceUnits.lean`, active-core exact-image projection and executable Main inventory. Exact-head full CI pending.
