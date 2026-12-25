# B1 primary-source reconciliation — section 1 “emotional, verbal or psychological abuse”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “emotional, verbal or psychological abuse”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 10–11  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** source hierarchy and version operation validated; example-level semantic mapping remains open.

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

`EmotionalAbuseFacts` currently models the substituted opening standard and the express mental/psychological-harm condition. It does not yet represent the eight illustrative paragraph children as separate typed evidence annotations or encode their individual internal qualifiers (especially the serious-invasion condition in paragraph (c), the close-vicinity condition in (d), the animal-welfare condition in (e), and the consent/privacy conditions in (f)).

This note therefore validates source hierarchy and the broad predicate, but does **not** claim full B1 element-level completion for (a)–(h). The next model increment should preserve the examples as non-exhaustive evidence annotations without making any one example a mandatory element of the general definition.

## 4. Acceptance

- [x] Validate one definition parent and eight sibling paragraph children.
- [x] Reconcile heading, opening standard, deleted repetition/pattern qualifiers and 2021 additions.
- [x] Preserve the non-exhaustive “including” construction.
- [x] Confirm the current general model's mental/psychological-harm condition.
- [ ] Add typed evidence annotations for the eight examples and their individual qualifiers.
- [ ] Ensure the illustrative list remains optional/non-exhaustive in the predicate.
- [ ] Exact-head full Lean CI after the next semantic increment.
- [ ] Independent South African legal review.

**This closes a bounded B1 source hierarchy only; the example-level semantic mapping remains open.**
