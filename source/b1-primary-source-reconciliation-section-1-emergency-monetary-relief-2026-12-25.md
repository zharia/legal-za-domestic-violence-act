# B1 primary-source reconciliation — section 1 “emergency monetary relief” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “emergency monetary relief”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 10–11; original Act 116 of 1998, GG 19537, printed p. 5  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** source hierarchy and principal element structure reconciled; non-exhaustive loss route and beneficiary-age gates added; exact-head CI pending.

## 1. Source hierarchy and version operation

The exact original/current collation is recorded in `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`. Act 14/2021 s 2 substitutes section 1 in full. The current definition has one unnumbered parent with two top-level paragraph children:

- **(a) compensation** for monetary losses suffered before or at the time a protection order is issued as a result of domestic violence; and
- **(b) maintenance** of a child, person with a disability or older person in the complainant's care, where the respondent owes a duty of care, pending finalisation of maintenance proceedings under the Maintenance Act.

Paragraph (a) contains seven nested subparagraphs: (i) loss of earnings; (ii) medical, optical, dental and related expenses; (iii) relocation and accommodation; (iv) household necessities; (v) education; (vi) transportation; and (vii) psychosocial services and counselling. These are children of paragraph (a), not siblings of paragraph (b).

The 2021 amendment expands the timing from losses at the time of issue to losses before or at issue, adds and revises categories, and creates a distinct maintenance limb. The original wording applied from 15 December 1999 until 13 April 2023; the substituted wording applies from 14 April 2023.

## 2. Element-level disposition

**Compensation limb (a):**
- the loss must be suffered before or at the time of issue of the protection order;
- the loss must result from domestic violence; and
- the listed loss categories are illustrative because the statute says “including”.

The model retains the seven named categories and now includes `otherMonetaryLoss`, requiring an externally supported characterisation that the loss falls within the statutory compensable meaning. It does not invent an eighth statutory category or remove the timing/causation conditions.

**Maintenance limb (b):**
- the beneficiary must be a child, person with a disability or older person;
- the beneficiary must be in the complainant's care;
- the respondent must owe that beneficiary a duty of care; and
- maintenance proceedings under the Maintenance Act must be pending finalisation.

The model now binds the selected beneficiary category to its own status evidence: child under 18; disability under the DVA definition; or older-person status under the current Older Persons Act age definition. The older-person thresholds remain male 65 and female 60; the 2025 amendment is not applied before commencement. The beneficiary-specific evidence is held in the same `EmergencyMaintenanceFacts` record as the care, duty and proceedings facts.

## 3. Semantic boundary and open questions

The compensation category list is not exhaustive. The maintenance beneficiary classes are represented as the three express statutory classes; the model does not add a fourth beneficiary category.

The age evidence is evaluated at the relevant relief assessment date. The precise temporal point at which beneficiary status is assessed, and how an age transition during pending proceedings affects the relief, remain matters for independent legal review. The model does not determine whether a respondent owes a duty of care or whether maintenance proceedings are in fact pending; these remain evidence-backed inputs.

## 4. Acceptance

- [x] Validate one definition parent, two top-level limbs, and seven paragraph (a) subparagraphs.
- [x] Preserve compensation timing and domestic-violence causation.
- [x] Preserve the non-exhaustive “including” list through an open additional-loss route.
- [x] Preserve maintenance beneficiary care, respondent duty and pending-proceedings conditions.
- [x] Bind child, disability and older-person beneficiaries to their statutory status evidence.
- [x] Add positive/negative regressions for open loss and child/older-person age boundaries.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent legal review of the open compensable-loss meaning and maintenance-beneficiary assessment date.

**This closes one bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**


## U-287 source-unit hierarchy mapping — 2 January 2027

The new `DVAActOnly.EmergencyMonetaryReliefSourceUnits` module maps the canonical parent `DVA:s1-def:L301:emergency-monetary-relief`, its compensation and maintenance limbs, and the seven paragraph-(a) subparagraphs. The inventory contains ten exact source nodes. The `otherMonetaryLoss` model constructor remains an open-texture qualification route and is not counted as an enacted child. Source record: `source/stage1-section1-emergency-monetary-relief-source-units-2027-01-02.md`. Implementation commit `9d160414bcc415633276e3604bc445f9268d8a79`; exact-head full CI [53282141034](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53282141034) has completed the full build and is executing the model inventory. This source-unit mapping does not close A5's full per-use audit or the independent legal-review hold.
