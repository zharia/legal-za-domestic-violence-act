# DVA section 18(1) — protected prosecutorial decisions — Act-only formalisation — 28 December 2026

## Statutory rule

Section 18(1), as substituted by Act 14 of 2021 s 23(a), prevents a prosecutor from refusing to institute a prosecution or withdrawing a charge in respect of:

1. a contravention of DVA s 17(1)(a); or
2. any offence against a person in a domestic relationship involving either:
   - infliction of grievous bodily harm or a dangerous wound against the complainant or a related person; or
   - a threat with a weapon against the complainant or a related person.

The DVA's section 1 definitions of “related person” and “weapon” are consumed directly. Related-person evidence is bound to the same complainant. Weapon-threat evidence must satisfy the DVA weapon definition: the six firearm-control categories remain opaque external qualifications; the residual-object limb uses the DVA's own grievous-bodily-harm/dangerous-wound likelihood test.

The statutory authorisation alternatives are a Director of Public Prosecutions, or a senior member of the prosecuting authority designated in writing by a DPP. Authority may be general or specific to the case.

## U-096 — trailing authorisation proviso

The authorisation wording appears at the end of the weapon-threat alternative. Its reach beyond that branch is unresolved. The model deliberately preserves both interpretations:

- `DVASection18DecisionPermittedBroad`: provisional broad reading, requiring valid authorisation for refusal/withdrawal in every protected s 18(1) case.
- `DVASection18DecisionPermittedWeaponThreatOnly`: narrow reading, applying the authorisation gate only to the weapon-threat branch of the other-offence limb.

Neither predicate is declared the settled operative interpretation. The existing U-096 legal-review item remains open. No inference about prosecutorial discretion outside the s 18(1) gate is made.

## Implementation

New module: `DVAActOnly/Section18Prosecution.lean`.

Core integration: `DomesticViolenceActCore.lean`.

The module includes:
- both statutory offence classes;
- grievous bodily harm, dangerous wound and weapon-threat aggravators;
- same-complainant related-person qualification using `DVASection1RelatedPersonEstablished`;
- weapon evidence linked to `DVASection1WeaponQualifies`;
- refusal, withdrawal and continuation action classes;
- DPP and written-designated senior-member authorisation alternatives;
- same-authorising-person/DPP/senior-member identity joins; and
- both U-096 readings without choosing between them.

The external NPA Act's office definitions, appointment regime and designation rules remain opaque. The external Firearms Control Act categories remain opaque. No external legal tests or content are imported.

## Regressions

Positive and negative examples cover the s 17(1)(a) route, the other-offence aggravator gate, complainant weapon threat with a DVA-qualified residual weapon, rejection of an unqualified weapon, the senior-member written-designation requirement, and continuation of a prosecution outside the refusal/withdrawal prohibition.

Regression coverage now also includes a related-person weapon-threat route with same-complainant identity, rejection of a substituted complainant identity, and concrete U-096 witnesses showing that the broad and weapon-threat-only readings differ for the s 17(1)(a) route but converge on the weapon-threat branch. DPP identity continuity has a positive and negative regression. The remaining gap is the full exact-head CI gate.

## Source reconciliation

The exact section 18 amendment operations are recorded in `source/section-18-exact-gazette-collation.md`. The authorisation wording and unresolved reach are recorded in `source/section-18-1-authorisation-identity-link-2026-12-23.md`. The implementation follows the current DVA text and does not import the NPA Act.

## Verification

Implementation commits:
- `2813f5812f30f63c7143e147dbcb01f5d8b4b313` — initial section 18(1) model.
- `d3da95a301bb96f5f1fbcc42374304a2747d7578` — continuation proof correction.
- `99539f2f651c04372ed444d38ec522e67713400a` — Act-only core integration.

Final exact-head full CI [52338297511](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338297511) passed at code head `94e4365a67a29c0c0416b2e1f24276ebcbe6186d`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. This head includes the identity-linked authorisation gate and its wrong-DPP regression. Documentation-head full CI [52338331640](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338331640) passed at `94d25857f1f7ce0f34282bbdad11ff9b1922355f`. **Accepted as an Act-only model; U-096 remains open for legal interpretation.**

The first full regression run after adding the positive DPP-authorisation decision fixture found that the executable proof had not unfolded the named fixture. The simplification set now unfolds `s18DppAuthorisationFixture`; no statutory predicate changed. Corrected code head: `befcc5b9523620a38f61ff8f868eb340129ec4bd`. Exact-head full CI pending.

The broad and narrow decision-permission predicates now consume `DVASection18AuthorisationIdentityLink`, not merely an unlinked authorisation fact. A refusal/withdrawal gate therefore accepts only a valid authorisation whose DPP or written-designated senior member is the same person recorded as authorising the prosecutorial decision. A negative regression rejects a mismatched DPP identity. This closes the identity join at the decision point itself, rather than leaving identity validation as a disconnected theorem.
