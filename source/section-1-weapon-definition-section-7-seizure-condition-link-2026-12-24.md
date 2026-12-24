# DVA section 1 weapon definition → section 7(2)(a)(i) seizure condition

**Review date:** 24 December 2026  
**Checklist:** A5 — definitions and interpretive provisions  
**DVA anchors:** s 1(1), definition of “weapon”; s 7(2)(a)(i); s 9  
**Primary source:** Act 14 of 2021 s 2 (substituted definition of “weapon”) and s 13(a) (substituted s 7(1)–(2)), GG 45824, 28 January 2022, printed pp. 16 and 44–48; both amendments effective 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Existing source records:** `source/section-1-omitted-arm-dangerous-weapon-stalking-exact-collation.md`, `source/section-7-exact-gazette-collation.md`, `source/section-9-exact-gazette-collation.md`.

## Statutory relationship

Section 7(2) permits the court to impose additional conditions it considers reasonably necessary to protect and provide for the complainant's safety, health or wellbeing. One listed condition is an order to seize any weapon in the respondent's possession or under the respondent's control, as contemplated in s 9.

The defined term is not merely descriptive here: the s 7 condition uses the s 1 “weapon” category. The substituted definition has two alternatives:

- paragraph (a): the six Firearms Control Act-referenced categories, subject to the external classification input already represented in `IsDvaWeapon`;
- paragraph (b): another object likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault.

The link must not collapse this definition into “firearm”, nor treat the court's prospective condition as proof that seizure has actually occurred.

## Lean implementation

`DomesticViolence/ProtectionOrders.lean` now defines:

- `Section7WeaponSeizureConditionFacts`: whether the court imposes the weapon-seizure condition, reasonable necessity, respondent possession/control, and the respondent/item identity tokens;
- `Section7WeaponDefinitionLink`: joins those condition facts to `WeaponDefinitionEvidence` and the defined weapon's identity;
- `Section7WeaponDefinitionLinkedCompliant`: when the condition is imposed, requires reasonable necessity, respondent possession/control, the same respondent, the same weapon identity, and satisfaction of the applicable s 1 definition limb.

Projection theorems expose the definition, possession/control and identity requirements. The condition remains discretionary: when it is not imposed, the definition evidence and seizure-condition gates are not activated.

The later s 9 event chain remains separate. This s 7 link does not assert that SAPS has seized the item, that the court's s 9(1) evidentiary trigger has been met, or that the post-seizure s 9(2)–(3) custody steps have occurred. Those remain separately represented by the existing s 9 models and `Section9WeaponDefinitionLink`.

## Regressions

`DomesticViolence/Verification.lean` now tests:

- a qualifying paragraph (a) weapon in the respondent's possession/control;
- a qualifying paragraph (b) residual object;
- rejection of a paragraph (a) item without the FCA classification input;
- rejection where respondent possession/control is absent;
- rejection where the possession record identifies a different respondent;
- rejection where definition evidence and the condition identify different items;
- rejection where an imposed condition is not reasonably necessary; and
- the no-condition boundary, which does not demand seizure evidence.

These are model-level evidence and correlation checks. They do not authenticate a real-world item, prove possession, or decide the court's evaluative judgment.

## Disposition and limits

This closes one bounded A5 definition-to-consumer link for s 7(2)(a)(i). A5 remains **Partial**: other defined-term consumers, incorporated-enactment versioning, historical application and source-unit reconciliation remain open. A1/A2 source reconstruction and A3 commencement evidence remain distinct gates. Independent South African legal review remains outstanding.

**Code head at handoff:** `d5d58a7a91e0bcae77bdea579c082637c1328d98`. Exact-head full CI [51624614987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51624614987) passed for code head `d5d58a7a91e0bcae77bdea579c082637c1328d98`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
