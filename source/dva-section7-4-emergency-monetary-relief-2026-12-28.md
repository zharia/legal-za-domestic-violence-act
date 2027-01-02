# DVA section 7(4) — emergency monetary relief order — Act-only formalisation — 28 December 2026

## Statutory anchor and version

- DVA s 7(4), original Act 116 of 1998, GG 19537, printed folio 10.
- The subsection is retained by Act 14 of 2021 s 13; the amendment collation records that s 7(4) is not substituted or otherwise altered by that amendment.
- The relevant defined term, “emergency monetary relief”, is substituted by Act 14 of 2021 s 2. Its two limbs are formalised in `DVAActOnly/EmergencyMonetaryRelief.lean`.

The operative s 7(4) rule is: the court may order the respondent to pay emergency monetary relief, having regard to the financial needs and resources of the complainant and respondent; the order has the effect of a civil judgment of a magistrate's court.

## Lean model

Added `DVAActOnly/Section7EmergencyMonetaryRelief.lean` and imported it into `DomesticViolenceActCore.lean`.

- `DVASection7EmergencyMonetaryReliefOrderMayBeMade` composes the s 7(4) power with a qualifying s 1 relief item, the same complainant identity, the same respondent identity on the maintenance limb, and regard to the financial needs/resources of both parties. The maintenance beneficiary is now also bound to a qualifying DVA section 1 protected-person class: child (under 18), person with a disability (DVA-defined impairment/severity/function limitation), or older person (opaque qualification under the referenced definition).
- `DVASection7EmergencyMonetaryReliefOrderIssued` keeps the court's discretionary exercise separate from the conditions under which an order may be made.
- `DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence` preserves the no-order/no-relief-evidence boundary.
- An issued order is assigned only the expressly stated effect: `civilJudgmentOfMagistratesCourt`.

For compensation, s 1 does not supply a respondent identity within the compensation facts, so no extra respondent-identity condition is invented for that limb. For maintenance, the section 1 definition expressly identifies the respondent owing the duty of care; that identity is bound to the respondent in the s 7(4) order facts. The pending maintenance-proceedings condition remains opaque under the DVA's external cross-reference. No Maintenance Act content is imported.


### Child definition projection

The section 1 maintenance-beneficiary model now exposes the child branch directly: when the beneficiary class is `.child`, the qualifying evidence must be `.child age` with age below 18. The theorem is `dva_s1_emergency_maintenance_child_beneficiary_requires_under_18`; a negative age-18 regression is included. This supplements the existing s 7(4) order composition without adding a new s 7(4) condition.

The initial proof attempt failed in CI [52225335232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225335232); corrected proof at code head `8147b92f70e75cf57fd56e28ead60650d8365ca7` passed exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242).

## Regressions

Positive cases cover compensation and maintenance orders. The maintenance beneficiary regressions cover all three DVA classes: under-18 child, qualifying disability and opaque older-person qualification. Negative cases reject age 18, absent functional limitation, an unqualified older-person input and a class/evidence mismatch. Other negative cases reject a mismatched complainant, a mismatched maintenance respondent, and failure to have regard to the financial needs/resources of both parties. Separate boundaries show that a court may decline to order relief despite a qualifying candidate, and that a no-order/no-evidence case does not require a relief category. An attempted order without relief evidence is rejected. The issued-order effect is proved.

## Current active-core lifecycle refinement — 2 January 2027

The s 7(4) component predicate remains local to the relief conditions and discretionary choice. The complete route now additionally uses `DVASection7EmergencyMonetaryReliefLifecycleCompliant`, and the active-core civil-judgment-effect projection requires that full composition. See `source/b2-u378-s7-4-civil-effect-requires-lifecycle-2027-01-02.md`.

## Verification history

- Initial core integration commit `5d28f61d4f7b0e80caa01b9ca4ab12a1198b96a3`: full Lean build passed; executable inventory failed in the concurrently added s 5B direction-gateway consumer. The failure was in opaque predicate projections and missing unfolding in that independent module, not in this s 7(4) module.
- The s 7(4) model was refined to make relief optional and preserve the no-order boundary in commit `61b35db73d6de3e7cfe1a0420e013a7c4a69dd11`.
- The s 5B gateway projection correction is committed as `d4001b4af74f23b039b6341cfc743bba705f5248`. Exact-head full CI is pending; no acceptance is claimed yet.

## Scope boundary

Only DVA s 1's defined term and DVA s 7(4) are formalised here. The Maintenance Act remains an uninterpreted cross-reference. No external procedure, eligibility rule, enforcement mechanism or court jurisdiction rule is imported.


## A5 same-beneficiary identity audit — 29 December 2026

The source wording in paragraph (b) refers to one child, person with a disability or older person: that beneficiary is in the complainant's care and is the person to whom the respondent owes a duty of care. The earlier Act-only structure carried `beneficiaryIdentity` but its `DVASection1ProtectedPersonEvidence` field had no identity join. A qualifying class/evidence pair could therefore be attached to a different beneficiary.

