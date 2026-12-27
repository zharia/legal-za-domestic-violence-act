# B1 primary-source reconciliation — DVA s 1(1) "emergency monetary relief"

**Anchor:** DVA s 1(1), definition "emergency monetary relief"  
**Amending text:** Act 14 of 2021 s 2, GG 45824, printed folios 10–11  
**Original source:** Act 116 of 1998, GG 19537, printed folio 5  
**Exact collation:** `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`, definition 1  
**Hierarchy:** one unnumbered definition parent with two lettered limbs: (a) compensation; (b) maintenance. Paragraph (a) contains seven roman-numbered categories.  
**Status:** exact source/current-text collation recorded; Act-only model accepted in exact-head full CI 52182187910.

## Paragraph (a) — compensation

The substituted definition requires monetary loss suffered by a complainant before OR at the time of issue of a protection order, as a result of domestic violence. Its seven named expense categories are (i) loss of earnings; (ii) medical, optical, dental and related expenses; (iii) relocation and accommodation; (iv) household necessities; (v) education; (vi) transportation; and (vii) psychosocial services and counselling. "Including" is non-exhaustive; the model retains an open other-monetary-loss category.

Compared with the original text, the amendment adds the pre-issue period, optical and related expenses, education, transportation and psychosocial/counselling costs.

## Paragraph (b) — maintenance

This is a separate category, not an eighth compensation expense. It requires a child, person with a disability or older person in the complainant's care, a respondent duty of care to that beneficiary, and pending finalisation of maintenance proceedings under the external Act referenced by the DVA. That external procedure remains opaque.

## Formalisation boundary

`DVAActOnly/EmergencyMonetaryRelief.lean` keeps the two limbs separate. It does not import the Maintenance Act, define maintenance proceedings, or model the separate s 7(4) judicial power.


Exact-head full CI [52182187910](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182187910) passed at `e1d2eb5c005bf959e8b447bb29b7feba5f0644fc`.
