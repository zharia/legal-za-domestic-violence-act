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

## Verification history

- Initial core integration commit `5d28f61d4f7b0e80caa01b9ca4ab12a1198b96a3`: full Lean build passed; executable inventory failed in the concurrently added s 5B direction-gateway consumer. The failure was in opaque predicate projections and missing unfolding in that independent module, not in this s 7(4) module.
- The s 7(4) model was refined to make relief optional and preserve the no-order boundary in commit `61b35db73d6de3e7cfe1a0420e013a7c4a69dd11`.
- The s 5B gateway projection correction is committed as `d4001b4af74f23b039b6341cfc743bba705f5248`. Exact-head full CI is pending; no acceptance is claimed yet.

## Scope boundary

Only DVA s 1's defined term and DVA s 7(4) are formalised here. The Maintenance Act remains an uninterpreted cross-reference. No external procedure, eligibility rule, enforcement mechanism or court jurisdiction rule is imported.