Added `beneficiaryEvidenceIdentity` and require it to equal `beneficiaryIdentity`. Added a projection theorem and a negative regression where all maintenance conditions are satisfied but the evidence identity is substituted. The s 7(4) order module also has a negative order-level regression; its positive maintenance fixture binds the same beneficiary evidence. The core now exposes the identity projection. The external Maintenance Act proceedings condition and Older Persons Act qualification remain opaque.

Code changes: `DVAActOnly/EmergencyMonetaryRelief.lean`, `DVAActOnly/Section7EmergencyMonetaryRelief.lean`, `DomesticViolenceActCore.lean`; commits `ab5c99f285ec667101d7a64e10b2645a5f0a8795`, `294d58fe6ed4f4f6259ea7efe77e5fa99aa1ac49`, `a9fa2e754f6fc4ae72d1631bb53156c8ef0994f4`, `44f048a3d9e38bdd1c4794a315ee68fea43a26d0`, `cc649d0d6dd71cb147b23b9864a5007750770622`. The initial identity-only code head `a9fa2e754f6fc4ae72d1631bb53156c8ef0994f4` passed exact-head full CI [52420040606](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420040606). Subsequent s 7(4) party-identity hardening is in progress; exact-head full CI pending.

## A5 same-party financial-needs audit — 29 December 2026

Section 7(4) requires regard to the financial needs and resources of both the complainant and respondent. The former model represented this with a single proposition, which did not structurally identify whose needs were considered. Added separate `financialNeedsComplainantIdentity` and `financialNeedsRespondentIdentity` fields and require each to match the corresponding parties in the s 7(4) order facts. A projection theorem exposes both equalities, and a negative regression rejects consideration attributed to a substituted complainant identity. The no-order/no-relief-evidence boundary remains unchanged.

Code commits: `81d6968a3f53f9571157c6b0cc83a3502d1faa58`, `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`. Exact-head full CI pending; this s 7(4) increment is not yet accepted.


**Acceptance:** exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed all stages at code head `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The same-beneficiary evidence join and same-party financial-needs identity joins are accepted.


## DVA court-definition composition — 29 December 2026

A focused Stage 1 review found that the s 7(4) order facts represented the court's discretion and financial considerations but did not explicitly qualify the decision-maker under the DVA's section 1 definition of “court”. The s 7(4) text assigns the power to “the court”; the DVA definition therefore governs that actor. The model now imports `DVAActOnly.Court`, carries both the order's court identity and the section 1 court facts, requires those identities to match, and requires `DVASection1CourtQualifies`. The new projection theorem is `dva_s7_4_order_requires_DVA_qualified_court`.

All s 7(4) order fixtures now provide a DVA-qualified court. Separate negative regressions reject (1) a mismatch between the court named by the order and the court facts, and (2) a family-court-only fact pattern that does not satisfy the currently modelled district magistrates' court text. The latter uses the section 1 current-text predicate; the effective interval of the Act 14/2021 substitution remains unresolved because its commencement depends on excluded material. The model does not assert an actual commencement date or import Magistrates' Courts Act criteria.

Code commits: `70e8539d738638545f400c501d0b4f22cce6917f` and `5f15d27798d199879badcfb747391847fc4260ba`. The first exact-head run [52612116700](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612116700) failed during module compilation because nested anonymous court-fact records in the fixtures were parsed incorrectly; the full library otherwise compiled. The first corrective commit `e6886cb1cd39f3bcdc05efd518b984d96fe1b256` introduced typed fixture constructors but missed eleven repeated literals and left two simplification obligations; exact-head run [52612460910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612460910) exposed both defects. Commit `3601f2982a99d160ffd14c1fa3e625a96c0f213b` replaces all twelve remaining district-court literals with the typed constructor and unfolds the section 1 court predicates in the regressions. Exact-head full CI [52612779551](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52612779551) is queued. This increment is not accepted until all gates, including executable inventory, pass. The section 7(4) source anchor remains original Act 116, GG 19537, printed folio 10, retained by Act 14/2021 s 13; see `source/section-7-exact-gazette-collation.md`.


## Acceptance — section 7(4) DVA court qualification

Corrective code head `d6df3c43fe918b73086f22a052ebc1ad35a86110` passed exact-head full CI [52613079252](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52613079252). All gates passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The accepted bounded increment requires the s 1 DVA-qualified court and same court identity for s 7(4) orders, with distinct negative regressions for court identity mismatch and a family-court-only fact pattern under the current s 1 text. The two earlier failed runs and their fixture/proof corrections remain documented above. This accepts only the court-qualification refinement; it does not close AR-051, the full s 7 route audit, Stage 1, or the whole Act.
