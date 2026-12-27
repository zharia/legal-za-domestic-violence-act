# B1 primary-source reconciliation — DVA section 1 "weapon"

**DVA anchor:** s 1(1), definition of "weapon"  
**Amendment:** Act 14 of 2021 s 2, substituting s 1 in full  
**Exact-text record:** `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`, §4  
**Status:** exact Gazette/current-transcription match; Act-only semantic module accepted in exact-head full CI 52175429146.

## Enacted hierarchy

One definition parent with two top-level paragraph alternatives:

- (a) six enumerated categories, each qualified by the external Firearms Control Act 2000 s 1 definition;
- (b) any other object meeting the DVA's likelihood condition if used to commit an assault.

Paragraph (b) expressly excludes an object referred to in paragraph (a). Its harm threshold is disjunctive: likely to inflict grievous bodily harm OR likely to inflict a dangerous wound if used to commit an assault. The two outcomes are represented as separate propositions.

## Formalisation boundary

`DVAActOnly/Weapon.lean` contains six paragraph (a) constructors and one residual paragraph (b) constructor. The Firearms Control Act s 1 qualification is opaque; no Firearms Control Act text or legal test is imported. Paragraph (b) is represented by the DVA's own likelihood condition. The two routes are disjoint by construction.

## Regression coverage

All six paragraph (a) categories with opaque qualification; residual object with and without the likelihood condition; and exact item identity support for later Act-only consumer links.


Exact-head full CI [52175429146](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175429146) passed at `4a6e61105711c905d1f0cfe56649d29336325498`.
