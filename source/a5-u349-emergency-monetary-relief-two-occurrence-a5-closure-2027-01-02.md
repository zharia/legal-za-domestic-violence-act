# U-349 — emergency monetary relief two-occurrence A5 closure

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition of “emergency monetary relief”; s 7(4).

## 1. Exact occurrence inventory

The A5 secondary literal index records **two** occurrences:

| Locator | Context | Disposition |
|---:|---|---|
| 309 | s 1 unnumbered definition parent | Defines emergency monetary relief as compensation OR maintenance. |
| 1526 | s 7(4) court power | The court may order the respondent to pay emergency monetary relief, having regard to the financial needs and resources of both complainant and respondent. |

No other literal occurrence is recorded in the A5 index.

## 2. Definition and typed model

Canonical parent source unit: `DVA:s1-def:L301:emergency-monetary-relief`. The parent has two alternatives:
- **Compensation:** monetary loss actually suffered before or at protection-order issue and caused by domestic violence. Seven named expense categories are retained. The word “including” remains open through the `otherMonetaryLoss` constructor; it is not falsely converted into an eighth numbered child.
- **Maintenance:** beneficiary is a child OR person with a disability OR older person; the beneficiary is in the complainant's care; the respondent owes a duty of care; and maintenance proceedings under the referenced Act are pending.

The active predicate is `DVASection1EmergencyMonetaryReliefQualifies` in `DVAActOnly/EmergencyMonetaryRelief.lean`. The seven named categories and the open residual category remain distinct. External maintenance-law content is opaque.

## 3. s 7(4) consumer

The s 7(4) occurrence is consumed by `DVASection7EmergencyMonetaryReliefOrderMayBeMade` in `DVAActOnly/Section7EmergencyMonetaryRelief.lean`. It:
- requires a DVA-qualified court and matching court identity;
- requires a qualifying s 1 compensation OR maintenance item;
- binds the relief to the complainant and, for maintenance, the same respondent owing the duty of care;
- binds the financial-needs/resources consideration to the same complainant and respondent; and
- keeps the court's discretion to order payment separate from the conditions under which an order may be made.

The civil-judgment effect attaches only when the order is actually issued. The model does not require a relief item when no order is made.

## 4. Proof and verification evidence

U-332 maps ten canonical source units: the parent, two top-level routes, and seven named compensation categories. Its semantic tranche adds:
- positive residual `otherMonetaryLoss` case preserving the open “including” scope;
- negative case rejecting no monetary loss;
- negative maintenance case rejecting non-pending proceedings;
- positive child, disability and older-person beneficiary cases; and
- negative cases for beneficiary/status mismatch, absent care and absent respondent duty.

Documentation-synchronised exact-head full CI [53309086250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53309086250) passed, including executable model inventory. Latest full-repository code head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed.

## 5. A5 acceptance

- [x] Both literal occurrences located and assigned.
- [x] Definition parent and s 7(4) operative consumer distinguished.
- [x] Compensation OR maintenance alternatives preserved.
- [x] Seven named categories and open residual scope retained.
- [x] Compensation loss, timing and causation conditions retained.
- [x] Maintenance beneficiary, care, duty and pending-proceedings conditions retained.
- [x] s 7(4) court, party and financial-needs identity links preserved.
- [x] Positive/negative regressions and exact-head full CI recorded.

**Accounting:** U-349 closes the bounded A5 “emergency monetary relief” term. The accepted-term count advances from **32/52 to 33/52**, and the remaining queue decreases from **20/52 to 19/52**. External maintenance-law content, source/effective-interval and independent Act-wide legal review remain separate.
