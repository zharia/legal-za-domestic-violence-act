# B1 semantic increment — section 1 “physical abuse”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “physical abuse”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 14  
**Commencement:** unresolved within the permitted source corpus; Act 14/2021 s 28(1) makes commencement proclamation-dependent, and proclamations are excluded from substantive source use  
**Status:** four inclusive limbs represented; substance/consent distinctions retained; complainant identity linked to incident target; exact-head CI pending.

## 1. Enacted structure

Act 14/2021 changes the original formulation (“means any act or threatened act of physical violence”) to an inclusive definition, “includes—”, with four top-level limbs:
- (a) physical violence or threats of physical violence towards a complainant;
- (b) deprivation of the complainant's liberty or threat to do so;
- (c) administration, attempted administration or threatened administration of one of three statutory substance classes to a complainant without consent; and
- (d) withholding or threatening to withhold a complainant's medication.

Paragraph (c)'s three substance classes are distinct: a drug as defined in the Drugs and Drug Trafficking Act; a Scheduled substance under the Medicines and Related Substances Act that affects or may affect judgement/decision-making or is harmful to health/wellbeing; and any chemical or other substance harmful to health/wellbeing. The absence-of-consent phrase governs the three administration verbs and all three substance classes. It does not qualify paragraphs (a), (b) or (d).

## 2. Formal representation and identity join

The existing `PhysicalAbuseMechanism` retains the separate violence, threat, liberty, administration, attempted/threatened administration and medication-withholding routes. `PhysicalAbuseSubstanceClass` keeps the three statutory substance categories distinct. `PhysicalAbuseQualifies` applies absence of consent and a specified substance class only to the paragraph (c) administration family; it does not impose those conditions on the other limbs.

This increment adds `complainantIdentity` to `PhysicalAbuseFacts` and makes the section 1 form-evidence target projection require that identity to equal the incident target. A fact record about one complainant can no longer be reused to qualify another person's incident.

## 3. Regressions

Existing positive and negative tests continue to cover physical violence, direction away from the complainant, attempted drug administration, scheduled-substance qualification, consent, and missing substance class. A new composition regression rejects an otherwise qualifying physical-abuse record where its complainant identity differs from the incident target.

## 4. Acceptance

- [x] Preserve the inclusive “includes” character of the definition.
- [x] Preserve all four top-level limbs and the three paragraph (c) substance classes.
- [x] Keep non-consent confined to paragraph (c).
- [x] Bind physical-abuse evidence to the incident target identity.
- [x] Add identity-mismatch rejection.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent South African legal review.

**This is a bounded B1 semantic increment, not closure of the full definition or the Act.**


## U-261 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L460:physical-abuse` has four top-level paragraph units (a)–(d). They map to the nine existing mechanisms in four groups: physical violence/threat; deprivation of liberty/threat; administration/attempt/threat of a qualifying substance; and withholding/threatening to withhold medication. Paragraph (c) has three nested source units, each mapped to its own DVA-listed substance class.

The open-ended `otherIncluded` mechanism remains separate from the nine enumerated mechanisms. The no-consent condition remains confined to the paragraph-(c) substance route; it is not applied to medication withholding. Existing complainant-direction and same-target joins remain unchanged.

Implementation commit: `4081aba88a977797b639634c6347b6b0e773a17e`. Exact-head full CI [53271888949](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271888949) passed at implementation head `4081aba88a977797b639634c6347b6b0e773a17e`, including executable model inventory. Documentation-synchronised exact-head CI [53272079545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272079545) passed. U-261 is accepted.
